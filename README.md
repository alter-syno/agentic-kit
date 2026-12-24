<p align="center">
  <img src="./icons/logo.svg" alt="agentic-kit logo" width="64" height="64" />
</p>

<h1 align="center">agentic-kit</h1>

<p align="center">
  <strong>🎄 A Christmas Gift for Agentic Developers, Students & Builders</strong><br />
  Production-grade web development skills for anyone using AI coding agents — free, portable, and open source.
</p>

<p align="center">
  <img src="./icons/agents/antigravity.svg" alt="Antigravity" width="32" height="32" />&nbsp;&nbsp;&nbsp;
  <img src="./icons/agents/cursor-badge.svg" alt="Cursor" width="32" height="32" />&nbsp;&nbsp;&nbsp;
  <img src="./icons/agents/claude-code.svg" alt="Claude Code" width="32" height="32" />&nbsp;&nbsp;&nbsp;
  <img src="./icons/agents/codex.svg" alt="Codex CLI" width="32" height="32" />&nbsp;&nbsp;&nbsp;
  <img src="./icons/agents/gemini.svg" alt="Gemini CLI" width="32" height="32" />&nbsp;&nbsp;&nbsp;
  <img src="./icons/agents/windsurf-badge.svg" alt="Windsurf" width="32" height="32" />&nbsp;&nbsp;&nbsp;
  <img src="./icons/agents/copilot.svg" alt="GitHub Copilot" width="32" height="32" />
</p>

> **Holiday Note:** Built and shared as a Christmas gift for **developers, students, capstone/thesis builders, and solo makers** using AI coding agents. Unwrap the skills you need, drop them into your favorite agent, and build clean, production-grade web apps on **free-tier** tools without hitting limits or generating AI slop — free forever under the MIT License.

<p align="center">
  <a href="#one-command-install">Install</a> •
  <a href="#skills-catalog">Skills</a> •
  <a href="#supported-agents">Supported Agents</a> •
  <a href="#manual-installation">Manual Setup</a> •
  <a href="./CONTRIBUTING.md">Contributing</a> •
  <a href="./LICENSE">MIT License</a>
</p>

---

## Why agentic-kit?

AI coding agents are fast, but without clear guardrails they often produce scaffold-level code, skip server-side validation, burn through free-tier token limits, or guess outdated APIs. **agentic-kit** is a curated collection of modular `SKILL.md` playbooks and reference guides that help **both seasoned developers and students** turn any AI coding agent into a disciplined engineering partner.

- **Built for everyone** — Whether you're shipping production SaaS, building a university capstone, or learning web development with `/code-basic` and `/faber-plan` on free plans.
- **Agent-agnostic** — Works with Antigravity, Claude Code, Cursor, Codex CLI, Gemini CLI, Windsurf, GitHub Copilot, OpenCode, or any agent that reads `SKILL.md` files.
- **Cross-platform** — One-command installer, updater, and uninstaller for **Windows**, **macOS**, and **Linux** (no Node.js or Python required).
- **Zero lock-in** — Copy any skill folder manually into your project or home directory if you prefer.
- **Open source** — Free forever under the [MIT License](./LICENSE).

---

## Skills Catalog

### Full-Stack Web Builders

All six full-stack skills share a Next.js (App Router) + Bun + TypeScript strict + Tailwind CSS + shadcn/ui + Supabase Auth + MongoDB frontend and service architecture, paired with your choice of backend runtime:

| Icon | Skill | Backend Stack | Trigger | Guide |
| :--- | :--- | :--- | :--- | :--- |
| <img src="./icons/astro-web.svg" width="28" height="28" alt="astro-web" /> | **astro-web** | Rust (Axum) | `/astro-web` | [SKILL.md](./skills/astro-web/SKILL.md) |
| <img src="./icons/faber-web.svg" width="28" height="28" alt="faber-web" /> | **faber-web** | Python (Django) | `/faber-web` | [SKILL.md](./skills/faber-web/SKILL.md) |
| <img src="./icons/machiato-web.svg" width="28" height="28" alt="machiato-web" /> | **machiato-web** | Java (Spring Boot) | `/machiato-web` | [SKILL.md](./skills/machiato-web/SKILL.md) |
| <img src="./icons/nexus-web.svg" width="28" height="28" alt="nexus-web" /> | **nexus-web** | TypeScript (Express) | `/nexus-web` | [SKILL.md](./skills/nexus-web/SKILL.md) |
| <img src="./icons/solace-web.svg" width="28" height="28" alt="solace-web" /> | **solace-web** | C# (ASP.NET Core) | `/solace-web` | [SKILL.md](./skills/solace-web/SKILL.md) |
| <img src="./icons/velled-web.svg" width="28" height="28" alt="velled-web" /> | **velled-web** | PHP (Laravel) | `/velled-web` | [SKILL.md](./skills/velled-web/SKILL.md) |
| <img src="./icons/create-web.svg" width="28" height="28" alt="create-web" /> | **create-web** | Any stack you choose + `implementation.plan.md` | `/create-web` | [SKILL.md](./skills/create-web/SKILL.md) |

