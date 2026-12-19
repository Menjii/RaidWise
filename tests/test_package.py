import sys
import tempfile
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from package import ROOT, build


class Packaging(unittest.TestCase):
    def test_release(self):
        toc = (ROOT / "RaidWise.toc").read_text()
        readme = (ROOT / "README.txt").read_text()
        expected = {"RaidWise/RaidWise.toc", "RaidWise/README.txt", "RaidWise/LICENSE"}
        expected.update({"RaidWise/Media/PTSerif.ttf", "RaidWise/Media/PTSerif-OFL.txt"})
        expected.update("RaidWise/" + line for line in toc.splitlines() if line.endswith(".lua"))
        expected.update("RaidWise/Media/" + p.name for p in (ROOT / "Media").glob("*.tga"))
        with tempfile.TemporaryDirectory() as tmp:
            for version in ("0.6.0-beta", "0.5.8-alpha.1", "1.0.0"):
                path = build("v" + version, Path(tmp))
                self.assertEqual(path.name, f"RaidWise-{version}.zip")
                with ZipFile(path) as archive:
                    self.assertEqual(archive.read("RaidWise/LICENSE"), (ROOT / "LICENSE").read_bytes())
                    self.assertCountEqual(archive.namelist(), expected)
                    self.assertIn("## Version: " + version, archive.read("RaidWise/RaidWise.toc").decode().splitlines())
                    self.assertTrue(archive.read("RaidWise/README.txt").decode().startswith(f"RaidWise {version} |"))
        self.assertEqual(toc, (ROOT / "RaidWise.toc").read_text())
        self.assertEqual(readme, (ROOT / "README.txt").read_text())

    def test_packaged_icon(self):
        with tempfile.TemporaryDirectory() as tmp:
            with ZipFile(build("v0.6.0-beta", Path(tmp))) as archive:
                toc = archive.read("RaidWise/RaidWise.toc").decode()
                icon, = [line.split(": ", 1)[1] for line in toc.splitlines()
                         if line.startswith("## IconTexture: ")]
                path = icon.replace("\\", "/")
                self.assertTrue(path.startswith("Interface/AddOns/RaidWise/Media/"))
                data = archive.read(path.removeprefix("Interface/AddOns/"))
                self.assertEqual(data, (ROOT / "Media/RaidWise.tga").read_bytes())

    def test_invalid_tags(self):
        for tag in ("main", "v1", "v1.0.0-rc", "v01.0.1", "v1.2.3/../oops"):
            with self.assertRaises(ValueError):
                build(tag, Path("dist"))


if __name__ == "__main__":
    unittest.main()
