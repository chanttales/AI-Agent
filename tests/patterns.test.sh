#!/bin/bash
# Checks that every line of slop-patterns.txt is a valid pattern that matches neither nothing nor everything.
set -u
cd "$(dirname "$0")/.."
fail=0; n=0
while IFS= read -r p; do
  n=$((n+1))
  if [ -z "$p" ]; then echo "FAIL: line $n is empty (an empty pattern matches every line)"; fail=1; continue; fi
  echo | grep -E -- "$p" >/dev/null 2>&1; rc=$?
  if [ $rc -eq 2 ]; then echo "FAIL: line $n is not a valid regex: $p"; fail=1; fi
  if [ $rc -eq 0 ]; then echo "FAIL: line $n matches an empty line: $p"; fail=1; fi
  if grep -qiE -- "$p" tests/fixtures/clean.md; then echo "FAIL: line $n matches the clean fixture: $p"; fail=1; fi
done < scripts/slop-patterns.txt
[ $fail -eq 0 ] && echo "ok: $n patterns are valid"
exit $fail
