# Skill 04 — Typography: §5A.1–§5A.3, §5A.5 Typeface Selection Protocol (with the §4, §7, §8 and §10 selection items)

Read from `SKILL.md` §6.3 when a typeface is being chosen, paired, or
changed. The §5A gate paragraph and §5A.4 (tracking ramp) stay in
`SKILL.md`.

---

## 4. Principles (typeface-selection items)

8. **Every family cites its anatomy.** A font choice that cannot name the
   stroke model, contrast ratio, x-height proportion, aperture, and
   terminal style it was chosen for is not a choice — it is a default
   wearing a rationale. "Clean," "modern," "readable," "professional,"
   "elegant," and "premium" are struck from selection prose.
9. **The catalog is the source of family names.** Family names come from
   querying `references/knowledge/fonts/google-fonts.csv` with the
   anatomical descriptor, not from memory. A name that isn't in the
   catalog (or a licensed foundry face already in `design-dna.md`)
   doesn't ship.

---

## 5A. Typeface Selection Protocol (mandatory)

### 5A.1 Get the descriptor before touching the catalog

The descriptor is anatomical prose about how a typeface is *built*. Get
it, in this priority order:

1. **`inspiration-brief.md` Approved Principles** — a Level-3 typography
   principle with a `principle-id` tracing to a `card.md` /
   `observations.md`. This is the strongest source; use its wording
   verbatim as the query.
2. **A `card.md` / `observations.md` `**typography**` dimension note** —
   e.g. "Aeonik (premium humanist display sans) … LusionMono +
   IBMPlexMono for metadata-style discipline tags," "one rounded grotesk
   for all functional text," "high-contrast transitional serif." The
   `dim_typography` marker (`like` / `neutral` / `dislike` / `use-only` /
   `ignore`) governs whether this note is retrievable at all — a
   `dislike` note populates Rejected Principles instead, an `ignore`
   makes it non-retrievable, a `use-only` on another dimension makes the
   whole reference's typography off-limits.
3. **`design-philosophy` §3's emotional register** — if no inspiration
   ran, derive the descriptor from the register (audience, tone,
   category), *write it down in `design-dna.md`*, and only then query.
   Deriving it after picking a font is circular and rejected.

If the descriptor is an outcome adjective ("make it feel premium"), it is
not yet a descriptor — translate it to anatomy first (premium → which of:
high stroke contrast + fine hairlines + generous sidebearings [luxury
editorial]; or low contrast + tight spacing + large x-height + closed
apertures [technical precision]; or …). The register decides which.

### 5A.2 Query the catalog, term for term

Open `references/knowledge/fonts/google-fonts.csv` (1934 families).
Relevant columns: `Category` (Serif / Sans Serif / Display / Monospace /
Handwriting), `Stroke`, `Classifications`, `Keywords` (era/genre terms —
`geometric`, `humanist`, `grotesque`, `transitional`, `oldstyle`,
`didone`, `slab`, `editorial`, `decorative`, `code`/`terminal`), `Variable
Axes`, `Subsets`, `Popularity Rank`. Be honest about the CSV's grain: it
tags *category and era/genre*, not fine anatomy — it will not answer
"which families have ink traps" or "which have monolinear strokes" by
string match. Use it to narrow a **candidate set** by category/era/
variable-axis/license/script-support, then apply real typographic
knowledge of the specific candidates to confirm the finer anatomy (stroke
contrast degree, aperture width, terminal treatment, ink traps) before
naming one. A candidate that passes the CSV filter but doesn't actually
carry the finer anatomy claimed is not a match — recheck it rather than
asserting the CSV proves more than it tags.

Worked mappings — **descriptor → CSV filter → the anatomy you must then
verify by eye**. This table deliberately ends at *what to check*, not at
a family name. A third column naming winners would make the first two
columns decorative: the query would never actually run, and the same
handful of families would ship on every project regardless of descriptor
(this is not hypothetical — it was measured; see
`tests/example-leakage-report.md` §B2).

