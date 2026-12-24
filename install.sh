#!/usr/bin/env bash
# agentic-kit — Cross-platform installer, updater, and uninstaller (macOS / Linux)
# Supports: Antigravity, Claude Code, Cursor, Codex, Gemini CLI, Windsurf, Copilot, OpenCode, or Custom path.

set -euo pipefail

REPO_SLUG="${AGENTIC_TOOLS_REPO:-alter-syno/agentic-kit}"
BRANCH="${AGENTIC_TOOLS_BRANCH:-main}"
MANIFEST_NAME=".agentic-kit.manifest"
KNOWN_SKILLS=(
  "agent-optimizer"
  "anti-slop"
  "astro-web"
  "cicd-master"
  "code-basic"
  "create-web"
  "faber-graphics"
  "faber-plan"
  "faber-web"
  "git-astra"
  "machiato-web"
  "masterize-command"
  "nexus-web"
  "secret-injector"
  "seo-master"
  "solace-web"
  "velled-web"
)

ACTION=""
AGENT=""
SCOPE=""
SKILLS_ARG=""
CUSTOM_PATH=""
DRY_RUN=false
YES=false

usage() {
  cat <<'EOF'
agentic-kit — Install, update, or uninstall AI agent web-dev skills

Usage:
  ./install.sh [options]
  curl -fsSL https://raw.githubusercontent.com/alter-syno/agentic-kit/main/install.sh | bash -s -- [options]

Options:
  --install              Install skills (default)
  --update               Update previously installed agentic-kit skills
  --uninstall            Remove agentic-kit skills (preserves your other skills)
  --agent <name>         Target agent: antigravity, claude, cursor, codex, gemini,
                         windsurf, copilot, opencode, custom, all
  --scope <global|project>
                         Install globally in $HOME (default) or in current project
  --skills <list|all>    Comma-separated skill names or "all" (default: all)
  --path <dir>           Custom target directory (implies --agent custom)
  --dry-run              Preview changes without writing or deleting files
  -y, --yes              Skip interactive prompts and use defaults/flags
  -h, --help             Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --install)   ACTION="install"; shift ;;
    --update)    ACTION="update"; shift ;;
    --uninstall) ACTION="uninstall"; shift ;;
    --agent)     AGENT="${2:-}"; shift 2 ;;
    --scope)     SCOPE="${2:-}"; shift 2 ;;
    --skills)    SKILLS_ARG="${2:-all}"; shift 2 ;;
    --path)      CUSTOM_PATH="${2:-}"; AGENT="custom"; shift 2 ;;
    --dry-run)   DRY_RUN=true; shift ;;
    -y|--yes)    YES=true; shift ;;
    -h|--help)   usage; exit 0 ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      usage
      exit 1
      ;;
  esac
done

prompt_read() {
  local prompt_msg="$1"
  local default_val="${2:-}"
  local reply=""
  if [[ "$YES" == true ]]; then
    echo "$default_val"
    return
  fi
  if [[ -t 0 ]]; then
    read -r -p "$prompt_msg" reply
  elif [[ -r /dev/tty ]]; then
    read -r -p "$prompt_msg" reply </dev/tty
  else
    reply="$default_val"
  fi
  echo "${reply:-$default_val}"
}

resolve_agent_dir() {
  local agent_name="$1"
  local scope_name="$2"
  if [[ "$agent_name" == "custom" ]]; then
    echo "$CUSTOM_PATH"
    return
  fi
  if [[ "$scope_name" == "project" ]]; then
    case "$agent_name" in
      antigravity) echo "$PWD/.gemini/skills" ;;
      claude)      echo "$PWD/.claude/skills" ;;
      cursor)      echo "$PWD/.cursor/skills" ;;
      codex)       echo "$PWD/.codex/skills" ;;
      gemini)      echo "$PWD/.gemini/skills" ;;
      windsurf)    echo "$PWD/.windsurf/skills" ;;
      copilot)     echo "$PWD/.github/skills" ;;
      opencode)    echo "$PWD/.opencode/skills" ;;
      *)           return 1 ;;
    esac
  else
    case "$agent_name" in
      antigravity) echo "$HOME/.gemini/config/skills" ;;
      claude)      echo "$HOME/.claude/skills" ;;
      cursor)      echo "$HOME/.cursor/skills" ;;
      codex)       echo "$HOME/.codex/skills" ;;
      gemini)      echo "$HOME/.gemini/skills" ;;
      windsurf)    echo "$HOME/.codeium/windsurf/skills" ;;
      copilot)     echo "$HOME/.copilot/skills" ;;
      opencode)    echo "$HOME/.config/opencode/skills" ;;
      *)           return 1 ;;
    esac
  fi
}

# Interactive prompts when flags are omitted
if [[ -z "$ACTION" ]]; then
  if [[ "$YES" == true ]]; then
    ACTION="install"
  else
    echo ""
    echo "  agentic-kit — Web Development Skills"
    echo "  --------------------------------------"
    echo "  1) Install skills"
    echo "  2) Update installed skills"
    echo "  3) Uninstall agentic-kit skills"
    choice=$(prompt_read "  Select action [1]: " "1")
    case "$choice" in
      2|update)    ACTION="update" ;;
      3|uninstall) ACTION="uninstall" ;;
      *)           ACTION="install" ;;
    esac
  fi
