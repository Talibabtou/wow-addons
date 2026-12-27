import contextlib
import io
from pathlib import Path
import shutil
import sys
import tempfile
import unittest
from unittest.mock import patch
from zipfile import ZipFile
from xml.etree.ElementTree import ParseError

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
import check
import inventory
from notes import notes
from package_addon import build


class Tools(unittest.TestCase):
    def setUp(self):
        temp = Path(tempfile.gettempdir()).resolve()
        if temp.is_relative_to(inventory.ROOT):
            temp = inventory.ROOT.parent
        tmp = tempfile.TemporaryDirectory(dir=temp)
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name).resolve()
        self.game = self.root / "Interface" / "AddOns"
        self.game.mkdir(parents=True)
        self.backups = self.root / "backups"
        self.src = inventory.ADDONS / "SmartSort"
        self.dst = self.game / "SmartSort"

    def deploy(self, apply=False, expected=None):
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            inventory.deploy(self.game, "SmartSort", self.backups, apply, expected)
        return output.getvalue().strip().split()[-1]

    def test_inventory_read_only(self):
        self.deploy()
        self.assertFalse(self.dst.exists())
        self.assertFalse(self.backups.exists())

    def test_install_backup_noop(self):
        self.deploy(True)
        self.assertEqual(self.deploy(True), "identique")
        extra = self.dst / "custom.lua"
        extra.write_text("custom")
        self.deploy(True, self.deploy())
        self.assertFalse(extra.exists())
        self.assertEqual(next(self.backups.glob("*/SmartSort/custom.lua")).read_text(), "custom")

    def test_changed_after_preview(self):
        self.deploy(True)
        extra = self.dst / "custom.lua"
        extra.write_text("first")
        key = self.deploy()
        extra.write_text("second")
        with self.assertRaises(ValueError):
            self.deploy(True, key)
        self.assertEqual(extra.read_text(), "second")

    def test_rollback(self):
        self.deploy(True)
        extra = self.dst / "custom.lua"
        extra.write_text("previous")
        key = self.deploy()
        rename = Path.rename
        def fail(stage, dest):
            if stage.name == "SmartSort" and dest == self.dst:
                raise PermissionError("test")
            return rename(stage, dest)
        with patch.object(Path, "rename", fail), self.assertRaises(PermissionError):
            self.deploy(True, key)
        self.assertEqual(extra.read_text(), "previous")

    def test_symlink(self):
        try:
            self.dst.symlink_to(self.src, target_is_directory=True)
        except OSError:
            self.skipTest("Liens indisponibles")
        with self.assertRaises(ValueError):
            self.deploy(True)

    def test_bad_path(self):
        for path in ["WTF/Account/data.lua", "a/.env.local", "archive.zip", "SavedVariables/data.lua"]:
            with self.assertRaises(ValueError):
                check.check_path(Path(path))

    def test_bad_xml(self):
        shutil.copytree(self.src, self.dst)
        (self.dst / "ui.xml").write_text("<Ui>")
        with self.assertRaises(ParseError):
            check.check_addon(self.dst)

    def test_package(self):
        v = inventory.version(self.src)
        tag = "SmartSort/v" + v
        path = build(tag, self.root)
        with ZipFile(path) as archive:
            self.assertIn("SmartSort/SmartSort.toc", archive.namelist())
            self.assertTrue(all(p.startswith("SmartSort/") for p in archive.namelist()))
        self.assertEqual(path.read_bytes(), build(tag, self.root).read_bytes())
        self.assertIn(v, notes("SmartSort", v))

    def test_bad_tags(self):
        for tag in ["../SmartSort/v1.2.0", "SmartSort/v0.0.0", "SmartSort/v1.2.0;echo"]:
            with self.assertRaises(ValueError):
                build(tag, self.root)
