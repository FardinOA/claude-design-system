#!/usr/bin/env bash
#
# inspiration-index.sh — build and query the inspiration library index.
#
# The inspiration library is many small card.md files across three tiers
# (docs/inspiration-library-architecture.md §2). This script is the only
# thing that reads them in bulk, so /inspiration-search never loads the
# catalog into context — it asks this script and gets back only matches.
#
# Subcommands:
#   build              parse every card.md across all tiers -> _index/index.{tsv,json}, tags.json
#   search [filters]   score cards against a task profile, print the top matches
#   validate [path]    check card front-matter against taxonomy.md + required fields
#   tiers              print the resolved tier roots
#
# Tier roots (override with env):
#   bundled  ${CLAUDE_PLUGIN_ROOT:-<repo>}/references/inspiration
#   user     ${SUDO_DESIGNER_INSPIRATION_HOME:-$HOME/.claude/sudo-designer/inspiration}
#   project  $PWD/inspiration            (only if it exists)
#
# The merged index is written to the USER tier's _index/.
#
# search filters (all optional, repeatable comma lists):
#   --screen-type a,b        --components a,b        --characteristics a,b
#   --product-category a,b   --platform a,b
#   --dimension NAME         only cards where NAME is retrievable (repeatable)
#   --tier bundled,user,project
#   --limit N               (default 8)
#   --format table|paths|tsv (default table)
#
# Exit codes: 0 ok / 1 usage or not-found / 2 validate found problems
# Fails open (exit 0) on missing awk — see slop-scan.sh for the rationale.

set -uo pipefail

command -v awk >/dev/null 2>&1 || { echo "inspiration-index: awk unavailable — skipping" >&2; exit 0; }

# ---------------------------------------------------------------- roots
SELF_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
REPO_ROOT=$(cd -- "$SELF_DIR/.." && pwd)
BUNDLED_ROOT="${CLAUDE_PLUGIN_ROOT:-$REPO_ROOT}/references/inspiration"
USER_ROOT="${SUDO_DESIGNER_INSPIRATION_HOME:-$HOME/.claude/sudo-designer/inspiration}"
PROJECT_ROOT="$PWD/inspiration"

INDEX_DIR="$USER_ROOT/_index"
TAXONOMY="$BUNDLED_ROOT/_index/taxonomy.md"

DIMS="layout typography color geometry surface imagery motion hierarchy"

tier_roots() {
  printf '%s\tbundled\n' "$BUNDLED_ROOT"
  [ -d "$USER_ROOT" ] && printf '%s\tuser\n' "$USER_ROOT"
  [ -d "$PROJECT_ROOT" ] && printf '%s\tproject\n' "$PROJECT_ROOT"
  return 0
}

