#!/usr/bin/env bash
# Stages tracked changes plus new files outside ignored paths, then suggests a Conventional Commit line.
set -euo pipefail
git add -A
files=$(git diff --cached --name-only)
[ -z "$files" ] && { echo "nothing to commit"; exit 1; }
type=chore
if echo "$files" | grep -qvE '\.(md|txt)$|^docs/'; then
  if git diff --cached | grep -qiE '^\+.*\b(fix|bug|error|crash)\b'; then type=fix
  elif git diff --cached --diff-filter=A --name-only | grep -q .; then type=feat
  else type=refactor; fi
else type=docs; fi
dirs=$(echo "$files" | awk -F/ '{print (NF>1)?$1:"root"}' | sort -u)
scope=$([ "$(echo "$dirs" | wc -l)" -eq 1 ] && echo "($dirs)" || echo "")
n=$(echo "$files" | wc -l)
first=$(basename "$(echo "$files" | head -1)")
echo "$type$scope: update $first$([ "$n" -gt 1 ] && echo " and $((n-1)) more file(s)")"
