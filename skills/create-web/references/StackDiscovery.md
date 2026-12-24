# Stack Discovery & Layering

Regardless of which frontend and backend the user chooses, enforce clean separation of concerns:

## Universal Layering
- **Frontend**: `Routes / Pages -> Feature Components -> Hooks / State -> Validators -> Typed API Client`.
- **Backend**: `Routes -> Controllers / Handlers -> Input Validators -> Services (Business Logic) -> Repositories / Data Access -> Models`.

## Stack Adaptation Rules
1. Follow the chosen framework's mandatory file conventions (e.g., Next.js `app/`, SvelteKit `src/routes/`, Laravel `routes/` & `app/`, Django `manage.py` & apps, Go `cmd/` & `internal/`).
2. Keep all business logic out of route handlers and UI components.
3. Always verify current official docs and latest stable package versions before installing or configuring any chosen library.
4. Prefer **free-tier** compatible services and deployment targets unless the user specifies otherwise.
