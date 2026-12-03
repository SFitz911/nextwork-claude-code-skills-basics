---
name: changelog
description: Generate or update CHANGELOG.md from the git history using Conventional Commit prefixes. Use when the user asks for a changelog, release notes, or "what changed since the last tag".
allowed-tools: Bash(bash .claude/skills/changelog/scripts/changelog.sh:*), Read, Edit
---

# Changelog

1. Run `bash .claude/skills/changelog/scripts/changelog.sh` (optionally pass a git ref to start from, e.g. `v1.0.0`).
2. The script prints a Markdown section grouped into **Features**, **Fixes**, **Docs**, and **Other**, newest first.
3. Prepend that section to `CHANGELOG.md` (create it if missing). Never rewrite older sections.
4. Show the user the new section and stop. Do not commit unless asked (the `smart-commit` skill does that).
