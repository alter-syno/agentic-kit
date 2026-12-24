# Supported Agents & Paths

**agentic-kit** works with any AI coding agent or IDE that supports `SKILL.md` directories.

## Directory Mapping

| Agent | `--agent` / `-Agent` | Global (User) Directory | Project Directory |
| :--- | :--- | :--- | :--- |
| **Antigravity** | `antigravity` | `~/.gemini/config/skills` | `.gemini/skills` |
| **Claude Code** | `claude` | `~/.claude/skills` | `.claude/skills` |
| **Cursor** | `cursor` | `~/.cursor/skills` | `.cursor/skills` |
| **OpenAI Codex CLI** | `codex` | `~/.codex/skills` | `.codex/skills` |
| **Gemini CLI** | `gemini` | `~/.gemini/skills` | `.gemini/skills` |
| **Windsurf** | `windsurf` | `~/.codeium/windsurf/skills` | `.windsurf/skills` |
| **GitHub Copilot** | `copilot` | `~/.copilot/skills` | `.github/skills` |
| **OpenCode** | `opencode` | `~/.config/opencode/skills` | `.opencode/skills` |
| **Custom** | `custom` | Provided via `--path` / `-Path` | Provided via `--path` / `-Path` |

> **Windows note:** `~` resolves to `$HOME` (typically `C:\Users\<username>`).

## Choosing Global vs. Project Scope

- **Global (`--scope global`)**: Makes all skills available across every repository you open on your machine.
- **Project (`--scope project`)**: Installs skills into the current repository (e.g., `.cursor/skills` or `.claude/skills`) so your team shares the exact same rules via Git.
