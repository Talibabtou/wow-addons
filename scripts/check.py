"""Static checks shared by CI and manual builds."""
import re
import shutil
import subprocess
import xml.etree.ElementTree as ET
from pathlib import Path
from verify import ROOT, check_catalog, check_sources

PRIVATE = {"wtf", "savedvariables", "logs", "screenshots", "backups", "private", ".env"}
BLOCKED = {".bak", ".old", ".log", ".key", ".pem", ".zip", ".7z", ".bundle", ".pfx"}


def check_path(path):
    if (any(p.lower() in PRIVATE or p.lower().startswith(".env.") for p in path.parts)
            or path.suffix.lower() in BLOCKED):
        raise ValueError(f"Chemin privé ou paquet interdit : {path}")


def check_addon(folder):
    toc = folder / (folder.name + ".toc")
    data = toc.read_text(encoding="utf-8-sig")
    if not re.search(r"(?m)^## Interface:[ \t]*16001[ \t]*$", data):
        raise ValueError(f"Interface Forever incorrecte : {toc}")
    version = re.findall(r"(?m)^## Version:[ \t]*(\S+)[ \t]*$", data)
    if len(version) != 1 or not re.fullmatch(r"\d+\.\d+\.\d+(-[a-zA-Z0-9.-]+)?", version[0]):
        raise ValueError(f"Version invalide : {toc}")
    for path in folder.rglob("*"):
        check_path(path.relative_to(folder))
        if path.is_symlink():
            raise ValueError(f"Lien interdit : {path}")
        if path.suffix.lower() == ".xml":
            ET.parse(path)
    return version[0]


def check():
    check_catalog()
    check_sources()
    tracked = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT).decode().split("\0")
    for item in filter(None, tracked):
        check_path(Path(item))
        if (ROOT / item).is_symlink():
            raise ValueError(f"Lien suivi : {item}")
    compiler = shutil.which("luac5.4") or shutil.which("luac") or shutil.which("texluac")
    if not compiler:
        raise RuntimeError("Installer Lua 5.4 avec luac")
    for folder in sorted((ROOT / "addons").iterdir()):
        if folder.is_dir():
            print(folder.name, check_addon(folder))
            for path in sorted(folder.rglob("*.lua")):
                subprocess.run([compiler, "-p", str(path)], check=True)


if __name__ == "__main__":
    check()
