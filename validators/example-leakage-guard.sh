#!/usr/bin/env bash
#
# example-leakage-guard.sh — PostToolUse hook on design-dna.md /
# design-territories.md, plus a manual/CI mode.
#
# Why this exists. CLAUDE.md §6.1 explains why Evidence Binding is the
# load-bearing check: a rule that constrains prose can always be
# satisfied by writing more prose. This validator closes the next gap
# down. A design decision can cite a real, resolvable input and still be
# an answer copied out of a skill file's worked example — the citation
# resolves, the reasoning reads as specific, and the decision was
# nevertheless pre-made.
#
# That is not hypothetical. tests/logs/09-repetition-log-2026-09-04.md
# recorded 5/5 cold-start runs converging on the same canvas, the same
# accent strategy, and font families named in 04-typography's own tables.
# tests/example-leakage-report.md traces each one to a specific line in a
# specific skill.
#
# Two checks, because exact matching alone is evadable — a skill example
# at hue 75 reappearing at hue 72 is the same decision:
#
#   A. Literal Leakage Check   — exact/near values, font families, and
#                                phrases that appear in skills/
#   B. Example Gravity Check   — the output belongs to the same
#                                conceptual cluster as a worked example,
#                                in different words
#
# Like slop-scan.sh, this REPORTS rather than asserts. A script cannot
# tell evidence convergence (the product genuinely constrains the answer)
# from example convergence (a skill supplied the answer in advance) —
# that distinction is CLAUDE.md §8's, and it needs judgment. So this
# hands back the question, with the specific overlap named.
#
# Usage:
#   validators/example-leakage-guard.sh --hook      (reads payload stdin)
#   validators/example-leakage-guard.sh <file>      (manual / CI)
#
# Exit codes:
#   0 — nothing flagged, or not a target file
#   2 — overlap found, reported to the agent
#
# Tuning:
#   export SUDO_DESIGNER_SKIP_LEAKAGE_GUARD=1   (off for this session)
#   export SUDO_DESIGNER_GRAVITY_THRESHOLD=3    (default 3 dimensions)

set -uo pipefail

[[ "${SUDO_DESIGNER_SKIP_LEAKAGE_GUARD:-0}" == "1" ]] && exit 0

ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
SKILLS="$ROOT/skills"
FONTS_CSV="$ROOT/references/knowledge/fonts/google-fonts.csv"
THRESHOLD="${SUDO_DESIGNER_GRAVITY_THRESHOLD:-3}"

# --- Input -----------------------------------------------------------

file=""
if [[ "${1:-}" == "--hook" ]]; then
  command -v jq >/dev/null 2>&1 || exit 0          # fail open, per §6
  payload=$(cat)
  file=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || exit 0
else
  file="${1:-}"
fi

[[ -n "$file" && -f "$file" ]] || exit 0
[[ -d "$SKILLS" ]] || exit 0                        # fail open

case "$(basename "$file")" in
  design-dna.md|design-territories.md) ;;
  *) exit 0 ;;
esac

body=$(cat "$file" 2>/dev/null) || exit 0
[[ -n "$body" ]] || exit 0

findings=()

# --- Check A: Literal Leakage ----------------------------------------
# Compares against what is actually in skills/ right now, so the check
# stays correct as the skills are edited — nothing is hardcoded.

