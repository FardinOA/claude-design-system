#!/usr/bin/env bash
#
# font-query.sh — query references/knowledge/fonts/google-fonts.csv and
# report which filter term made the decision.
#
# Measured failure (tests/logs/09-repetition-log-2026-10-26.md, §6b row
# 2): four of five runs chose the same display face. Filtering the
# catalog for Bengali leaves 10 families; adding "has a width axis"
# leaves 3, and two of those are Noto text faces. The width-axis
# requirement chose the font. The product never did. A filter that
# leaves one answer has made the decision, so the requirement behind
# it needs its own evidence (04-typography §5A.2, CLAUDE.md §8.4).
#
# Two kinds of term:
#   --require FIELD=VALUE   a hard constraint with a source: script
#                           support the product must render, a license.
#                           Never dropped.
#   --prefer  FIELD=VALUE   everything else: an axis, a category, a
#                           keyword. Each is dropped in turn to show
#                           what it excluded.
# FIELD: subset | axis | category | keyword | stroke | classification
# Matching is a case-insensitive substring test on that CSV column.
#
# Usage:
#   validators/font-query.sh --require subset=bengali --prefer axis=wdth
#   validators/font-query.sh --require subset=bengali --prefer category="Sans Serif" --prefer keyword=humanist
#
# Output: the candidate set, then one line per --prefer term with the
# set size when that term alone is dropped. If the full query leaves 3
# or fewer candidates (FONT_QUERY_NARROW, default 3 — §5A.2 wants 2-4
# per role and one query usually feeds two roles), it prints NARROW and
# names the deciding term(s):
# record them in design-dna.md as
#   Catalog query: <terms> → N candidates. Deciding term: <term> — <evidence row>
# or drop the term. specificity-scan.sh reports a recorded query of
# <= 3 candidates with no Deciding term line.
#
# Exit codes: 0 ok (including NARROW: it is a prompt, not a block);
# 1 usage; fails open (0) without python3.

set -uo pipefail

SELF_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
CSV="${CLAUDE_PLUGIN_ROOT:-$(cd -- "$SELF_DIR/.." && pwd)}/references/knowledge/fonts/google-fonts.csv"

case "${1:-}" in -h|--help|"") grep '^#' "$0" | sed 's/^# \{0,1\}//'; [ -z "${1:-}" ] && exit 1; exit 0 ;; esac
command -v python3 >/dev/null 2>&1 || { echo "font-query: python3 unavailable — skipping" >&2; exit 0; }
[ -f "$CSV" ] || { echo "font-query: catalog not found at $CSV" >&2; exit 1; }

python3 -I - "$CSV" "$@" <<'PY'
import csv, os, sys

COLS = {"subset": "Subsets", "axis": "Variable Axes", "category": "Category",
        "keyword": "Keywords", "stroke": "Stroke", "classification": "Classifications"}

path, args = sys.argv[1], sys.argv[2:]
req, pref = [], []
i = 0
while i < len(args):
    flag = args[i]
    if flag not in ("--require", "--prefer") or i + 1 >= len(args) or "=" not in args[i + 1]:
        sys.exit(f"font-query: expected --require/--prefer FIELD=VALUE, got {flag!r}")
    field, value = args[i + 1].split("=", 1)
    if field.lower() not in COLS:
        sys.exit(f"font-query: unknown field {field!r} (use {', '.join(COLS)})")
    (req if flag == "--require" else pref).append((field.lower(), value))
    i += 2

rows = list(csv.DictReader(open(path, newline="", encoding="utf-8")))

def hit(row, term):
    field, value = term
    return value.lower() in (row.get(COLS[field]) or "").lower()

def run(terms):
    return [r for r in rows if all(hit(r, t) for t in terms)]

def show(t):
    return f"{t[0]}={t[1]}"

full = run(req + pref)
print(f"Catalog: {len(rows)} families")
print(f"Required (hard, sourced): {', '.join(map(show, req)) or 'none'} -> {len(run(req))}")
print(f"Full query: {', '.join(map(show, req + pref)) or 'none'} -> {len(full)}")
for r in full[:40]:
    print(f"  - {r['Family']}  [{r['Category']}; axes: {r.get('Variable Axes') or '-'}]")
if len(full) > 40:
    print(f"  … {len(full) - 40} more")

deciding = []
if pref:
    print("\nLeave-one-out (each preference dropped alone):")
    for t in pref:
        n = len(run(req + [p for p in pref if p is not t]))
        grows = n > len(full)
        print(f"  without {show(t):<28} -> {n}{'   (this term excluded ' + str(n - len(full)) + ')' if grows else ''}")
        if grows:
            deciding.append(t)

NARROW = int(os.environ.get("FONT_QUERY_NARROW", "3"))
if len(full) <= NARROW:
    print("\nNARROW: the query leaves", len(full), "candidate(s). The filter is making the decision.")
    if deciding:
        print("Deciding term(s):", ", ".join(map(show, deciding)))
        print("Each needs its own Evidence Binding row from a product document — why THIS product")
        print("needs that property — or it is dropped and the query rerun. A requirement chosen")
        print("because it sounded right for the register is the decision the product never made.")
    else:
        print("Only hard constraints remain. Record that the constraint, with its source, decided it.")
PY
