<#
.SYNOPSIS
  agentic-kit - Cross-platform installer, updater, and uninstaller for Windows (PowerShell 5.1+ / 7+).
.DESCRIPTION
  Installs, updates, or uninstalls web-development AI agent skills into Antigravity, Claude Code,
  Cursor, Codex CLI, Gemini CLI, Windsurf, GitHub Copilot, OpenCode, or a custom directory.
.EXAMPLE
  .\install.ps1
.EXAMPLE
  .\install.ps1 -Action install -Agent antigravity -Scope global
.EXAMPLE
  .\install.ps1 -Action update -Agent claude
.EXAMPLE
  .\install.ps1 -Action uninstall -Agent cursor
#>
[CmdletBinding()]
param(
    [ValidateSet('install', 'update', 'uninstall', '')]
    [string]$Action = '',

    [ValidateSet('antigravity', 'claude', 'cursor', 'codex', 'gemini', 'windsurf', 'copilot', 'opencode', 'custom', 'all', '')]
    [string]$Agent = '',

    [ValidateSet('global', 'project', '')]
    [string]$Scope = '',

    [string]$Skills = '',
    [string]$Path = '',
    [switch]$DryRun,
    [switch]$Yes
)

$ErrorActionPreference = 'Stop'

$RepoSlug = if ($env:AGENTIC_TOOLS_REPO) { $env:AGENTIC_TOOLS_REPO } else { 'alter-syno/agentic-kit' }
$Branch   = if ($env:AGENTIC_TOOLS_BRANCH) { $env:AGENTIC_TOOLS_BRANCH } else { 'main' }
$ManifestName = '.agentic-kit.manifest'
$KnownSkills = @(
    'agent-optimizer',
    'anti-slop',
    'astro-web',
    'cicd-master',
    'code-basic',
    'create-web',
    'faber-graphics',
    'faber-plan',
    'faber-web',
    'git-astra',
    'machiato-web',
    'masterize-command',
    'nexus-web',
    'secret-injector',
    'seo-master',
    'solace-web',
    'velled-web'
)

if ($Path) {
    $Agent = 'custom'
}

function Read-Choice {
    param([string]$Prompt, [string]$Default)
    if ($Yes) { return $Default }
    $ans = Read-Host $Prompt
    if ([string]::IsNullOrWhiteSpace($ans)) { return $Default }
    return $ans.Trim()
}

function Resolve-AgentDir {
    param([string]$AgentName, [string]$ScopeName)
    if ($AgentName -eq 'custom') { return $Path }
    $homeDir = $HOME
    $projDir = (Get-Location).Path
    if ($ScopeName -eq 'project') {
        switch ($AgentName) {
            'antigravity' { return Join-Path $projDir '.gemini\skills' }
            'claude'      { return Join-Path $projDir '.claude\skills' }
            'cursor'      { return Join-Path $projDir '.cursor\skills' }
            'codex'       { return Join-Path $projDir '.codex\skills' }
            'gemini'      { return Join-Path $projDir '.gemini\skills' }
            'windsurf'    { return Join-Path $projDir '.windsurf\skills' }
            'copilot'     { return Join-Path $projDir '.github\skills' }
            'opencode'    { return Join-Path $projDir '.opencode\skills' }
        }
    } else {
        switch ($AgentName) {
            'antigravity' { return Join-Path $homeDir '.gemini\config\skills' }
            'claude'      { return Join-Path $homeDir '.claude\skills' }
            'cursor'      { return Join-Path $homeDir '.cursor\skills' }
            'codex'       { return Join-Path $homeDir '.codex\skills' }
            'gemini'      { return Join-Path $homeDir '.gemini\skills' }
            'windsurf'    { return Join-Path $homeDir '.codeium\windsurf\skills' }
            'copilot'     { return Join-Path $homeDir '.copilot\skills' }
            'opencode'    { return Join-Path $homeDir '.config\opencode\skills' }
        }
    }
    throw "Unknown agent: $AgentName"
}

# Interactive prompts when omitted
if (-not $Action) {
    if ($Yes) {
        $Action = 'install'
    } else {
        Write-Host ""
        Write-Host "  agentic-kit - Web Development Skills" -ForegroundColor Cyan
        Write-Host "  --------------------------------------"
        Write-Host "  1) Install skills"
        Write-Host "  2) Update installed skills"
        Write-Host "  3) Uninstall agentic-kit skills"
        $c = Read-Choice "  Select action [1]" "1"
        switch ($c) {
            '2'         { $Action = 'update' }
            'update'    { $Action = 'update' }
            '3'         { $Action = 'uninstall' }
            'uninstall' { $Action = 'uninstall' }
            default     { $Action = 'install' }
        }
    }
}

