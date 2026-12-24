# Changelog

All notable changes to **agentic-kit** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Added `faber-graphics` skill for planning (`graphics_plan.md`) and creating specific, non-AI-slop SVGs, icons, and visual assets.
- Added 3 new skills: `create-web` (custom-stack full-stack builder with `implementation.plan.md`), `anti-slop` (AI slop scanner for code, functions, and UI that asks before fixing), and `faber-plan` (Pyramid Prompt Plan + `implementation_plan.md` optimized for free-tier plans with web-verified docs).
- Added 4 new skills: `velled-web` (Laravel PHP + MongoDB), `code-basic` (Vanilla HTML/JS/CSS/PHP + Tailwind CDN/Bootstrap + SQLite/MongoDB/MySQL/Postgres), `secret-injector` (self-deleting `.sh`/`.ps1` env injector), and `agent-optimizer` (phase-by-phase execution & limit optimization).
- Interactive skill selection in `install.sh` and `install.ps1` for install, update, and uninstall.
- Initial open-source release of 9 web-development AI agent skills (`astro-web`, `faber-web`, `machiato-web`, `nexus-web`, `solace-web`, `cicd-master`, `git-astra`, `masterize-command`, `seo-master`).
- Minimalist geometric SVG brand mark (`icons/logo.svg`) and per-skill icons (`icons/*.svg` + `skills/*/logo.svg`).
- Cross-platform one-command installer, updater, and uninstaller (`install.sh` for macOS/Linux, `install.ps1` for Windows) supporting Antigravity, Claude Code, Cursor, Codex CLI, Gemini CLI, Windsurf, GitHub Copilot, OpenCode, and custom paths.
- Open-source documentation (`README.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `AGENTS.md`, `LICENSE`, `Docs/`).

### Changed
- Streamlined `code-basic`, `create-web`, and `faber-graphics` skills and their reference docs for tighter, clearer instructions and workflows.
- Replaced `secret-injector/references/Templates.md` with standalone self-deleting scripts (`scripts/InjectSecrets.ps1` and `scripts/InjectSecrets.sh`) and updated `SKILL.md` to use them.
- Updated `velled-web` (`SKILL.md`, `references/Backend.md`, and `references/Security.md`).
