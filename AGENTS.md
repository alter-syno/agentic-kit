# AGENTS.md

Instructions for AI coding agents working inside the `agentic-kit` repository.

## What This Repo Is

An open-source collection of portable AI agent skills (`skills/<name>/SKILL.md` + `references/`) paired with minimalist SVG icons (`icons/`) and zero-dependency installers (`install.sh`, `install.ps1`).

## Repository Map

- `skills/<name>/` — Self-contained skill folders (`SKILL.md`, `logo.svg`, `references/`).
- `icons/` — Master 48x48 geometric SVG icons for `README.md` and skill logos.
- `install.sh` — POSIX/Bash installer, updater, and uninstaller (macOS & Linux).
- `install.ps1` — PowerShell 5.1+/7+ installer, updater, and uninstaller (Windows).
- `Docs/` — Architecture, agent paths, skill index, and manual install documentation.

## Rules for Agents

1. **Keep skills self-contained** — Do not make a `SKILL.md` depend on files outside its own `skills/<name>/` folder (except `icons/` for repo-level README display), because installers copy each `skills/<name>/` folder standalone.
2. **Sync skill lists** — Whenever adding, renaming, or removing a skill, update `KNOWN_SKILLS` in `install.sh`, `$KnownSkills` in `install.ps1`, `README.md`, and `Docs/Skills.md`.
3. **Never commit secrets** — No API keys, tokens, or personal local paths.
4. **Verify before finishing** — Run dry-run checks on `install.ps1` / `install.sh` and validate any edited markdown links.