# A1. OKLCH values, with numeric proximity. An example at L 97.5 / H 75
# reappearing at L 97.5 / H 72 is the same decision wearing a different
# number, so lightness within 1.5 and hue within 8 counts as a hit.
# One awk pass over both sets — the pairwise compare is O(n·m) and this
# runs inside a hook budget.
skill_f=$(mktemp) && dna_f=$(mktemp) || { skill_f=""; dna_f=""; }
if [[ -n "$skill_f" && -n "$dna_f" ]]; then
  grep -rhoE 'oklch\([0-9.]+%? +[0-9.]+ +[0-9.]+\)' "$SKILLS" 2>/dev/null \
    | sort -u > "$skill_f"
  grep -oE 'oklch\([0-9.]+%? +[0-9.]+ +[0-9.]+\)' <<<"$body" \
    | sort -u > "$dna_f"
  if [[ -s "$skill_f" && -s "$dna_f" ]]; then
    while IFS= read -r line; do
      [[ -n "$line" ]] && findings+=("LITERAL · color · $line")
    done <<<"$(awk '
      function num(s) { gsub(/oklch\(|%|\)/, "", s); return s }
      NR == FNR { S[++ns] = $0; next }
      {
        split(num($0), d, " ")
        for (j = 1; j <= ns; j++) {
          split(num(S[j]), s, " ")
          dl = d[1] - s[1]; if (dl < 0) dl = -dl
          dh = d[3] - s[3]; if (dh < 0) dh = -dh
          if (dl <= 1.5 && dh <= 8) {
            print $0 " is within rounding distance of " S[j] ", which appears in a skill file"
            break
          }
        }
      }' "$skill_f" "$dna_f")"
  fi
  rm -f "$skill_f" "$dna_f"
fi

# A2. Exact hex reuse.
while IFS= read -r hx; do
  [[ -n "$hx" ]] || continue
  grep -rqiF -- "$hx" "$SKILLS" 2>/dev/null && \
    findings+=("LITERAL · color · $hx appears verbatim in a skill file")
done <<<"$(grep -ohE '#[0-9A-Fa-f]{6}\b' <<<"$body" | sort -u)"

# A3. Font families named in this DNA that are ALSO named in skills/.
# The catalog supplies the vocabulary so no family list is hardcoded
# here; multi-word or ≥6-char names only, to avoid matching English.
if [[ -f "$FONTS_CSV" ]]; then
  fam_list=$(mktemp) || fam_list=""
  if [[ -n "$fam_list" ]]; then
    awk -F, 'NR>1 {print $1}' "$FONTS_CSV" 2>/dev/null \
      | grep -E '^[A-Z][A-Za-z0-9 ]{5,}$' | sort -u > "$fam_list"
    # One pass to find which families this DNA names, rather than one
    # grep per catalog row (1900 subprocesses blew the hook budget).
    # Many catalog families are also ordinary English words a design
    # document uses innocently — Ledger, Bitter, Cookie, Convergence,
    # Arsenal. A single-word family therefore only counts when it sits
    # on a line that is actually talking about type; multi-word names
    # ("Space Grotesk") are unambiguous enough to count on their own.
    typo_ctx='font|typeface|type face|display|text face|serif|sans|mono|pairing|typograph|weight|family|setting|headline|heading|body copy|letterform|grotesque|slab|set in|x-height|aperture'
    while IFS= read -r fam; do
      [[ -n "$fam" ]] || continue
      if [[ "$fam" != *" "* ]]; then
        # Proximity, not just same-line: the type keyword must sit within
        # ~40 characters and inside the same sentence. "Ledger metaphor
        # throughout. Editorial serif display." must not count, while
        # "Display typeface: Ledger" must.
        grep -qiE "(${typo_ctx})[^.!?]{0,40}${fam}|${fam}[^.!?]{0,40}(${typo_ctx})" \
          <<<"$body" || continue
      fi
      grep -rqF -- "$fam" "$SKILLS" 2>/dev/null && \
        findings+=("LITERAL · type · \"$fam\" is named in a skill file — 04-typography §5A.2 quarantines skill-named families from candidate generation")
    done <<<"$(grep -oFf "$fam_list" <<<"$body" 2>/dev/null | sort -u)"
    rm -f "$fam_list"
  fi
fi

# A4. Distinctive phrases. Reasoning vocabulary lifted wholesale is the
# tell that the reasoning was lifted too.
for phrase in "temperature contrast" "compressed tonal range" \
              "asymmetric weighted composition" "single contrast mechanism" \
              "workshop ledger" "showroom concrete" "timber & ink"; do
  grep -qiF -- "$phrase" <<<"$body" || continue
  grep -rqiF -- "$phrase" "$SKILLS" 2>/dev/null && \
    findings+=("LITERAL · phrase · \"$phrase\" is skill-example vocabulary")
done

