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
# Four independent marker groups, counted separately because they are
# different failure modes and mixing them produces incoherent reports
# (a cream canvas and a near-black one cannot both be the same finding):
#
#   A. atmospheric   — 64 §4 Cluster 1's dark/gradient/glow/glass set
#   B. chrome        — 64 §4 Cluster 8's micro-tells, which survive a
#                      territory change and are the one group whose fix
#                      is genuinely local
#   C. convergence   — 64 §4 Cluster 5's specific palette pairing, the
#                      one this framework itself was measured producing
#                      (tests/logs/09-repetition-log-2026-09-04.md)
#   D. default type  — a leak, not a cluster: Inter / Roboto / Open Sans
#                      / system-ui as the primary family, 04-typography
#                      §4.7's ban. One marker is enough.
#   E. iconic        — 64 §4 Cluster 9's greppable members: emoji in
#                      markup (2+ occurrences) and the icon-in-a-tinted-
#                      square tile repeated 3+ times. Mascots and abstract
#                      3D shapes cannot be seen from source; the judge
#                      scores those on the render. Needs perl for the
#                      Unicode match; without it this group is skipped.
#
# Tuning:
#   export SUDO_DESIGNER_SLOP_THRESHOLD=4   (default 3, group A)
#   export SUDO_DESIGNER_CHROME_THRESHOLD=4 (default 3, group B)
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
CHROME_THRESHOLD="${SUDO_DESIGNER_CHROME_THRESHOLD:-3}"

hit=()
chrome=()
conv=()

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

# --- Group B: chrome (64 §4 Cluster 8) -------------------------------
# Micro-decisions that appear whatever the visual direction is, which is
# why a territory change does not remove them. Each is legitimate when it
# encodes something; the signature is several of them at once, none of
# them carrying information.

has 'uppercase[^"]*tracking-(wide|wider|widest)|tracking-(wide|wider|widest)[^"]*uppercase|text-transform:\s*uppercase[^};]*letter-spacing' \
  && chrome+=("tracked-out all-caps micro-label")

has '·|&middot;|&#183;' \
  && chrome+=("middle-dot meta string (A · B · C)")

has '[A-Z]{3,}\s+(—|&mdash;)\s+[a-z]' \
  && chrome+=("WORD — fragment label")

has '#0[bB]0[bB]0[bB]|#111\b|#0[aA]0[aA]0[aA]|#0[fF]0[fF]0[fF]' \
  && chrome+=("tinted near-black standing in for a decided canvas value")

has 'font-mono[^"]*text-(xs|sm)\b|text-(xs|sm)[^"]*font-mono|font-family:[^;]*mono[^}]*font-size:\s*(1[0-3]px|0\.[5-8][0-9]*rem)' \
  && chrome+=("monospace on small labels")

has '(→|&rarr;|&#8594;)\s*(<|\{|"|'"'"')' \
  && chrome+=("arrow appended to link/button text")

has '>\s*0[1-9]\s*<|content:\s*"0[1-9]"|"0[1-9]"\s*[,}]' \
  && chrome+=("01 / 02 / 03 numbered markers")

# --- Group C: documented convergence (64 §4 Cluster 5) ---------------
# The one pairing this plugin has measured itself producing. Two of the
# three is the signature; #D97757 is also Anthropic's own interaction
# accent, so it reads as a tell twice over.

# Hex neighbourhoods, or the same bands written as oklch — the
# 2026-09-05 regression wrote every value in oklch (L 96-97 / H 85
# canvas, H 32-34 accent), which the hex patterns alone never see.
{ has '#[fF]4[fF]1[eE][aA]|#[fF][4-9][fF][0-6][eE][0-9a-fA-F]|#[fF][5-9][eE][8-9c-fC-F][dD][0-9a-fA-F]' \
  || has 'oklch\(9[4-9](\.[0-9]+)?%? +0?\.0[0-2][0-9]* +(5[5-9]|[6-8][0-9]|9[0-5])(\.[0-9]+)?\)'; } \
  && conv+=("warm cream / paper canvas (hex neighbourhood or oklch L>=94 C<=.02 H55-95)")

{ has '#[dD]97757|#[dD]9[78][0-9a-fA-F]{3}|#[cC][89][5-7][0-9a-fA-F]{3}' \
  || has 'oklch\([3-6][0-9](\.[0-9]+)?%? +0?\.(09|[1-2][0-9])[0-9]* +(1[5-9]|[2-4][0-9]|50)(\.[0-9]+)?\)'; } \
  && conv+=("terracotta / seal-red accent (hex neighbourhood or oklch H15-50 C>=.09)")

has 'font-serif' && has 'text-(5|6|7|8|9)xl' \
  && conv+=("high-contrast serif at display scale")

# --- D. default typeface — a leak, not a cluster -------------------------
# Only the PRIMARY family is matched: `"Fraunces", system-ui, sans-serif`
# is a chosen face with a correct fallback and is not a finding.
font=()
has 'font-family:[[:space:]]*["'"'"']?(Inter|Roboto|Open Sans)["'"'"']?[[:space:]]*[,;]' \
  && font+=("font-family beginning with Inter / Roboto / Open Sans")
has 'font-family:[[:space:]]*(system-ui|-apple-system)[[:space:]]*[,;]' \
  && font+=("system-ui / -apple-system as the primary family")
has '[-][-]font-(sans|serif|display|body|heading|text):[[:space:]]*["'"'"']?(Inter|Roboto|Open Sans|system-ui)' \
  && font+=("Tailwind v4 @theme font variable set to a default")
has 'next/font/google' && has '\b(Inter|Roboto|Open_Sans)\(' \
  && font+=("next/font/google import of Inter / Roboto / Open Sans")

