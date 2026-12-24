---
name: secret-injector
description: Safely injects API keys and environment variables from user chat input or a .txt file into all project .env files using a temporary .sh or .ps1 script that self-deletes after injection. Use when the user types /secret-injector or wants to populate or update .env variables across a project.
---

<img src="./logo.svg" alt="secret-injector logo" width="36" height="36" />

# Secret Injector

Safely populate or update `.env` files across client, server, and root directories without manually hunting through every folder—and without leaving plaintext injector scripts behind.

## Security Rules (Non-Negotiable)
1. **Never print, echo, or log secret values** in terminal output, summaries, or commit messages. Only display **variable names** and **target file paths**.
2. **Never commit `.env` or `.txt` secret files**. Verify `.gitignore` excludes `.env`, `.env.*` (except `!.env.example`), and any temporary secret input file.
3. **Always delete the generated injector script** (`inject-secrets.sh` / `inject-secrets.ps1`) immediately after running it.

## Workflow
1. **Discover target `.env` files & required variables**:
   - Scan the workspace for `.env.example`, `.env.local.example`, `.env.template`, `Client/.env.example`, `Server/.env.example`, etc.
   - List the required variable names and their target `.env` files (e.g., `Client/.env.local`, `Server/.env`, `.env`).
2. **Accept input from the user** (either method, anytime—even for adding new keys later):
   - **Direct chat input**: User pastes `KEY=VALUE` pairs or answers prompts for missing keys.
   - **`.txt` file input**: User provides a path to a `.txt` file (e.g., `secrets.txt`) containing `KEY=VALUE` lines (ignoring `#` comments and blank lines).
3. **Generate a temporary OS-appropriate injector script** (see `references/Templates.md`):
   - **Windows**: `inject-secrets.ps1`
   - **macOS / Linux**: `inject-secrets.sh`
   - The script must **upsert** (update existing key in-place or append if new) into every matching target `.env` file while preserving unrelated existing variables.
4. **Run, Verify, and Self-Clean**:
   - Execute the script.
   - Verify that all expected key names exist in their target `.env` files (checking key names only, never printing values).
   - **Delete the temporary injector script** immediately after injection (`Remove-Item` / `rm -f`).
   - Ask the user if they also want the source `.txt` file deleted (if one was used).
5. **Reusable anytime**: If the user wants to add or rotate variables later, repeat the same flow—existing variables in `.env` are preserved unless explicitly updated.