| Descriptor phrase | CSV filter (narrows candidates) | Anatomy to verify on each candidate before naming one |
|---|---|---|
| "geometric grotesque, low stroke contrast, industrial coldness" | `Category = Sans Serif` ∧ `Keywords ⊇ {geometric, grotesque}` | Monolinear stroke (near-zero thick/thin variation); closed or near-closed apertures; horizontal/vertical terminal cuts; circular rather than humanist `o` |
| "high-contrast transitional serif" | `Category = Serif` ∧ `Keywords ⊇ {transitional}` | Pronounced thick/thin ratio; vertical or near-vertical stress axis; bracketed serifs; does the contrast survive at your smallest display size? |
| "ink-trapped / editorial display serif" | `Category = Serif` ∧ `Keywords ⊇ {editorial, transitional, didone}` ∧ has `Variable Axes` | Actual ink traps at joins (not just sharp serifs); an `opsz` axis, or a display cut distinct from the text cut; behavior at 12px vs 96px |
| "humanist sans, tall x-height, open apertures" | `Category = Sans Serif` ∧ `Keywords ⊇ {humanist}` | x-height ÷ cap-height ≥ ~0.72; genuinely open `a`/`c`/`e`/`s` apertures; calligraphic stress remnant; distinguishable `Il1` |
| "branded technical mono for metadata" | `Category = Monospace` | Disambiguated `0O`/`Il1`; consistent advance width with the text face's rhythm; does it read as deliberate rather than as leftover code styling? |
| "warm oldstyle serif for long reading" | `Category = Serif` ∧ `Keywords ⊇ {oldstyle}` | Diagonal stress axis; modest contrast; generous x-height for the measure you're setting; test at your actual body size and line length, not at display size |

Run the query. Do not answer from recall — a family you can name without
querying is a family you know because it is popular, which is the one
property §5A.1 says must not decide this.

**On naming families in this skill.** Specific families appear in this
document only as scattered illustrations of an anatomical property, never
as a per-descriptor answer set, and they are **quarantined from candidate
generation**: a family is a valid candidate because *your query returned
it and you verified its anatomy*, never because this skill mentioned it.
If your shortlist is composed of families named in this file, that is the
signal you skipped the query.

Prefer families with `Variable Axes` when the design needs a wide weight
range or optical sizing (`opsz`). Do **not** sort by `Popularity Rank`
and take the top — that path leads straight back to Inter. Popularity is
a tiebreaker between two anatomically valid candidates, nothing more.

The result of this step is 2–4 candidate families per role, each with the
CSV row that narrowed it and the anatomical property you verified.
Record the rejected candidates too: a shortlist with no rejections is a
recalled answer wearing a query's clothes.

**Narrowing check: when the filter leaves almost one answer.** Run the
query through `validators/font-query.sh`, not by hand. Split the terms
into two kinds:

- `--require`: a hard constraint with a source, such as a script the
  product must render (`[supplied]` or `[source: …]` in
  `business-context.md`) or a license. These are never dropped.
- `--prefer`: everything else, such as an axis, a category or a keyword.

The script drops each preference term in turn and reports what it
excluded. If the full query leaves **3 or fewer** families, the filter
made the decision, not the product. Four of five runs of one brief
shipped the same display face because "Bengali" left 10 families and
"has a width axis" left 3, two of them Noto text faces
(`tests/logs/09-repetition-log-2026-10-26.md`). Nothing in the product
asked for a width axis. When this happens, the term that did the
excluding either earns its own Evidence Binding row (why does *this
product* need that property?) or is dropped, and the query runs again
wider. A small script subset is a real constraint. What is chosen
inside it still needs a reason.

### 5A.3 The two-family architecture and its functional split

Every project ships **one Display face + one Text face**. They are not
interchangeable and they are chosen against different criteria:

| | **Display face** (H1–H3, hero, pull quotes, numerals in stat blocks) | **Text face** (body, inputs, labels, table cells, nav, metadata, buttons) |
|---|---|---|
| **Job** | Carry the brand's aesthetic DNA — this is where the register is *felt* | Disappear — support the UI mechanics without drawing attention |
| **Anatomy to look for** | Distinctive terminals, ink traps, high or deliberately-flat contrast, extreme weights available, tight default apertures, personality at large sizes | Large x-height, open apertures, generous counters, low contrast, even color, hinted/legible at 14–16px, a true 400 and 500/600 |
| **Failure if wrong** | Bland headline that could be any product | Fatiguing body, ambiguous `1/l/I`, cramped form fields |
| **Catalog filter bias** | `Category = Display` or a `Serif`/`Sans Serif` with strong `Keywords` personality terms | `Category = Sans Serif` (usually), `Keywords ⊇ {readable, neutral}` *plus* a verified tall x-height |

