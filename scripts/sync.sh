#!/usr/bin/env bash
# Copy skills from this repository into a consuming project.
#
# Usage:
#   scripts/sync.sh <target-repo> [skill ...]
#
# Copies plugins/*/skills/<skill>/ into <target-repo>/.agent/skills/<skill>/
# (override with SKILLAGEN_DEST, relative to the target repo), replacing the
# previous copy, and records the source commit in .skillagen/lock.
# With no skill names, every skill in the repository is synced.
#
# Project-specific rules belong in <target-repo>/.skillagen/<skill>.md, which
# this script never touches.
set -euo pipefail

src_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="${1:?usage: scripts/sync.sh <target-repo> [skill ...]}"
shift
target="$(cd "$target" && pwd)"
dest="$target/${SKILLAGEN_DEST:-.agent/skills}"

commit="$(git -C "$src_root" rev-parse --verify --quiet HEAD 2>/dev/null || echo unknown)"
if [ -n "$(git -C "$src_root" status --porcelain 2>/dev/null)" ]; then
  echo "warning: skillagen has uncommitted changes; lock will record $commit+dirty" >&2
  commit="$commit+dirty"
fi

declare -a skills=()
if [ "$#" -gt 0 ]; then
  skills=("$@")
else
  for dir in "$src_root"/plugins/*/skills/*/; do
    skills+=("$(basename "$dir")")
  done
fi

mkdir -p "$dest" "$target/.skillagen"
lock="$target/.skillagen/lock"
touch "$lock"

for skill in "${skills[@]}"; do
  matches=("$src_root"/plugins/*/skills/"$skill")
  if [ ! -d "${matches[0]}" ]; then
    echo "error: no skill named '$skill'" >&2
    exit 1
  fi
  if [ -L "$dest/$skill" ]; then
    echo "error: $dest/$skill is a symlink; remove it first" >&2
    exit 1
  fi
  rm -rf "$dest/$skill"
  cp -R "${matches[0]}" "$dest/$skill"
  grep -v "^$skill " "$lock" > "$lock.tmp" || true
  echo "$skill $commit" >> "$lock.tmp"
  sort "$lock.tmp" > "$lock"
  rm -f "$lock.tmp"
  echo "synced $skill -> ${dest#"$target"/}/$skill ($commit)"
done