fi

if [[ -z "$AGENT" ]]; then
  if [[ "$YES" == true ]]; then
    AGENT="antigravity"
  else
    echo ""
    echo "  Target AI Agent / IDE / CLI:"
    echo "  1) Antigravity   (~/.gemini/config/skills)"
    echo "  2) Claude Code   (~/.claude/skills)"
    echo "  3) Cursor        (~/.cursor/skills)"
    echo "  4) Codex CLI     (~/.codex/skills)"
    echo "  5) Gemini CLI    (~/.gemini/skills)"
    echo "  6) Windsurf      (~/.codeium/windsurf/skills)"
    echo "  7) GitHub Copilot(~/.copilot/skills)"
    echo "  8) OpenCode      (~/.config/opencode/skills)"
    echo "  9) Custom path"
    echo "  0) All supported agents"
    achoice=$(prompt_read "  Select target [1]: " "1")
    case "$achoice" in
      1|antigravity) AGENT="antigravity" ;;
      2|claude)      AGENT="claude" ;;
      3|cursor)      AGENT="cursor" ;;
      4|codex)       AGENT="codex" ;;
      5|gemini)      AGENT="gemini" ;;
      6|windsurf)    AGENT="windsurf" ;;
      7|copilot)     AGENT="copilot" ;;
      8|opencode)    AGENT="opencode" ;;
      9|custom)      AGENT="custom" ;;
      0|all)         AGENT="all" ;;
      *)             AGENT="antigravity" ;;
    esac
  fi
fi

if [[ "$AGENT" == "custom" && -z "$CUSTOM_PATH" ]]; then
  CUSTOM_PATH=$(prompt_read "  Enter custom skills directory path: " "")
  if [[ -z "$CUSTOM_PATH" ]]; then
    echo "Error: Custom path cannot be empty." >&2
    exit 1
  fi
fi

if [[ -z "$SCOPE" ]]; then
  if [[ "$AGENT" == "custom" || "$AGENT" == "all" || "$YES" == true ]]; then
    SCOPE="global"
  else
    echo ""
    echo "  Scope:"
    echo "  1) Global (user home directory — available everywhere)"
    echo "  2) Project (current directory: $PWD)"
    schoice=$(prompt_read "  Select scope [1]: " "1")
    case "$schoice" in
      2|project) SCOPE="project" ;;
      *)         SCOPE="global" ;;
    esac
  fi
fi

# Determine target directories
TARGET_DIRS=()
if [[ "$AGENT" == "all" ]]; then
  for a in antigravity claude cursor codex gemini windsurf copilot opencode; do
    TARGET_DIRS+=("$(resolve_agent_dir "$a" "$SCOPE")")
  done
else
  dir=$(resolve_agent_dir "$AGENT" "$SCOPE") || {
    echo "Error: Unknown agent '$AGENT'." >&2
    exit 1
  }
  TARGET_DIRS+=("$dir")
fi

# Resolve source skills directory (local repo or remote GitHub archive)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
TMP_DIR=""
cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

SOURCE_SKILLS_DIR=""
if [[ "$ACTION" != "uninstall" ]]; then
  if [[ -d "$SCRIPT_DIR/skills" ]]; then
    SOURCE_SKILLS_DIR="$SCRIPT_DIR/skills"
  else
    echo "Fetching skills from github.com/$REPO_SLUG ($BRANCH)..."
    TMP_DIR="$(mktemp -d)"
    ARCHIVE_URL="https://github.com/$REPO_SLUG/archive/refs/heads/$BRANCH.tar.gz"
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL "$ARCHIVE_URL" -o "$TMP_DIR/repo.tar.gz"
    elif command -v wget >/dev/null 2>&1; then
      wget -qO "$TMP_DIR/repo.tar.gz" "$ARCHIVE_URL"
    else
      echo "Error: Neither curl nor wget is installed." >&2
      exit 1
    fi
    tar -xzf "$TMP_DIR/repo.tar.gz" -C "$TMP_DIR"
    SOURCE_SKILLS_DIR="$(find "$TMP_DIR" -maxdepth 2 -type d -name "skills" | head -n 1)"
    if [[ -z "$SOURCE_SKILLS_DIR" || ! -d "$SOURCE_SKILLS_DIR" ]]; then
      echo "Error: Could not locate skills/ in downloaded archive." >&2
      exit 1
    fi
  fi
fi

# Interactive skill selection when --skills is omitted
if [[ -z "$SKILLS_ARG" ]]; then
  if [[ "$YES" == true ]]; then
    SKILLS_ARG="all"
  else
    echo ""
    echo "  Select skills to $ACTION:"
    echo "  0) All skills"
    for i in "${!KNOWN_SKILLS[@]}"; do
      printf "  %2d) %s\n" "$((i + 1))" "${KNOWN_SKILLS[$i]}"
    done
    sk_choice=$(prompt_read "  Enter numbers/names comma-separated (e.g. 1,4) or 'all' [all]: " "all")
    SKILLS_ARG="$sk_choice"
  fi