# --- Check B: Example Gravity ----------------------------------------
# Dimension-level conceptual overlap, in different words. Clusters are
# declared here rather than derived, because "same idea, other words" is
# not greppable from the source. Add a cluster whenever a rerun of
# tests/benchmark-prompts/09 surfaces a new recurring shape — and accept
# that every cluster added here certifies its complement. The check that
# does not is 63-design-territories §5.5's Attractor Declaration, which
# specificity-scan.sh enforces; this guard is the enumerated half.

# Bash 3.2 (macOS default) errors on "${arr[@]}" when the array is empty
# under `set -u`, so every expansion here is written defensively.
gravity_report() {
  local name="$1"; shift
  local count=$#
  (( count >= THRESHOLD )) || return 0
  local joined
  joined=$(printf '%s; ' "$@"); joined=${joined%; }
  findings+=("GRAVITY · $count dimensions match the \"$name\" example cluster: $joined")
}

# Numeric bands, so a value rewritten by a few degrees still counts.
# The 2026-09-05 regression put 5/5 canvases at L 96.4–97.2 / H 85 and
# 4/5 accents at H 32–34 — none of which any text pattern names.
band_paper=0; band_seal=0; band_dark=0; band_violet=0
while read -r L C H; do
  [[ -n "${L:-}" && -n "${C:-}" && -n "${H:-}" ]] || continue
  awk -v l="$L" -v c="$C" -v h="$H" 'BEGIN{exit !(l>=94 && c<=0.02 && h>=55 && h<=95)}' && band_paper=1
  awk -v l="$L" -v c="$C" -v h="$H" 'BEGIN{exit !(l>=35 && l<=65 && c>=0.09 && h>=15 && h<=50)}' && band_seal=1
  awk -v l="$L" 'BEGIN{exit !(l<=22)}' && band_dark=1
  awk -v c="$C" -v h="$H" 'BEGIN{exit !(c>=0.08 && h>=255 && h<=310)}' && band_violet=1
done <<<"$(grep -oE 'oklch\([0-9.]+%? +[0-9.]+ +[0-9.]+\)' <<<"$body" | sed -E 's/oklch\(//; s/%//; s/\)//')"

m=()
grep -qiE 'warm (paper|ivory|off-white|neutral)|paper-like canvas|ivory canvas|paper surface' <<<"$body" \
  && m+=("canvas character: warm paper")
(( band_paper )) \
  && m+=("numeric: a canvas value sits in the warm-paper band (L>=94, C<=0.02, H55-95)")
grep -qiE 'cool accent|temperature contrast|warm canvas.*cool|cool.*against.*warm' <<<"$body" \
  && m+=("accent relationship: warm field / cool accent")
grep -qiE 'ledger|manifest|document metaphor|record book|dossier|paper association' <<<"$body" \
  && m+=("metaphor: document/ledger")
grep -qiE 'editorial serif|oldstyle serif|transitional serif|editorial display' <<<"$body" \
  && m+=("typography: editorial serif display")
grep -qiE 'no gradient|without gradient|flat surfaces|restrained.*no (glow|glass)|minimal effects' <<<"$body" \
  && m+=("effects: deliberate absence")
grep -qiE 'asymmetric split|off-center focal|two-column split hero|left copy.*right' <<<"$body" \
  && m+=("composition: asymmetric split")
gravity_report "warm-paper editorial" ${m[@]+"${m[@]}"}

# The shape the 2026-09-05 regression converged on, in its own
# vocabulary — the editorial cluster above missed it (it scored 2 of
# the 3 needed on that run's wording), which is how five identical
# designs passed. Measured, not guessed: every pattern here is a word
# that appeared in 3+ of those 5 runs.
m=()
grep -qiE 'warm (bond[- ]|manila[- ]|ivory )?paper|bond paper|manila|warm ivory|paper (canvas|surface|field)|paper-like' <<<"$body" \
  && m+=("canvas: warm paper")
(( band_paper )) \
  && m+=("numeric: canvas in the warm-paper band")
grep -qiE '\b(seal|stamp|dojang|cinnabar|vermilion|red[- ]oxide|rust|terracotta|oxidi[sz]ed)\b' <<<"$body" \
  && m+=("accent: seal / stamp / terracotta red")
