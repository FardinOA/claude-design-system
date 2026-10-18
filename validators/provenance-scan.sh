#!/usr/bin/env bash
#
# provenance-scan.sh — PostToolUse hook on the Product Intelligence
# artifacts (business-context.md, product-spec.md, experience-model.md,
# research outputs). Reports factual claims that carry no provenance.
#
# Why this exists. CLAUDE.md §6.1's Evidence Binding resolves a
# design-dna.md citation to a file and a section. It cannot tell whether
# the cited fact was supplied by the user or written by the same session
# that then cited it. tests/logs/09-repetition-log-2026-09-04.md records
# cold-start runs writing business-context.md from a three-sentence
# brief — audience, pain points, metrics, all invented — and then citing
# it as evidence. Every citation resolved. The evidence was fabricated one
# step upstream, and nothing in the chain could see it, because an
# invented fact and a supplied fact are written in the same sentence
# shape. That is a hallucination with a footnote.
#
# This makes provenance a property of the text rather than of the prose
# around it. Every factual claim carries one of:
#
#   [supplied]             the user or the brief said it
#   [source: <path|url>]   a file or page this session actually read
#   [assumed]              the session's own inference — a hypothesis
#   [unknown]              asked, no answer available
#
# An untagged claim is reported. An [assumed] claim must also appear in an
# "## Assumptions Register" stating what would verify it. Downstream,
# specificity-scan.sh rejects an Evidence Binding row that cites a
# section whose facts are [assumed] or untagged — so an assumption can
# never become a visual decision's evidence by being written confidently.
#
# Like slop-scan.sh this REPORTS, it does not assert: a script cannot
# know whether "40% of agencies" came from the user's brief. It can see
# that nothing says so. Fails open on infrastructure problems (CLAUDE.md
# §6).
#
# Usage:
#   validators/provenance-scan.sh --hook      (reads hook payload stdin)
#   validators/provenance-scan.sh <file>      (manual / CI)
#
# Exit codes:
#   0 — clean, or not a target file
#   1 — findings (manual / CI)
#   2 — findings, reported to the agent (hook)
#
# Tuning:
#   export SUDO_DESIGNER_SKIP_PROVENANCE_SCAN=1

set -uo pipefail

[[ "${SUDO_DESIGNER_SKIP_PROVENANCE_SCAN:-0}" == "1" ]] && exit 0

HOOK_MODE=0
TARGET=""
case "${1:-}" in
  --hook)
    HOOK_MODE=1
    command -v jq >/dev/null 2>&1 || exit 0
    payload=$(cat)
    TARGET=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || exit 0
    ;;
  -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") exit 0 ;;
  *) TARGET="$1" ;;
esac

[[ -n "$TARGET" && -f "$TARGET" ]] || exit 0

