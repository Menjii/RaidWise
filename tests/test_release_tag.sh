#!/usr/bin/env bash
set -euo pipefail

guard="$PWD/scripts/check-release-tag.sh"
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
cd "$repo"
git init -q -b main
git config user.name "Release test"
git config user.email "test@example.invalid"
git config commit.gpgsign false
git config tag.gpgsign false
reject() {
  if bash "$guard" "$1" >check.log 2>&1; then
    echo "Unexpected release approval for $1" >&2
    exit 1
  fi
}
git commit -qm base --allow-empty
git tag v1.0.0
reject v1.0.0 # No remote main
git switch -qc feature
echo feature > data
git add data
git commit -qm feature
git tag -a v1.1.0-alpha -m preview
git switch -q main
git merge -q --squash feature
git commit -qm squash
git update-ref refs/remotes/origin/main HEAD
git tag -a v1.1.0-beta -m beta
bash "$guard" v1.1.0-beta
reject v1.0.0 # Wrong checkout
reject v9.9.9 # Missing tag
git switch -q --detach v1.0.0
bash "$guard" v1.0.0
git switch -q --detach v1.1.0-alpha
reject v1.1.0-alpha # Same content as main, different history
echo "Release guard checks passed."
