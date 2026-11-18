#!/usr/bin/env bash
#
# output-ledger.sh — record what this framework has already produced, and
# hand it back as a second attractor.
#
# The Attractor Declaration (63-design-territories §5.5) compares a run
# against the design the MODEL makes with no skills loaded. It cannot see
# the design the FRAMEWORK makes: the same procedure applied to the same
# evidence lands on the same answer, and each run, comparing itself only
# to the model's default, scores 2-4/7 while matching its siblings on
# about 7/7 (tests/logs/09-repetition-log-2026-10-26.md, "The finding
# that matters"). No single run can observe that. This file is what lets
# the next run observe it.
#
# Every design-dna.md carries a Surface Fingerprint: the same seven
# dimensions as the Attractor Declaration, each tagged `forced` (an
# Evidence Binding row rules the alternatives out) or `open` (nothing
# did). `record` stores that fingerprint; `query` returns every prior
# fingerprint for the same brief, product, or category. The detector
# counts only OPEN matches against it — a repeat the product forced is
# evidence convergence (CLAUDE.md §8.2) and is left alone.
#
# Subcommands:
#   key [TEXT]               print the brief key for TEXT (or stdin)
#   record <design-dna.md>   write/refresh this project's entry (user tier)
#   query --dna <path>       prior entries matching that DNA's keys,
#                            excluding its own entry
#   query [--brief K] [--product P] [--category "text"] [--exclude PATH]
#   tiers                    print the resolved tier roots
#   --hook                   PostToolUse: record on any design-dna.md write
#
# Tier roots (override with env):
#   bundled  ${CLAUDE_PLUGIN_ROOT:-<repo>}/references/ledger
#   user     ${SUDO_DESIGNER_LEDGER_HOME:-$HOME/.claude/sudo-designer/ledger}
#   project  $PWD/.sudo-designer/ledger       (only if it exists)
# `record` writes to the user tier. One entry per design-dna.md path:
# re-recording replaces it, so drafting a DNA in ten edits leaves one
# entry, not ten.
#
# Matching, strongest first:
#   brief     identical brief key (same brief text, normalized)
#   product   identical product slug
#   category  the Category Default Analysis lines share >= 2 significant
#             words and >= half the shorter one's — best-effort, labeled
#
# An entry with `status: approved` for the SAME product is not an
# attractor: it is the user's accepted brand, and query lists it apart.
#
# Exit codes: 0 always for record/query/hook (fail open — a ledger that
# blocks work gets disabled); 1 on usage errors.

set -uo pipefail

SELF_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
REPO_ROOT=$(cd -- "$SELF_DIR/.." && pwd)
BUNDLED_ROOT="${CLAUDE_PLUGIN_ROOT:-$REPO_ROOT}/references/ledger"
USER_ROOT="${SUDO_DESIGNER_LEDGER_HOME:-$HOME/.claude/sudo-designer/ledger}"
PROJECT_ROOT="$PWD/.sudo-designer/ledger"

DIMS=("canvas" "accent" "type category" "hero shape" "dominant motif" "section rhythm" "effects")

command -v awk >/dev/null 2>&1 || { echo "output-ledger: awk unavailable — skipping" >&2; exit 0; }

hash12() {
  if command -v shasum >/dev/null 2>&1; then shasum -a 1 | cut -c1-12
  elif command -v sha1sum >/dev/null 2>&1; then sha1sum | cut -c1-12
  else cksum | awk '{printf "%012d\n", $1}'
  fi
}

normalize() { tr '[:upper:]' '[:lower:]' | tr -c 'a-z0-9' ' ' | tr -s ' ' | sed 's/^ //;s/ $//'; }

brief_key() { normalize | tr -d '\n' | hash12; }

slug() { normalize | tr ' ' '-'; }

abspath() { (cd -- "$(dirname -- "$1")" 2>/dev/null && printf '%s/%s\n' "$(pwd)" "$(basename -- "$1")"); }

