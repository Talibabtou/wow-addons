"""Read-only inventory and single-addon deployment. Python 3.10+."""
import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
from check import check_addon
import tempfile

from verify import ROOT, rows

EXTRA = {"PersonalBest", "MiniChart", "QuickTrack", "QuestieQuickTrack", "CritShake", "GoldMailCounter"}
ADDONS = ROOT / "addons"
KNOWN = {row["addon"] for row in rows} | EXTRA


def plain(path):
    attrs = getattr(path.lstat(), "st_file_attributes", 0)
    if path.is_symlink() or attrs & stat.FILE_ATTRIBUTE_REPARSE_POINT:
        raise ValueError(f"Lien ou jonction ignoré : {path.name}")


def files(folder):
    plain(folder)
    result = {}
    for path in folder.iterdir():
        plain(path)
        if path.is_dir():
            result.update({path.name + "/" + k: v for k, v in files(path).items()})
        elif path.is_file():
            result[path.name] = hashlib.sha256(path.read_bytes()).digest()
        else:
            raise ValueError(f"Fichier spécial : {path.name}")
    return result


def version(folder):
    toc = folder / (folder.name + ".toc")
    if not toc.is_file():
        return "?"
    plain(toc)
    match = re.search(r"(?mi)^## Version:[ \t]*(.+)$", toc.read_text(encoding="utf-8-sig"))
    return match[1].strip() if match else "?"


def changes(src, dst):
    left, right = files(src), files(dst)
    return (len(left.keys() - right.keys()), len(right.keys() - left.keys()),
            sum(left[k] != right[k] for k in left.keys() & right.keys()))


def inventory(root):
    for name in sorted(KNOWN):
        src, dst = ADDONS / name, root / name
        if not dst.exists():
            if src.is_dir():
                print(name, "absent du jeu")
            continue
        plain(dst)
        if not src.is_dir():
            print(name, version(dst), "uniquement en local")
            continue
        a, b, c = changes(src, dst)
        status = f"{a} manquant(s), {b} en plus, {c} différent(s)" if a+b+c else "identique"
        print(name, "jeu", version(dst), "dépôt", version(src), status)


def deploy(root, name, backups, apply=False, expected=None):
    if name not in KNOWN or not (ADDONS / name / (name + ".toc")).is_file():
        raise ValueError("Module absent du dépôt")
    src, dst = ADDONS / name, root / name
    if root.is_relative_to(ROOT) or ROOT.is_relative_to(root):
        raise ValueError("Le jeu et le dépôt doivent rester séparés")
    check_addon(src)
    original = files(src)
    if apply:
        tracked = subprocess.check_output(
            ["git", "ls-files", "-z", "--", "addons/" + name + "/"], cwd=ROOT
        ).decode().split("\0")
        expected_paths = {p.split("/", 2)[2] for p in tracked if p}
        if set(original) != expected_paths:
            raise ValueError("Liste de fichiers différente de l’index Git. Vérifier les fichiers absents ou non suivis.")
    if not original or version(src) == "?":
        raise ValueError("Source incomplète")
    if dst.is_symlink():
        raise ValueError("Lien de destination")
    before = files(dst) if dst.exists() else None
    if before == original:
        print(name, "déjà identique")
        return
    if before is not None and version(dst) == "?":
        raise ValueError("Installation non reconnue")
    fingerprint = hashlib.sha256(repr(sorted((before or {}).items())).encode()).hexdigest()
    print(name, version(dst) if before is not None else "absent", "->", version(src))
    if not apply:
        print("Simulation. Aucune écriture.")
        if before is not None:
            print("Empreinte de la version locale à vérifier :", fingerprint)
        return
    if before is not None and expected != fingerprint:
        raise ValueError("Empreinte locale différente ou manquante. Relancer la simulation.")
    backups = backups.resolve()
    if backups.is_relative_to(root.parent) or backups.is_relative_to(ROOT):
        raise ValueError("Sauvegarde dans le jeu ou le dépôt")
    if before is not None:
        backups.mkdir(parents=True, exist_ok=True)
        backup = Path(tempfile.mkdtemp(prefix=name+"-", dir=backups)) / name
        shutil.copytree(dst, backup, symlinks=True)
        if files(backup) != before:
            raise ValueError("Sauvegarde différente, abandon")
        print("Sauvegarde vérifiée", backup)
    work = Path(tempfile.mkdtemp(prefix=".wow-stage-", dir=root.parent))
    stage, old = work / name, work / "previous"
    shutil.copytree(src, stage, symlinks=True)
    if files(stage) != original or (files(dst) if dst.exists() else None) != before:
        raise ValueError("Fichiers modifiés pendant la copie")
    if before is not None:
        dst.rename(old)
    try:
        stage.rename(dst)
        if files(dst) != original:
            raise ValueError("Copie différente")
    except BaseException:
        if not stage.exists() and dst.exists():
            dst.rename(stage)
        if old.exists() and not dst.exists():
            old.rename(dst)
        raise
    shutil.rmtree(work)
    print("Installation vérifiée", name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("--addon", choices=sorted(KNOWN))
    parser.add_argument("--apply", action="store_true")
    parser.add_argument("--expected")
    args = parser.parse_args()
    root = args.folder.resolve(strict=True)
    if not root.is_dir() or root.name.lower() != "addons" or root.parent.name.lower() != "interface":
        parser.error("Sélectionner le dossier Interface/AddOns du jeu")
    if args.addon:
        backups = Path(os.getenv("LOCALAPPDATA", Path.home())) / "TaliWoWBackups"
        deploy(root, args.addon, backups, args.apply, args.expected)
    elif args.apply or args.expected:
        parser.error("Préciser un seul addon")
    else:
        inventory(root)


if __name__ == "__main__":
    main()
