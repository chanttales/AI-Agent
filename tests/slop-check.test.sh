#!/bin/bash
# Checks that slop-check flags the slop fixture and passes the clean one.
set -u
cd "$(dirname "$0")/.."
fail=0
if scripts/slop-check.sh tests/fixtures/slop.md >/dev/null 2>&1; then
  echo "FAIL: slop.md passed"; fail=1
else
  echo "ok: slop.md flagged"
fi
if scripts/slop-check.sh tests/fixtures/clean.md >/dev/null 2>&1; then
  echo "ok: clean.md passed"
else
  echo "FAIL: clean.md flagged"; fail=1
fi
exit $fail
