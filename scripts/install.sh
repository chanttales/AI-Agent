#!/bin/bash
# Copies the agent workspace into another project. Never overwrites: existing files are listed and left alone.
# Usage: scripts/install.sh <target-dir>
set -u
src="$(cd "$(dirname "$0")/.." && pwd)"
target=${1:-}
if [ -z "$target" ] || [ ! -d "$target" ]; then
  echo "usage: $0 <existing target directory>" >&2; exit 1
fi
target="$(cd "$target" && pwd)"
if [ "$target" = "$src" ]; then echo "install: target is this workspace" >&2; exit 1; fi
files=(
  AGENTS.md CLAUDE.md
  .claude/settings.json .claude/skills/slop-review/SKILL.md
  docs/research/ai-slop.md
  scripts/slop-check.sh scripts/slop-hook.sh scripts/slop-patterns.txt
)
copied=0; skipped=0
for f in "${files[@]}"; do
  if [ -e "$target/$f" ]; then
    echo "skip  $f (already exists, merge by hand)"; skipped=$((skipped+1))
  else
    mkdir -p "$target/$(dirname "$f")"
    cp -p "$src/$f" "$target/$f"
    echo "add   $f"; copied=$((copied+1))
  fi
done
echo "install: $copied added, $skipped skipped. Next: edit the Project section of AGENTS.md, then run scripts/slop-check.sh in $target."
