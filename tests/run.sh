#!/bin/bash
# Runs every tests/*.test.sh and fails if any of them fails.
cd "$(dirname "$0")/.."
fail=0
for t in tests/*.test.sh; do
  echo "== $t"
  bash "$t" || fail=1
done
[ $fail -eq 0 ] && echo "all tests passed" || echo "some tests failed"
exit $fail
