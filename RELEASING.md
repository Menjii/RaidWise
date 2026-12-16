# Publishing RaidWise

After merging to main, start from a clean checkout. Example for the first beta:

```sh
git switch main
git pull --ff-only origin main
git tag v0.6.0-beta
git push origin refs/tags/v0.6.0-beta
```

Only push a version tag when ready to publish. The workflow must exist in the
tagged commit. Branch pushes and pull requests only test the code and packaging.
The release job fetches full history and verifies that the tag resolves to
the checked-out commit and that the commit is reachable from origin/main.
Older main commits qualify. After a squash merge, tag the new commit on main,
not the original branch tip. A failed check blocks both publication jobs.
This check applies to commits containing the updated workflow. It does not
prevent tag creation or change older workflows.

Existing tags are untouched. Use a new version for corrections.

Use vX.Y.Z, vX.Y.Z-alpha or vX.Y.Z-beta. Numbered previews such as
v0.6.0-beta.2 also work. Alpha and beta tags create GitHub prereleases.
The ZIP attached to the release is the installable addon. GitHub's automatic
source archives include development files and are unsuitable for installation.

## Local check

Run `python3 -B tests/test_package.py` and `python3 scripts/package.py v0.6.0-beta`
from the repository root. Inspect dist/RaidWise-0.6.0-beta.zip.
Only the packaged TOC and README headers receive the tag version without v.
The workflow never commits to main.

## Optional CurseForge upload

Create a WoW project on CurseForge first. In GitHub Settings → Secrets and
variables → Actions, configure these repository values:

| Kind | Name | Value |
| --- | --- | --- |
| Secret | CURSEFORGE_TOKEN | Author upload token with access to this project |
| Variable | CURSEFORGE_PROJECT_ID | Numeric project ID |
| Variable | CURSEFORGE_GAME_VERSION_ID | Numeric CurseForge ID for the supported WoW Forever version |
| Variable | CURSEFORGE_ENABLED | Set to true only when ready to submit all new releases |

Use the [CurseForge Upload API](https://support.curseforge.com/support/solutions/articles/9000197321)
and its authenticated GET /api/game/versions endpoint on wow.curseforge.com.
Do not use the TOC interface number as a game version ID. If the correct game
version is unavailable, leave uploads disabled. Never commit the token.

The optional job downloads the GitHub release ZIP and submits that exact file
as alpha, beta or release. A successful upload does not guarantee moderation
approval. After an upload error, check the CurseForge files page for duplicates
before retrying only the failed job. The GitHub release remains available.

## Archive tests

The lua job builds a temporary v0.0.0-alpha on branches and pull requests.
A version tag uses the actual version. scripts/check_archive.py extracts the
archive into a temporary directory, adds the test harness there and runs Lua
against the extracted addon. No tests are added to the distributed ZIP.
The release job rebuilds the tag and checks the SHA-256 from the lua job
before publishing. If it differs, inspect the builders before retrying.
