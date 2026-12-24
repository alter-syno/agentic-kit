# Contributing to agentic-kit

Thank you for helping improve **agentic-kit**! Every skill in this repository is designed to give AI coding agents crisp, production-ready guidance without fluff.

## Ways to Contribute

- **Improve existing skills** — Fix outdated CLI flags, tighten security rules, or clarify reference docs in `skills/<name>/references/`.
- **Add support for more agents** — Add target paths in `install.sh`, `install.ps1`, and `Docs/Agents.md`.
- **Propose a new skill** — Open an issue first or submit a PR following the skill structure below.
- **Refine documentation & icons** — Keep docs accurate and SVG icons minimalist (48x48 `viewBox`, clean geometry, no bloated raster assets).

## Skill Structure

Every skill lives in `skills/<kebab-case-name>/`:

```text
skills/<skill-name>/
├── SKILL.md          # YAML frontmatter (name, description) + concise workflow & rules
├── logo.svg          # Copied from icons/<skill-name>.svg for standalone identity
└── references/       # Optional focused reference markdown files
```

### Guidelines for Skills

1. **Keep `SKILL.md` focused** — Put deep checklists and stack specifics in `references/` so agents only load what they need.
2. **No placeholders or fake claims** — Never include `TODO` stubs, guessed package versions, or unverified commands.
3. **Minimalist SVG icons** — Add a matching `icons/<skill-name>.svg` (48x48, `#111113` rounded container, `#27272A` border, clean 1.5–1.75px strokes) and copy it to `skills/<skill-name>/logo.svg`.
4. **Register the skill** — Add the skill name to `KNOWN_SKILLS` in `install.sh` and `$KnownSkills` in `install.ps1`, and document it in `README.md` and `Docs/Skills.md`.

## Branch & Commit Style

- Branch from `main` using `feature/<topic>`, `fix/<topic>`, or `docs/<topic>`.
- Use [Conventional Commits](https://www.conventionalcommits.org/):
  - `feat(skills): add <skill-name>`
  - `fix(installer): handle spaces in custom path`
  - `docs: update manual install guide`

## Before Opening a Pull Request

1. Test `./install.sh --dry-run` (or `.\install.ps1 -DryRun` on Windows).
2. Verify all relative markdown links and SVG paths resolve cleanly.
3. Ensure no secrets, tokens, or personal paths are included in your diff.
