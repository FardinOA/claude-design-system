#!/usr/bin/env bash
#
# asset-sufficiency.sh — reports imagery that was decided but never sourced,
# and placeholders shipped as if they were final.
#
# Executable counterpart to design-dna-template.md's Imagery Sources table,
# 45-art-director §5 (no imagery role without a source class),
# 48-asset-management §5 (placeholders are labeled) and
# 67-markup-defect-sweep §5.7 (unlabeled placeholder assets; procedure in
# its detection-procedures.md §8).
#
# The failure this catches: design-dna.md says "macro product photography,
# cool duotone" — a decision with an Evidence Binding row — and the build
# ships a tinted box, a gradient wash or a picsum URL in that slot, because
# no such photograph exists and nothing asked where it would come from.
# The DNA was honoured on paper and substituted for silently in markup.
# A decision with no source is an unbound decision in disguise.
#
# Two checks, selected by the file:
#
#   design-dna.md      every role under ## Image Direction carries exactly
#                      one source class in the Imagery Sources table:
#                        [supplied: <path | url>]   exists now
#                        [generate: <method>]       will be produced; how
#                        [code-made: <technique>]   SVG / CSS / canvas / WebGL
#                        [none]                     unresolved — a gap
#                      Missing table, unclassified row, [none], a [generate]
#                      or [code-made] with no method, or a [supplied] path
#                      that does not resolve on disk is reported.
#                      ## Brand Mark gets the same check, stricter: a
#                      logo is [supplied] or a user-confirmed typeset
#                      [code-made] wordmark, so [generate] and [none]
#                      are both reported. A DNA with no Brand Mark
#                      section gets a note, not a finding.
#
#   design surface     placeholder-service URLs, empty media sources, and
#   (.tsx .jsx .vue    sized empty boxes with no media — unless the element
#    .svelte .astro    is labeled data-placeholder="<role>" (48 §5, 67 §5.7),
#    .html .css .scss  which is what makes a placeholder findable later.
#    .sass .mdx)
#
# Usage:
#   validators/asset-sufficiency.sh [design-dna.md | file | dir]
#   validators/asset-sufficiency.sh --hook      # PostToolUse payload on stdin
#
# With no argument: scans the nearest design-dna.md, then the current
# directory's design surfaces (CI mode).
#
# Exit codes:
#   0 — clean, or not applicable
#   1 — findings (standalone / CI)
#   2 — findings, reported to the agent (hook)
#
# Waiver (a stated decision, not a workaround — see CLAUDE.md §6):
#   export SUDO_DESIGNER_SKIP_ASSET_SCAN=1
#
# What this cannot do: judge whether a [supplied] image is the right one,
# whether a [generate] method is realistic, or whether a code-made
# treatment reads as imagery at all. Those stay with 45-art-director and
# the judges. It establishes only that every slot has a stated origin and
# that nothing stands in for one unlabeled.

set -uo pipefail

HOOK_MODE=0
TARGET=""
BODY=""
CWD="."

case "${1:-}" in
  --hook) HOOK_MODE=1 ;;
  -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) TARGET="$1" ;;
esac

[[ "${SUDO_DESIGNER_SKIP_ASSET_SCAN:-0}" == "1" ]] && exit 0

if (( HOOK_MODE )); then
  command -v jq >/dev/null 2>&1 || exit 0          # fail open
  payload=$(cat)
  TARGET=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || exit 0
  BODY=$(jq -r '.tool_input.content // .tool_input.new_string // ""' <<<"$payload" 2>/dev/null) || exit 0
  CWD=$(jq -r '.cwd // "."' <<<"$payload" 2>/dev/null) || CWD="."
  [[ -n "$TARGET" ]] || exit 0
fi

findings=0
report=""
add() { report+="$1"$'\n'; }

# --- Patterns ----------------------------------------------------------
# Services that return a random or generic image. A specific, licensed
# photo URL is deliberately not matched — stock is a last resort, not a
# defect (45-art-director §4.5); a *random* image is never a decision.
SERVICES='picsum\.photos|source\.unsplash\.com|unsplash\.com/random|placehold\.(co|it)|via\.placeholder\.com|placeholder\.com/|dummyimage\.com|loremflickr\.com|lorempixel\.com|pravatar\.cc|fakeimg\.pl|placekitten\.com|placebear\.com|unsplash\.it|randomuser\.me/api/portraits|placeimg\.com'
EMPTY_SRC="<(img|Image|video|source)[^>]*src=(\"\"|''|\"#\"|'#'|\{\"\"\}|\{''\})"
BOX_SIZE='aspect-(video|square|\[[^]]+\])|aspect-ratio'
BOX_FILL='bg-(gray|neutral|zinc|slate|stone)-(50|100|200|300)|background(-color)?:\s*#[ef][0-9a-f]{5}'
MEDIA='<img|<Image|<video|<svg|<canvas|<picture|<iframe|url\('
LABEL='data-placeholder|PLACEHOLDER'

