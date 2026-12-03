#!/usr/bin/env bash
# Secret mission: PostToolUse hook. After Claude edits a file, normalise it (strip trailing spaces, ensure final newline)
# and remind about the smart-commit skill. Reads the hook JSON on stdin.
set -euo pipefail
f=$(python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get("tool_input",{}).get("file_path",""))')
[ -n "$f" ] && [ -f "$f" ] || exit 0
case "$f" in *.md|*.txt|*.py|*.js|*.ts|*.sh|*.json) ;; *) exit 0 ;; esac
sed -i 's/[ \t]*$//' "$f"
[ -n "$(tail -c1 "$f")" ] && echo >> "$f"
echo "formatted $f. Tip: run /smart-commit when this change is done." >&2
exit 0
