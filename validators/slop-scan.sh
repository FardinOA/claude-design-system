#!/usr/bin/env bash
#
# slop-scan.sh — PostToolUse hook. Flags a co-occurring set of markers
# for a coherence check and hands the prompt back to the agent.
#
# Executable counterpart to 64-ai-aesthetic-detector §4.1: a grep script
# cannot tell an intentional, well-executed use of dark surfaces,
# gradients, glow, or glass from a default, unconsidered one — that
# distinction needs judgment this script doesn't have. So it does not
# assert genericness. It asks the agent to check: does each co-occurring
# marker have a defined role, controlled execution, and a coherent
# relationship to the rest of the system (63-design-territories §5.4)?
# If yes, there is nothing to fix — say so and move on. Gradients, glow,
# glassmorphism, dark themes, and saturated color are valid, neutral
# design tools; this hook exists to catch them arriving by default with
# no relationship to the product, not to penalize their use.
#
# This runs AFTER the write (PostToolUse cannot pre-empt one), so it does
# not block — it reports, and a non-zero exit feeds the prompt back to
# the agent to answer while the code is still fresh.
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
  echo "sudo-designer / 64-ai-aesthetic-detector: $count markers"
  echo "co-occur in $file — worth a coherence check, not a violation:"
  echo
  for c in "${hit[@]}"; do echo "  - $c"; done
  cat <<'EOF'

Each of these is a legitimate, neutral design tool. None is a defect by
itself, and this count is not a verdict — a grep script cannot tell an
intentional, well-executed atmospheric system from a default one; only
you can. Run 64-ai-aesthetic-detector §4.1 against each marker above:

  - Does it have a defined role (focus, depth, state, atmosphere)?
  - Is it applied consistently, with controlled, deliberate intensity?
  - Do its color relationships fit the rest of the palette
    (05-color-system §3, §6)?
  - Does it strengthen hierarchy/composition, or sit on top of it?

If every marker above answers yes — this is an intentional, coherent
system. Say so explicitly and continue; nothing needs to change.

If one or more answers no — that marker was reached for by default,
with no relationship to the product, or competes with the others for
attention with no shared logic (63-design-territories §5.4). Fix that
specific marker's role/consistency/relationships. A marker that fails
this because the underlying composition itself is generic (not just
one surface value) is the case that routes back to
63-design-territories, per 64-ai-aesthetic-detector §6.2 — not a
default response to this count.
EOF
} >&2

exit 2