is_surface() {
  case "$1" in
    *.tsx|*.jsx|*.vue|*.svelte|*.astro|*.html|*.css|*.scss|*.sass|*.mdx) ;;
    *) return 1 ;;
  esac
  case "$1" in
    */node_modules/*|*/.next/*|*/dist/*|*/build/*|*.test.*|*.spec.*|*.stories.*) return 1 ;;
  esac
  return 0
}

# --- Surface check -------------------------------------------------------
# $1 = label for the report, stdin = text
scan_surface() {
  local label="$1" n=0 line hits=""
  while IFS= read -r line; do
    n=$((n + 1))
    grep -qiE "$LABEL" <<<"$line" && continue        # labeled: the fix 67 §5.7 asks for
    if grep -qiE "$SERVICES" <<<"$line"; then
      hits+="    L$n: placeholder service — $(sed -E 's/^[[:space:]]+//' <<<"$line" | cut -c1-96)"$'\n'
    elif grep -qE "$EMPTY_SRC" <<<"$line"; then
      hits+="    L$n: empty media source — $(sed -E 's/^[[:space:]]+//' <<<"$line" | cut -c1-96)"$'\n'
    elif grep -qE "$BOX_SIZE" <<<"$line" && grep -qE "$BOX_FILL" <<<"$line" \
         && ! grep -qE "$MEDIA" <<<"$line"; then
      hits+="    L$n: sized box with no media (heuristic) — $(sed -E 's/^[[:space:]]+//' <<<"$line" | cut -c1-96)"$'\n'
    fi
  done
  [[ -n "$hits" ]] || return 0
  findings=$((findings + $(grep -c . <<<"$hits")))
  add "$label"
  add "$hits"
}

surface_footer() {
  add "  None of these is a source class. Per 48-asset-management §5 and"
  add "  67-markup-defect-sweep §5.7, either:"
  add "    1. label it — data-placeholder=\"<Imagery Sources role>\" on the"
  add "       element (a PLACEHOLDER comment in CSS) — so it can be found and"
  add "       swapped before ship; or"
  add "    2. replace it from design-dna.md's Imagery Sources table."
  add "  If that table has no row for this slot, that is the finding: the"
  add "  build invented an image slot the DNA never sourced. Resolve it at"
  add "  45-art-director §5 / 63-design-territories — not with a different"
  add "  URL here. A placeholder service is never a [supplied] source."
}

# --- DNA check -------------------------------------------------------------
scan_dna() {
  local file="$1" dir section rows row cells role src kind val resolved p
  local generate=0 rowcount=0 hits=""
  dir=$(dirname "$file")

  # Strip single-line HTML comments first; a sed range whose start and end
  # match the same line would otherwise run to end of file.
  section=$(awk '/^## Image Direction/{f=1; next} /^## /{f=0} f' "$file" \
            | sed -e 's/<!--.*-->//g' -e '/<!--/,/-->/d')

  if [[ -z "$(tr -d '[:space:]' <<<"$section")" ]]; then
    findings=$((findings + 1))
    add "  - ## Image Direction is missing or empty. If this system has no"
    add "    imagery, say so there in one line (\"no imagery — typographic/"
    add "    code-made system\"); then every media slot in the build is a"
    add "    finding. If it has imagery, each role needs a source class."
    return
  fi

  # Table body only, with template rows (cells empty once comments are
  # stripped) dropped — a table of example rows is not a table.
  rows=$(grep -E '^\|' <<<"$section" | grep -vE '^\|[[:space:]]*-+' | tail -n +2 \
         | grep -vE '^[| \t]*$')

  if [[ -z "$rows" ]]; then
    if grep -qiE 'no imagery|imagery:[[:space:]]*none|without imagery' <<<"$section"; then
      return      # declared no imagery; the surface check holds the build to it
    fi
    findings=$((findings + 1))
    add "  - Image Direction has no Imagery Sources table. It says what the"
    add "    imagery looks like; it does not say where any of it comes from."
    add "    Add the table from templates/design-dna-template.md — one row"
    add "    per role, one source class per row."
    return
  fi

  while IFS= read -r row; do
    [[ -n "$row" ]] || continue
    rowcount=$((rowcount + 1))
    role=$(awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $2); print $2}' <<<"$row")
    src=$(grep -oE '\[(supplied|generate|code-made|none)[^]]*\]' <<<"$row" | head -1)
    if [[ -z "$src" ]]; then
      hits+="    - \"$role\": no source class. One of [supplied: path], [generate: method], [code-made: technique], [none]."$'\n'
      continue
    fi
    kind=$(sed -E 's/^\[([a-z-]+).*/\1/' <<<"$src")
    val=$(sed -E 's/^\[[a-z-]+:?[[:space:]]*//; s/\]$//' <<<"$src")
    case "$kind" in
      none)
        hits+="    - \"$role\": [none] — decided, unsourced. Resolve at 63-design-territories (change the direction or drop the role) before a surface is built."$'\n' ;;
      generate)
        generate=$((generate + 1))
        [[ -n "$(tr -d '[:space:]' <<<"$val")" ]] || hits+="    - \"$role\": [generate] names no method (image model, 3D render, shoot — and who/when)."$'\n' ;;
      code-made)
        [[ -n "$(tr -d '[:space:]' <<<"$val")" ]] || hits+="    - \"$role\": [code-made] names no technique (SVG, CSS, canvas, WebGL — and what it depicts)."$'\n' ;;
      supplied)
        if [[ -z "$(tr -d '[:space:]' <<<"$val")" ]]; then
          hits+="    - \"$role\": [supplied] names no path or URL."$'\n'
        elif ! grep -qE '^https?://' <<<"$val"; then
          resolved=0
          for p in "$val" "$CWD/$val" "$dir/$val" "$CWD/public/$val" "$CWD/public$val" "$CWD/src/$val" "$CWD/assets/$val"; do
            [[ -e "$p" ]] && { resolved=1; break; }
          done
          (( resolved )) || hits+="    - \"$role\": [supplied: $val] does not resolve from $CWD, $dir, public/, src/ or assets/. Supplied means on disk now."$'\n'
        fi ;;
    esac
  done <<<"$rows"

  if [[ -n "$hits" ]]; then
    findings=$((findings + $(grep -c . <<<"$hits")))
    add "$hits"
  fi
  if (( generate > 0 )); then
    add "  Note: $generate of $rowcount role(s) depend on generation that has not"
    add "  happened. The build may proceed, but nothing ships while a [generate]"
    add "  slot holds a stand-in — and each needs a labeled placeholder until then."
  fi
}

