#!/usr/bin/env bash
# Exercises the skill scripts and the hook in a throwaway repo (what Claude Code would run when the skills trigger).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
T=$(mktemp -d); cd "$T"
git init -q -b main; git config user.email t@example.com; git config user.name tester
cp -r "$ROOT/.claude" .
echo "# demo" > README.md; git add -A; git commit -qm "chore: init"; git tag v0.1.0
mkdir -p src; printf 'def total(xs):\n    return sum(xs)\n' > src/calc.py
msg=$(bash .claude/skills/smart-commit/scripts/suggest.sh); echo "suggested: $msg"; [[ "$msg" == "feat(src): update calc.py" ]]
git commit -qm "feat(calc): add total()"
printf 'def total(xs):\n    # fix crash on None\n    return sum(x for x in xs if x is not None)\n' > src/calc.py
msg=$(bash .claude/skills/smart-commit/scripts/suggest.sh); echo "suggested: $msg"; [[ "$msg" == fix* ]]
git commit -qm "fix(calc): ignore None values"
echo "usage" >> README.md; msg=$(bash .claude/skills/smart-commit/scripts/suggest.sh); echo "suggested: $msg"; [[ "$msg" == docs* ]]
git commit -qm "docs: usage section"
bash .claude/skills/changelog/scripts/changelog.sh > section.md; cat section.md
grep -q "### Features" section.md && grep -q "\*\*calc\*\*: add total()" section.md && grep -q "### Fixes" section.md && grep -q "### Docs" section.md
! grep -q "chore: init" section.md   # before the tag
printf 'x = 1   \ny = 2' > src/messy.py
echo "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$T/src/messy.py\"}}" | bash .claude/hooks/format.sh
[ "$(cat -A src/messy.py)" = "$(printf 'x = 1$\ny = 2$')" ]
for s in .claude/skills/*/SKILL.md; do head -1 "$s" | grep -q '^---$' && grep -q '^name: ' "$s" && grep -q '^description: ' "$s"; done
echo "ALL SKILL CHECKS PASSED"
rm -rf "$T"