Pairing logic: either **strong contrast** (expressive serif display +
neutral sans text; or a characterful display sans + a plainer text sans
with clearly different structure) or **shared DNA** (superfamily, same
foundry, different optical sizes). Avoid the mushy middle — two similar-
but-not-matching grotesques.

A single-family system is allowed only when `inspiration-brief.md`
explicitly calls for an austere systems/terminal register, and then the
one family must do both jobs (a mono or a grotesque with a real optical
range), with the exception recorded in `design-dna.md`.

### 5A.5 Record it

In `design-dna.md`, for each of the two faces:

```
Display face: <Family> — <Category>/<Classification from CSV>.
  Anatomy: <stroke model>, <contrast>, <x-height>, <aperture>, <terminals>.
  Chosen for: <register/audience/behavior citation that predates this decision>.
  Catalog row: google-fonts.csv line <n>.  License: <from google-font-licenses.json>.
  Catalog query: <require and prefer terms> → <N> candidates.
    At N ≤ 3, on the same line: Deciding term: <term> — <Evidence Binding row>.
Text face: <Family> — … (same fields)
Tracking ramp: per §5A.4, tokens <…>.
```

An unbound entry (no pre-existing citation) fails
`validators/specificity-scan.sh` exactly as any other unbound visual
decision does.

---

## 7. Best Practices (typeface-selection items)

- Pick the typeface pairing before any layout work starts, and test it
  against a real headline + real paragraph of the product's actual
  content — not lorem ipsum, which hides pairing problems that emerge
  with real word lengths and punctuation.
- When pairing a display and body face, look for either strong contrast
  (serif display + sans body, or vice versa) or a shared structural DNA
  (same foundry/system, different optical sizes) — awkward pairings
  usually sit in the middle: similar-but-not-matching sans-serifs.
- Write the anatomical descriptor down before opening the catalog (§5A.1)
  — a one-line note in `design-dna.md` prevents the query from silently
  drifting back to "whatever's familiar" mid-search.
- When a candidate family only shows up because it's high in `Popularity
  Rank`, treat that as a reason to look harder, not a reason to pick it —
  popularity correlates with genericness, not fit.

---

## 8. Anti-patterns (typeface-selection items)

- **Buzzword justification.** "We chose this font because it's clean and
  modern" in `design-dna.md` — an adjective pair that could justify any
  of a thousand sans-serifs, which is exactly why it justifies none of
  them. If the sentence would still be true with the family name swapped
  for a different one, it isn't a justification.
- **Single-family shortcut.** Shipping one grotesque for both headline
  and body because pairing felt like extra work, with no
  `inspiration-brief.md` austerity exception on record.

---

## 10. Checklists (type-system checklist)

**Before finalizing a type system for a product:**
- [ ] Neither face is Inter, Roboto, Open Sans, or a `system-ui` stack —
      unless `inspiration-brief.md` explicitly demands a data-dense
      utilitarian interface, with the exception recorded
- [ ] An anatomical descriptor (not an outcome adjective) exists for each
      face, sourced per §5A.1's priority order
- [ ] Each family was resolved by querying `google-fonts.csv`, not
      recalled from memory (§5A.2), and its finer anatomy was confirmed
      against real typographic knowledge, not just the CSV's coarse tags
- [ ] The query ran through `validators/font-query.sh`. If it left ≤ 3
      families, the deciding term is named with its own evidence row,
      or was dropped and the query rerun (§5A.2 Narrowing check)
- [ ] Display face and Text face are both assigned, doing their distinct
      jobs (§5A.3) — not one face doing both without a recorded exception
- [ ] Typeface pairing tested against real content, not lorem ipsum
- [ ] Pairing traces to the emotional register (design-philosophy §3)
- [ ] No more than 2 typefaces (3 if a scoped mono face)
- [ ] Every scale step has a defined, size-appropriate line-height
- [ ] A tracking ramp is defined — negative on display, positive on
      all-caps micro-labels, default on body (§5A.4) — not flat throughout
- [ ] Both faces, their anatomy, and their catalog rows are recorded in
      `design-dna.md` (§5A.5)
