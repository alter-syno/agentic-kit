# Skills Reference Index

## Full-Stack Web Builders

All six full-stack skills enforce Next.js (App Router), Bun, strict TypeScript, Tailwind CSS, shadcn/ui, Motion, Prisma, Supabase Auth, MongoDB, Cloudinary, Brevo, and Upstash Redis, paired with a specific backend stack:

- **astro-web** (`skills/astro-web/`) — Rust (Axum) backend
- **faber-web** (`skills/faber-web/`) — Python (Django) backend
- **machiato-web** (`skills/machiato-web/`) — Java (Spring Boot) backend
- **nexus-web** (`skills/nexus-web/`) — TypeScript (Express) backend
- **solace-web** (`skills/solace-web/`) — C# (ASP.NET Core) backend
- **velled-web** (`skills/velled-web/`) — PHP (Laravel) backend
- **create-web** (`skills/create-web/`) — Custom user-chosen frontend & backend stack with `implementation.plan.md` review loop

Each full-stack skill includes focused reference files in `references/`:
- `Rules.md` — Non-negotiable engineering standards
- `Structure.md` — Folder and file organization
- `Backend.md` — Backend patterns for that specific runtime
- `Auth.md` — Sign-up, sign-in, OAuth, sessions, and ownership checks
- `Security.md` — Input validation, rate limiting, uploads, and secrets
- `Cookies.md` — Session cookies, preferences, and consent
- `UiAndQa.md` — Responsive layout (`360px`, `768px`, `1440px`), skeletons, states, and QA
- `DataAndDeploy.md` — Database, caching, Docker, Vercel, Render, and tests

## Vanilla, Engineering, DevOps & Agent Workflow

- **code-basic** (`skills/code-basic/`) — Modular Vanilla JS, HTML5, CSS / Tailwind CDN (`cdn.tailwindcss.com`) / Bootstrap (online or offline), and Vanilla PHP with structured components, structured APIs, and SQLite / MongoDB / MySQL / PostgreSQL support.
- **faber-plan** (`skills/faber-plan/`) — Builds a Pyramid Prompt Plan and `implementation_plan.md` before coding, using web search + user Q&A (no guessing) and optimizing for free-tier plans.
- **faber-graphics** (`skills/faber-graphics/`) — Plans and creates specific, non-generic SVGs, icons, illustrations, and visual assets via `graphics_plan.md` with strict anti-AI-slop design rules.
- **anti-slop** (`skills/anti-slop/`) — Scans code, functions, and UI/design for AI-generated slop, reports findings first, and asks the user before fixing.
- **secret-injector** (`skills/secret-injector/`) — Accepts API keys and env variables from chat or a `.txt` file, generates a temporary `.sh` or `.ps1` script to upsert them into all `.env` files, and deletes the injector script afterward.
- **agent-optimizer** (`skills/agent-optimizer/`) — Chops large tasks into sequential phases and asks the user before starting each next phase to prevent hitting token/rate limits.
- **cicd-master** (`skills/cicd-master/`) — GitHub Actions workflows (`.github/workflows/`) and `CiCd/` scripts for checks, tests, security scans, Docker, migrations, deploy, release, and rollback.
- **git-astra** (`skills/git-astra/`) — Repository setup, secret scanning, `.gitignore`, `README.md`, `LICENSE`, `AGENTS.md`, `CONTRIBUTING.md`, branching, and branch protection.
- **masterize-command** (`skills/masterize-command/`) — Forces official, version-checked CLI commands instead of hand-written boilerplate.
- **seo-master** (`skills/seo-master/`) — Metadata, Google Search Console, JSON-LD, Open Graph images, `sitemap`, and `robots.txt`.
