#!/usr/bin/env bash
# Prints a Markdown changelog section from Conventional Commits since <ref> (default: the latest tag, else the beginning).
set -euo pipefail
since="${1:-$(git describe --tags --abbrev=0 2>/dev/null || true)}"
range="${since:+$since..}HEAD"
declare -A title=([feat]="Features" [fix]="Fixes" [docs]="Docs" [other]="Other")
declare -A body=()
re='^(feat|fix|docs)(\([^)]*\))?!?: (.*)$'
while IFS=$'\t' read -r hash subject; do
  if [[ "$subject" =~ $re ]]; then t="${BASH_REMATCH[1]}"; s="${BASH_REMATCH[3]}"; scope="${BASH_REMATCH[2]}"
  else t=other; s="$subject"; scope=""; fi
  body[$t]+="- ${scope:+**${scope//[()]/}**: }$s ($hash)"$'\n'
done < <(git log --no-merges --format='%h%x09%s' "$range")
echo "## $(date +%Y-%m-%d)${since:+ (since $since)}"
for t in feat fix docs other; do
  if [ -n "${body[$t]:-}" ]; then printf '\n### %s\n%s' "${title[$t]}" "${body[$t]}"; fi
done
