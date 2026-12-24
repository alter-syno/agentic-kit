---
name: code-basic
description: Generates a clean, structured basic web stack (HTML5, Vanilla JS, Plain CSS / Tailwind CDN / Bootstrap online or offline, or Vanilla PHP) with modular components, structured APIs, and SQLite, MongoDB, MySQL, or PostgreSQL. Use when the user types /code-basic or asks for a lightweight/vanilla web app without heavy frameworks.
---

<img src="./logo.svg" alt="code-basic logo" width="36" height="36" />

# Code Basic

Production-grade **vanilla** web engineering. Even without Next.js or Laravel, keep strict separation of concerns: modular UI components, structured API endpoints, validated inputs, parameterized queries, and clean responsive layouts.

## 1. Ask First (if not already specified)
Before generating files, confirm these 4 choices in one concise message:
1. **Runtime**: Static (`HTML5 + Vanilla JS`) or Server-rendered + API (`Vanilla PHP + Vanilla JS`)?
2. **Styling**:
   - Plain CSS (`styles/` with CSS variables & reset)
   - Tailwind CSS CDN (`https://cdn.tailwindcss.com` — never `cdn.jsdelivr.net`)
   - Bootstrap Online (official CDN) or Bootstrap Offline (local `vendor/bootstrap/`)
3. **Database** (if backend/API is needed): `SQLite`, `MongoDB`, `MySQL`, `PostgreSQL`, or `None`?
4. **Scope**: Landing page, CRUD app, dashboard, or API + frontend?

## 2. Read References
| File | Read when |
|---|---|
| `references/Structure.md` | Setting up folders, components, pages, and assets |
| `references/DatabaseAndApi.md` | Building PHP API endpoints, `.env` loading, or connecting SQLite / MongoDB / MySQL / PostgreSQL |

## 3. Core Rules
- **Modular components**: Never dump everything into one giant `index.html` or `app.js`. Split reusable UI into `components/` (PHP partials or ES module Web Components / template loaders) and page logic into `assets/js/pages/`.
- **Structured API**: Every API endpoint lives in `api/` with consistent JSON responses (`{ "ok": true, "data": ... }` / `{ "ok": false, "error": "..." }`), proper HTTP status codes, method guards, and input validation.
- **Security**: Always use PDO prepared statements (SQLite/MySQL/PostgreSQL) or typed MongoDB filters—never concatenate user input into queries. Escape HTML output (`htmlspecialchars` in PHP, `textContent` in JS). Never hardcode credentials; load from `.env` + provide `.env.example`.
- **Styling accuracy**:
  - When Tailwind CDN is chosen, use `<script src="https://cdn.tailwindcss.com"></script>` (from `cdn.tailwindcss.com`, not `jsdelivr`).
  - When Bootstrap Offline is chosen, download or vendor the local CSS/JS into `assets/vendor/bootstrap/` and link locally with no external CDN dependency.
- **Responsive**: Verify layout at mobile (`360px`), tablet (`768px`), and desktop (`1440px`), with loading, empty, and error states.

## 4. Verify Before Finishing
- Check PHP syntax (`php -l`) on all `.php` files if PHP is used.
- Verify no broken asset/component paths, no hardcoded secrets, and `.env.example` matches all required env vars.
- Report what was created, how to run it locally (`php -S localhost:8000` or static server), and any manual steps (e.g., DB credentials in `.env`).