fi

# Resolve selected skills
SELECTED_SKILLS=()
if [[ "$SKILLS_ARG" == "all" || "$SKILLS_ARG" == "0" ]]; then
  SELECTED_SKILLS=("${KNOWN_SKILLS[@]}")
else
  IFS=',' read -ra RAW_ITEMS <<< "$SKILLS_ARG"
  for item in "${RAW_ITEMS[@]}"; do
    item="${item#"${item%%[![:space:]]*}"}"
    item="${item%"${item##*[![:space:]]}"}"
    [[ -z "$item" ]] && continue
    if [[ "$item" =~ ^[0-9]+$ ]]; then
      idx=$((item - 1))
      if (( idx >= 0 && idx < ${#KNOWN_SKILLS[@]} )); then
        SELECTED_SKILLS+=("${KNOWN_SKILLS[$idx]}")
      else
        echo "  Warning: Invalid skill number '$item', skipping." >&2
      fi
    else
      SELECTED_SKILLS+=("$item")
    fi
  done
  if [[ ${#SELECTED_SKILLS[@]} -eq 0 ]]; then
    echo "Error: No valid skills selected." >&2
    exit 1
  fi
fi

run_for_target() {
  local target_dir="$1"
  local manifest_file="$target_dir/$MANIFEST_NAME"
  echo ""
  echo "Target: $target_dir"

  if [[ "$ACTION" == "uninstall" ]]; then
    if [[ ! -d "$target_dir" ]]; then
      echo "  Skipping (directory does not exist)."
      return
    fi
    local to_remove=()
    local remaining=()
    if [[ "$SKILLS_ARG" == "all" || "$SKILLS_ARG" == "0" ]] && [[ -f "$manifest_file" ]]; then
      while IFS= read -r line; do
        [[ -n "$line" && "$line" != \#* ]] && to_remove+=("$line")
      done < "$manifest_file"
    else
      to_remove=("${SELECTED_SKILLS[@]}")
      if [[ -f "$manifest_file" ]]; then
        while IFS= read -r line; do
          [[ -z "$line" || "$line" == \#* ]] && continue
          local keep=true
          for r in "${to_remove[@]}"; do
            [[ "$line" == "$r" ]] && keep=false && break
          done
          [[ "$keep" == true ]] && remaining+=("$line")
        done < "$manifest_file"
      fi
    fi
    local removed=0
    for skill in "${to_remove[@]}"; do
      if [[ -d "$target_dir/$skill" ]]; then
        if [[ "$DRY_RUN" == true ]]; then
          echo "  [dry-run] Would remove $target_dir/$skill"
        else
          rm -rf "$target_dir/$skill"
          echo "  Removed $skill"
        fi
        removed=$((removed + 1))
      fi
    done
    if [[ -f "$manifest_file" ]]; then
      if [[ "$DRY_RUN" == true ]]; then
        echo "  [dry-run] Would update/remove $manifest_file"
      elif [[ ${#remaining[@]} -gt 0 ]]; then
        {
          echo "# agentic-kit manifest — do not edit manually"
          for s in "${remaining[@]}"; do
            echo "$s"
          done
        } > "$manifest_file"
      else
        rm -f "$manifest_file"
      fi
    fi
    echo "  Done ($removed skill(s) removed)."
    return
  fi

  # Install or Update
  if [[ "$ACTION" == "update" && ! -d "$target_dir" ]]; then
    echo "  Skipping update (not installed at $target_dir)."
    return
  fi

  if [[ "$DRY_RUN" == false ]]; then
    mkdir -p "$target_dir"
  fi

  local installed_list=()
  for skill in "${SELECTED_SKILLS[@]}"; do
    local src="$SOURCE_SKILLS_DIR/$skill"
    local dst="$target_dir/$skill"
    if [[ ! -d "$src" ]]; then
      echo "  Warning: Skill '$skill' not found in source, skipping." >&2
      continue
    fi
    if [[ "$ACTION" == "update" && ! -d "$dst" ]]; then
      continue
    fi
    if [[ "$DRY_RUN" == true ]]; then
      echo "  [dry-run] Would $ACTION $skill -> $dst"
    else
      rm -rf "$dst"
      cp -R "$src" "$dst"
      echo "  Installed $skill"
    fi
    installed_list+=("$skill")
  done

  if [[ "$DRY_RUN" == false && ${#installed_list[@]} -gt 0 ]]; then
    {
      echo "# agentic-kit manifest — do not edit manually"
      for s in "${installed_list[@]}"; do
        echo "$s"
      done
    } > "$manifest_file"
  fi
}

for dir in "${TARGET_DIRS[@]}"; do
  run_for_target "$dir"
done

echo ""
echo "All done! Restart or reload your AI agent if it caches skills on startup."
