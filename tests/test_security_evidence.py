import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
import check
import package_addon
from ci_diagnosis import diagnose
from security_evidence import evidence, inspect_file, inventory, scan, STUBS


class Evidence(unittest.TestCase):
    def test_synthetic_secrets(self):
        for kind, fake in [
            ("private-key", b"-----BEGIN " + b"PRIVATE KEY-----"),
            ("github-token", b"ghp_" + b"A" * 36),
            ("github-token", b"github_pat_" + b"B" * 45),
            ("local-profile", b"C:" + b"/Users/example"),
            ("wcl-report", b"warcraftlogs.com/reports/" + b"A" * 16),
            ("wcl-character", b"warcraftlogs.com/character/id/" + b"123"),
        ]:
            with self.subTest(kind=kind), self.assertRaisesRegex(ValueError, kind) as exc:
                inspect_file(Path("test.lua"), fake)
            self.assertNotIn(fake.decode(), str(exc.exception))
        inspect_file(Path("readme.md"), b"https://fr.forever.warcraftlogs.com/zone/rankings/3003")

    def test_private_placeholders(self):
        for path, comment in STUBS.items():
            inspect_file(Path(path), comment.encode() + b"\r\n")
            with self.assertRaisesRegex(ValueError, "private-stub"):
                inspect_file(Path(path.upper()), b"-- private data")

    def test_git_link_on_windows(self):
        with patch("security_evidence.subprocess.check_output", return_value=b"120000 hash 0\tlink\0"):
            with self.assertRaisesRegex(ValueError, "Git"):
                scan(check.ROOT, check.check_path)

    def test_sbom(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve()
            folder = root / "addons" / "Example"
            folder.mkdir(parents=True)
            toc = folder / "Example.toc"
            toc.write_text("## Version: 1.2.3\n## RequiredDeps: A\n## OptionalDeps: B, C\n")
            summary = root / "summary.md"
            with patch("security_evidence.os.environ", {"GITHUB_ACTIONS": "true", "GITHUB_STEP_SUMMARY": str(summary)}), \
                    patch("security_evidence.scan", return_value=1):
                report = json.loads(evidence(root, check.check_path))
            self.assertEqual(report, inventory(root))
            self.assertIn("CycloneDX", summary.read_text(encoding="utf-8"))
            self.assertEqual(report["dependencies"][0]["dependsOn"], ["A", "B", "C"])
            self.assertEqual(len(report["components"]), 4)
            self.assertEqual(report["components"][0]["properties"][0]["name"], "wow:required")

    def test_package_rejects_private_before_zip(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            folder = root / "addons" / "PersonalBest"
            folder.mkdir(parents=True)
            (folder / "PersonalBest.toc").write_text("## Interface: 16001\n## Version: 1.0.0\n")
            (folder / "Seed.lua").write_text("private")
            tracked = b"addons/PersonalBest/PersonalBest.toc\0addons/PersonalBest/Seed.lua\0"
            with patch.object(package_addon, "ROOT", root), patch.object(package_addon, "check_sources"), \
                    patch("package_addon.subprocess.check_output", return_value=tracked):
                with self.assertRaisesRegex(ValueError, "private-stub"):
                    package_addon.build("PersonalBest/v1.0.0", root / "dist")
            self.assertFalse((root / "dist").exists())

    def test_missing_lua_compiler(self):
        with patch.object(check, "evidence"), patch("check.shutil.which", return_value=None):
            with self.assertRaisesRegex(RuntimeError, "luac"):
                check.check()

    def test_ci_failure_modes(self):
        cases = Path(__file__).parent / "fixtures" / "ci-failure-modes.json"
        for case in json.loads(cases.read_text(encoding="utf-8")):
            with self.subTest(case=case):
                self.assertEqual(diagnose(case["jobs"]), case["expected"])