# --- E. iconic (64 §4 Cluster 9) -----------------------------------------
# Emoji: the pictographic planes plus the handful of BMP symbols that
# ship as emoji in practice (sparkles, lightning, star, check/cross
# marks, heart). Plain typographic marks
# (arrows, middle dot, ✓ U+2713) are not counted here.
emoji_count=0
if command -v perl >/dev/null 2>&1; then
  emoji_count=$(printf '%s' "$body" | perl -CSD -ne '
    $n += () = /[\x{1F300}-\x{1FAFF}\x{2728}\x{26A1}\x{2B50}\x{2705}\x{274C}\x{2764}]/g;
    END { print $n + 0 }' 2>/dev/null) || emoji_count=0
fi
# Icon tile: a small fixed square, rounded, with a fill, in one class
# string. Three in one file is a repeated feature-card tile.
tile_count=$(grep -oE 'class(Name)?="[^"]*\b(size|w)-(8|9|10|11|12|14)\b[^"]*\brounded(-[a-z0-9]+)?\b[^"]*\bbg-[a-z]+-(50|100|[0-9]{3}/(5|10|15|20))\b[^"]*"' \
  <<<"$body" 2>/dev/null | wc -l | tr -d ' ')
iconic=()
(( emoji_count >= 2 )) && iconic+=("$emoji_count emoji in markup")
(( tile_count >= 3 )) && iconic+=("icon-in-tinted-square tile x$tile_count")

count=${#hit[@]}
chrome_count=${#chrome[@]}
conv_count=${#conv[@]}

font_count=${#font[@]}
iconic_count=${#iconic[@]}

(( count >= THRESHOLD )) || (( chrome_count >= CHROME_THRESHOLD )) \
  || (( conv_count >= 2 )) || (( font_count >= 1 )) \
  || (( iconic_count >= 1 )) || exit 0

# --- Report ----------------------------------------------------------
{
  echo "sudo-designer / 64-ai-aesthetic-detector — coherence check on"
  echo "$file. None of the following is a verdict:"
  echo

  if (( count >= THRESHOLD )); then
    echo "GROUP A · atmospheric ($count markers, 64 §4 Cluster 1):"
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
    echo
  fi

  if (( chrome_count >= CHROME_THRESHOLD )); then
    echo "GROUP B · chrome ($chrome_count markers, 64 §4 Cluster 8):"
    for c in "${chrome[@]}"; do echo "  - $c"; done
    cat <<'EOF'

These are the micro-decisions that survive a change of visual
direction, which is why they are counted apart from Group A. Each is
correct when it encodes something — mono where columns line up,
numbers where the content really is a sequence, an all-caps label where
the heading genuinely needed a category.

Run Cluster 8's strip test rather than judging them one at a time:
remove every marker above and re-read the surface. If nothing about how
it reads changed, that is the finding — none of them was carrying
information, and removing them is the whole fix. If something was lost,
those members were doing a job; say which, and continue.

This group does NOT route back to 63-design-territories on its own
(64-ai-aesthetic-detector §6.1) — chrome is the one case where the
surface really was the problem.
EOF
    echo
  fi

  if (( conv_count >= 2 )); then
    echo "GROUP C · documented convergence ($conv_count of 3, 64 §4 Cluster 5):"
    for c in "${conv[@]}"; do echo "  - $c"; done
    cat <<'EOF'

This specific pairing is the one this framework has been measured
producing from its own worked examples: tests/logs/09-repetition-log-
2026-09-04.md recorded 5/5 cold-start runs landing on it, traced in
tests/example-leakage-report.md to four skill demonstrations. The
terracotta value is also Anthropic's own interaction accent.

So this is not the category-default question Group A asks. It is
CLAUDE.md §8.2's: would these values still have been chosen if the
skill examples were hidden, and does the evidence behind them rule out
the alternatives rather than merely permit this one? A product whose
own materials, brand, or content genuinely point at warm paper keeps
it and says so, citing the design-dna.md row. Anything else is example
convergence, and the fix is at 63-design-territories, not here.
EOF
    echo
  fi

  if (( font_count >= 1 )); then
    echo "GROUP D · default typeface ($font_count, 04-typography §4.7 / §5):"
    for c in "${font[@]}"; do echo "  - $c"; done
    cat <<'EOF'

This is a leak, not a cluster, so one marker is enough. 04-typography
§5A selects a Display + Text pair by anatomy, from
references/knowledge/fonts/google-fonts.csv against the brief, with the
reason recorded in design-dna.md's Typography Philosophy. Inter, Roboto,
Open Sans or a system-ui stack as the PRIMARY family is the trained-in
default arriving by omission — the typographic form of the generic hero.
system-ui after a chosen family, as a fallback, is correct and is not
matched here. If this family was selected through §5A and the DNA says
why, say so and continue; otherwise run §5A now, before more surfaces
inherit the stack.
EOF
    echo
  fi

  if (( iconic_count >= 1 )); then
    echo "GROUP E · iconic ($iconic_count, 64 §4 Cluster 9):"
    for c in "${iconic[@]}"; do echo "  - $c"; done
    cat <<'EOF'

These usually stand in for imagery nobody sourced. Check each against
design-dna.md's Imagery Sources table. Emoji that are the product's own
content (a chat transcript, a reaction picker) are not findings; say so
and continue. Emoji in chrome (bullets, section markers, buttons) are a
local fix: remove them, or use the product's icon set (07-iconography).
A repeated icon tile in place of a sourced picture of the product is
not fixed by changing icon sets. It goes back to 45-art-director and
the Imagery Sources table.
EOF
    echo
  fi
} >&2

exit 2