### Vanilla, Engineering, DevOps & Agent Workflow

| Icon | Skill | Purpose | Trigger | Guide |
| :--- | :--- | :--- | :--- | :--- |
| <img src="./icons/code-basic.svg" width="28" height="28" alt="code-basic" /> | **code-basic** | Vanilla HTML/JS/CSS/PHP with components, structured APIs, Tailwind CDN (`cdn.tailwindcss.com`) or Bootstrap (online/offline), and SQLite/MongoDB/MySQL/Postgres | `/code-basic` | [SKILL.md](./skills/code-basic/SKILL.md) |
| <img src="./icons/faber-plan.svg" width="28" height="28" alt="faber-plan" /> | **faber-plan** | Pyramid Prompt Plan & `implementation_plan.md` with web-verified docs, no guessing, and free-tier optimization | `/faber-plan` | [SKILL.md](./skills/faber-plan/SKILL.md) |
| <img src="./icons/faber-graphics.svg" width="28" height="28" alt="faber-graphics" /> | **faber-graphics** | Plans and creates domain-specific SVGs, icons, and visual assets with `graphics_plan.md` and anti-AI-slop design rules | `/faber-graphics` | [SKILL.md](./skills/faber-graphics/SKILL.md) |
| <img src="./icons/anti-slop.svg" width="28" height="28" alt="anti-slop" /> | **anti-slop** | Scans code, functions, and UI/design for AI slop, reports findings, and asks before fixing | `/anti-slop` | [SKILL.md](./skills/anti-slop/SKILL.md) |
| <img src="./icons/secret-injector.svg" width="28" height="28" alt="secret-injector" /> | **secret-injector** | Injects API keys/env vars from chat or `.txt` into all `.env` files via a self-deleting `.sh` / `.ps1` script | `/secret-injector` | [SKILL.md](./skills/secret-injector/SKILL.md) |
| <img src="./icons/agent-optimizer.svg" width="28" height="28" alt="agent-optimizer" /> | **agent-optimizer** | Chops tasks into sequential phases and asks before each next phase to prevent hitting token/rate limits | `/agent-optimizer` | [SKILL.md](./skills/agent-optimizer/SKILL.md) |
| <img src="./icons/cicd-master.svg" width="28" height="28" alt="cicd-master" /> | **cicd-master** | GitHub Actions pipelines, checks, Docker, deploy & rollback | `/cicd-master` | [SKILL.md](./skills/cicd-master/SKILL.md) |
| <img src="./icons/git-astra.svg" width="28" height="28" alt="git-astra" /> | **git-astra** | Git branching, secret scanning, README, LICENSE & repo setup | `/git-astra` | [SKILL.md](./skills/git-astra/SKILL.md) |
| <img src="./icons/masterize-command.svg" width="28" height="28" alt="masterize-command" /> | **masterize-command** | Enforces official, up-to-date CLI commands over hand-written boilerplate | `/masterize-command` | [SKILL.md](./skills/masterize-command/SKILL.md) |
| <img src="./icons/seo-master.svg" width="28" height="28" alt="seo-master" /> | **seo-master** | Technical & on-page SEO, JSON-LD, Open Graph, sitemap & robots.txt | `/seo-master` | [SKILL.md](./skills/seo-master/SKILL.md) |

---

## One-Command Install

> **Note:** Replace `alter-syno` with the GitHub owner/org hosting your fork or release.

### macOS & Linux

```bash
curl -fsSL https://raw.githubusercontent.com/alter-syno/agentic-kit/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/alter-syno/agentic-kit/main/install.ps1 | iex
```

### Non-Interactive Flags (Install / Update / Uninstall)

**macOS & Linux:**

```bash
# Install all skills for Claude Code globally
curl -fsSL https://raw.githubusercontent.com/alter-syno/agentic-kit/main/install.sh | bash -s -- --agent claude --yes

# Update previously installed skills for Antigravity
./install.sh --update --agent antigravity

# Uninstall only agentic-kit skills from Cursor (keeps your other skills)
./install.sh --uninstall --agent cursor

# Install specific skills into the current project
./install.sh --agent cursor --scope project --skills astro-web,git-astra,seo-master
```

