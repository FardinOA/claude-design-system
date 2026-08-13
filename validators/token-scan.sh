#!/usr/bin/env bash
#
# token-scan.sh — deterministic design-token leak scanner.
#
# Executable counterpart to prompts/token-leak-audit.md, per
# 02-design-tokens §8's audit guidance and CLAUDE.md §1.2's evidence
# split between deterministic checks (this script) and judgment work
# (deciding should-fix vs. propose-a-new-token for each hit — left to
# whoever runs this, human or agent).
#
# Usage:
#   validators/token-scan.sh [target-dir] [-e|--exclude-token-file PATTERN]
#
# Exit codes:
#   0 — no leaks found
#   1 — leaks found (see report)
#   2 — usage error
#
# Runs three checks from token-leak-audit.md:
#   1. Arbitrary Tailwind bracket values (raw hex / raw px)
#   2. Raw hex codes / raw px values outside the token definition file
#   3. Direct primitive color references in component code
#      (e.g. gray-500) instead of semantic tokens (e.g. text-secondary)

set -euo pipefail

TARGET_DIR="."
EXCLUDE_TOKEN_FILE_PATTERN='tokens|design-tokens|tailwind\.config'

while [[ $# -gt 0 ]]; do
  case "$1" in
    -e|--exclude-token-file)
      EXCLUDE_TOKEN_FILE_PATTERN="$2"
      shift 2
      ;;
    -h|--help)
      grep '^#' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    -*)
      echo "Unknown flag: $1" >&2
      exit 2
      ;;
    *)
      TARGET_DIR="$1"
      shift
      ;;
  esac
done

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Not a directory: $TARGET_DIR" >&2
  exit 2
fi

COMMON_EXCLUDES=(
  --exclude-dir=node_modules
  --exclude-dir=.git
  --exclude-dir=dist
  --exclude-dir=build
  --exclude-dir=.next
  --exclude-dir=out
)

INCLUDE_GLOBS=(--include=*.tsx --include=*.ts --include=*.jsx --include=*.js --include=*.css --include=*.scss --include=*.html --include=*.vue --include=*.svelte)

total=0

run_check() {
  local label="$1"
  local pattern="$2"

  echo "## ${label}"
  local hits
  set +e
  hits=$(grep -rnE "${COMMON_EXCLUDES[@]}" "${INCLUDE_GLOBS[@]}" "$pattern" "$TARGET_DIR" 2>/dev/null \
    | grep -vE "$EXCLUDE_TOKEN_FILE_PATTERN")
  set -e

  local count=0
  if [[ -n "$hits" ]]; then
    count=$(printf '%s\n' "$hits" | wc -l | tr -d ' ')
    printf '%s\n' "$hits"
  fi
  echo "Count: $count"
  echo
  total=$((total + count))
}

echo "# Token Leak Scan — $TARGET_DIR"
echo

run_check "1. Arbitrary Tailwind bracket values" '\[#[0-9a-fA-F]{3,6}\]|\[[0-9]+px\]'

run_check "2. Raw hex codes / raw px values" '#[0-9a-fA-F]{3,6}\b|[0-9]+px\b'

run_check "3. Primitive color references in component code" \
  '\b(gray|slate|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose)-[0-9]{2,3}\b'

echo "# Total leaks: $total"

if [[ "$total" -gt 0 ]]; then
  echo
  echo "Each hit needs a judgment call, not an automatic fix: does an"
  echo "existing token already cover this value (swap it in), or is this"
  echo "a genuinely new, recurring need (propose a token per"
  echo "02-design-tokens §7.1 instead of leaving it inline)?"
  exit 1
fi

exit 0