# --- Brand Mark check ------------------------------------------------------
# The logo is supplied, or a typeset wordmark the user confirmed. It is
# never generated, and never drawn as a stand-in. A DNA written before
# the section existed has none; that is noted, not counted.
scan_brand() {
  local file="$1" dir section rows row asset src kind val resolved p hits=""
  dir=$(dirname "$file")
  if ! grep -qE '^## Brand Mark' "$file"; then
    add "  Note: no ## Brand Mark section (templates/design-dna-template.md)."
    add "  Where the logo comes from is not recorded."
    return
  fi
  section=$(awk '/^## Brand Mark/{f=1; next} /^## /{f=0} f' "$file" \
            | sed -e 's/<!--.*-->//g' -e '/<!--/,/-->/d')
  rows=$(grep -E '^\|' <<<"$section" | grep -vE '^\|[[:space:]]*-+' | tail -n +2 \
         | grep -vE '^[| \t]*$')
  if [[ -z "$rows" ]]; then
    findings=$((findings + 1))
    add "  - ## Brand Mark lists no assets. Record the mark and wordmark with a"
    add "    source class, or [none] as an Evidence Gap to ask the user about."
    return
  fi
  while IFS= read -r row; do
    [[ -n "$row" ]] || continue
    asset=$(awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $2); print $2}' <<<"$row")
    src=$(grep -oE '\[(supplied|generate|code-made|none)[^]]*\]' <<<"$row" | head -1)
    if [[ -z "$src" ]]; then
      hits+="    - Brand Mark \"$asset\": no source class. [supplied: path], [code-made: typeset wordmark, confirmed by …] or [none]."$'\n'
      continue
    fi
    kind=$(sed -E 's/^\[([a-z-]+).*/\1/' <<<"$src")
    val=$(sed -E 's/^\[[a-z-]+:?[[:space:]]*//; s/\]$//' <<<"$src")
    case "$kind" in
      none)
        hits+="    - Brand Mark \"$asset\": [none]. Ask the user for the file; do not draw a stand-in."$'\n' ;;
      generate)
        hits+="    - Brand Mark \"$asset\": [generate] is not a source for a logo. It is supplied, or a typeset wordmark the user confirmed."$'\n' ;;
      code-made)
        [[ -n "$(tr -d '[:space:]' <<<"$val")" ]] || hits+="    - Brand Mark \"$asset\": [code-made] names no face and no confirmation."$'\n' ;;
      supplied)
        if [[ -z "$(tr -d '[:space:]' <<<"$val")" ]]; then
          hits+="    - Brand Mark \"$asset\": [supplied] names no path or URL."$'\n'
        elif ! grep -qE '^https?://' <<<"$val"; then
          resolved=0
          for p in "$val" "$CWD/$val" "$dir/$val" "$CWD/public/$val" "$CWD/public$val" "$CWD/src/$val" "$CWD/assets/$val"; do
            [[ -e "$p" ]] && { resolved=1; break; }
          done
          (( resolved )) || hits+="    - Brand Mark \"$asset\": [supplied: $val] does not resolve on disk."$'\n'
        fi ;;
    esac
  done <<<"$rows"
  if [[ -n "$hits" ]]; then
    findings=$((findings + $(grep -c . <<<"$hits")))
    add "$hits"
  fi
}