**Windows (PowerShell):**

```powershell
# Install all skills for Antigravity globally
.\install.ps1 -Action install -Agent antigravity -Scope global -Yes

# Update previously installed skills for Claude Code
.\install.ps1 -Action update -Agent claude

# Uninstall only agentic-kit skills from Cursor (keeps your other skills)
.\install.ps1 -Action uninstall -Agent cursor

# Install specific skills into the current project
.\install.ps1 -Agent cursor -Scope project -Skills "astro-web,git-astra,seo-master"
```

Use `--dry-run` (bash) or `-DryRun` (PowerShell) at any time to preview changes before writing or deleting files. When run interactively without `--skills` / `-Skills`, the script also lets you pick specific skills by number or name for **install**, **update**, or **uninstall**.

---

## Supported Agents

| Agent / IDE / CLI | Flag | Global Path | Project Path |
| :--- | :--- | :--- | :--- |
| **Antigravity** | `antigravity` | `~/.gemini/config/skills` | `.gemini/skills` |
| **Claude Code** | `claude` | `~/.claude/skills` | `.claude/skills` |
| **Cursor** | `cursor` | `~/.cursor/skills` | `.cursor/skills` |
| **OpenAI Codex CLI** | `codex` | `~/.codex/skills` | `.codex/skills` |
| **Gemini CLI** | `gemini` | `~/.gemini/skills` | `.gemini/skills` |
| **Windsurf** | `windsurf` | `~/.codeium/windsurf/skills` | `.windsurf/skills` |
| **GitHub Copilot** | `copilot` | `~/.copilot/skills` | `.github/skills` |
| **OpenCode** | `opencode` | `~/.config/opencode/skills` | `.opencode/skills` |
| **Custom Path** | `custom` | User-specified | User-specified |

---

## Manual Installation

Prefer to insert skills yourself? Every folder inside [`skills/`](./skills) is completely self-contained (`SKILL.md`, `logo.svg`, and `references/`).

1. Clone or download this repository:
   ```bash
   git clone https://github.com/alter-syno/agentic-kit.git
   ```
2. Copy any skill folder you want from `skills/<skill-name>` into your agent's skills directory (for example `~/.claude/skills/astro-web` or `.cursor/skills/git-astra`).
3. See [Docs/ManualInstall.md](./Docs/ManualInstall.md) for agent-specific tips and symlinking instructions.

---

## Repository Structure

```text
agentic-kit/
├── icons/                  # Minimalist geometric SVG icons for README & skill identity
├── skills/                 # Self-contained AI agent skills (SKILL.md + logo.svg + references/)
├── Docs/                   # Architecture, agent compatibility, skill index & manual install guides
├── .github/                # Issue & PR templates
├── install.sh              # One-command installer / updater / uninstaller (macOS & Linux)
├── install.ps1             # One-command installer / updater / uninstaller (Windows)
├── AGENTS.md               # Instructions for AI agents working on this repository
├── CONTRIBUTING.md         # Contribution guidelines
├── CODE_OF_CONDUCT.md      # Community standards
├── SECURITY.md             # Vulnerability reporting policy
├── CHANGELOG.md            # Version history
└── LICENSE                 # MIT License
```

### How It Works

```mermaid
flowchart LR
  User["Developer / Student (Win / macOS / Linux)"] -->|"install.ps1 / install.sh"| Mode{"Action"}
  Mode -->|"install / update"| Fetch["Local skills/ or GitHub Archive"]
  Mode -->|"uninstall"| Manifest["Read .agentic-kit.manifest"]
  Fetch --> Target["Agent Skills Directory"]
  Manifest -->|"Remove only tracked skills"| Target
  Target --> Agents["Antigravity · Claude · Cursor · Codex · Copilot · Custom"]
```

---

## Documentation

- [Architecture Overview](./Docs/Architecture.md)
- [Supported Agents & Paths](./Docs/Agents.md)
- [Skills Reference Index](./Docs/Skills.md)
- [Manual Installation & Symlinks](./Docs/ManualInstall.md)

---

## Contributing

Contributions are welcome! Whether you want to improve an existing reference guide, add support for a new AI coding agent, or propose a new web-dev skill, please read [CONTRIBUTING.md](./CONTRIBUTING.md) first.

## License

Free and open source under the [MIT License](./LICENSE).
