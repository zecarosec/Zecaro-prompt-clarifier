#!/usr/bin/env bash
# prompt-clarifier installer: macOS, Linux, WSL, Git Bash on Windows
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")/.." && pwd)/prompt-clarifier"
TARGET_ROOT=""
MODE="hermes"
DATA=""

usage() {
  cat <<'EOF'
Usage: bash install/install.sh [options]

  --to <dir>     install into this skills root
                 (default: <HERMES_HOME>/skills/productivity)
  --data <dir>   data folder (sources/, artifacts/, runs/); replaces [data folder] in SKILL.md
  --claude       install into ~/.claude/skills (Claude Code, all projects)
  --hermes       install into <HERMES_HOME>/skills/productivity (default)
  -h, --help     show this help

Examples:
  bash install/install.sh --data "$HOME/prompt-clarifier-data"
  bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
  bash install/install.sh --to "/custom/skills/productivity" --data "/data/prompt-clarifier"
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --to) TARGET_ROOT="${2:?--to needs a path}"; CUSTOM_TO=1; shift 2 ;;
    --data) DATA="${2:?--data needs a path}"; shift 2 ;;
    --claude) MODE="claude"; shift ;;
    --hermes) MODE="hermes"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 2 ;;
  esac
done

if [ ! -f "$SRC_DIR/SKILL.md" ]; then
  echo "ERROR: SKILL.md not found at $SRC_DIR" >&2
  exit 1
fi

if [ -z "$TARGET_ROOT" ]; then
  if [ "$MODE" = "claude" ]; then
    TARGET_ROOT="$HOME/.claude/skills"
  else
    if [ -n "${HERMES_HOME:-}" ]; then
      HERMES="$HERMES_HOME"
    elif [ -n "${LOCALAPPDATA:-}" ] && [ -d "$LOCALAPPDATA/hermes" ]; then
      HERMES="$LOCALAPPDATA/hermes"
    else
      HERMES="$HOME/.hermes"
    fi
    TARGET_ROOT="$HERMES/skills/productivity"
  fi
fi

# Backups stay outside the skills tree: Hermes scans skills/ recursively and would list
# a backup copy as one more skill.
if [ -n "${CUSTOM_TO:-}" ]; then
  BACKUP_DIR="$(dirname "$TARGET_ROOT")/.skill-backups"
elif [ "$MODE" = "claude" ]; then
  BACKUP_DIR="$HOME/.claude/skill-backups"
else
  BACKUP_DIR="$HERMES/skill-backups"
fi

DEST="$TARGET_ROOT/prompt-clarifier"
STAMP="$(date +%Y%m%d-%H%M%S)"
VERSION="$(awk -F'"' '/^version:/ {print $2; exit}' "$SRC_DIR/SKILL.md" || true)"

echo "prompt-clarifier ${VERSION:-?} installer"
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
if command -v hermes >/dev/null 2>&1; then
  echo
  echo "Checking the skills list (new process):"
  hermes skills list --source local 2>/dev/null | grep -i "prompt-clarifier" \
    || echo "  (not listed yet - restart the shell/app and check again)"
fi
echo
echo "Restart Hermes Desktop (close and reopen) or run /exit then hermes, so the skill shows up in new chats."
