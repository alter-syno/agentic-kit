# Manual Installation & Symlinks

If you prefer not to run an install script, you can insert skills manually in under a minute.

## Option 1: Copy Individual Skill Folders

1. Download or clone the repository:
   ```bash
   git clone https://github.com/alter-syno/agentic-kit.git
   ```
2. Pick the skills you want from `skills/` (for example `skills/astro-web` and `skills/git-astra`).
3. Copy each folder into your agent's skills directory:
   - **Antigravity**: `~/.gemini/config/skills/`
   - **Claude Code**: `~/.claude/skills/`
   - **Cursor**: `~/.cursor/skills/`
   - **Codex CLI**: `~/.codex/skills/`
   - **Gemini CLI**: `~/.gemini/skills/`
   - **Windsurf**: `~/.codeium/windsurf/skills/`
   - **GitHub Copilot**: `~/.copilot/skills/` (or `.github/skills/` in a repo)
   - **OpenCode**: `~/.config/opencode/skills/`

## Option 2: Symlink (Auto-Sync with `git pull`)

Symlinking lets you pull updates once and have every agent see the latest skills immediately.

**macOS / Linux:**

```bash
ln -s /path/to/agentic-kit/skills/astro-web ~/.claude/skills/astro-web
```

**Windows (PowerShell):**

```powershell
New-Item -ItemType SymbolicLink -Path "$HOME\.claude\skills\astro-web" -Target "C:\path\to\agentic-kit\skills\astro-web"
```

## Option 3: Agents Without Native `SKILL.md` Discovery

If your editor or chat tool does not auto-discover `SKILL.md` folders, paste the contents of `skills/<name>/SKILL.md` (and any relevant `references/*.md` file) into your project's rules file (such as `.cursorrules`, `CLAUDE.md`, or `AGENTS.md`).