# Parse one card.md's YAML front-matter -> KEY=VALUE lines on stdout.
# Flow-style lists ([a, b]) are emitted as comma-joined bare values.
parse_front_matter() {
  awk '
    NR==1 && $0!~/^---[[:space:]]*$/ { exit }
    NR==1 { infm=1; next }
    infm && /^---[[:space:]]*$/ { exit }
    infm {
      line=$0
      sub(/[[:space:]]*#.*$/, "", line)                     # strip trailing comments
      if (line ~ /^[[:space:]]*$/) next
      key=line; val=line
      sub(/:.*$/, "", key);  gsub(/[[:space:]]/, "", key)
      sub(/^[^:]*:[[:space:]]*/, "", val)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
      gsub(/^["'\''"]|["'\''"]$/, "", val)
      if (val ~ /^\[.*\]$/) {                               # flow list
        gsub(/^\[[[:space:]]*|[[:space:]]*\]$/, "", val)
        gsub(/[[:space:]]*,[[:space:]]*/, ",", val)
      }
      if (key != "") print key "=" val
    }
  ' "$1"
}

# card.md + tier + dir -> one TSV row (18 cols). Front-matter parse and
# the §4 retrievability rule both run here, in awk (bash 3.2 has no
# associative arrays).
card_to_tsv() {
  awk -v tier="$2" -v dir="$3" -v dims="$4" '
    function trim(s){ gsub(/^[[:space:]]+|[[:space:]]+$/, "", s); return s }
    NR==1 && $0!~/^---[[:space:]]*$/ { bad=1; exit }
    NR==1 { infm=1; next }
    infm && /^---[[:space:]]*$/ { infm=0; done=1; next }
    infm {
      line=$0; sub(/[[:space:]]*#.*$/, "", line)
      if (line ~ /^[[:space:]]*$/) next
      key=line; sub(/:.*$/, "", key); gsub(/[[:space:]]/, "", key)
      val=line; sub(/^[^:]*:[[:space:]]*/, "", val); val=trim(val)
      gsub(/^["'\''"]|["'\''"]$/, "", val)
      if (val ~ /^\[.*\]$/) { gsub(/^\[[[:space:]]*|[[:space:]]*\]$/, "", val); gsub(/[[:space:]]*,[[:space:]]*/, ",", val) }
      F[key]=val
    }
    END{
      if (bad) exit 1
      n=split(dims, D, " ")
      any_useonly=0
      for(i=1;i<=n;i++){ p=F["dim_" D[i]]; if(p=="") p="neutral"; PREF[D[i]]=p; if(p=="use-only") any_useonly=1 }
      retr=""; dislike=""; useonly=""; ignore=""
      for(i=1;i<=n;i++){ d=D[i]; p=PREF[d]
        if(p=="use-only") useonly=useonly","d
        else if(p=="dislike") dislike=dislike","d
        else if(p=="ignore") ignore=ignore","d
        if(any_useonly){ if(p=="use-only") retr=retr","d }
        else { if(p!="dislike" && p!="ignore") retr=retr","d }
      }
      sub(/^,/,"",retr); sub(/^,/,"",dislike); sub(/^,/,"",useonly); sub(/^,/,"",ignore)
      id=F["id"]; if(id=="") { m=dir; sub(/.*\//,"",m); id=m }
      printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n",
        id, tier, F["source_type"], F["source"], F["captured"], F["product"], F["screen"],
        F["product_category"], F["screen_type"], F["platform"], F["characteristics"], F["components"],
        retr, dislike, useonly, ignore, F["confidence"], dir
    }
  ' "$1"
}

# ---------------------------------------------------------------- build
cmd_build() {
  mkdir -p "$INDEX_DIR" || { echo "cannot create $INDEX_DIR" >&2; exit 1; }
  local tsv="$INDEX_DIR/index.tsv"
  local json="$INDEX_DIR/index.json"
  local tagsjson="$INDEX_DIR/tags.json"
  : > "$tsv"

  local count=0
  while IFS=$'\t' read -r root tier; do
    [ -d "$root" ] || continue
    while IFS= read -r card; do
      [ -n "$card" ] || continue
      local dir; dir=$(dirname -- "$card")
      case "$dir" in *"/_index"*|*"/node_modules/"*) continue ;; esac
      card_to_tsv "$card" "$tier" "$dir" "$DIMS" >> "$tsv" && count=$((count+1))
    done < <(find "$root" -maxdepth 5 -name card.md 2>/dev/null)
  done < <(tier_roots)

  # JSON projections (best-effort; the .tsv is what search uses)
  awk -F'\t' '
    function arr(s,   n,a,i,out){ if(s==""){return "[]"} n=split(s,a,","); out="[";
      for(i=1;i<=n;i++){ gsub(/"/,"\\\"",a[i]); out=out (i>1?",":"") "\"" a[i] "\"" } return out"]" }
    function esc(s){ gsub(/\\/,"\\\\",s); gsub(/"/,"\\\"",s); return s }
    BEGIN{ print "["; first=1 }
    {
      if(!first) print ","; first=0
      printf "  {\"id\":\"%s\",\"tier\":\"%s\",\"source_type\":\"%s\",\"source\":\"%s\",\"captured\":\"%s\",\"product\":\"%s\",\"screen\":\"%s\",\"product_category\":%s,\"screen_type\":%s,\"platform\":%s,\"characteristics\":%s,\"components\":%s,\"retrievable_dimensions\":%s,\"dislike_dimensions\":%s,\"use_only_dimensions\":%s,\"ignore_dimensions\":%s,\"confidence\":\"%s\",\"dir\":\"%s\"}",
        esc($1),esc($2),esc($3),esc($4),esc($5),esc($6),esc($7),
        arr($8),arr($9),arr($10),arr($11),arr($12),arr($13),arr($14),arr($15),arr($16),
        esc($17),esc($18)
    }
    END{ print "\n]" }
  ' "$tsv" > "$json"

  awk -F'\t' '
    function add(list,id,   n,a,i){ n=split(list,a,","); for(i=1;i<=n;i++) if(a[i]!="") T[a[i]]=T[a[i]]","id }
    { add($8,$1); add($9,$1); add($10,$1); add($11,$1); add($12,$1) }
    END{
      print "{"; first=1
      for(t in T){ v=T[t]; sub(/^,/,"",v); n=split(v,a,",");
        if(!first) print ","; first=0
        printf "  \"%s\": [", t
        for(i=1;i<=n;i++) printf "%s\"%s\"", (i>1?",":""), a[i]
        printf "]" }
      print "\n}"
    }
  ' "$tsv" > "$tagsjson"

  echo "inspiration-index: $count card(s) indexed -> $INDEX_DIR/"
}

# --------------------------------------------------------------- search
cmd_search() {
  local f_stype="" f_comps="" f_chars="" f_pcat="" f_plat="" f_tiers=""
  local f_dims="" limit=8 format="table"
  while [ $# -gt 0 ]; do
    case "$1" in
      --screen-type) f_stype="$2"; shift 2 ;;
      --components) f_comps="$2"; shift 2 ;;
      --characteristics) f_chars="$2"; shift 2 ;;
      --product-category) f_pcat="$2"; shift 2 ;;
      --platform) f_plat="$2"; shift 2 ;;
      --dimension) f_dims="$f_dims,$2"; shift 2 ;;
      --tier) f_tiers="$2"; shift 2 ;;
      --limit) limit="$2"; shift 2 ;;
      --format) format="$2"; shift 2 ;;
      *) echo "unknown flag: $1" >&2; exit 1 ;;
    esac
  done
  f_dims=${f_dims#,}

  local tsv="$INDEX_DIR/index.tsv"
  [ -f "$tsv" ] || { echo "no index yet — run: inspiration-index.sh build" >&2; exit 1; }

  awk -F'\t' -v stype="$f_stype" -v comps="$f_comps" -v chars="$f_chars" \
      -v pcat="$f_pcat" -v plat="$f_plat" -v tiers="$f_tiers" -v dims="$f_dims" \
      -v limit="$limit" -v format="$format" '
    function overlap(want, have,   n,m,i,j,wa,ha,c){
      if(want=="") return 0
      n=split(want,wa,","); m=split(have,ha,","); c=0
      for(i=1;i<=n;i++) for(j=1;j<=m;j++) if(wa[i]!="" && wa[i]==ha[j]) c++
      return c
    }
    function has(list,item,   n,a,i){ n=split(list,a,","); for(i=1;i<=n;i++) if(a[i]==item) return 1; return 0 }
    BEGIN{ W_st=5; W_co=4; W_ch=2; W_pc=2; W_pl=1 }
    {
      id=$1; tier=$2; retr=$13; dir=$18
      if(tiers!="" && !has(tiers,tier)) next

      # dimension gate: every requested dimension must be retrievable on this card
      if(dims!=""){ n=split(dims,da,","); ok=1
        for(i=1;i<=n;i++) if(da[i]!="" && !has(retr,da[i])) ok=0
        if(!ok) next
      }

      s  = W_st*overlap(stype,$9)
      s += W_co*overlap(comps,$12)
      s += W_ch*overlap(chars,$11)
      s += W_pc*overlap(pcat,$8)
      s += W_pl*overlap(plat,$10)
      s += (tier=="project"?3:(tier=="user"?1:0))
      if(s<=0) next

      matched=""
      if(overlap(stype,$9))  matched=matched "screen_type "
      if(overlap(comps,$12)) matched=matched "components "
      if(overlap(chars,$11)) matched=matched "characteristics "
      if(overlap(pcat,$8))   matched=matched "product_category "
      if(overlap(plat,$10))  matched=matched "platform "

      rows[NR]=sprintf("%d\t%s\t%s\t%s\t%s\t%s", s, id, tier, matched, retr, dir)
      score[NR]=s
    }
    END{
      # simple selection sort by score desc
      cnt=0; for(k in rows) idx[++cnt]=k
      for(a=1;a<=cnt;a++) for(b=a+1;b<=cnt;b++) if(score[idx[b]]>score[idx[a]]){ t=idx[a]; idx[a]=idx[b]; idx[b]=t }
      shown=0
      if(format=="table") print "score | id | tier | matched-on | retrievable-dims | dir"
      if(format=="table") print "----- | -- | ---- | ---------- | ---------------- | ---"
      for(a=1;a<=cnt && shown<limit;a++){
        split(rows[idx[a]], r, "\t")
        if(format=="paths"){ print r[6] }
        else if(format=="tsv"){ print rows[idx[a]] }
        else { printf "%s | %s | %s | %s | %s | %s\n", r[1], r[2], r[3], r[4], r[5], r[6] }
        shown++
      }
      if(shown==0) print "(no matches — widen the query or add references with /inspiration-add)"
      else if(shown<3 && format=="table") print "\n(only " shown " match(es) cleared the threshold — say so in the brief rather than padding)"
    }
  ' "$tsv"
}

