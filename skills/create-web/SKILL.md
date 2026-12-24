---
name: create-web
description: Flexible production-grade full-stack web builder where the user freely chooses their frontend and server stack while enforcing the same strict architecture, security, auth, and UI/QA standards. Generates an implementation.plan.md for user review and revision before coding. Use when the user types /create-web or wants to build a web app with a custom stack.
---

<img src="./logo.svg" alt="create-web logo" width="36" height="36" />

# CreateWeb

This is a PRODUCTION build with **your choice of stack**. Never produce generic scaffolds, placeholder logic, `TODO` stubs, fake data presented as real, or template-looking UI.

## 1. Ask First: Choose Your Stack
Before generating a plan or writing code, ask the user (if not already specified) to confirm their stack choices in one concise message:
1. **Frontend**: e.g., Next.js, React (Vite), SvelteKit, Astro, Vue/Nuxt, SolidStart, or Remix + styling (Tailwind CSS, CSS Modules, etc.).
2. **Backend / Server**: e.g., Node.js (Express / Fastify / Hono), Python (Django / FastAPI), Rust (Axum), Go (Gin / Echo), Java (Spring Boot), C# (ASP.NET Core), PHP (Laravel), or Serverless/Edge functions.
3. **Database & Cache**: e.g., PostgreSQL, MongoDB, MySQL, SQLite, Redis / Upstash.
4. **Auth & Services**: e.g., Supabase Auth, Better Auth, Clerk, JWT + OAuth, email provider, file/image storage, and hosting target.

## 2. Generate `implementation.plan.md` & Wait for Revisions
After the user answers (or confirms the stack):
1. Write a clear, stack-specific `implementation.plan.md` covering architecture, folder structure, data models, API endpoints, auth/security controls, UI screens, and verification steps.
2. **Explicitly tell the user** that they can edit `implementation.plan.md` directly or reply with any changes, and **wait for their response/approval** before implementing.

## 3. Read References Before Writing Code
Apply the same production standards as the preset `*-web` skills, adapted to the user's chosen stack:

| File | Read when |
|---|---|
| `references/Rules.md` | Every task |
| `references/StackDiscovery.md` | Adapting structure and layering to the user's chosen stack |
| `references/Structure.md` | Creating or moving files |
| `references/Auth.md` | Sign up, sign in, OAuth, profile, password, session |
| `references/Security.md` | Any endpoint, input, data, upload, email or secret |
| `references/Cookies.md` | Cookies, session, preferences, consent banner |
| `references/UiAndQa.md` | Any screen or component |
| `references/DataAndDeploy.md` | Database, migrations, cache, jobs, Docker, deploy, tests |

## 4. Definition of Done
- [ ] Both ends validate the input
- [ ] Ownership is checked on the server
- [ ] Rate limit applied
- [ ] No secret or URL hardcoded; `.env.example` updated
- [ ] Skeleton matches the real layout
- [ ] Destructive or changing actions ask Yes / No
- [ ] User-facing messages are plain language
- [ ] Works at 360px, 768px and 1440px
- [ ] Format, lint, types, tests and build pass

Never claim something is unhackable. Report real remaining risks.
