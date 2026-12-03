---
name: smart-commit
description: Stage and commit the current changes with a Conventional Commit message derived from the diff. Use when the user says "commit this", "save my work", or after finishing a change.
allowed-tools: Bash(bash .claude/skills/smart-commit/scripts/suggest.sh:*), Bash(git add:*), Bash(git commit:*), Bash(git status:*), Bash(git diff:*)
---

# Smart commit

1. Run `git status --short`. If nothing changed, say so and stop.
2. Run `bash .claude/skills/smart-commit/scripts/suggest.sh`. It stages tracked changes and prints a suggested `type(scope): summary` line based on which files changed.
3. Improve the summary using the actual diff (`git diff --cached`): imperative mood, at most 72 characters, no trailing period.
4. Commit with `git commit -m "<message>"`. Never use `--no-verify`, never amend or push.

## Pipeline
After committing, if the commit type is `feat` or `fix`, run the **changelog** skill so CHANGELOG.md stays current, then commit that with `docs(changelog): update`.
