import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
README = (ROOT / "README.md").read_text(encoding="utf-8")


class ReadmeTests(unittest.TestCase):
    def test_local_links(self):
        for target in re.findall(r"\]\(([^)]+)\)", README):
            if target.startswith(("https://", "http://", "#")):
                continue
            with self.subTest(target=target):
                path = ROOT / target.split("#")[0]
                self.assertTrue(path.exists(), target)

    def test_catalog(self):
        for toc in (ROOT / "addons").glob("*/*.toc"):
            with self.subTest(addon=toc.stem):
                text = toc.read_text(encoding="utf-8-sig")
                fields = dict(re.findall(r"^## (\w+):[ \t]*(.+)$", text, re.M))
                version = fields["Version"].strip()
                rows = [line for line in README.splitlines()
                        if line.startswith(f"| [{toc.stem}]")]
                self.assertEqual(len(rows), 1, "Ligne absente ou en double")
                row = rows[0]
                journal = f"docs/addons/{toc.stem}/CHANGELOG.md"
                self.assertRegex(row, rf"\[{re.escape(version)}(?: [^\]]+)?\]"
                                      rf"\({re.escape(journal)}\)")
                # Le TOC de RaidRoster ne contient pas le suffixe de son alpha.
                if (toc.stem, version) == ("RaidRoster", "0.1.0"):
                    version += "-alpha"
                headings = (ROOT / journal).read_text(encoding="utf-8").splitlines()
                self.assertEqual(headings.count(f"## {version}"), 1, journal)

                required = fields.get("Dependencies") or fields.get("RequiredDeps")
                optional = fields.get("OptionalDeps")
                expected = []
                if required:
                    expected.append(f"**{required} requis**")
                if optional:
                    suffix = "facultatifs" if "," in optional else "facultatif"
                    expected.append(f"{optional} ({suffix})")
                self.assertEqual(row.split("|")[-2].strip(),
                                 ", ".join(expected) or "Aucune déclarée")
