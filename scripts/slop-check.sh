#!/bin/bash
# Fails if a file contains a pattern from scripts/slop-patterns.txt.
# Usage: scripts/slop-check.sh [path ...]   (default: whole repo)
set -u
cd "$(dirname "$0")/.."
paths=("$@")
[ ${#paths[@]} -eq 0 ] && paths=(.)
hits=$(grep -rniE -f scripts/slop-patterns.txt \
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
