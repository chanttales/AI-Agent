#!/bin/bash
# Checks that install.sh copies the workspace, keeps it runnable, and never overwrites.
set -u
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0
check() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; fail=1; fi; }
mkdir "$tmp/fresh" "$tmp/existing"
echo "# Our own rules" > "$tmp/existing/AGENTS.md"
scripts/install.sh "$tmp/fresh" >/dev/null
scripts/install.sh "$tmp/existing" >/dev/null
check "fresh project gets every file" '[ -f "$tmp/fresh/AGENTS.md" ] && [ -x "$tmp/fresh/scripts/slop-hook.sh" ] && [ -f "$tmp/fresh/.claude/skills/slop-review/SKILL.md" ]'
check "installed slop-check runs clean" '"$tmp/fresh/scripts/slop-check.sh" >/dev/null 2>&1'
check "existing AGENTS.md is not overwritten" 'grep -q "Our own rules" "$tmp/existing/AGENTS.md"'
check "missing target is refused" '! scripts/install.sh "$tmp/nope" >/dev/null 2>&1'
check "installing into itself is refused" '! scripts/install.sh . >/dev/null 2>&1'
exit $fail
