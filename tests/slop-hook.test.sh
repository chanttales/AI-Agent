#!/bin/bash
# Checks that the hook reads file_path from the hook JSON and exits 2 only on slop.
set -u
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp tests/fixtures/slop.md "$tmp/slop.md"
cp tests/fixtures/clean.md "$tmp/clean.md"
fail=0
expect() {  # expect <want-exit> <label> <json>
  printf '%s' "$3" | scripts/slop-hook.sh >/dev/null 2>&1
  local got=$?
  if [ "$got" -eq "$1" ]; then echo "ok: $2"; else echo "FAIL: $2 (exit $got, want $1)"; fail=1; fi
}
expect 2 "edit to a slop file is sent back" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$tmp/slop.md\",\"content\":\"x\"}}"
expect 0 "edit to a clean file passes" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\": \"$tmp/clean.md\"}}"
expect 0 "missing file is ignored" "{\"tool_input\":{\"file_path\":\"$tmp/gone.md\"}}"
expect 0 "input without file_path is ignored" "{\"tool_input\":{}}"
exit $fail