if (-not $Agent) {
    if ($Yes) {
        $Agent = 'antigravity'
    } else {
        Write-Host ""
        Write-Host "  Target AI Agent / IDE / CLI:"
        Write-Host "  1) Antigravity    (~/.gemini/config/skills)"
        Write-Host "  2) Claude Code    (~/.claude/skills)"
        Write-Host "  3) Cursor         (~/.cursor/skills)"
        Write-Host "  4) Codex CLI      (~/.codex/skills)"
        Write-Host "  5) Gemini CLI     (~/.gemini/skills)"
        Write-Host "  6) Windsurf       (~/.codeium/windsurf/skills)"
        Write-Host "  7) GitHub Copilot (~/.copilot/skills)"
        Write-Host "  8) OpenCode       (~/.config/opencode/skills)"
        Write-Host "  9) Custom path"
        Write-Host "  0) All supported agents"
        $ac = Read-Choice "  Select target [1]" "1"
        switch ($ac) {
            '1' { $Agent = 'antigravity' }
            '2' { $Agent = 'claude' }
            '3' { $Agent = 'cursor' }
            '4' { $Agent = 'codex' }
            '5' { $Agent = 'gemini' }
            '6' { $Agent = 'windsurf' }
            '7' { $Agent = 'copilot' }
            '8' { $Agent = 'opencode' }
            '9' { $Agent = 'custom' }
            '0' { $Agent = 'all' }
            default { $Agent = $ac }
        }
    }
}

if ($Agent -eq 'custom' -and -not $Path) {
    $Path = Read-Choice "  Enter custom skills directory path" ""
    if (-not $Path) {
        throw "Custom path cannot be empty."
    }
}

if (-not $Scope) {
    if ($Agent -eq 'custom' -or $Agent -eq 'all' -or $Yes) {
        $Scope = 'global'
    } else {
        Write-Host ""
        Write-Host "  Scope:"
        Write-Host "  1) Global (user home directory - available everywhere)"
        Write-Host "  2) Project (current directory: $((Get-Location).Path))"
        $sc = Read-Choice "  Select scope [1]" "1"
        if ($sc -eq '2' -or $sc -eq 'project') { $Scope = 'project' } else { $Scope = 'global' }
    }
}

if (-not $Skills) {
    if ($Yes) {
        $Skills = 'all'
    } else {
        Write-Host ""
        Write-Host "  Select skills to ${Action}:"
        Write-Host "   0) All skills"
        for ($i = 0; $i -lt $KnownSkills.Count; $i++) {
            Write-Host ("  {0,2}) {1}" -f ($i + 1), $KnownSkills[$i])
        }
        $Skills = Read-Choice "  Enter numbers/names comma-separated (e.g. 1,4) or 'all' [all]" "all"
    }
}

$TargetDirs = @()
if ($Agent -eq 'all') {
    foreach ($a in @('antigravity', 'claude', 'cursor', 'codex', 'gemini', 'windsurf', 'copilot', 'opencode')) {
        $TargetDirs += (Resolve-AgentDir -AgentName $a -ScopeName $Scope)
    }
} else {
    $TargetDirs += (Resolve-AgentDir -AgentName $Agent -ScopeName $Scope)
}

# Resolve source skills directory (local or remote zip)
$ScriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$TempDir = $null
$SourceSkillsDir = $null

