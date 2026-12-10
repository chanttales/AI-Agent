#!/bin/bash
# Claude Code PostToolUse hook: runs slop-check on the file that Edit or Write just changed.
# Exit 2 sends the hits back to Claude so it rewrites the lines.
input=$(cat)
file=$(printf '%s' "$input" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*"\([^"]*\)"$/\1/')
[ -z "$file" ] || [ ! -f "$file" ] && exit 0
"$(dirname "$0")/slop-check.sh" "$file" >&2 || exit 2
exit 0
