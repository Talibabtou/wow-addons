"""Build exactly one tracked addon, preserving its directory and license files."""
import argparse
import hashlib
import re
import subprocess
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from security_evidence import inspect_file
from check import ROOT, check_addon, check_path, check_sources


def build(tag, output):
    match = re.fullmatch(r"([A-Za-z][A-Za-z0-9_]*)/v(\d+\.\d+\.\d+(?:-[a-zA-Z0-9.-]+)?)", tag)
    if not match:
        raise ValueError("Format requis NomAddon/vX.Y.Z")
    name, version = match.groups()
    folder = ROOT / "addons" / name
    check_sources()
    if folder.is_symlink() or check_addon(folder) != version:
        raise ValueError("Tag différent du TOC")
    if name == "RaidRoster" and version == "0.1.0":
        raise ValueError("Alpha historique, publication stable interdite")
    files = subprocess.check_output(["git", "ls-files", "-z", "--", "addons/"+name+"/"], cwd=ROOT)
    paths = sorted(Path(p) for p in files.decode().split("\0") if p)
    if not paths or set(paths) != {p.relative_to(ROOT) for p in folder.rglob("*") if p.is_file()}:
        raise ValueError("Contenu local différent de la liste des fichiers suivis")
    checked = {}
    for path in paths:
        check_path(path)
        checked[path] = (ROOT / path).read_bytes()
        inspect_file(path, checked[path])
    output.mkdir(parents=True, exist_ok=True)
    target = output / f"{name}-v{version}.zip"
    with ZipFile(target, "w") as archive:
        for path in paths:
            info = ZipInfo(path.relative_to("addons").as_posix())
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            archive.writestr(info, checked[path], compress_type=ZIP_DEFLATED)
    with ZipFile(target) as archive:
        if archive.testzip() or f"{name}/{name}.toc" not in archive.namelist():
            raise ValueError("ZIP incomplet")
    checksum = hashlib.sha256(target.read_bytes()).hexdigest()
    target.with_suffix(".zip.sha256").write_text(f"{checksum}  {target.name}\n", encoding="ascii")
    return target


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("tag")
    args = parser.parse_args()
    print(build(args.tag, ROOT / "dist"))
