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
# Also checked (CLAUDE.md §2 and 63-design-territories §5.5): a citation
# into a section whose facts carry no provenance tag or are [assumed]
# — an invented fact cited one step downstream — and the Attractor
# Declaration's presence, match count, and rule-out statement.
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

# --- Check 4: Evidence Binding (§5.2) --------------------------------
# The one check here that a generation pass cannot satisfy by writing
# better prose. §5.1 catches reasoning with no mechanism; this catches
# reasoning with a FABRICATED mechanism, by requiring each decision to
# cite a prior artifact and then actually resolving the citation.
case "$TARGET" in
  *design-dna.md)
    dnadir="${TARGET%/*}"; [[ "$dnadir" == "$TARGET" ]] && dnadir="."

    if ! grep -qiE '^\s*##\s*Evidence Binding' "$TARGET"; then
      findings=$((findings + 1))
      add "## No Evidence Binding table (§5.2)"
      add "  design-dna.md must bind each major visual decision to an"
      add "  input that existed BEFORE the decision — see"
      add "  templates/design-dna-template.md. Without it, every"
      add "  philosophy section below is unbound, and unbound is where"
      add "  the generic default re-enters."
      add ""
    else
      rows=$(awk '/^##[[:space:]]*[Ee]vidence [Bb]inding/{f=1;next} /^##[[:space:]]/{if(f)exit} f' "$TARGET")
      nrows=0; bad=""
      # Which column holds the source. Tables are not always
      # Decision | Evidence | Source: a "Decision | Input | Effect" table
      # would otherwise have its Effect column checked as the source.
      srccol=$(grep -m1 -iE '^\|[[:space:]]*Decision' <<<"$rows" | awk -F'|' '{
        for (i = 2; i <= NF; i++) { h = tolower($i)
          if (h ~ /source|citation/) { print i; exit } }
        for (i = 2; i <= NF; i++) { h = tolower($i)
          if (h ~ /input|evidence/) { print i; exit } }
        print 4 }')
      [[ -z "$srccol" ]] && srccol=4

      while IFS= read -r row; do
        [[ "$row" == \|* ]] || continue
        grep -qE '^\|[[:space:]]*-|^\|[[:space:]]*Decision' <<<"$row" && continue
        grep -q '<!--' <<<"$row" && continue
        # strip leading/trailing pipe, take field 3 (Source)
        src=$(awk -F'|' -v c="$srccol" '{print $c}' <<<"$row" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
        dec=$(awk -F'|' '{print $2}' <<<"$row" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
        [[ -z "$dec" && -z "$src" ]] && continue
        nrows=$((nrows + 1))

        if [[ -z "$src" ]]; then
          bad+="    [$dec] — no Source. Unbound decision."$'\n'
          continue
        fi

        # Circular: produced at or after the visual decision, so citing
        # one proves nothing about what came first.
        if grep -qiE 'design-dna|design-territor|design-direction|^the register$|^the brand$|best practice|industry standard' <<<"$src"; then
          bad+="    [$dec] — circular source \"$src\". Cite an artifact"$'\n'
          bad+="      that predates the visual decision, not one produced with it."$'\n'
          continue
        fi

        # Non-product-specific: the imported knowledge layer records what
        # is generally known about a problem, never anything about THIS
        # product. It resolves as a file, so it would otherwise pass the
        # existence check below while binding a decision to nothing.
        # CLAUDE.md §1.5, §7 tier 5.
        if grep -qiE 'references/knowledge|ux-guidelines|chart-selection|icon-usage|google-fonts|knowledge/stacks' <<<"$src"; then
          bad+="    [$dec] — non-product-specific source \"$src\"."$'\n'
          bad+="      references/knowledge/ is imported general knowledge"$'\n'
          bad+="      (CLAUDE.md §1.5). It says nothing about THIS product,"$'\n'
          bad+="      so it cannot evidence a visual decision. Cite"$'\n'
          bad+="      business-context.md, product-spec.md,"$'\n'
          bad+="      experience-model.md, research, or a brand asset."$'\n'
          continue
        fi

        # A saved memory is a standing preference from earlier projects.
        # It can rule an option OUT; it says nothing about this product,
        # so it cannot be the reason an option was chosen. A DNA bound
        # only to memories is a ban list with what was left over.
        if grep -qiE '(^|[^a-z])memor(y|ies)([^a-z]|$)|MEMORY\.md' <<<"$src"; then
          bad+="    [$dec] — cites a memory (\"$src\"). A memory is a constraint:"$'\n'
          bad+="      it can rule options out (list it under Anti-patterns), but"$'\n'
          bad+="      it is not evidence for choosing this one. Bind the decision"$'\n'
          bad+="      to the product: business-context.md, product-spec.md,"$'\n'
          bad+="      experience-model.md, research, or a supplied asset."$'\n'
          continue
        fi

        # Resolve a cited .md file, if one is named.
        cited=$(grep -oE '[A-Za-z0-9_-]+\.md' <<<"$src" | head -1)
        # The user's own words (a brief, a message, a supplied image) are
        # supplied input even when they live in the conversation only.
        if [[ -z "$cited" ]] && ! grep -qiE '\[(supplied|source:)|(^|[^a-z])(user|client|brief|request|supplied|screenshot|reference|wcag|a11y|accessibility)' <<<"$src"; then
          bad+="    [$dec] — source \"$src\" names no file, so it cannot be"$'\n'
          bad+="      resolved. Cite the document and section the fact lives in,"$'\n'
          bad+="      or quote the user's words tagged [supplied]."$'\n'
          continue
        fi
        if [[ -n "$cited" ]]; then
          path=""
          for cand in "$dnadir/$cited" "./$cited"; do
            [[ -f "$cand" ]] && { path="$cand"; break; }
          done
          [[ -z "$path" ]] && path=$(find . -maxdepth 3 -name "$cited" -not -path '*/node_modules/*' 2>/dev/null | head -1)

          if [[ -z "$path" ]]; then
            bad+="    [$dec] — cites $cited, which does not exist. A"$'\n'
            bad+="      citation to a missing file is not evidence."$'\n'
            continue
          fi

          # If a §N anchor was given, verify that section is really there.
          anchor=$(grep -oE '§[[:space:]]*[0-9]+' <<<"$src" | grep -oE '[0-9]+' | head -1)
          if [[ -n "$anchor" ]]; then
            if ! grep -qE "^#{1,4}[[:space:]]*(§[[:space:]]*)?${anchor}[.[:space:])]" "$path"; then
              bad+="    [$dec] — cites $cited §$anchor, but that section"$'\n'
              bad+="      is not in the file. Check the anchor, or record the"$'\n'
              bad+="      evidence there before citing it."$'\n'
              continue
            fi
          fi

          # Provenance of what was cited (CLAUDE.md §2, "No provenance →
          # not evidence"). A citation that resolves to a section this
          # same session wrote from nothing is circular at one remove —
          # the file existed first, the fact did not. The tags that
          # provenance-scan.sh asks for are what make the two cases
          # distinguishable here.
          if ! grep -qE '\[(supplied|source:[^]]*|assumed|unknown)\]' "$path"; then
            bad+="    [$dec] — cites $cited, which carries no provenance tags."$'\n'
            bad+="      A fact the user supplied and a fact this session wrote"$'\n'
            bad+="      look identical there. Tag the cited facts ([supplied] /"$'\n'
            bad+="      [source: …] / [assumed]) — validators/provenance-scan.sh"$'\n'
            bad+="      — then re-cite. An untagged section binds nothing."$'\n'
            continue
          fi
          if [[ -n "$anchor" ]]; then
            sec=$(awk -v a="$anchor" '
              /^#+[[:space:]]*(§[[:space:]]*)?[0-9]+[.[:space:])]/ {
                inside = ($0 ~ ("^#+[[:space:]]*(§[[:space:]]*)?" a "[.[:space:])]"))
              }
              inside' "$path")
            if grep -qE '\[assumed\]' <<<"$sec" && ! grep -qE '\[(supplied|source:)' <<<"$sec"; then
              bad+="    [$dec] — cites $cited §$anchor, whose facts are all"$'\n'
              bad+="      [assumed]. An assumption is a hypothesis, not evidence."$'\n'
              bad+="      Confirm it with the user (→ [supplied]), find a source"$'\n'
              bad+="      (→ [source: …]), or drop the decision."$'\n'
            fi
          fi
        fi
      done <<<"$rows"

      if (( nrows == 0 )); then
        findings=$((findings + 1))
        add "## Evidence Binding table is empty (§5.2)"
        add "  The heading exists but binds nothing. Cover at minimum:"
        add "  base surface, accent color, typeface, composition, imagery,"
        add "  and motion character."
        add ""
      elif [[ -n "$bad" ]]; then
        n=$(grep -c '^    \[' <<<"$bad")
        findings=$((findings + n))
        add "## Unbound or unresolvable evidence — $n decision(s) (§5.2)"
        add ""
        add "$bad"
        add "  No evidence → no visual decision. Locate the evidence, add"
        add "  it to the upstream artifact where the user can contest it,"
        add "  or drop the decision. Do not write a more convincing"
        add "  sentence — that is the exact failure this check exists for."
        add ""
      fi
    fi

    if ! grep -qiE '^\s*##\s*Category Default Analysis' "$TARGET"; then
      findings=$((findings + 1))
      add "## No Category Default Analysis (§5.3)"
      add "  Name the product's real category, list its 5 most common"
      add "  visual strategies, and mark which the territory uses. Slop"
      add "  is genre-dependent: beige/serif/whitespace is as stock for"
      add "  luxury as dark/gradient/glow is for AI SaaS, and a check"
      add "  tuned to one waves the other through."
      add ""
    fi

    # --- Check 5: Attractor Declaration (§5.5) -----------------------
    # The one check with no complement. Category Default Analysis names
    # the genre's defaults; this names the model's. Five cold-start
    # runs cleared every enumerated cluster and converged anyway
    # (tests/logs/09-repetition-log-2026-09-05-regression.md) — the
    # convergence was never on any list. The declaration is written
    # before territories exist; here we check it exists, states a
    # match count, and — at >= 4/7 — carries a rule-out statement.
    if ! grep -qiE '^\s*##\s*Attractor Declaration' "$TARGET"; then
      findings=$((findings + 1))
      add "## No Attractor Declaration (63-design-territories §5.5)"
      add "  Before territories: write, in seven lines, the design this"
      add "  brief would get with no skills loaded — canvas, accent, type"
      add "  category, hero shape, motif, section rhythm, effects. Then"
      add "  state the selected territory's match: 'Match count: N/7'."
      add "  Without it the detector can only check enumerated clusters,"
      add "  which certify whatever they do not name."
      add ""
    else
      attr=$(awk '/^##[[:space:]]*[Aa]ttractor [Dd]eclaration/{f=1;next} /^##[[:space:]]/{if(f)exit} f' "$TARGET")
      mc=$(grep -oiE 'match count[^0-9]{0,12}[0-9]+' <<<"$attr" | grep -oE '[0-9]+' | head -1)
      if [[ -z "$mc" ]]; then
        findings=$((findings + 1))
        add "## Attractor Declaration has no match count (§5.5)"
        add "  State 'Match count: N/7' for the selected territory against"
        add "  the declaration, dimension by dimension. A declaration that"
        add "  is never scored against is decoration."
        add ""
      elif (( mc >= 4 )) && ! grep -qiE 'rules? out|ruled out|exclude[sd]?|discriminat' <<<"$attr"; then
        findings=$((findings + 1))
        add "## Selected territory matches the attractor on $mc/7 with no rule-out (§5.5)"
        add "  At >= 4/7 the bar rises: for each matching dimension, name"
        add "  the evidence that RULES OUT the plausible alternatives"
        add "  (CLAUDE.md §8.2, question 3) — not evidence that permits"
        add "  this one. 'Rules out' / 'excludes' / 'discriminates' must"
        add "  appear here with the evidence row it refers to. A constraint"
        add "  that admits several executions, met by the attractor's, is"
        add "  the attractor operating inside the space evidence left open."
        add ""
      fi
    fi

    # --- Check 6: Surface Fingerprint and framework match (§5.5 step 5)
    # The Attractor Declaration names the MODEL's default. The framework
    # has a default of its own: four clean runs of one brief matched
    # each other on canvas, button and type while each scored 2-4/7
    # against its own declaration (tests/logs/09-repetition-log-
    # 2026-10-26.md). output-ledger.sh records each run's fingerprint;
    # here we check the fingerprint is tagged, the framework match is
    # stated, open matches stay under 3, and every open dimension names
    # the evidence that would decide it.
    if ! grep -qiE '^\s*##\s*Surface Fingerprint' "$TARGET"; then
      findings=$((findings + 1))
      add "## No Surface Fingerprint (63-design-territories §5.5 step 5)"
      add "  Record the selected territory on the Attractor Declaration's"
      add "  seven dimensions, each tagged '| forced: <Evidence Binding"
      add "  row>' or '| open'. Then run"
      add "    validators/output-ledger.sh query --dna design-dna.md"
      add "  and state 'Framework match: N/7 (open: M)'. Without it, the"
      add "  next run on this brief cannot see this one, and this one"
      add "  cannot see the last."
      add ""
    else
      fpb=$(awk '/^##[[:space:]]*[Ss]urface [Ff]ingerprint/{f=1;next} /^##[[:space:]]/{if(f)exit} f' "$TARGET")
      untagged=""; opencount=0; seen=0
      for dim in "canvas" "accent" "type category" "hero shape" "dominant motif" "section rhythm" "effects"; do
        line=$(grep -iE "^[[:space:]]*\`?${dim}:" <<<"$fpb" | head -1)
        [[ -z "$line" ]] && { untagged+="    $dim — missing"$'\n'; continue; }
        seen=$((seen + 1))
        if grep -qiE '\|[[:space:]]*open\b' <<<"$line"; then
          opencount=$((opencount + 1))
        elif ! grep -qiE '\|[[:space:]]*forced:[[:space:]]*[^[:space:]]' <<<"$line"; then
          untagged+="    $dim — no '| forced: <row>' or '| open' tag"$'\n'
        fi
      done
      if [[ -n "$untagged" ]]; then
        n=$(grep -c . <<<"$untagged")
        findings=$((findings + n))
        add "## Surface Fingerprint incomplete — $n dimension(s)"
        add ""
        add "$untagged"
        add "  'forced' means an Evidence Binding row RULES OUT the"
        add "  alternatives on this dimension (CLAUDE.md §8.2 Q3). If it only"
        add "  permits this value, the dimension is 'open', and saying so is"
        add "  the honest answer, not a failure."
        add ""
      fi

      fm=$(grep -iE 'framework match' <<<"$fpb" | head -1)
      if [[ -z "$fm" ]]; then
        findings=$((findings + 1))
        add "## No framework match stated (§5.5 step 5)"
        add "  Run validators/output-ledger.sh query --dna design-dna.md and"
        add "  state 'Framework match: N/7 (open: M)', or 'Framework match:"
        add "  no prior entries' when the query returned none."
        add ""
      elif ! grep -qiE 'no prior entr' <<<"$fm"; then
        om=$(grep -oiE 'open[^0-9]{0,4}[0-9]+' <<<"$fm" | grep -oE '[0-9]+' | head -1)
        if [[ -z "$om" ]]; then
          findings=$((findings + 1))
          add "## Framework match has no open count (§5.5 step 5)"
          add "  State it as 'Framework match: N/7 (open: M)'. Only open"
          add "  matches count; a forced match is evidence convergence."
          add ""
        elif (( om >= 3 )); then
          findings=$((findings + 1))
          add "## $om open dimensions match what the framework already produced for this brief (§5.5 step 5)"
          add "  This surface repeats a prior run on $om dimensions that no"
          add "  evidence chose. It is the framework's default, not this"
          add "  product's answer. Resolve it, in this order:"
          add "    1. Product evidence. Each open dimension's Evidence Gaps row"
          add "       names what would decide it (a brand asset, photography,"
          add "       audience research, a hard constraint). Ask for it. A"
          add "       dimension it decides becomes 'forced'."
          add "    2. If nothing can be obtained, decide the dimension on the"
          add "       §6.3 table among territories already generated. The"
          add "       ledger value does not win a tie."
          add "  Never invent a new value to differ, and never move a value"
          add "  inside its band (L 97 -> L 95 is the same canvas)."
          add ""
        fi
      fi

      if (( opencount > 0 )); then
        gaps=$(awk '/^###[[:space:]]*[Ee]vidence [Gg]aps/{f=1;next} /^##/{if(f)exit} f' <<<"$fpb" \
          | grep -E '^\|' | grep -vE '^\|[[:space:]]*-|^\|[[:space:]]*Open dimension' \
          | grep -vE '^\|[[:space:]]*\|' | grep -c .) || gaps=0
        if (( gaps < opencount )); then
          findings=$((findings + 1))
          add "## Evidence Gaps: $opencount open dimension(s), $gaps row(s)"
          add "  Every open dimension names the product evidence that would"
          add "  decide it and who could supply it. That table is the"
          add "  question to put to the user. Thin product documents leave"
          add "  surface choices to defaults; this is where they get thicker."
          add ""
        fi
      fi
    fi

    # --- Check 7: a catalog lookup that left almost one answer (§8.4) --
    # 4 of 5 runs chose one display face because "Bengali + width axis"
    # leaves 3 families, two of them Noto text faces. The filter decided.
    # A recorded query of <= 3 candidates needs the term that narrowed
    # it named, with its own evidence (04-typography §5A.2).
    while IFS= read -r q; do
      [[ -z "$q" ]] && continue
      nq=$(grep -oE '(→|->)[[:space:]]*[0-9]+' <<<"$q" | grep -oE '[0-9]+' | head -1)
      [[ -z "$nq" ]] && continue
      (( nq <= 3 )) || continue
      grep -qiE 'deciding term' <<<"$q" && continue
      findings=$((findings + 1))
      add "## Catalog query left $nq candidate(s) with no deciding term (CLAUDE.md §8.4)"
      add "    ${q#"${q%%[![:space:]]*}"}"
      add "  When a filter leaves almost one answer, the filter made the"
      add "  decision. Run validators/font-query.sh with that query: it"
      add "  names the term that excluded the rest. Record 'Deciding term:"
      add "  <term> — <Evidence Binding row>' on the same line, or drop the"
      add "  term and query again."
      add ""
    done < <(grep -iE 'catalog query:' "$TARGET")
    ;;
esac

(( findings > 0 )) || exit 0

{
  echo "sudo-designer / specificity-scan: $findings finding(s) in $TARGET"
  echo
  printf '%s' "$report"
  echo "Scope: this catches reasoning with no mechanism (§5.1); citations"
  echo "that do not resolve — a missing file, an absent section, a source"
  echo "produced at the same moment as the decision (§5.2); citations into"
  echo "a section whose facts are [assumed] or untagged (CLAUDE.md §2); and"
  echo "a selected territory matching the Attractor Declaration without"
  echo "evidence that rules the alternatives out (§5.5); a surface that"
  echo "repeats the framework's own prior output on 3+ open dimensions;"
  echo "and a catalog query that left almost one answer (CLAUDE.md §8.4)."
  echo "It cannot verify that a resolving citation SAYS what the row"
  echo "claims it says; that remains 63-design-territories §6.3's job and"
  echo "the judges'. Writing a more convincing sentence does not clear"
  echo "any of these — only recording the evidence upstream does."
} >&2

[[ "$HOOK_MODE" == "1" ]] && exit 2
exit 1
