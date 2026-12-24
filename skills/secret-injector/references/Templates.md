# Secret Injector — Script Templates

## PowerShell Template (`inject-secrets.ps1`, Windows)

Upserts `KEY=VALUE` pairs into one or more `.env` files without losing existing keys, then self-deletes:

```powershell
$ErrorActionPreference = 'Stop'

function Set-EnvVar {
    param([string]$FilePath, [string]$Key, [string]$Value)
    $dir = Split-Path -Parent $FilePath
    if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    $lines = if (Test-Path $FilePath) { Get-Content $FilePath } else { @() }
    $pattern = "^$([regex]::Escape($Key))="
    $updated = $false
    $result = foreach ($line in $lines) {
        if ($line -match $pattern) {
            $updated = $true
            "$Key=$Value"
        } else {
            $line
        }
    }
    if (-not $updated) { $result += "$Key=$Value" }
    Set-Content -Path $FilePath -Value $result -Encoding UTF8
}

# Example: inject from a .txt file or map keys to target .env files
# After running, verify keys exist and remove this script:
# Remove-Item -Force $MyInvocation.MyCommand.Path
```

## Bash Template (`inject-secrets.sh`, macOS / Linux)

```bash
#!/usr/bin/env bash
set -euo pipefail

upsert_env() {
  local file="$1" key="$2" val="$3"
  mkdir -p "$(dirname "$file")"
  touch "$file"
  if grep -qE "^${key}=" "$file"; then
    local tmp
    tmp="$(mktemp)"
    awk -v k="$key" -v v="$val" 'BEGIN{FS=OFS="="} $1==k {$0=k"="v} {print}' "$file" > "$tmp"
    mv "$tmp" "$file"
  else
    printf '%s=%s\n' "$key" "$val" >> "$file"
  fi
}

# Self-delete on exit
trap 'rm -f "$0"' EXIT
```
