# Claude Code Skills Basics

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Claude Code Skills Basics](https://nextwork.ai/projects/5bae2568-dd25-5e78-80f4-66a02afac9ca) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

**Category:** Learning › Claude Code  
**Status:** ✅ Completed

**Proof:** Official NextWork write-up: [web](https://nextwork.ai/build_a_rag_api_with_fastapi_sfitz9111/docs/5bae2568-dd25-5e78-80f4-66a02afac9ca) · [PDF](proof/claude-code-skills-basics.pdf)

## Overview

Two project-level skills in `.claude/skills/`. `smart-commit` stages changes and proposes a Conventional Commit message from the diff. `changelog` turns the commits since the last tag into a grouped CHANGELOG section. smart-commit chains into changelog for `feat`/`fix` commits. A PostToolUse hook tidies every file Claude edits.

## Summary

Both skills (`smart-commit`, `changelog`), their helper scripts, the commit → changelog pipeline, and the PostToolUse format hook (secret mission) are built and tested. In a live Claude Code session, typing `/smart-commit` loaded the skill, made a Conventional Commit, then chained into the changelog skill and committed CHANGELOG.md.

The checks behind this are in [`docs/verification.txt`](docs/verification.txt).

## Skills & tools

Claude Code skills, Git, Conventional Commits, Bash, Claude Code hooks

## What I built

- .claude/skills/smart-commit/: SKILL.md and scripts/suggest.sh.
- .claude/skills/changelog/: SKILL.md and scripts/changelog.sh.
- .claude/hooks/format.sh and .claude/settings.json: the PostToolUse hook (secret mission).
- tests/run.sh: an end-to-end check in a temporary repo.
- `docs/claude-code-session.md`: a live Claude Code run. `/smart-commit` → stage + `feat(src): …` commit → the changelog skill → `docs(changelog): update` commit.

## How to run

```bash
bash tests/run.sh
# In your own repo: copy .claude/ in, start `claude`, and say "commit this" or "write a changelog"
```

## Verification

I ran the verification command on 2026-12-02. The full output is in [`docs/verification.txt`](docs/verification.txt).

```bash
bash tests/run.sh && test -s docs/claude-code-session.md && grep -q 'Tool call' docs/claude-code-session.md && echo 'OK live Claude Code transcript present'
```

## Notes

**Model substitution:** the guide uses Claude Code with a Claude subscription. I don't have a Claude account, so I ran the real Claude Code CLI (v2.1.335) headlessly and pointed it at a substitute model, either a local Ollama model or a free OpenRouter model, through the Anthropic-compatible API (`ANTHROPIC_BASE_URL`). Claude Code's skills, hooks, settings, and tools behave the same; only the model answering is different. The full session transcript is in `docs/claude-code-session.md`.

---

Original project: <https://nextwork.ai/projects/5bae2568-dd25-5e78-80f4-66a02afac9ca> · Part of my NextWork Learning portfolio ([hub](https://github.com/SFitz911/nextwork-portfolio)).
