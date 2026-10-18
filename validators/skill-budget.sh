#!/usr/bin/env bash
#
# skill-budget.sh — measures the instruction load this plugin puts into
# a session. Report-only by default; --strict makes it a CI gate.
#
# Why this exists. A skill's SKILL.md enters context whole when invoked.
# A build command names 15-25 skills in sequence, and each stays in
# context for the rest of the session. Past a certain load the model
# stops executing procedures and starts narrating them — "ran
# 63-design-territories, selected Territory B" with no territories on
# disk — which is the compliance-narration failure CLAUDE.md §6 was
# written against. The hooks catch the narrated output; this measures
# the cause.
#
# Three numbers:
#   1. bytes per SKILL.md                 (the unit of load)
#   2. total description bytes            (the skill index every session
#                                          carries whether or not any
#                                          skill is used)
#   3. bytes per command chain            (SKILL.md bytes of every skill
#                                          a command names, bare-name
#                                          matched, plus the command)
#
# Usage:
#   validators/skill-budget.sh [--strict]
#
# Tuning:
#   SUDO_DESIGNER_SKILL_BUDGET=20000    per-SKILL.md ceiling (bytes)
#   SUDO_DESIGNER_CHAIN_BUDGET=250000   per-command chain ceiling (bytes)
#   SUDO_DESIGNER_DESC_BUDGET=400       per-description ceiling (chars)
#
# Exit codes: 0 ok · 1 over budget (--strict only) · 2 usage

set -uo pipefail

ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
STRICT=0
case "${1:-}" in
  --strict) STRICT=1 ;;
  -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) echo "Unknown flag: $1" >&2; exit 2 ;;
esac

SKILL_BUDGET="${SUDO_DESIGNER_SKILL_BUDGET:-20000}"
CHAIN_BUDGET="${SUDO_DESIGNER_CHAIN_BUDGET:-250000}"
DESC_BUDGET="${SUDO_DESIGNER_DESC_BUDGET:-400}"

over=0
total_skill=0
total_desc=0
n=0
rows=$(mktemp) || exit 0

# The loops write to a temp file instead of piping into sort, so the
# counters survive (a piped loop runs in a subshell and loses them).
echo "== Skills (bytes of SKILL.md · description chars) =="
: > "$rows"
for f in "$ROOT"/skills/*/SKILL.md; do
  id=$(basename "$(dirname "$f")")
  b=$(wc -c < "$f" | tr -d ' ')
  d=$(awk '/^description:/{sub(/^description: */,""); print; exit}' "$f")
  dl=${#d}
  total_skill=$((total_skill + b)); total_desc=$((total_desc + dl)); n=$((n + 1))
  flag=""
  (( b > SKILL_BUDGET )) && { flag+=" OVER-SKILL"; over=$((over + 1)); }
  (( dl > DESC_BUDGET )) && { flag+=" OVER-DESC"; over=$((over + 1)); }
  printf '%8d  %5d  %s%s\n' "$b" "$dl" "$id" "$flag" >> "$rows"
done
sort -rn "$rows"
echo
printf 'Total: %d skills, %d bytes of SKILL.md, %d chars of descriptions (index loaded into every session)\n' "$n" "$total_skill" "$total_desc"
echo

echo "== Command chains (SKILL.md bytes of every skill the command names) =="
: > "$rows"
for c in "$ROOT"/commands/*.md; do
  sum=0; cnt=0
  for f in "$ROOT"/skills/*/SKILL.md; do
    id=$(basename "$(dirname "$f")")
    name=${id#*-}
    if grep -qE "(^|[^A-Za-z0-9-])(${id}|${name})([^A-Za-z0-9-]|$)" "$c"; then
      sum=$((sum + $(wc -c < "$f" | tr -d ' '))); cnt=$((cnt + 1))
    fi
  done
  cb=$(wc -c < "$c" | tr -d ' ')
  chain=$((sum + cb))
  flag=""
  (( chain > CHAIN_BUDGET )) && { flag=" OVER-CHAIN"; over=$((over + 1)); }
  printf '%9d  %2d skills + %6d command  /%s%s\n' "$chain" "$cnt" "$cb" "$(basename "$c" .md)" "$flag" >> "$rows"
done
sort -rn "$rows"
rm -f "$rows"
echo
echo "Budgets: SKILL.md ≤ $SKILL_BUDGET bytes · description ≤ $DESC_BUDGET chars · chain ≤ $CHAIN_BUDGET bytes"
echo "Rough conversion: 4 bytes ≈ 1 token. A chain over budget is read once"
echo "and then paraphrased from memory; that paraphrase is where narrated"
echo "compliance comes from (CLAUDE.md §6)."

if (( STRICT && over > 0 )); then
  echo "skill-budget: $over item(s) over budget" >&2
  exit 1
fi
exit 0
