#!/usr/bin/env bash
# Zecaro prompt clarifier installer: macOS, Linux, WSL, Git Bash on Windows
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")/.." && pwd)/prompt-clarifier"
TARGET_ROOT=""
MODE="hermes"
DATA=""

usage() {
  cat <<'EOF'
Usage: bash install/install.sh [options]

  --to <dir>     install into this skills root (overrides the harness target)
  --data <dir>   data folder (sources/, artifacts/, runs/); replaces [data folder] in SKILL.md

Harness targets (one of; default --hermes):
  --hermes       <HERMES_HOME>/skills/productivity   Hermes Agent
  --claude       ~/.claude/skills                    Claude Code
  --agents       ~/.agents/skills                    universal root: Codex CLI, DeepSeek
                                                     Harness, ZCode, OpenCode, OpenClaw
                                                     (default state), Gemini CLI, Copilot CLI,
                                                     Antigravity, Kilo Code
  --codex        ~/.agents/skills                    Codex CLI (same root as --agents)
  --dsh          ~/.dsh/skills                       DeepSeek Harness
  --zcode        ~/.zcode/skills                     ZCode
  --opencode     ~/.config/opencode/skills           OpenCode
  --cursor       ~/.cursor/skills                    Cursor
  --copilot      ~/.copilot/skills                   GitHub Copilot CLI
  --gemini       ~/.gemini/skills                    Gemini CLI
  --antigravity  ~/.gemini/config/skills             Antigravity
  --openclaw     ~/.openclaw/skills                  OpenClaw (state dir)
  -h, --help     show this help

Examples:
  bash install/install.sh --data "$HOME/prompt-clarifier-data"
  bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
  bash install/install.sh --agents --data "$HOME/prompt-clarifier-data"
  bash install/install.sh --to "/custom/skills/productivity" --data "/data/prompt-clarifier"
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --to) TARGET_ROOT="${2:?--to needs a path}"; CUSTOM_TO=1; shift 2 ;;
    --data) DATA="${2:?--data needs a path}"; shift 2 ;;
    --hermes) MODE="hermes"; shift ;;
    --claude) MODE="claude"; shift ;;
    --agents) MODE="agents"; shift ;;
    --codex) MODE="codex"; shift ;;
    --dsh) MODE="dsh"; shift ;;
    --zcode) MODE="zcode"; shift ;;
    --opencode) MODE="opencode"; shift ;;
    --cursor) MODE="cursor"; shift ;;
    --copilot) MODE="copilot"; shift ;;
    --gemini) MODE="gemini"; shift ;;
    --antigravity) MODE="antigravity"; shift ;;
    --openclaw) MODE="openclaw"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 2 ;;
  esac
done

if [ ! -f "$SRC_DIR/SKILL.md" ]; then
  echo "ERROR: SKILL.md not found at $SRC_DIR" >&2
  exit 1
fi

if [ -z "$TARGET_ROOT" ]; then
  case "$MODE" in
    hermes)
      if [ -n "${HERMES_HOME:-}" ]; then
        HERMES="$HERMES_HOME"
      elif [ -n "${LOCALAPPDATA:-}" ] && [ -d "$LOCALAPPDATA/hermes" ]; then
        HERMES="$LOCALAPPDATA/hermes"
      else
        HERMES="$HOME/.hermes"
      fi
      TARGET_ROOT="$HERMES/skills/productivity"
      ;;
    claude) TARGET_ROOT="$HOME/.claude/skills" ;;
    agents|codex) TARGET_ROOT="$HOME/.agents/skills" ;;
    dsh) TARGET_ROOT="${DSH_HOME:-$HOME/.dsh}/skills" ;;
    zcode) TARGET_ROOT="$HOME/.zcode/skills" ;;
    opencode) TARGET_ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills" ;;
    cursor) TARGET_ROOT="$HOME/.cursor/skills" ;;
    copilot) TARGET_ROOT="$HOME/.copilot/skills" ;;
    gemini) TARGET_ROOT="$HOME/.gemini/skills" ;;
    antigravity) TARGET_ROOT="$HOME/.gemini/config/skills" ;;
    openclaw) TARGET_ROOT="${OPENCLAW_STATE_DIR:-$HOME/.openclaw}/skills" ;;
  esac
fi

