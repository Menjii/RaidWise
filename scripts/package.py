"""Build an installable RaidWise archive without changing the checkout."""
import re
import sys
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

ROOT = Path(__file__).resolve().parents[1]
NUMBER = r"(?:0|[1-9][0-9]*)"
TAG = re.compile(rf"v{NUMBER}\.{NUMBER}\.{NUMBER}(?:-(alpha|beta)(?:\.{NUMBER})?)?")


def build(tag, destination):
    if not TAG.fullmatch(tag):
        raise ValueError("Expected vX.Y.Z, vX.Y.Z-alpha or vX.Y.Z-beta (optional .N)")
    version = tag[1:]
    toc = (ROOT / "RaidWise.toc").read_text(encoding="utf-8")
    readme = (ROOT / "README.txt").read_text(encoding="utf-8")
    toc, n = re.subn(r"(?m)^## Version:.*$", "## Version: " + version, toc)
    readme, m = re.subn(r"^RaidWise \S+ \|", "RaidWise " + version + " |", readme)
    if n != 1 or m != 1:
        raise ValueError("Expected one TOC version and a README version header")

    files = {"RaidWise.toc": toc.encode(), "README.txt": readme.encode(),
             "LICENSE": (ROOT / "LICENSE").read_bytes()}
    for line in toc.splitlines():
        name = line.strip()
        if not name or name.startswith("#"):
            continue
        if not re.fullmatch(r"[A-Za-z0-9_-]+\.lua", name) or name in files:
            raise ValueError(f"Unexpected or duplicate TOC entry: {name}")
        files[name] = (ROOT / name).read_bytes()
    for asset in ("Media/PTSerif.ttf", "Media/PTSerif-OFL.txt"):
        files[asset] = (ROOT / asset).read_bytes()
    media = sorted((ROOT / "Media").glob("*.tga"))
    if not media or "RaidWise.lua" not in files:
        raise ValueError("Missing media or entry point")
    for path in media:
        files["Media/" + path.name] = path.read_bytes()

    destination.mkdir(parents=True, exist_ok=True)
    archive = destination / f"RaidWise-{version}.zip"
    with ZipFile(archive, "w") as out:
        for name, data in files.items():
            # Fixed timestamps allow a second build to be verified by SHA-256.
            out.writestr(ZipInfo("RaidWise/" + name), data, compress_type=ZIP_DEFLATED)
    with ZipFile(archive) as check:
        if check.testzip() is not None:
            raise ValueError("Archive failed CRC check")
    return archive


if __name__ == "__main__":
    print(build(sys.argv[1], Path("dist")))
