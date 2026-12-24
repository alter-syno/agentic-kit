# Architecture

**agentic-kit** is designed around two core principles: **portability** and **zero runtime dependencies**.

## Design Goals

1. **Self-Contained Skills**
   Each folder under `skills/<name>/` contains everything an agent needs:
   - `SKILL.md`: YAML frontmatter (`name`, `description`) and concise workflow rules.
   - `logo.svg`: Minimalist visual identity copied from `icons/<name>.svg`.
   - `references/`: Optional deep-dive checklists loaded on demand so the agent's context window stays lean.

2. **Safe Manifest-Tracked Installs**
   When `install.sh` or `install.ps1` installs skills into an agent's directory, it writes `.agentic-kit.manifest` alongside the installed folders.
   - `--update` / `-Action update` refreshes only skills already tracked or matching `agentic-kit`.
   - `--uninstall` / `-Action uninstall` removes only the skills listed in `.agentic-kit.manifest`, leaving any personal or third-party skills in the same directory untouched.

3. **Local or Remote Execution**
   Both installers detect whether a `skills/` directory exists beside the script:
   - **Local clone**: copies directly from `./skills/`.
   - **One-liner (`curl | bash` or `irm | iex`)**: downloads the GitHub branch archive to a temporary directory, installs the selected skills, and removes the temporary directory on exit.
