#!/usr/bin/env bash
#
# slop-scan.sh — PostToolUse hook. Scores written UI code for the
# generic-AI-aesthetic signature and hands the finding back to the agent.
#
# Executable counterpart to 64-ai-aesthetic-detector. It follows that
# skill's central rule: score pattern COMBINATIONS, never single elements
# in isolation. One gradient is a design choice. Dark surface + violet
# gradient + blur glow + glass card + pill badge is the trained-in
# default that every generative system converges on, and it is what
# CLAUDE.md §1.4 exists to prevent.
#
# This runs AFTER the write (PostToolUse cannot pre-empt one), so it does
# not block — it reports, and a non-zero exit feeds the finding back to
# the agent to act on while the code is still fresh.
#
# Usage (wired via hooks/hooks.json, reads the hook payload on stdin):
#   validators/slop-scan.sh
#
# Exit codes:
#   0 — below threshold, or not a design surface
#   2 — generic-aesthetic combination detected, reported to the agent
#
# Tuning:
#   export SUDO_DESIGNER_SLOP_THRESHOLD=4   (default 3 clusters)
#   export SUDO_DESIGNER_SKIP_SLOP_SCAN=1   (off for this session)

set -uo pipefail

payload=$(cat)

# Fail open on infrastructure problems — see design-dna-gate.sh.
command -v jq >/dev/null 2>&1 || exit 0

[[ "${SUDO_DESIGNER_SKIP_SLOP_SCAN:-0}" == "1" ]] && exit 0

file=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || exit 0

# Write puts the body in .content; Edit puts it in .new_string.
body=$(jq -r '.tool_input.content // .tool_input.new_string // ""' \
  <<<"$payload" 2>/dev/null) || exit 0

[[ -n "$file" && -n "$body" ]] || exit 0

case "$file" in
  *.tsx|*.jsx|*.vue|*.svelte|*.astro|*.css|*.scss|*.sass) ;;
  *) exit 0 ;;
esac
case "$file" in
  */node_modules/*|*.test.*|*.spec.*|*.stories.*) exit 0 ;;
esac

THRESHOLD="${SUDO_DESIGNER_SLOP_THRESHOLD:-3}"

hit=()

has() { grep -qiE "$1" <<<"$body"; }

# --- The clusters ----------------------------------------------------
# Each is individually legitimate. The signature is their co-occurrence.

has 'bg-(slate|gray|zinc|neutral|stone)-(9[0-9]{2})|bg-black|background:\s*#0[0-9a-f]{2,5}\b' \
  && hit+=("dark surface")

has 'from-(purple|violet|indigo|blue|fuchsia)-|via-(purple|violet|indigo)-|to-(purple|violet|indigo|blue)-|bg-gradient-to-|linear-gradient\(' \
  && hit+=("cool/violet gradient")

has 'blur-(2xl|3xl)|shadow-\[0_0_|drop-shadow-\[0_0|box-shadow:[^;]*0 0 [0-9]+px' \
  && hit+=("glow / bloom")

has 'backdrop-blur|backdrop-filter|bg-white/(5|10|20)\b|bg-black/(20|30|40)\b' \
  && hit+=("glassmorphism")

has 'rounded-full[^"]*\b(border|bg-)[^"]*"[^>]*>\s*[A-Z]|badge|eyebrow|pill' \
  && hit+=("pill badge / eyebrow")

# File-scope, not same-string: the centering and the display size
# routinely sit on different elements (wrapper vs. the h1 itself).
has 'text-center' && has 'text-(5|6|7|8|9)xl' \
  && hit+=("giant centered hero")

# Either key order — initial={{ opacity: 0, y: 24 }} is as common as
# initial={{ y: 24, opacity: 0 }}.
has 'translate-y-(4|6|8|10|12)[^"]*opacity-0|opacity-0[^"]*translate-y-|initial=\{\{[^}]*\by:\s*-?[0-9]+[^}]*\bopacity:\s*0|initial=\{\{[^}]*\bopacity:\s*0[^}]*\by:\s*-?[0-9]+' \
  && hit+=("fade-up-only motion")

count=${#hit[@]}
(( count >= THRESHOLD )) || exit 0

# --- Report ----------------------------------------------------------
{
  echo "sudo-designer / 64-ai-aesthetic-detector: generic-aesthetic"
  echo "combination detected in $file — $count co-occurring clusters:"
  echo
  for c in "${hit[@]}"; do echo "  - $c"; done
  cat <<'EOF'

Any one of these is a legitimate choice. Together they are the
trained-in default for "premium tech product" that this framework
exists to prevent (CLAUDE.md §1.4, 63-design-territories §5) — the
one every generative system converges on regardless of what the actual
product, audience, or content calls for.

Do NOT resolve this by adjusting a hue, a radius, or a font on the same
structure. Per 64-ai-aesthetic-detector §6.2 and CLAUDE.md §2, a
surface patch leaves the same structural signature and fails re-check.

Required response — one of:

  a. Point to the clause in design-dna.md that made each of these a
     stated, product-specific decision. If they trace to a real
     selected territory, they earn their place; say which clause.
  b. Return to 63-design-territories: select a different territory that
     already survived exploration, or generate a genuinely new one,
     then rebuild this surface against the re-selected design-dna.md.

If (a), state it explicitly rather than silently continuing — the whole
point of this check is that "it was intentional" gets said out loud and
checked, not assumed.
EOF
} >&2

exit 2
