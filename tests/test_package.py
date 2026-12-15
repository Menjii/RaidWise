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
        expected = {"RaidWise/RaidWise.toc", "RaidWise/README.txt"}
        expected.update("RaidWise/" + line for line in toc.splitlines() if line.endswith(".lua"))
        expected.update("RaidWise/Media/" + p.name for p in (ROOT / "Media").glob("*.tga"))
        with tempfile.TemporaryDirectory() as tmp:
            for version in ("0.6.0-beta", "0.5.8-alpha.1", "1.0.0"):
                path = build("v" + version, Path(tmp))
                self.assertEqual(path.name, f"RaidWise-{version}.zip")
                with ZipFile(path) as archive:
                    self.assertCountEqual(archive.namelist(), expected)
                    self.assertIn("## Version: " + version, archive.read("RaidWise/RaidWise.toc").decode().splitlines())
                    self.assertTrue(archive.read("RaidWise/README.txt").decode().startswith(f"RaidWise {version} |"))
        self.assertEqual(toc, (ROOT / "RaidWise.toc").read_text())
        self.assertEqual(readme, (ROOT / "README.txt").read_text())

    def test_invalid_tags(self):
        for tag in ("main", "v1", "v1.0.0-rc", "v01.0.1", "v1.2.3/../oops"):
            with self.assertRaises(ValueError):
                build(tag, Path("dist"))


if __name__ == "__main__":
    unittest.main()
