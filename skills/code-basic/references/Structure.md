# Code Basic — Folder Structure & Components

## Standard Layout

```text
project-root/
├── index.html (or index.php)
├── .env.example
├── .gitignore
├── components/                 # Reusable UI partials (Header, Footer, Modal, Toast, Card)
│   ├── navbar.html / .php
│   ├── footer.html / .php
│   └── modal.html / .php
├── pages/                      # Secondary pages
├── assets/
│   ├── css/
│   │   ├── tokens.css          # CSS variables (colors, spacing, radius) when using Plain CSS
│   │   └── main.css
│   ├── js/
│   │   ├── lib/
│   │   │   ├── api.js          # Fetch wrapper with JSON error handling
│   │   │   └── dom.js          # Safe DOM helpers (textContent, component loader)
│   │   ├── components/         # Component behavior (modal.js, toast.js, form.js)
│   │   └── pages/              # Page-specific scripts
│   └── vendor/                 # Local Bootstrap CSS/JS when "Bootstrap Offline" is selected
├── api/                        # Structured backend endpoints (Vanilla PHP)
│   ├── config/
│   │   ├── env.php             # Lightweight .env loader
│   │   └── db.php              # Database connection factory
│   ├── middleware/
│   │   ├── cors.php
│   │   └── validate.php
│   └── v1/
│       └── items.php           # Resource endpoints
└── database/
    └── schema.sql              # Schema for SQLite / MySQL / PostgreSQL
```

## Styling Setup Rules

### 1. Plain CSS
- Define `:root` design tokens in `assets/css/tokens.css` (surfaces, text, accent, spacing, border radius).
- Use semantic classes and responsive CSS Grid / Flexbox.

### 2. Tailwind CSS CDN
- Include `<script src="https://cdn.tailwindcss.com"></script>` in `<head>`.
- Optionally add a `<script>tailwind.config = { ... }</script>` block right after for custom theme colors/fonts.
- Do **not** use `cdn.jsdelivr.net` for Tailwind.

### 3. Bootstrap (Online vs Offline)
- **Online**: Use official Bootstrap 5 CDN `<link>` and `<script>` with `integrity` + `crossorigin="anonymous"` attributes.
- **Offline**: Place `bootstrap.min.css` and `bootstrap.bundle.min.js` inside `assets/vendor/bootstrap/` and reference `./assets/vendor/bootstrap/...` so the app works completely offline.