tier_roots() {
  [ -d "$BUNDLED_ROOT" ] && printf '%s\tbundled\n' "$BUNDLED_ROOT"
  [ -d "$USER_ROOT" ] && printf '%s\tuser\n' "$USER_ROOT"
  [ -d "$PROJECT_ROOT" ] && printf '%s\tproject\n' "$PROJECT_ROOT"
  return 0
}

# First "Label: value" in a file, tolerating **bold** and backticks.
field() {
  local label="$1" file="$2"
  [ -f "$file" ] || return 0
  awk -v L="$label" '
    BEGIN { IGNORECASE = 1; l = tolower(L) }
    {
      line = $0; gsub(/[*`]/, "", line)
      t = tolower(line); sub(/^[[:space:]>|-]*/, "", t); sub(/^[[:space:]>|-]*/, "", line)
      if (index(t, l ":") == 1) {
        v = substr(line, length(L) + 2); sub(/^[[:space:]]+/, "", v); sub(/[[:space:]|]+$/, "", v)
        if (v != "" && v !~ /^<!--/ && v !~ /^</) { print v; exit }
      }
    }' "$file"
}

# Lines of the Surface Fingerprint block, "dimension<TAB>value<TAB>tag".
fingerprint() {
  awk '
    /^##[[:space:]]*[Ss]urface [Ff]ingerprint/ { f = 1; next }
    /^##[[:space:]]/ { if (f) exit }
    f {
      line = $0; gsub(/`/, "", line)
      n = split("canvas|accent|type category|hero shape|dominant motif|section rhythm|effects|status", ks, "|")
      low = tolower(line); sub(/^[[:space:]]+/, "", low)
      for (i = 1; i <= n; i++) {
        if (index(low, ks[i] ":") == 1) {
          rest = substr(line, index(tolower(line), ks[i] ":") + length(ks[i]) + 1)
          tag = ""
          p = index(rest, "|")
          if (p > 0) { tag = substr(rest, p + 1); rest = substr(rest, 1, p - 1) }
          gsub(/^[[:space:]]+|[[:space:]]+$/, "", rest); gsub(/^[[:space:]]+|[[:space:]]+$/, "", tag)
          if (rest != "") printf "%s\t%s\t%s\n", ks[i], rest, tag
        }
      }
    }' "$1"
}

keys_for_dna() {
  # -> brief<TAB>product<TAB>category
  local dna="$1" dir bc brief product category
  dir=$(dirname -- "$dna")
  bc="$dir/business-context.md"
  brief=$(field "Brief key" "$dna"); [ -z "$brief" ] && brief=$(field "Brief key" "$bc")
  product=$(field "Product" "$dna"); [ -z "$product" ] && product=$(field "Product" "$bc")
  [ -n "$product" ] && product=$(printf '%s' "$product" | slug)
  category=$(field "Category" "$dna")
  printf '%s\t%s\t%s\n' "$brief" "$product" "$category"
}

cmd_record() {
  local dna="${1:-}"
  [ -n "$dna" ] && [ -f "$dna" ] || { echo "output-ledger: record needs an existing design-dna.md" >&2; return 0; }
  local fp; fp=$(fingerprint "$dna")
  if ! grep -q $'^canvas\t' <<<"$fp"; then
    echo "output-ledger: $dna has no Surface Fingerprint block — nothing recorded (specificity-scan reports this)" >&2
    return 0
  fi
  local abs id keys brief product category status
  abs=$(abspath "$dna"); id=$(printf '%s' "$abs" | hash12)
  keys=$(keys_for_dna "$dna")
  IFS=$'\t' read -r brief product category <<<"$keys"
  status=$(awk -F'\t' '$1=="status"{print tolower($2); exit}' <<<"$fp")
  case "$status" in approved|shipped) status=approved ;; *) status=draft ;; esac

  mkdir -p "$USER_ROOT" 2>/dev/null || return 0
  {
    echo "# Output Ledger entry"
    echo "entry: $id"
    echo "recorded: $(date +%Y-%m-%d)"
    echo "status: $status"
    echo "source: $abs"
    echo "brief-key: $brief"
    echo "product: $product"
    echo "category: $category"
    awk -F'\t' '$1!="status"{ if ($3!="") printf "%s: %s | %s\n", $1, $2, $3; else printf "%s: %s\n", $1, $2 }' <<<"$fp"
  } > "$USER_ROOT/$id.md" 2>/dev/null || return 0
  echo "output-ledger: recorded $id ($status) -> $USER_ROOT/$id.md" >&2
}

