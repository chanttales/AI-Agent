#!/bin/bash
# Fails if a file contains a pattern from scripts/slop-patterns.txt.
# Usage: scripts/slop-check.sh [path ...]   (default: whole repo)
# Paths under docs/research/ or tests/fixtures/ are skipped: they quote the patterns on purpose.
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
paths=()
for p in "$@"; do
  case "$p" in
    */research/*|research/*|*/fixtures/*|fixtures/*|*/.git/*) ;;
    *) paths+=("$p") ;;
  esac
done
if [ $# -eq 0 ]; then
  paths=("$root")
elif [ ${#paths[@]} -eq 0 ]; then
  echo "slop-check: clean"; exit 0
fi
hits=$(grep -rniE -f "$root/scripts/slop-patterns.txt" \
  --include='*.md' --include='*.txt' --include='*.sh' --include='*.py' --include='*.js' --include='*.ts' \
  --include='*.tsx' --include='*.go' --include='*.html' \
  --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=research --exclude-dir=fixtures \
  --exclude=slop-patterns.txt --exclude=SKILL.md "${paths[@]}")
if [ -n "$hits" ]; then
  echo "$hits"
  echo "slop-check: rewrite these lines with something specific (see docs/research/ai-slop.md)" >&2
  exit 1
fi
echo "slop-check: clean"
