"""Run the simulated client against the actual ZIP, outside the source tree."""
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
from zipfile import ZipFile

with tempfile.TemporaryDirectory() as tmp:
    with ZipFile(sys.argv[1]) as archive:
        archive.extractall(tmp)
    addon = Path(tmp) / "RaidWise"
    shutil.copytree(Path(__file__).resolve().parents[1] / "tests", addon / "tests")
    subprocess.run(["lua5.1", "tests/run.lua"], cwd=addon, check=True)
