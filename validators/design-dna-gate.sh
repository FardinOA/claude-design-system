#!/usr/bin/env bash
#
# design-dna-gate.sh — PreToolUse hook. Blocks the creation of a design
# surface before a visual direction has actually been chosen.
#
# This is the executable counterpart to CLAUDE.md §1.4 and
# 63-design-territories: the rule that no UI exists before Visual
# Territories have been explored and a binding design-dna.md produced.
# That rule was previously prose only, which meant it was advisory —
# a generation pass could narrate compliance ("selected Territory B")
# and still emit a trained-in default. A hook cannot be narrated past.
#
# Fires on: Write (new design surface only). Edit is deliberately exempt
# — fixing an existing component is not the failure mode this catches,
# and gating it would make the hook annoying enough to get disabled.
#
# Usage (wired via hooks/hooks.json, reads the hook payload on stdin):
#   validators/design-dna-gate.sh
#
# Exit codes:
#   0 — allow (not a design surface, DNA present, or gate waived)
#   2 — block, with the reason fed back to the agent
#
# Escape hatches, for work that legitimately isn't design-led:
#   touch .no-design-dna          (per project)
#   export SUDO_DESIGNER_SKIP_DNA_GATE=1   (per session)

set -uo pipefail

payload=$(cat)

# Fail OPEN on any infrastructure problem. A hook that blocks work for
# its own reasons rather than the design system's teaches the user to
# turn it off, and a disabled hook enforces nothing.
command -v jq >/dev/null 2>&1 || exit 0

tool=$(jq -r '.tool_name // ""'            <<<"$payload" 2>/dev/null) || exit 0
file=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || exit 0
cwd=$(jq  -r '.cwd // "."'                 <<<"$payload" 2>/dev/null) || exit 0

[[ "$tool" == "Write" ]] || exit 0
[[ -n "$file" ]]         || exit 0

# --- Waivers ---------------------------------------------------------
# The project is the one the FILE lives in, not the session's working
# directory: a session opened in one folder can write into another
# project, and searching the session folder blocks a project whose DNA
# exists. Walk up from the file to the nearest package.json or .git.
root=""
d=$(dirname "$file")
while [[ -n "$d" && "$d" != "/" ]]; do
  if [[ -f "$d/package.json" || -d "$d/.git" ]]; then root="$d"; break; fi
  d=$(dirname "$d")
done
[[ -z "$root" ]] && root="$cwd"

[[ "${SUDO_DESIGNER_SKIP_DNA_GATE:-0}" == "1" ]] && exit 0
[[ -f "$root/.no-design-dna" || -f "$cwd/.no-design-dna" ]] && exit 0

# --- Is this a design surface? ---------------------------------------
# Extension-led, so a util/test/config file never trips the gate.
case "$file" in
  *.tsx|*.jsx|*.vue|*.svelte|*.astro|*.css|*.scss|*.sass) ;;
  *) exit 0 ;;
esac

# Not a design surface even with a matching extension.
case "$file" in
  */node_modules/*|*/.next/*|*/dist/*|*/build/*) exit 0 ;;
  *.test.*|*.spec.*|*.stories.*|*.config.*)      exit 0 ;;
  *globals.css|*reset.css|*tailwind.css)         exit 0 ;;
esac

# --- Has a visual direction actually been chosen? --------------------
# design-dna.md is the binding contract (templates/design-dna-template.md).
# Accept it anywhere shallow — projects organize docs differently.
if find "$root" -maxdepth 3 -name 'design-dna.md' \
     -not -path '*/node_modules/*' -not -path '*/.git/*' \
     2>/dev/null | grep -q .; then
  exit 0
fi

# --- Block -----------------------------------------------------------
cat >&2 <<EOF
BLOCKED by sudo-designer: no design-dna.md exists in this project.

You are about to create a design surface ($file) before a visual
direction has been chosen. Per CLAUDE.md §1.4, UI does not precede
Visual Territories — and per §2, "premium"/"modern"/"clean" are outcome
descriptors, not visual recipes. Writing components now means reaching
for the trained-in default (dark surface + gradient + glow + glass +
pill) and reverse-justifying it afterward.

Required before this file can be written:

  1. Run 63-design-territories — generate at least 3 GENUINELY divergent
     territories (diverging on light/dark, warm/cool, editorial/
     technical, dense/spacious, geometric/organic — not three palettes
     of one idea, per that skill's §6.1 fake-diversity check).
  2. Score them, run the Anti-Bias Check (§6.3 — dark is not free,
     light is not penalized), and select one with stated reasons.
  3. Write design-dna.md from templates/design-dna-template.md.
     It is binding from that point on (DESIGN DNA CONFLICT, never a
     silent reinterpretation).

/experience-design runs the full front half of this end to end.

If this surface genuinely isn't design-led (a utility page, a spike,
an inherited file), waive the gate deliberately rather than working
around it: touch .no-design-dna
EOF

exit 2