dna_header() {
  add "  Image Direction decides what imagery looks like; it does not decide"
  add "  where it comes from. Each role needs one source class before any"
  add "  surface is built — [supplied: path], [generate: method], [code-made:"
  add "  technique] — or [none], which is a gap resolved at 63-design-"
  add "  territories (change the direction, or drop the role), never at build"
  add "  time with a placeholder standing in."
  add ""
}

# --- Dispatch ---------------------------------------------------------------
dna_file=""
if (( HOOK_MODE )); then
  case "$TARGET" in
    *design-dna.md)
      dna_file="$TARGET"
      [[ "$dna_file" = /* ]] || dna_file="$CWD/$dna_file"
      [[ -f "$dna_file" ]] || exit 0
      dna_header
      scan_dna "$dna_file"; scan_brand "$dna_file" ;;
    *)
      is_surface "$TARGET" || exit 0
      [[ -n "$BODY" ]] || exit 0
      scan_surface "  $TARGET:" <<<"$BODY"
      (( findings > 0 )) && surface_footer ;;
  esac
else
  if [[ -z "$TARGET" ]]; then
    dna_file=$(find . -maxdepth 3 -name 'design-dna.md' -not -path '*/node_modules/*' -not -path '*/.git/*' 2>/dev/null | head -1)
    TARGET="."
  elif [[ "$TARGET" == *design-dna.md ]]; then
    dna_file="$TARGET"; TARGET=""
  fi
  if [[ -n "$dna_file" && -f "$dna_file" ]]; then
    before=$findings
    dna_header
    scan_dna "$dna_file"; scan_brand "$dna_file"
    (( findings == before )) && report=""      # drop the header when clean
  fi
  if [[ -n "$TARGET" ]]; then
    before=$findings
    if [[ -d "$TARGET" ]]; then
      while IFS= read -r f; do
        is_surface "$f" || continue
        scan_surface "  $f:" < "$f"
      done < <(find "$TARGET" -type f \( -name '*.tsx' -o -name '*.jsx' -o -name '*.vue' -o -name '*.svelte' -o -name '*.astro' -o -name '*.html' -o -name '*.css' -o -name '*.scss' -o -name '*.sass' -o -name '*.mdx' \) -not -path '*/node_modules/*' -not -path '*/.git/*' -not -path '*/dist/*' -not -path '*/.next/*' -not -path '*/build/*' 2>/dev/null)
    elif [[ -f "$TARGET" ]] && is_surface "$TARGET"; then
      scan_surface "  $TARGET:" < "$TARGET"
    fi
    (( findings > before )) && surface_footer
  fi
fi

(( findings > 0 )) || exit 0

out() {
  echo "sudo-designer / asset-sufficiency: $findings finding(s)${dna_file:+ — design-dna.md: $dna_file}"
  echo
  printf '%s' "$report"
  echo
  echo "Scope: a stated origin per imagery role, and no unlabeled stand-in in"
  echo "markup. Whether the sourced image is the right one, or the code-made"
  echo "treatment reads as imagery, stays with 45-art-director and the judges."
}

if (( HOOK_MODE )); then out >&2; exit 2; fi
out; exit 1