try {
    if ($Action -ne 'uninstall') {
        $LocalSkills = Join-Path $ScriptDir 'skills'
        if (Test-Path $LocalSkills) {
            $SourceSkillsDir = $LocalSkills
        } else {
            Write-Host "Fetching skills from github.com/$RepoSlug ($Branch)..." -ForegroundColor Yellow
            $TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("agentic-kit-" + [guid]::NewGuid().ToString("N"))
            New-Item -ItemType Directory -Path $TempDir | Out-Null
            $ZipPath = Join-Path $TempDir 'repo.zip'
            $ZipUrl = "https://github.com/$RepoSlug/archive/refs/heads/$Branch.zip"
            Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing
            Expand-Archive -Path $ZipPath -DestinationPath $TempDir -Force
            $Found = Get-ChildItem -Path $TempDir -Directory -Recurse -Filter 'skills' | Select-Object -First 1
            if (-not $Found) {
                throw "Could not locate skills/ in downloaded archive."
            }
            $SourceSkillsDir = $Found.FullName
        }
    }

    $SelectedSkills = @()
    if ($Skills -eq 'all' -or $Skills -eq '0') {
        $SelectedSkills = $KnownSkills
    } else {
        foreach ($raw in $Skills.Split(',')) {
            $item = $raw.Trim()
            if (-not $item) { continue }
            $num = 0
            if ([int]::TryParse($item, [ref]$num)) {
                $idx = $num - 1
                if ($idx -ge 0 -and $idx -lt $KnownSkills.Count) {
                    $SelectedSkills += $KnownSkills[$idx]
                } else {
                    Write-Warning "Invalid skill number '$item', skipping."
                }
            } else {
                $SelectedSkills += $item
            }
        }
        if ($SelectedSkills.Count -eq 0) {
            throw "No valid skills selected."
        }
    }

    foreach ($TargetDir in $TargetDirs) {
        $ManifestFile = Join-Path $TargetDir $ManifestName
        Write-Host ""
        Write-Host "Target: $TargetDir" -ForegroundColor Cyan

        if ($Action -eq 'uninstall') {
            if (-not (Test-Path $TargetDir)) {
                Write-Host "  Skipping (directory does not exist)."
                continue
            }
            $Remaining = @()
            if (($Skills -eq 'all' -or $Skills -eq '0') -and (Test-Path $ManifestFile)) {
                $ToRemove = Get-Content $ManifestFile | Where-Object { $_ -and -not $_.StartsWith('#') }
            } else {
                $ToRemove = $SelectedSkills
                if (Test-Path $ManifestFile) {
                    $Existing = Get-Content $ManifestFile | Where-Object { $_ -and -not $_.StartsWith('#') }
                    $Remaining = $Existing | Where-Object { $ToRemove -notcontains $_ }
                }
            }
            $Removed = 0
            foreach ($Skill in $ToRemove) {
                $Dst = Join-Path $TargetDir $Skill
                if (Test-Path $Dst) {
                    if ($DryRun) {
                        Write-Host "  [dry-run] Would remove $Dst"
                    } else {
                        Remove-Item -Path $Dst -Recurse -Force
                        Write-Host "  Removed $Skill"
                    }
                    $Removed++
                }
            }
            if (Test-Path $ManifestFile) {
                if ($DryRun) {
                    Write-Host "  [dry-run] Would update/remove $ManifestFile"
                } elseif ($Remaining.Count -gt 0) {
                    $Lines = @('# agentic-kit manifest - do not edit manually') + $Remaining
                    Set-Content -Path $ManifestFile -Value $Lines -Encoding UTF8
                } else {
                    Remove-Item -Path $ManifestFile -Force
                }
            }
            Write-Host "  Done ($Removed skill(s) removed)."
            continue
        }

        if ($Action -eq 'update' -and -not (Test-Path $TargetDir)) {
            Write-Host "  Skipping update (not installed at $TargetDir)."
            continue
        }

        if (-not $DryRun -and -not (Test-Path $TargetDir)) {
            New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
        }

        $InstalledList = @()
        foreach ($Skill in $SelectedSkills) {
            $Src = Join-Path $SourceSkillsDir $Skill
            $Dst = Join-Path $TargetDir $Skill
            if (-not (Test-Path $Src)) {
                Write-Warning "Skill '$Skill' not found in source, skipping."
                continue
            }
            if ($Action -eq 'update' -and -not (Test-Path $Dst)) {
                continue
            }
            if ($DryRun) {
                Write-Host "  [dry-run] Would $Action $Skill -> $Dst"
            } else {
                if (Test-Path $Dst) {
                    Remove-Item -Path $Dst -Recurse -Force
                }
                Copy-Item -Path $Src -Destination $Dst -Recurse -Force
                Write-Host "  Installed $Skill"
            }
            $InstalledList += $Skill
        }

        if (-not $DryRun -and $InstalledList.Count -gt 0) {
            $Lines = @('# agentic-kit manifest - do not edit manually') + $InstalledList
            Set-Content -Path $ManifestFile -Value $Lines -Encoding UTF8
        }
    }

    Write-Host ""
    Write-Host "All done! Restart or reload your AI agent if it caches skills on startup." -ForegroundColor Green
}
finally {
    if ($TempDir -and (Test-Path $TempDir)) {
        Remove-Item -Path $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
