# Code Basic — Database & API Patterns

## Database Selection

Always ask which database the user wants if not specified:
1. **SQLite** (zero-config local file `database/app.sqlite` via PHP `PDO('sqlite:...')`)
2. **MySQL** (`PDO('mysql:host=...;dbname=...;charset=utf8mb4')` with `ATTR_EMULATE_PREPARES => false`)
3. **PostgreSQL** (`PDO('pgsql:host=...;dbname=...')` with prepared statements)
4. **MongoDB** (`MongoDB\Client` via Composer `mongodb/mongodb` or `MongoDB\Driver\Manager`)

## Environment Variables (`.env.example`)

- **SQLite**: `DB_DRIVER=sqlite`, `DB_PATH=./database/app.sqlite`
- **MySQL / PostgreSQL**: `DB_DRIVER=mysql|pgsql`, `DB_HOST=127.0.0.1`, `DB_PORT=3306|5432`, `DB_NAME=app`, `DB_USER=root`, `DB_PASS=`
- **MongoDB**: `DB_DRIVER=mongodb`, `MONGODB_URI=mongodb://127.0.0.1:27017`, `MONGODB_DB=app`

## Structured JSON API Contract

Every endpoint in `api/v1/*.php` must:
1. Set `Content-Type: application/json; charset=utf-8`.
2. Enforce allowed HTTP methods (`405 Method Not Allowed` otherwise).
3. Parse and validate JSON body (`json_decode(file_get_contents('php://input'), true)`), returning `422` with field-level errors on invalid input.
4. Return uniform JSON:
   - Success: `{"ok": true, "data": ...}`
   - Error: `{"ok": false, "error": "Human-readable message"}`
5. Catch exceptions without leaking stack traces or DB credentials to the client.
