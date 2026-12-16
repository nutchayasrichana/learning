# CLAUDE.md

This repo is a collection of Claude Code skills for Thai speakers learning English, plus small utility skills.

## Layout

- `.claude/skills/<name>/SKILL.md` — one folder per skill, with YAML frontmatter (`name`, `description`, optional `argument-hint`, `allowed-tools`).
- `README.md` — lists every skill; update its tables when adding, renaming or removing a skill.

## Conventions

- Explanations for the learner are written in Thai; English examples stay in English.
- The skill `name` must match its folder name.
- Keep `allowed-tools` as narrow as possible (e.g. a specific `curl` URL), and never put API keys in a skill.
- The master copies the user runs day to day live in `~/.claude/skills/`; keep this repo in sync with them by running `./sync-skills.sh` (`--dry-run` to preview). It skips hidden folders and `synced/` (Anthropic's built-in skills) and deletes repo skills removed from `~/.claude/skills`.