(( band_seal )) \
  && m+=("numeric: accent in the seal band (H15-50, C>=0.09)")
grep -qiE '\b(ledger|manifest|counterfoil|specimen|dossier|record (book|system|hero)|line-record|order[- ]record|issued (line|record|phone))\b' <<<"$body" \
  && m+=("motif: document / record artifact")
grep -qiE 'hairline|rule weights?|ruled[- ](grid|paper)|rules? (for|as|carry) (depth|elevation|separation)|no (internal )?light source|elevation by rules|depth from (three )?rule' <<<"$body" \
  && m+=("depth: rules instead of shadow")
grep -qiE 'mono(space)? (scoped|for (codes|references|ids|reference marks))|reference marks|field[- ]label column|label[- ]rail' <<<"$body" \
  && m+=("type: scoped mono for references")
grep -qiE 'colophon|ledger (footer|spine|rail)|numbered field|0?1(–|-)0?9\b' <<<"$body" \
  && m+=("chrome: colophon / ledger rail / numbered fields")
grep -qiE 'at document scale|full-bleed.*(record|specimen|board|manifest)|bleeding off|flush into|cropped by the (right )?viewport' <<<"$body" \
  && m+=("hero: record artifact at document scale, full-bleed")
gravity_report "warm-paper record / ledger (the 2026-09-05 regression shape)" ${m[@]+"${m[@]}"}

m=()
grep -qiE 'dark (navy|canvas|surface|background)|near-black|deep charcoal background' <<<"$body" \
  && m+=("canvas character: dark")
(( band_dark )) \
  && m+=("numeric: a canvas value at L<=22")
(( band_violet )) \
  && m+=("numeric: an accent in the violet/indigo band (H255-310, C>=0.08)")
grep -qiE 'gradient|violet|purple|indigo' <<<"$body" \
  && m+=("accent relationship: cool gradient")
grep -qiE 'glow|bloom|halo|luminous orb|blob' <<<"$body" \
  && m+=("effects: glow")
grep -qiE 'glass|glassmorph|backdrop blur|frosted' <<<"$body" \
  && m+=("surface: glass")
grep -qiE 'centered hero|center-aligned hero|giant.*headline.*centered' <<<"$body" \
  && m+=("composition: centered hero")
grep -qiE 'floating (dashboard|product|app) (mockup|screenshot)|product mockup floating' <<<"$body" \
  && m+=("imagery: floating mockup")
gravity_report "dark-SaaS generic" ${m[@]+"${m[@]}"}

# --- Report ----------------------------------------------------------

(( ${#findings[@]} > 0 )) || exit 0

{
  echo "sudo-designer / example-leakage-guard: $(basename "$file")"
  echo
  for f in ${findings[@]+"${findings[@]}"}; do echo "  - $f"; done
  cat <<'EOF'

This is a question, not a verdict. Overlap with a skill's examples is
not automatically wrong — CLAUDE.md §8 distinguishes two cases, and only
you can tell them apart:

  EVIDENCE CONVERGENCE — the product, brand, or a hard constraint
  genuinely forces this answer. Legitimate. Keep it.

  EXAMPLE CONVERGENCE — a skill's worked example supplied the answer,
  and the justification was written afterward to fit. Not legitimate,
  however well the citation resolves.

For each finding above, answer:

  1. What product evidence caused this decision — specifically, and
     predating it (63-design-territories §5.2)?
  2. Would this decision still have been made if the skill examples
     were hidden? If you cannot say yes, it is example convergence.
  3. Does that evidence DISCRIMINATE this choice from the plausible
     alternatives, or would it equally support them? A reason that
     supports three different answers explains none of them.

If any finding is example convergence, do not adjust the value —
changing a hue by 3 degrees or swapping one skill-named font for
another skill-named font is the patch CLAUDE.md §1.4 rejects. Return to
63-design-territories and generate at least two alternative directions
that differ from the matched cluster in at least three of: canvas
character, tonal strategy, accent relationship, composition, motif,
typography category, effect strategy.

Diversity must come from real exploration. Do not randomize values to
clear this check.
EOF
} >&2

exit 2
