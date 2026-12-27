"""Extract the release section for one module only."""
import re
import sys
from verify import ROOT


def notes(name, version):
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", name):
        raise ValueError("Nom invalide")
    path = ROOT / "docs" / "addons" / name / "CHANGELOG.md"
    sections = re.split(r"^## ", path.read_text(encoding="utf-8"), flags=re.M)
    matches = [s.strip() for s in sections[1:] if s.splitlines()[0].strip() == version]
    if len(matches) != 1 or len(matches[0].splitlines()) < 2:
        raise ValueError("Notes manquantes ou en double")
    return "## " + name + " " + matches[0]


if __name__ == "__main__":
    print(notes(*sys.argv[1:]))