# Backups stay outside the skills tree: Hermes and the other harnesses scan skills/ and would
# list a backup copy as one more skill.
if [ -n "${CUSTOM_TO:-}" ]; then
  BACKUP_DIR="$(dirname "$TARGET_ROOT")/.skill-backups"
elif [ "$MODE" = "hermes" ]; then
  BACKUP_DIR="$HERMES/skill-backups"
else
  BACKUP_DIR="$(dirname "$TARGET_ROOT")/skill-backups"
fi

DEST="$TARGET_ROOT/prompt-clarifier"
STAMP="$(date +%Y%m%d-%H%M%S)"
VERSION="$(awk -F'"' '/^version:/ {print $2; exit}' "$SRC_DIR/SKILL.md" || true)"

echo "Zecaro prompt clarifier ${VERSION:-?} installer"
echo "Source: $SRC_DIR"
echo "Target: $DEST"

mkdir -p "$TARGET_ROOT"
if [ -e "$DEST" ] || [ -L "$DEST" ]; then
  BACKUP="$BACKUP_DIR/prompt-clarifier.bak-$STAMP"
  mkdir -p "$BACKUP_DIR"
  mv "$DEST" "$BACKUP"
  echo "Previous version moved to: $BACKUP"
fi

cp -R "$SRC_DIR" "$DEST"

if [ ! -f "$DEST/SKILL.md" ]; then
  echo "ERROR: copy failed, SKILL.md missing in $DEST" >&2
  exit 1
fi

if [ -n "$DATA" ]; then
  if command -v python >/dev/null 2>&1; then
    PY=python
  elif command -v python3 >/dev/null 2>&1; then
    PY=python3
  else
    PY=""
  fi
  if [ -n "$PY" ]; then
    SKILL_P="$DEST/SKILL.md"
    DATA_P="$DATA"
    if command -v cygpath >/dev/null 2>&1; then
      SKILL_P="$(cygpath -w "$DEST/SKILL.md")"
      DATA_P="$(cygpath -w "$DATA")"
    fi
    "$PY" - "$SKILL_P" "$DATA_P" <<'PY'
import io, sys
p, d = sys.argv[1], sys.argv[2]
s = io.open(p, encoding='utf-8').read()
if '[data folder]' not in s:
    sys.exit('ERROR: placeholder [data folder] not found in ' + p)
io.open(p, 'w', encoding='utf-8', newline='\n').write(s.replace('[data folder]', d))
PY
  else
    sed -i.bak "s|\[data folder\]|$DATA|g" "$DEST/SKILL.md" && rm -f "$DEST/SKILL.md.bak"
  fi
  mkdir -p "$DATA/sources/inputs" "$DATA/artifacts" "$DATA/runs"
  [ -f "$DATA/runs/journal.md" ] || : > "$DATA/runs/journal.md"
  echo "Data folder set: $DATA"
else
  echo "NOTE: data folder not set - replace [data folder] in $DEST/SKILL.md"
fi

if grep -q '\[data folder\]' "$DEST/SKILL.md"; then
  echo "WARNING: SKILL.md still contains [data folder] - the skill will not find its data folder" >&2
fi

echo "Installed: $DEST"
if [ "$MODE" = "hermes" ] && command -v hermes >/dev/null 2>&1; then
  echo
  echo "Checking the skills list (new process):"
  hermes skills list --source local 2>/dev/null | grep -i "prompt-clarifier" \
    || echo "  (not listed yet - restart the shell/app and check again)"
fi
echo
case "$MODE" in
  hermes)
    echo "Restart Hermes Desktop (close and reopen) or run /exit then hermes, so the skill shows up in new chats." ;;
  claude)
    echo "Start a new Claude Code session: the skill shows up as /prompt-clarifier." ;;
  agents|codex)
    echo "One install covers Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw (default state dir), Gemini CLI, Copilot CLI, Antigravity and Kilo Code (root: $TARGET_ROOT)."
    echo "Start a new session in your harness: Codex lists it under /skills and invokes it as \$prompt-clarifier." ;;
  openclaw)
    echo "Start a new session in OpenClaw (/new) or run 'openclaw gateway restart': the skill is read from $DEST; invoke /skill prompt-clarifier or /prompt-clarifier." ;;
  *)
    echo "Start a new session in your harness: the skill is read from $DEST." ;;
esac