cmd_query() {
  local brief="" product="" category="" exclude="" dna="" format="table"
  while [ $# -gt 0 ]; do
    case "$1" in
      --dna) dna="${2:-}"; shift 2 ;;
      --brief) brief="${2:-}"; shift 2 ;;
      --product) product=$(printf '%s' "${2:-}" | slug); shift 2 ;;
      --category) category="${2:-}"; shift 2 ;;
      --exclude) exclude="${2:-}"; shift 2 ;;
      --format) format="${2:-table}"; shift 2 ;;
      *) echo "output-ledger: unknown query option $1" >&2; return 1 ;;
    esac
  done
  if [ -n "$dna" ]; then
    [ -f "$dna" ] || { echo "output-ledger: $dna not found" >&2; return 1; }
    local k b p c
    k=$(keys_for_dna "$dna"); IFS=$'\t' read -r b p c <<<"$k"
    [ -z "$brief" ] && brief="$b"; [ -z "$product" ] && product="$p"; [ -z "$category" ] && category="$c"
    [ -z "$exclude" ] && exclude=$(abspath "$dna")
  fi

  local files=()
  while IFS=$'\t' read -r root tier; do
    [ -n "$root" ] || continue
    for f in "$root"/*.md; do [ -f "$f" ] && files+=("$tier"$'\t'"$f"); done
  done < <(tier_roots)

  printf '%s\n' "${files[@]+"${files[@]}"}" | awk -F'\t' \
    -v B="$brief" -v P="$product" -v C="$category" -v X="$exclude" -v FMT="$format" '
    function toks(s, arr,   n, i, w, parts, out) {
      s = tolower(s); gsub(/[^a-z0-9]+/, " ", s)
      n = split(s, parts, " "); out = 0
      for (i = 1; i <= n; i++) {
        w = parts[i]
        if (length(w) < 4 || w ~ /^(with|that|this|from|into|their|they|platform|product|products|service|services|tool|tools|site|website|page|homepage|company|business|which|where|over|across|between)$/) continue
        if (!(w in arr)) { arr[w] = 1; out++ }
      }
      return out
    }
    function catmatch(a, b,   A, Bt, na, nb, i, shared, mn) {
      if (a == "" || b == "") return 0

      na = toks(a, A); nb = toks(b, Bt)
      if (na == 0 || nb == 0) return 0
      shared = 0; for (i in A) if (i in Bt) shared++
      mn = (na < nb) ? na : nb
      return (shared >= 2 && shared * 2 >= mn)
    }
    BEGIN {
      nd = split("canvas|accent|type category|hero shape|dominant motif|section rhythm|effects", D, "|")
      ne = 0
    }
    {
      tier = $1; file = $2
      delete E; E["status"] = "draft"
      while ((getline line < file) > 0) {
        p = index(line, ":"); if (p == 0) continue
        k = substr(line, 1, p - 1); v = substr(line, p + 1); sub(/^[[:space:]]+/, "", v)
        E[k] = v
      }
      close(file)
      if (X != "" && E["source"] == X) next
      m = ""
      if (B != "" && E["brief-key"] == B) m = "brief"
      else if (P != "" && E["product"] == P) m = "product"
      else if (catmatch(C, E["category"])) m = "category"
      if (m == "") next
      ne++
      id[ne] = E["entry"]; mt[ne] = m; tr[ne] = tier; st[ne] = E["status"]
      same[ne] = (P != "" && E["product"] == P)
      for (i = 1; i <= nd; i++) val[ne, i] = E[D[i]]
    }
    END {
      if (FMT == "raw") {
        for (e = 1; e <= ne; e++) for (i = 1; i <= nd; i++)
          printf "%s\t%s\t%s\t%s\t%s\t%s\n", id[e], mt[e], tr[e], st[e], D[i], val[e, i]
        exit
      }
      print "## Output Ledger — framework attractor"
      printf "Keys: brief=%s product=%s category=\"%s\"\n\n", (B==""?"-":B), (P==""?"-":P), C
      na = 0; nb = 0; npd = 0; ncat = 0
      for (e = 1; e <= ne; e++) {
        if (st[e] == "approved" && same[e]) na++
        else { nb++; if (mt[e] == "category") ncat++ }
      }
      if (ne == 0) {
        print "No prior entries. Record \"Framework match: no prior entries\" in"
        print "design-dna.md. This is not a PASS: the next run on this brief will"
        print "be compared against this one."
        exit
      }
      printf "Prior draft entries: %d (category-only matches: %d). Approved priors for this product: %d.\n\n", nb, ncat, na
      if (nb > 0) {
        print "### Draft entries — the framework attractor"
        print ""
        for (i = 1; i <= nd; i++) {
          printf "%s:\n", D[i]
          for (e = 1; e <= ne; e++) {
            if (st[e] == "approved" && same[e]) continue
            v = val[e, i]; if (v == "") v = "(not recorded)"
            printf "  - [%s · %s] %s\n", mt[e], id[e], v
          }
        }
        print ""
      }
      if (na > 0) {
        print "### Approved priors for this product — brand evidence, NOT an attractor"
        print ""
        for (e = 1; e <= ne; e++) {
          if (!(st[e] == "approved" && same[e])) continue
          printf "%s (%s):\n", id[e], tr[e]
          for (i = 1; i <= nd; i++) printf "  %s: %s\n", D[i], val[e, i]
        }
        print ""
      }
      print "How to read this (63-design-territories §5.5 step 5; 64 §5 Q10):"
      print "- A dimension MATCHES when the surface lands in the same band as a"
      print "  prior value (lightness/temperature/chroma band, hue family, type"
      print "  family or category, same composition). A nudge inside the band"
      print "  (L 97 -> L 95) is a match, not a difference."
      print "- Count only OPEN matches. A match tagged forced is evidence"
      print "  convergence (CLAUDE.md §8.2) if, and only if, its Evidence Binding"
      print "  row rules the alternatives out. Otherwise reclassify it as open."
      print "- 3 or more OPEN matches against any one prior entry is a finding."
      print "  Category-only matches are weaker: report them, do not count them."
      print "- Resolve it with product evidence (Evidence Gaps), or on the §6.3"
      print "  table among territories already generated. Never by inventing a"
      print "  value to differ, and never by moving a value inside its band."
    }'
}

cmd_hook() {
  command -v jq >/dev/null 2>&1 || return 0
  local payload target
  payload=$(cat)
  target=$(jq -r '.tool_input.file_path // ""' <<<"$payload" 2>/dev/null) || return 0
  case "$target" in
    *design-dna.md) [ -f "$target" ] && cmd_record "$target" 2>/dev/null ;;
  esac
  return 0
}

case "${1:-}" in
  key)
    shift
    if [ $# -gt 0 ]; then printf '%s' "$*" | brief_key; else brief_key; fi
    ;;
  record) shift; cmd_record "${1:-}"; exit 0 ;;
  query) shift; cmd_query "$@"; rc=$?; [ $rc -eq 1 ] && exit 1; exit 0 ;;
  tiers) tier_roots ;;
  --hook) cmd_hook; exit 0 ;;
  -h|--help|"") grep '^#' "$0" | sed 's/^# \{0,1\}//'; [ -z "${1:-}" ] && exit 1; exit 0 ;;
  *) echo "output-ledger: unknown subcommand $1" >&2; exit 1 ;;
esac
