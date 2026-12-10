#!/bin/bash
# Checks that slop-check flags slop, passes clean text, and skips paths that quote patterns on purpose.
set -u
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp tests/fixtures/slop.md "$tmp/slop.md"
cp tests/fixtures/clean.md "$tmp/clean.md"
fail=0
expect() {  # expect <want-exit> <label> <path...>
  local want=$1 label=$2; shift 2
  scripts/slop-check.sh "$@" >/dev/null 2>&1
  local got=$?
  if [ "$got" -eq "$want" ]; then echo "ok: $label"; else echo "FAIL: $label (exit $got, want $want)"; fail=1; fi
}
expect 1 "slop text is flagged" "$tmp/slop.md"
expect 0 "clean text passes" "$tmp/clean.md"
expect 0 "fixtures are skipped" tests/fixtures/slop.md
expect 0 "research notes are skipped" docs/research/ai-slop.md
expect 0 "repo itself is clean"
exit $fail
