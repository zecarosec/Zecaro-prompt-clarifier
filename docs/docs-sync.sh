#!/usr/bin/env bash
# docs-sync.sh - freshness of the documentation translations (en -> ru, de, fr, es, it).
#
#   bash docs/docs-sync.sh [--check]              check the translations (default)
#   bash docs/docs-sync.sh --stamp [DOCUMENT ...] write the source sha256 and structure
#                                                 after the translations were updated
#
# The check compares:
#   1) the sha256 of the English source with docs/translations.tsv (was the source edited?);
#   2) that the translation file exists in every language;
#   3) the structure: heading level sequence and the number of code fences (```).
# Exit code 1 - issues found; 0 - everything is up to date.
set -euo pipefail
cd "$(dirname "$0")/.."

LANGS=(ru de fr es it)
MANIFEST="docs/translations.tsv"

usage() {
  cat <<'EOF'
Usage: bash docs/docs-sync.sh [--check] [DOCUMENT ...]
       bash docs/docs-sync.sh --stamp [DOCUMENT ...]

  --check   check the translations (default)
  --stamp   write the source sha256 and structure into docs/translations.tsv
            (run after the translations match the current source)
  DOCUMENT  file names separated by spaces (README.md docs/INSTALL.md ...); default - all
  -h, --help

Examples:
  bash docs/docs-sync.sh
  bash docs/docs-sync.sh --stamp README.md docs/INSTALL.md
EOF
}

mode="check"
declare -a only=()
while [ $# -gt 0 ]; do
  case "$1" in
    --check)  mode="check" ;;
    --stamp)  mode="stamp" ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    *) only+=("$1") ;;
  esac
  shift
done

if [ ! -f "$MANIFEST" ]; then
  echo "Error: $MANIFEST not found" >&2
  exit 2
fi

sha_of() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    echo "Error: neither sha256sum nor shasum is available" >&2
    return 1
  fi
}

# Structure: H:<heading levels in order>|F:<number of ``` fence lines>
structure_of() {
  awk '
    /^```/ { f++ }
    /^#{1,6} / { s = $0; sub(/[^#].*/, "", s); h = h length(s) }
    END { printf "H:%s|F:%d", (h == "" ? "-" : h), f }
  ' "$1"
}

selected() {
  local name="$1" want
  if [ ${#only[@]} -eq 0 ]; then return 0; fi
  for want in "${only[@]}"; do
    if [ "$want" = "$name" ] || [ "$(basename "$want")" = "$(basename "$name")" ]; then return 0; fi
  done
  return 1
}

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

docs=0
issues=0
stamped=0

while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in
    ''|\#*) printf '%s\n' "$line" >> "$tmp"; continue ;;
  esac
  IFS=$'\t' read -r -a c <<< "$line"
  src="${c[0]:-}"
  if [ -z "$src" ]; then printf '%s\n' "$line" >> "$tmp"; continue; fi
  if ! selected "$src"; then printf '%s\n' "$line" >> "$tmp"; continue; fi

  if [ ! -f "$src" ]; then
    echo "  MISSING FILE  $src - source not found"
    issues=$((issues + 1))
    printf '%s\n' "$line" >> "$tmp"
    continue
  fi

  docs=$((docs + 1))
  cur_sha="$(sha_of "$src")"
  cur_struct="$(structure_of "$src")"
  rec_sha="${c[1]:--}"
  rec_struct="${c[2]:--}"

  if [ "$mode" = "stamp" ]; then
    c[1]="$cur_sha"
    c[2]="$cur_struct"
    printf '%s\n' "$(IFS=$'\t'; echo "${c[*]}")" >> "$tmp"
    stamped=$((stamped + 1))
    echo "  stamped  $src  sha256 ${cur_sha:0:12}...  $cur_struct"
    continue
  fi

  doc_issues=0

  if [ "$rec_sha" != "$cur_sha" ] || [ "$rec_struct" != "$cur_struct" ]; then
    if [ "$rec_sha" = "-" ]; then
      echo "  NOT STAMPED  $src - translations not stamped yet: bash docs/docs-sync.sh --stamp $src"
    else
      echo "  STALE    $src - source changed after the translation: update docs/<lang>/$src and run bash docs/docs-sync.sh --stamp $src"
    fi
    doc_issues=$((doc_issues + 1))
  fi

  i=0
  for lang in "${LANGS[@]}"; do
    dst="${c[3 + i]:-docs/$lang/$(basename "$src")}"
    i=$((i + 1))
    if [ ! -f "$dst" ]; then
      echo "  ABSENT   $src: $dst is missing"
      doc_issues=$((doc_issues + 1))
      continue
    fi
    dst_struct="$(structure_of "$dst")"
    if [ "$dst_struct" != "$cur_struct" ]; then
      echo "  STRUCTURE  $src: $dst - headings or code fences differ from the source ($dst_struct != $cur_struct)"
      doc_issues=$((doc_issues + 1))
    fi
  done

  if [ "$doc_issues" -eq 0 ]; then
    echo "  OK         $src - en + ${LANGS[*]}"
  else
    issues=$((issues + doc_issues))
  fi
  printf '%s\n' "$line" >> "$tmp"
done < "$MANIFEST"

if [ "$mode" = "stamp" ]; then
  cp "$tmp" "$MANIFEST"
  echo "Stamped documents: $stamped. Remember to update the translations when the text changed."
  exit 0
fi

echo "Documents checked: $docs; issues: $issues."
if [ "$issues" -gt 0 ]; then
  exit 1
fi
echo "Translations are up to date."
