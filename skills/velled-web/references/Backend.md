# Backend: Laravel (PHP)
- Current stable PHP (8.3+) and Laravel (API-first). Layering: `routes/api.php -> Controllers -> FormRequests (Validation) -> Services -> Repositories -> Models (Eloquent / MongoDB)`.
- Official `mongodb/laravel-mongodb` package with connection pooling via `config/database.php`. Never use raw unvalidated `$request->all()` in `create()` or `update()`.
- Dedicated `FormRequest` classes for every endpoint with strict validation rules, explicit `authorize()` ownership/policy checks, and Laravel `Policy` classes for resource authorization.
- Middleware for HMAC request signature verification, Supabase JWT verification, rate limiting (`RateLimiter::for`), request timeout, body size limits, and structured JSON error responses via `bootstrap/app.php` exception handler.
- Queued jobs (`ShouldQueue`) backed by Upstash Redis for email (Brevo) and media cleanup (Cloudinary).
- Verification: `php artisan test`, `./vendor/bin/pint --test` (Laravel Pint), `./vendor/bin/phpstan analyse` (Larastan), `composer audit`.
- Names: Keep Laravel conventions (`app/`, `bootstrap/`, `config/`, `routes/`, `database/`, `tests/`, `composer.json`, `artisan`) where the framework requires them; use PascalCase for classes and custom folders (`app/Services/`, `app/Repositories/`, `app/Http/Requests/`).