# --- Is this a provenance-bearing artifact? ---------------------------
# The plugin's own prose (templates, skills, references, tests, docs) is
# instruction, not a project's facts — never scanned.
case "$TARGET" in
  */templates/*|*/skills/*|*/references/*|*/tests/*|*/docs/*|*/business/*|*/node_modules/*) exit 0 ;;
esac
base=$(basename "$TARGET")
case "$base" in
  business-context.md|product-spec.md|experience-model.md|client-narrative.md) ;;
  journey-map*.md|pain-points*.md|*research*.md|*persona*.md|content-brief*.md|competitive*.md|positioning*.md) ;;
  *) exit 0 ;;
esac

TAG='\[(supplied|source:[^]]*|assumed|unknown)\]'

# Claim shapes. Each is the kind of sentence a research skill emits when
# it has data — and emits identically when it has none.
CLAIM_PCT='[0-9]+(\.[0-9]+)? ?%'
# Alternation, not a bracket expression: a multibyte symbol inside [...]
# is split into bytes under a non-UTF-8 locale, and "§" shares a byte
# with "৳" — which made "(§2)" read as a currency amount.
CLAIM_MONEY='((\$|€|£|₹|৳) ?[0-9]|[0-9]+ ?(USD|EUR|GBP|BDT|KRW|INR|k/quarter|k/month|/quarter|/month)\b)'
CLAIM_COUNT='\b[0-9]{2,}\+? (users|customers|sign-?ups|tickets|interviews|respondents|agencies|teams|sessions|demos|deals|clients|merchants|members|subscribers|companies|accounts|orders)\b'
CLAIM_VOICE='\b(users|customers|respondents|interviewees|participants|buyers|visitors|clients|agencies|teams|admins|operators) (say|said|report|reported|tell us|told us|want|need|expect|complain|struggle|prefer|asked?|abandon|churn|drop off)\b'
CLAIM_DATA='\b(per|according to|based on|from) (our |the |internal |recent |existing )?(analytics|support( tickets)?|surveys?|interviews?|research|usage data|session recordings?|heatmaps?|funnel data|churn data|nps|customer calls|sales calls|tickets)\b'
CLAIM_QUOTE='"[^"]{20,}" ?[—–-] ?[A-Z]'
CLAIM_SUPER='\b(top|biggest|primary|number one|#1|most common) (pain|complaint|objection|reason|blocker|driver)\b'

findings=0
report=""
add() { report+="$1"$'\n'; }

untagged=""
n_untagged=0
n_claims=0
in_fence=0
inherited=""
in_register=0
lineno=0
while IFS= read -r line || [[ -n "$line" ]]; do
  lineno=$((lineno + 1))
  case "$line" in
    '```'*) in_fence=$((1 - in_fence)); continue ;;
  esac
  (( in_fence )) && continue
  case "$line" in
    *'<!--'*) continue ;;
  esac
  # A heading, or an explicit "Provenance:" line, can tag everything
  # beneath it until the next heading.
  if grep -qE '^#{1,6} ' <<<"$line"; then
    if grep -qE "$TAG" <<<"$line"; then inherited="yes"; else inherited=""; fi
    # The Assumptions Register IS the list of assumptions; its rows are
    # tagged by being there.
    if grep -qiE 'Assumptions Register' <<<"$line"; then in_register=1; else in_register=0; fi
    continue
  fi
  (( in_register )) && continue
  if grep -qiE '^\s*\**provenance\**\s*:' <<<"$line"; then
    grep -qE "$TAG" <<<"$line" && inherited="yes"
    continue
  fi

  is_claim=0
  for pat in "$CLAIM_PCT" "$CLAIM_MONEY" "$CLAIM_COUNT" "$CLAIM_VOICE" "$CLAIM_DATA" "$CLAIM_QUOTE" "$CLAIM_SUPER"; do
    if grep -qiE "$pat" <<<"$line"; then is_claim=1; break; fi
  done
  (( is_claim )) || continue
  n_claims=$((n_claims + 1))

  if grep -qE "$TAG" <<<"$line" || [[ -n "$inherited" ]]; then continue; fi
  n_untagged=$((n_untagged + 1))
  if (( n_untagged <= 20 )); then
    trimmed="${line#"${line%%[![:space:]]*}"}"
    untagged+="    L$lineno: ${trimmed:0:140}"$'\n'
  fi
done < "$TARGET"

has_any_tag=0
grep -qE "$TAG" "$TARGET" && has_any_tag=1

if (( n_claims > 0 && has_any_tag == 0 )); then
  findings=$((findings + 1))
  add "## No provenance anywhere — $n_claims claim(s), 0 tags"
  add "  Every fact in this file reads as established, and a reader —"
  add "  human or validator — cannot tell which the user supplied and"
  add "  which this session wrote to fill the template. Tag each claim:"
  add "    [supplied]            the user / the brief said it"
  add "    [source: path-or-url] something this session actually read"
  add "    [assumed]             this session's inference"
  add "  A heading can carry the tag for everything beneath it."
  add ""
fi

if (( n_untagged > 0 && has_any_tag == 1 )); then
  findings=$((findings + n_untagged))
  add "## Untagged claims — $n_untagged of $n_claims"
  add ""
  add "$untagged"
  (( n_untagged > 20 )) && add "    … and $((n_untagged - 20)) more"
  add "  Each reads as a fact. Tag it, or rewrite it as the question it"
  add "  actually is."
  add ""
fi

if grep -qE '\[assumed\]' "$TARGET" && ! grep -qiE '^#{1,6} .*Assumptions Register' "$TARGET"; then
  findings=$((findings + 1))
  add "## [assumed] claims with no Assumptions Register"
  add "  List every [assumed] claim under '## Assumptions Register' with"
  add "  what would verify it (a question to the user, a file, a metric)."
  add "  This is where the user contests what the session guessed."
  add ""
fi

(( findings > 0 )) || exit 0

{
  echo "sudo-designer / provenance-scan: $findings finding(s) in $TARGET"
  echo
  printf '%s' "$report"
  echo "Scope: a claim without provenance is an assumption wearing a fact's"
  echo "sentence shape. This script cannot tell which claims are true; it"
  echo "can see which ones say where they came from. An [assumed] claim is"
  echo "a hypothesis — it may shape a question to the user, never a row in"
  echo "design-dna.md's Evidence Binding table (specificity-scan.sh rejects"
  echo "that citation). Do not clear this by deleting the tag."
} >&2

[[ "$HOOK_MODE" == "1" ]] && exit 2
exit 1
