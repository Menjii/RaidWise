#!/usr/bin/env bash
set -euo pipefail

# Check the actual tag, including annotated tags, against the checkout we tested.
tag_commit=$(git rev-parse --verify "refs/tags/$1^{commit}")
if [[ "$tag_commit" != "$(git rev-parse --verify HEAD)" ]]; then
  echo "::error::Release blocked. Tag $1 does not point to the checked-out commit." >&2
  exit 1
fi
if ! git merge-base --is-ancestor "$tag_commit" refs/remotes/origin/main; then
  echo "::error::Release blocked. Cannot confirm $1 ($tag_commit) is in origin/main history." >&2
  exit 1
fi
echo "Verified $1 ($tag_commit) in origin/main history."
