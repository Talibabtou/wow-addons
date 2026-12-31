"""Public repository checks and CycloneDX inventory. Standard library only."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys

from verify import ROOT

STUBS = {
    "addons/personalbest/seed.lua": "-- Optional private first-run data. Keep this file empty in public builds.",
    "addons/personalbest/leaders.lua": "-- Optional local display names for the current rankings.",
}
PATTERNS = {
    "private-key": rb"-----BEGIN (?:[A-Z0-9 ]+ )?PRIVATE KEY-----",
    "github-token": rb"\b(?:gh[pousr]_[A-Za-z0-9]{36,}|github_pat_[A-Za-z0-9_]{40,})\b",
    "wcl-report": rb"warcraftlogs\.com/reports/[A-Za-z0-9]{16}\b",
    "wcl-character": rb"warcraftlogs\.com/character/id/[0-9]+",
    "local-profile": rb"[A-Za-z]:[\\/]+Users[\\/]+[^\\/\s]+",
}


def inspect_file(path, data):
    name = path.as_posix().lower()
    if name in STUBS and data.strip() not in (b"", STUBS[name].encode()):
        raise ValueError(f"private-stub: {path}")
    for code, pattern in PATTERNS.items():
        if re.search(pattern, data, re.I):
            raise ValueError(f"{code}: {path}")


def scan(root, check_path):
    tracked = subprocess.check_output(["git", "ls-files", "-z", "--stage"], cwd=root)
    count = 0
    for entry in filter(None, tracked.decode().split("\0")):
        meta, name = entry.split("\t", 1)
        path = Path(name)
        check_path(path)
        target = root / path
        if meta.split()[0] not in ("100644", "100755") or target.resolve() != target:
            raise ValueError(f"Entrée Git non ordinaire : {path}")
        inspect_file(path, target.read_bytes())
        count += 1
    return count


def inventory(root):
    components = {}
    links = []
    for toc in sorted((root / "addons").glob("*/*.toc")):
        name = toc.stem
        text = toc.read_text(encoding="utf-8-sig")
        version = re.search(r"^## Version:[ \t]*(\S+)", text, re.M)
        if not version or name in components or toc.parent.name != name:
            raise ValueError(f"Manifeste ambigu : {toc.name}")
        components[name] = {"type": "application", "name": name, "bom-ref": name,
                            "version": version[1]}
        deps = set()
        props = []
        for field, names in re.findall(
                r"^## (Dependencies|RequiredDeps|OptionalDeps):[ \t]*([^\r\n]+)", text, re.M):
            for dep in filter(None, re.split(r"[\s,]+", names)):
                deps.add(dep)
                kind = "optional" if field == "OptionalDeps" else "required"
                props.append({"name": "wow:" + kind, "value": dep})
        if props:
            components[name]["properties"] = props
        links.append({"ref": name, "dependsOn": sorted(deps)})
    if not components:
        raise ValueError("Aucun addon")
    for link in links:
        for dep in link["dependsOn"]:
            components.setdefault(dep, {"type": "library", "name": dep, "bom-ref": dep})
    return {"bomFormat": "CycloneDX", "specVersion": "1.5", "version": 1,
            "components": list(components.values()), "dependencies": links}


def evidence(root, check_path):
    count = scan(root, check_path)
    bom = inventory(root)
    report = json.dumps(bom, ensure_ascii=False, indent=2)
    result = f"Fichiers contrôlés : {count} · Addons inventoriés : {len(bom['dependencies'])}"
    print(result, file=sys.stderr)
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary and os.environ.get("GITHUB_ACTIONS") == "true":
        with open(summary, "a", encoding="utf-8") as output:
            output.write(f"## Sécurité du dépôt\n\n{result}\n\n")
            output.write("<details><summary>SBOM CycloneDX</summary>\n\n```json\n")
            output.write(report.replace("`", "\\u0060").replace("<", "\\u003c"))
            output.write("\n```\n</details>\n")
    return report


if __name__ == "__main__":
    from check import check_path
    parser = argparse.ArgumentParser()
    parser.add_argument("--sbom", action="store_true", help="Écrire le JSON sur la sortie standard")
    args = parser.parse_args()
    report = evidence(ROOT, check_path)
    if args.sbom:
        sys.stdout.buffer.write((report + "\n").encode())