# ------------------------------------------------------------- validate
cmd_validate() {
  local target="${1:-}"
  local -a cards=()
  if [ -n "$target" ]; then
    cards=("$target")
  else
    while IFS=$'\t' read -r root _t; do
      [ -d "$root" ] || continue
      while IFS= read -r c; do case "$c" in *"/_index"*) ;; *) cards+=("$c") ;; esac; done \
        < <(find "$root" -maxdepth 5 -name card.md 2>/dev/null)
    done < <(tier_roots)
  fi

  local vocab=""
  if [ -f "$TAXONOMY" ]; then
    # tokens live only inside ``` fenced blocks in taxonomy.md
    vocab=$(awk '/^```/{f=!f;next} f' "$TAXONOMY" 2>/dev/null \
      | tr ' \t' '\n\n' | grep -E '^[a-z][a-z0-9-]+$' | sort -u | tr '\n' ' ')
  fi

  # pull one key from a parsed "k=v" blob
  fm_get() { printf '%s\n' "$1" | awk -F= -v k="$2" '$1==k{sub(/^[^=]*=/,"");print;exit}'; }

  if [ "${#cards[@]}" -eq 0 ]; then echo "inspiration-index: no card.md files found"; exit 0; fi

  local problems=0
  for c in "${cards[@]}"; do
    [ -f "$c" ] || { echo "MISSING: $c"; problems=$((problems+1)); continue; }
    local blob; blob=$(parse_front_matter "$c")
    local id schema; id=$(fm_get "$blob" id); schema=$(fm_get "$blob" schema)
    [ -n "$schema" ] || { echo "$c: no schema:"; problems=$((problems+1)); }
    for req in id source_type source captured screen_type; do
      [ -n "$(fm_get "$blob" "$req")" ] || { echo "$c: missing required key '$req'"; problems=$((problems+1)); }
    done
    local slug; slug=$(basename -- "$(dirname -- "$c")")
    [ -z "$id" ] || [ "$id" = "$slug" ] || { echo "$c: id '$id' != directory '$slug'"; problems=$((problems+1)); }
    for d in $DIMS; do
      local pv; pv=$(fm_get "$blob" "dim_$d"); [ -n "$pv" ] || pv=neutral
      case "$pv" in like|neutral|dislike|use-only|ignore) ;; *) echo "$c: dim_$d has invalid value '$pv'"; problems=$((problems+1)) ;; esac
    done
    if [ -n "$vocab" ]; then
      for field in product_category screen_type platform characteristics components; do
        local val; val=$(fm_get "$blob" "$field"); [ -n "$val" ] || continue
        local t; for t in ${val//,/ }; do
          case " $vocab " in *" $t "*) ;; *) echo "$c: $field tag '$t' not in taxonomy.md"; problems=$((problems+1)) ;; esac
        done
      done
    fi
  done

  if [ "$problems" -eq 0 ]; then echo "inspiration-index: ${#cards[@]} card(s) valid"; exit 0; fi
  echo "inspiration-index: $problems problem(s)"; exit 2
}

# ------------------------------------------------------------------ main
case "${1:-}" in
  build) shift; cmd_build "$@" ;;
  search) shift; cmd_search "$@" ;;
  validate) shift; cmd_validate "$@" ;;
  tiers) tier_roots ;;
  *) sed -n '2,40p' "$0"; exit 1 ;;
esac
