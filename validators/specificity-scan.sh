#!/usr/bin/env bash
#
# specificity-scan.sh — checks a design-dna.md / design-territories.md
# for reasoning that is aesthetic rather than product-derived.
#
# Executable counterpart to 63-design-territories §5.1 (No Moodboard
# Reasoning), §3 (Divergent Theses) and §6.1 (lightness-strategy
# diversity). Those rules were prose, and prose is advisory: a
# generation pass can write "warm ivory creates a sophisticated
# editorial feel," call it a stated reason, and proceed. This makes the
# check run whether or not anyone remembered it.
#
# Deliberately runs at AUTHORING time (PostToolUse on design-dna.md),
# not as a gate on component writes. A DNA document with a loose
# sentence in it should be fixed while it is three lines of prose, not
# block an afternoon of implementation.
#
# Usage:
#   validators/specificity-scan.sh [path-to-design-dna.md]
#   validators/specificity-scan.sh --hook     # reads hook payload on stdin
#
# Exit codes:
#   0 — clean, or not applicable
#   1 — findings (standalone use / CI)
#   2 — findings, reported to the agent (hook use)
#
# What this can and cannot do: adjective-without-mechanism and
# lightness convergence are mechanically checkable and checked here.
# Whether a stated mechanism is *honest* — whether "because our users
# read for an hour" is true of the product or was invented to satisfy
# this scanner — is not greppable and is left to 63-design-territories
# §6.3 and the judge agents. This narrows the gap; it does not close it.

set -uo pipefail

HOOK_MODE=0
TARGET=""

case "${1:-}" in
  --hook) HOOK_MODE=1 ;;
  -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) TARGET="$1" ;;
esac

if [[ "$HOOK_MODE" == "1" ]]; then
  command -v jq >/dev/null 2>&1 || exit 0        # fail open
  payload=$(cat)
  TARGET=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || exit 0
  case "$TARGET" in
    *design-dna.md|*design-territories.md|*design-direction.md) ;;
    *) exit 0 ;;
  esac
fi

if [[ -z "$TARGET" ]]; then
  TARGET=$(find . -maxdepth 3 -name 'design-dna.md' -not -path '*/node_modules/*' 2>/dev/null | head -1)
fi
[[ -n "$TARGET" && -f "$TARGET" ]] || exit 0

findings=0
report=""

add() { report+="$1"$'\n'; }

# --- Check 1: adjectives standing in for reasons (§5.1) --------------
# Banned only in the "because" position, so an adjective paired with a
# mechanism clause passes. This is the whole point of the rule: the
# words are not forbidden, reasoning-by-adjective is.
BANNED='premium|sophisticated|elegant|modern|sleek|luxurious|high-end|polished|refined|striking|stunning|futuristic|cutting-edge|cinematic|beautiful|impressive|award-worthy'
MECHANISM='because|since|so that|so the|which lets|which means|driven by|derived from|traces to|reflects the|mirrors the|given that|in order to|as a result of|owing to'

bare=""
while IFS= read -r line; do
  # Skip markdown structure, quotes of the rule itself, and negations
  # ("premium is not a direction") which are correct usage.
  case "$line" in
    '#'*|'>'*|'|'*|'```'*) continue ;;
  esac
  grep -qiE "\b($BANNED)\b" <<<"$line" || continue
  grep -qiE "\b($MECHANISM)\b" <<<"$line" && continue
  grep -qiE "not (a|an|the)? ?(direction|reason|recipe|outcome|aesthetic)|is an evaluation|never a" <<<"$line" && continue
  bare+="    ${line#"${line%%[![:space:]]*}"}"$'\n'
done < "$TARGET"

if [[ -n "$bare" ]]; then
  n=$(grep -c . <<<"$bare")
  findings=$((findings + n))
  add "## Moodboard reasoning — $n line(s) (63-design-territories §5.1)"
  add ""
  add "$bare"
  add "  Each names an aesthetic without a mechanism. Substitution test:"
  add "  if the sentence stays true for a different product in the same"
  add "  category, it is not a reason. Pair it with something concrete —"
  add "  product behavior, real content structure, audience context,"
  add "  brand history, a physical metaphor, a convention being broken —"
  add "  or cut it."
  add ""
fi

# --- Check 2: lightness-strategy convergence (§6.1) ------------------
# Symmetric by construction: all-light converges exactly as much as
# all-dark. This is NOT a light quota — see §6.1.
terr="${TARGET%/*}/design-territories.md"
if [[ -f "$terr" ]]; then
  # `x=$(grep -c ...) || x=0` — grep -c exits 1 on zero matches, and a
  # trailing `|| echo 0` would append a second value and break (( )).
  dark=$(grep -ciE '\b(dark|near-black|black|charcoal|midnight|navy)\b' "$terr" 2>/dev/null) || dark=0
  light=$(grep -ciE '\b(light|off-white|ivory|cream|paper|bone|daylight)\b' "$terr" 2>/dev/null) || light=0
  justified=$(grep -ciE 'lightness (strategy|convergence)|all three (are|share)|converge' "$terr" 2>/dev/null) || justified=0

  if (( justified == 0 )); then
    if (( dark > 0 && light == 0 )); then
      findings=$((findings + 1))
      add "## Lightness convergence — every territory reads dark (§6.1)"
      add "  Not disqualifying, and NOT a reason to add a light territory"
      add "  as a quota. State why the set converged, or replace one."
      add ""
    elif (( light > 0 && dark == 0 )); then
      findings=$((findings + 1))
      add "## Lightness convergence — every territory reads light (§6.1)"
      add "  Exactly as suspicious as all-dark, and flagged on the same"
      add "  terms. State why the set converged, or replace one."
      add ""
    fi
  fi

  # --- Check 3: thesis count (§3 Divergent Theses) -------------------
  theses=$(grep -ciE '^\s*[-*|#]*\s*\**thesis\**\s*[:|]' "$terr" 2>/dev/null) || theses=0
  if (( theses > 0 && theses < 3 )); then
    findings=$((findings + 1))
    add "## Thesis count — $theses found, at least 3 required (§3)"
    add "  Each territory states a different ARGUMENT about what the"
    add "  product wins on, not a different mood. Territories sharing an"
    add "  argument are one territory rendered twice, however different"
    add "  they look — the axis count in §6.1 cannot detect this."
    add ""
  fi
fi

(( findings > 0 )) || exit 0

{
  echo "sudo-designer / specificity-scan: $findings finding(s) in $TARGET"
  echo
  printf '%s' "$report"
  echo "Whether a stated mechanism is actually TRUE of this product is not"
  echo "checkable here — that is 63-design-territories §6.3's job and the"
  echo "judges'. This scanner only catches reasoning that never claimed a"
  echo "mechanism at all."
} >&2

[[ "$HOOK_MODE" == "1" ]] && exit 2
exit 1
