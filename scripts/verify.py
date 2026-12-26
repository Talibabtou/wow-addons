"""Contrôle local sans écriture. Python 3.10+."""
import csv
import hashlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
with (ROOT / "docs/versions.tsv").open(encoding="utf-8", newline="") as stream:
    rows = list(csv.DictReader(stream, delimiter="\t"))


def check_catalog():
    known = set()
    for row in rows:
        key = row["addon"], row["version"]
        if key in known or not all(key):
            raise ValueError(f"Version en double ou vide {key}")
        known.add(key)
        for column, size in (("sha256", 64), ("git_tree", 40)):
            if not re.fullmatch("[0-9a-f]{%d}" % size, row[column]):
                raise ValueError(f"Empreinte invalide {key} {column}")
    if not known:
        raise ValueError("Catalogue vide")


def check_sources():
    manifests = sorted((ROOT / "addons").glob("*/*.toc"))
    if not manifests:
        raise ValueError("Aucun TOC")
    for toc in manifests:
        data = toc.read_text(encoding="utf-8-sig")
        for field in ("Version", "Interface"):
            if not re.search(r"^## " + field + r":[ \t]*\S", data, re.M):
                raise ValueError(f"{toc.name} sans {field}")
        for line in data.splitlines():
            entry = line.split("[", 1)[0].strip().replace("\\", "/")
            if not entry or entry.startswith("#"):
                continue
            path = (toc.parent / entry).resolve()
            if not path.is_relative_to(toc.parent.resolve()) or not path.is_file():
                raise ValueError(f"{toc.name} — entrée absente ou invalide {entry}")
    print(f"{len(manifests)} manifestes contrôlés, {len(rows)} versions au catalogue.")


def identify(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    found = [r["addon"] + " " + r["version"] for r in rows if r["sha256"] == digest.hexdigest()]
    print(path.name, ", ".join(found) if found else "ZIP non référencé", sep=" — ")
    return bool(found)


def main(args):
    check_catalog()
    if not args:
        check_sources()
        return 0
    results = []
    for arg in args:
        path = Path(arg)
        if path.is_dir():
            names = {r["addon"].lower() for r in rows} | {"critshake", "quicktrack", "questiequicktrack", "minichart"}
            for file in sorted(path.iterdir()):
                if file.is_file() and file.suffix.lower() == ".zip" and file.name.lower().startswith(tuple(names)):
                    results.append(identify(file))
        else:
            results.append(identify(path))
    if not results:
        raise ValueError("Aucune archive correspondante")
    return 0 if all(results) else 1


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, ValueError, KeyError) as error:
        sys.exit(str(error))
