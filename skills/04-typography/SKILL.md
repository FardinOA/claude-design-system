---
name: typography
description: Use this skill whenever text hierarchy, headings, body copy, or reading experience is being designed — after design-tokens and layout are established, before or during component work. Governs how hierarchy is built from weight, contrast, spacing, color, leading, and tracking rather than font-size alone, defines the named type scale, sets reading-width and optical-alignment rules, and enforces evidence-based typeface selection: a two-family Display+Text architecture chosen by querying `references/knowledge/fonts/google-fonts.csv` against the inspiration brief's anatomical descriptors, never a fallback to Inter/Roboto/Open Sans/system-ui. Trigger on requests like "style this heading," "fix the text hierarchy," "make this more readable," "design the type scale," "pick a font," or any front-end work involving headings, body text, or copy-heavy sections — even if the user doesn't say "typography" explicitly. Never build hierarchy with font-size as the only lever, and never select a typeface without a stated structural-anatomy reason.
---

# Skill 04 — Typography

**Role modeled:** Type-focused Senior Product Designer
**Consulted:** after `design-tokens` (type scale exists) and
`layout-system` (structure exists), whenever headings, body copy, or any
text-heavy surface is being designed
**Depends on:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`
**Feeds into:** `09-component-design`, `18-copywriting`,
`11-landing-page-design`

---

## 1. Purpose

Typography is where most of a product's actual reading happens, and where
most hierarchy problems are misdiagnosed as "needs to be bigger." This
skill's job is to make hierarchy a function of several levers working
together — weight, size, color, spacing, leading — so that "bigger" stops
being the only tool reached for, and so body copy is genuinely comfortable
to read rather than just present.

---

## 2. Philosophy

**Hierarchy is multi-dimensional, size is one dimension.** A `text-lg
semibold gray-900` label can outweigh a `text-2xl regular gray-400` heading
despite being smaller, because weight and color contrast are doing more
work than size. Treating font-size as the only hierarchy lever is why
type scales balloon to 15+ sizes — designers reach for a new size every
time they need a new hierarchy level, when weight or color would have
solved it without growing the scale.

**Reading is physical before it's cognitive.** Line length, line height,
and letter spacing determine whether reading feels effortless or
fatiguing before the reader has processed a single word of meaning. These
are not aesthetic details — they're the difference between copy that gets
read and copy that gets skipped.

**Exactly two typefaces, rarely three — never one.** A single-family
interface is a default, not a decision: it is what you get when no
pairing was designed. The mandated architecture is a **Display face**
(H1–H3, hero, pull quotes — carries the brand's aesthetic DNA) and a
**Text face** (body, inputs, labels, metadata, tables — purely
structural, built for UI mechanics). A third face (numbers/monospace
data, or a branded technical mono) is the outer limit. Every face beyond
two is another set of loading, pairing, and consistency problems for
diminishing identity return — but collapsing to one face to avoid that
cost forfeits the display/text functional split entirely, which is
worse. See §5A.3 for the split and its rationale; a single-family system
ships only when `inspiration-brief.md` explicitly calls for one (a
deliberately austere, systems-programming or terminal register), and
that reason is recorded.

**Type sets tone before anyone reads a word.** A geometric sans reads
differently than a humanist sans, which reads differently than a serif —
readers register "trustworthy," "playful," "premium," "technical" from
typeface choice alone, often before conscious reading starts. This choice
should trace directly to the emotional register (`design-philosophy` §3).

**A typeface is chosen by its anatomy, not by its reputation.** The
question is never "what's a good, safe font" — that question has exactly
one trained-in answer (Inter, then Roboto, then Open Sans, then
`system-ui`), and reaching for it is the typographic form of the
generic-AI default `CLAUDE.md` §2 exists to prevent. The question is:
what stroke model, contrast, aperture, x-height, terminal shape, and
width does *this* product's register and *this* task's inspiration
evidence call for — and which family in the catalog actually has those
properties. Selection is a **burden of proof**: every family named must
be justified by structural anatomy ("a geometric grotesque with near-
monolinear stroke and closed apertures for industrial coldness"), never
by outcome adjectives ("clean," "modern," "readable," "professional,"
"premium" — those describe how finished work is received, not how a
typeface is built).

---

## 3. Mental Models

**The Hierarchy Toolkit.** Five independent levers, used in combination:
size (from the type scale), weight (4 steps, per `design-tokens` §5.2),
color/contrast (semantic text tokens), spacing (proximity and whitespace
around text), and leading/tracking (line-height and letter-spacing).
Strong hierarchy usually moves 2–3 levers together (bigger + bolder +
higher contrast) rather than relying on one.

**Optical Line Length.** Comfortable reading sits around 50–75 characters
per line (roughly 60–70 as a sweet spot) for body text. Below ~45,
reading feels choppy (eyes bounce too often); above ~85, readers lose
their place on the line return. This is a hard constraint, not a
preference — it should cap `max-width` on any body-copy container
regardless of how wide the layout column is.

**Leading Scales Inversely with Size.** Larger text needs proportionally
*less* line-height (tight leading on a `text-5xl` headline looks
intentional; the same ratio on `text-sm` body copy feels cramped and hard
to read). Smaller text needs proportionally *more* line-height. This is
why the type scale in `design-tokens` §5.2 pairs each size with its own
line-height rather than a single global ratio.

**Contrast Does Double Duty.** Color contrast (dark text vs. light text)
communicates both readability (accessibility) and hierarchy (primary vs.
secondary vs. muted) simultaneously — see `color-system` and
`accessibility-specialist` for the minimum-contrast floor this must never
go below regardless of hierarchy intent.

**The Anatomy Translation Layer.** The agent does not pick a font — it
*translates*. Inspiration evidence (an `inspiration-brief.md` Approved
Principle, a `card.md` / `observations.md` **typography** dimension note,
a `design-dna.md` Evidence Binding row) arrives as anatomical prose:
"high-contrast transitional serif," "rounded grotesk with tall x-height,"
"branded technical mono for metadata," "editorial display sans with ink
traps." Those exact descriptors are the query. They narrow
`references/knowledge/fonts/google-fonts.csv`'s `Category`, `Stroke`,
`Classifications`, and `Keywords` columns to a candidate set, which real
typographic knowledge of those specific candidates then confirms or
rejects against the finer anatomy the descriptor named (§5A.2 — the CSV
tags category and era, not stroke contrast or ink traps by string match).
The output is a real, catalog-backed family name — one the query
returned and whose anatomy you verified — not a name recalled from
training on "safe font" alone, and not a name recalled from this
skill's own pages (§5A.2's quarantine rule). If no descriptor exists
yet because no inspiration ran, the
descriptor is derived from `design-philosophy` §3's register *first*,
written down, and *then* used as the query — the sequence is always
descriptor → catalog query → family, never family → back-rationalized
descriptor (that inverts `CLAUDE.md` §1.4 and is rejected the same way).

**Typographic Tension, Not Flat Tracking.** Letter-spacing is a hierarchy
lever, and leaving it at the browser default (`0` / `normal`) everywhere
wastes it. Large display type is set *tighter* than default so headlines
read as dense architectural blocks; small all-caps UI labels are set
*looser* than default so the caps don't jam together. A type system where
every element sits at `letter-spacing: normal` has skipped this lever
entirely — see §5A.4 for the required ramp.

**Line Breaks Are Composed, Not Left to the Container.** A large display
headline (`text-4xl` and above) that wraps across multiple lines should
break where the *phrasing* naturally pauses, not wherever a fixed
container width happens to force a wrap. "Your phone / is now the /
loudest thing / in the room" breaks mid-clause — the eye has to hold
"is now the" incomplete until the next line resolves it, which reads as
accidental, not composed. The same words broken at clause boundaries
("Your phone is now / the loudest thing / in the room") read as
deliberate because each line is a complete thought. This is a real
readability cost, not a stylistic nitpick — check it explicitly at
every breakpoint a headline actually renders at, since a break that
works at one width can land mid-clause at another.

---

## 4. Principles

1. **Never reach for a new size when weight or color would do the job.**
   The type scale should stay closed (per `design-tokens` §5.2) —
   hierarchy problems are usually solved by combining levers, not adding
   sizes.
2. **Body copy optimizes for reading, not for filling space.** Line
   length, line height, and paragraph spacing are chosen for comfortable
   reading, full stop — never stretched to fill a wider column just
   because the column is wide.
3. **One Display face, one Text face, maybe one mono face. Never zero
   pairing.** No more than three; no fewer than two. The Display/Text
   split is functional (§5A.3), not stylistic.
4. **Weight communicates importance more efficiently than size.** A
   `semibold` word among `regular` text draws the eye without disrupting
   the reading rhythm the way a size jump does.
5. **Tone is chosen once, deliberately, and applied consistently** — the
   typeface pairing traces to the emotional register, not to what looked
   good in isolation.
6. **Headings are structure, not decoration.** Heading levels (`h1`…`h4`)
   map to actual document/information structure, not to "whatever size
   looks right visually" — semantic correctness and visual hierarchy
   should agree, not fight (see `accessibility-specialist`).
7. **The defaults are banned.** Inter, Roboto, Open Sans, and
   `system-ui`/`-apple-system` font stacks are not selectable. The only
   exception is an `inspiration-brief.md` that explicitly calls for a
   data-dense, purely utilitarian interface (a dashboard, an admin
   console, a trading terminal) — and even then the reason is written
   into `design-dna.md`, not assumed.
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
10. **Letter-spacing is never left flat.** Display sizes get negative
    tracking; all-caps micro-labels get positive tracking; body stays at
    the family's designed default. A system where everything is
    `letter-spacing: normal` skipped a lever (§5A.4).

---

## 5. Rules

- Never use font-size as the only signal of hierarchy — pair it with at
  least one of weight, color, or spacing.
- Never let body copy exceed ~75 characters per line — cap container
  width regardless of available column width (`03-layout-system`).
- Never use more than two typefaces in a single product (three only if the
  third is a clearly-scoped monospace/data face).
- Never ship a single-family interface. The mandatory architecture is one
  Display face + one Text face (§5A.3). The sole exception is an
  `inspiration-brief.md` that explicitly calls for a mono-family austere
  register, recorded in `design-dna.md`.
- Never select Inter, Roboto, Open Sans, or a `system-ui` / `-apple-system`
  stack. These are forbidden unless `inspiration-brief.md` explicitly
  dictates a data-dense, purely utilitarian interface — and that
  exception is written into `design-dna.md`, never assumed from "it's an
  app."
- Never name a typeface without a structural-anatomy justification —
  stroke model, stroke contrast, x-height proportion, aperture, terminal
  style, width. "Clean," "modern," "readable," "professional," "elegant,"
  and "premium" are not justifications; they describe reception, not
  construction.
- Never invent or recall a family name. Every family is resolved by
  querying `references/knowledge/fonts/google-fonts.csv` with the
  anatomical descriptor from the inspiration evidence (§5A.2), or is a
  licensed foundry face already recorded in `design-dna.md`.
- Never leave letter-spacing flat across the system. Display type takes
  negative tracking, all-caps micro-labels take positive tracking, body
  stays at the designed default (§5A.4).
- Never set body text below `text-sm` (14px) for primary reading content;
  smaller sizes are reserved for genuinely secondary/meta text (timestamps,
  captions).
- Never use a heading level for visual size alone when it breaks document
  structure (e.g., using `<h2>` styling on something that is semantically
  a paragraph) — see `accessibility-specialist` for why this matters
  beyond aesthetics.
- Never apply letter-spacing tightening to body text at small sizes — it
  reduces legibility. Tracking adjustments are for large display type or
  all-caps labels only.
- Never let text color drop below the accessibility contrast floor for the
  sake of a "softer" hierarchy look — use size/weight instead of
  under-contrasting text.
- Never leave a multi-line display headline's break points to whatever
  the container width happens to produce — check the actual rendered
  break at every breakpoint it appears at, and force a break (e.g. a
  manual `<br>` at the phrase boundary) if the natural wrap lands
  mid-clause.

---

## 5A. Typeface Selection Protocol (mandatory)

This runs **before** any type styling, and its output — two family names,
each with an anatomical rationale and a catalog citation — is recorded in
`design-dna.md`'s Evidence Binding table (`63-design-territories` §5.2)
the same way every other visual decision is. Skipping it and reaching for
a familiar family is the exact failure `CLAUDE.md` §2's first
non-negotiable names.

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

### 5A.4 Dynamic tracking ramp (no flat letter-spacing)

Letter-spacing scales *against* size — tight where type is big,
loose where it is small and set in caps:

| Role | Size band | Tracking | Why |
|---|---|---|---|
| Hero / display headline | `text-5xl`+ | `-0.02em` to `-0.04em` | Pulls glyphs into a dense architectural block; counteracts the optical gaps that open up at large sizes |
| Section headings | `text-2xl`–`text-4xl` | `-0.01em` to `-0.02em` | Same effect, gentler |
| Body copy | `text-sm`–`text-lg` | `0` (the family's designed default) | The type designer already spaced it for reading; do not touch |
| Small-caps / label text | `text-sm` and below, lowercase | `0` | — |
| All-caps overline / eyebrow / nav label *(set it this way once §8 has confirmed it should exist at all)* | `text-xs`–`text-sm`, uppercase | `+0.06em` to `+0.12em` | Capitals have no ascender/descender rhythm to separate them; without positive tracking they jam and lose legibility |
| All-caps in a button | `text-sm` uppercase | `+0.02em` to `+0.05em` | Lighter, because button labels are short and already isolated |

The values above are `letter-spacing` intents; if `design-tokens` §5.2
defines a tracking token set, use those tokens and this table is the
mapping rationale. What is never acceptable: every text element sitting
at `letter-spacing: normal`, or a global negative tracking applied
uniformly to body and headings alike.

### 5A.5 Record it

In `design-dna.md`, for each of the two faces:

```
Display face: <Family> — <Category>/<Classification from CSV>.
  Anatomy: <stroke model>, <contrast>, <x-height>, <aperture>, <terminals>.
  Chosen for: <register/audience/behavior citation that predates this decision>.
  Catalog row: google-fonts.csv line <n>.  License: <from google-font-licenses.json>.
Text face: <Family> — … (same fields)
Tracking ramp: per §5A.4, tokens <…>.
```

An unbound entry (no pre-existing citation) fails
`validators/specificity-scan.sh` exactly as any other unbound visual
decision does.

---

## 6. Decision Trees

### 6.1 "I need this to look more important — what do I change?"

```
Is it already the largest thing nearby?
├─ Yes → Don't increase size further. Increase weight and/or contrast
│        instead (Principle 4).
└─ No  → Could weight/color alone achieve the needed distinction without
         a size change?
         ├─ Yes → Use weight/color. Preserve the closed type scale.
         └─ No  → Move to the next size step up (not an arbitrary
                  in-between value) and re-evaluate.
```

### 6.2 "What line length/width should this text block be?"

```
Is this primary reading content (paragraphs, articles, descriptions)?
├─ Yes → Cap width so lines land in the 50–75 character range,
         regardless of the layout column's actual width.
└─ No, it's a heading/label/short UI text → Line-length constraint
   doesn't apply the same way; optimize for the layout's visual balance
   instead (03-layout-system).
```

### 6.3 "What font should I use?" (run this before any styling)

```
Is a default (Inter/Roboto/Open Sans/system-ui) about to get typed?
├─ Yes → Stop. Does inspiration-brief.md explicitly demand a data-dense,
│        purely utilitarian interface?
│        ├─ Yes → Allowed, but record the exception + reason in
│        │        design-dna.md before proceeding.
│        └─ No  → Forbidden (§5, Principle 7). Go get a descriptor.
└─ No default reached for yet → Do you have an anatomical descriptor
   (from inspiration-brief.md, a card.md typography note, or the
   register per §5A.1)?
   ├─ No  → Derive one from design-philosophy §3's register first,
   │        write it down, then proceed. Never query the catalog with
   │        an outcome adjective ("premium," "clean").
   └─ Yes → Query references/knowledge/fonts/google-fonts.csv (§5A.2),
            narrow to 2–4 candidates per role, confirm the finer anatomy
            against real typographic knowledge, assign one to Display
            and one to Text (§5A.3), set the tracking ramp (§5A.4), and
            record all of it in design-dna.md (§5A.5).
```

### 6.4 "Should this text be a new type size, or reuse an existing one?"

```
Does an existing scale step (design-tokens §5.2) work once combined with
weight/color adjustments?
├─ Yes → Use it. This is true almost always.
└─ No, genuinely no step fits even combined with other levers →
   This is rare enough to be a signal the type scale itself may need
   revisiting — flag it, don't just add an ad hoc size.
```

---

## 7. Best Practices

- Pick the typeface pairing before any layout work starts, and test it
  against a real headline + real paragraph of the product's actual
  content — not lorem ipsum, which hides pairing problems that emerge
  with real word lengths and punctuation.
- Default line-height: ~1.2 for large display text (`text-4xl`+), ~1.5 for
  body text (`text-base`/`text-sm`), scaling smoothly between (per
  `design-tokens` §5.2's per-size line-heights).
- Use a measure (max-width) utility on any body-copy container as a
  standing rule, not a per-instance decision — e.g., `max-width: 65ch`.
- Reserve all-caps and heavy letter-spacing for short UI labels
  (navigation, eyebrow text, badges) — never for body copy or long
  headings, where it actively hurts legibility.
- When pairing a display and body face, look for either strong contrast
  (serif display + sans body, or vice versa) or a shared structural DNA
  (same foundry/system, different optical sizes) — awkward pairings
  usually sit in the middle: similar-but-not-matching sans-serifs.
- Check every text/background color combination against WCAG contrast
  minimums as part of typography work, not deferred entirely to
  `accessibility-specialist` — it's cheaper to catch at the type-styling
  stage.
- Write the anatomical descriptor down before opening the catalog (§5A.1)
  — a one-line note in `design-dna.md` prevents the query from silently
  drifting back to "whatever's familiar" mid-search.
- When a candidate family only shows up because it's high in `Popularity
  Rank`, treat that as a reason to look harder, not a reason to pick it —
  popularity correlates with genericness, not fit.

---

## 8. Anti-patterns

- **Font-size as the only hierarchy tool.** A page where every heading
  level is just "one size bigger than the last," with identical weight and
  color throughout — flat, undifferentiated hierarchy despite varying
  sizes.
- **Line length ignoring column width.** Body paragraphs stretched to a
  100+ character line because the layout column happens to be wide —
  technically filled, practically unreadable.
- **Typeface zoo.** Three, four, five typefaces across a single product
  because each new feature picked whatever "felt right" in isolation.
- **All-caps body copy or long headings.** Reads as shouting and is
  measurably harder to read at length — reserve for short labels only.
- **Arbitrary in-between sizes.** `text-[22px]` invented because
  `text-xl` (20px) felt "slightly too small" and `text-2xl` (24px) felt
  "slightly too big" — a token-system leak (`design-tokens` §9).
- **Heading levels chosen for size, not structure.** Using `<h3>` because
  it happened to render at the right visual size, breaking the actual
  document outline a screen reader or SEO crawler relies on.
- **Mid-clause line breaks.** A hero headline wrapping wherever the
  container width forces it, splitting a phrase across lines in a way
  that reads as accidental rather than composed — e.g. "is now the"
  isolated on its own line, incomplete until the next one resolves it.
- **The default-font reflex.** Reaching for Inter (or Roboto, or Open
  Sans, or `system-ui`) because it's "safe" and shipping without ever
  writing an anatomical descriptor — the typographic version of the
  centered-hero-with-gradient-orb default `CLAUDE.md` §2 names directly.
- **Buzzword justification.** "We chose this font because it's clean and
  modern" in `design-dna.md` — an adjective pair that could justify any
  of a thousand sans-serifs, which is exactly why it justifies none of
  them. If the sentence would still be true with the family name swapped
  for a different one, it isn't a justification.
- **Flat tracking.** Every text element — hero headline, section title,
  body paragraph, all-caps eyebrow — set at `letter-spacing: normal`,
  leaving the tension lever (§5A.4) entirely unused.
- **Single-family shortcut.** Shipping one grotesque for both headline
  and body because pairing felt like extra work, with no
  `inspiration-brief.md` austerity exception on record.
- **Single-word headline accenting.** Italicising, bolding, or
  recolouring one word of a headline to manufacture emphasis. It is the
  most reliable generated-page tell there is, and it almost always means
  the sentence itself isn't carrying the emphasis it's being asked to
  carry — rewrite the line (`18-copywriting`) before styling one word of
  it. The exception is a word doing real semantic work the rest of the
  line doesn't (a product name, a quoted term, a number being contrasted
  with another number), which is a decision about the content, not about
  the headline's temperature.
- **An eyebrow above every heading.** §5A.4 says how to *set* an
  all-caps micro-label; it does not say a heading needs one. A tracked-
  out ALL-CAPS category label stacked above every section title is
  chrome, not hierarchy — the same default `CLAUDE.md` §4 already turns
  off for the hero's eyebrow pill, arriving as type instead of as a
  chip. The test is `64-ai-aesthetic-detector` §4's Cluster 8 strip
  test: remove every one of them and re-read the page. If nothing was
  lost, nothing was being said.
- **Monospace as a texture.** A mono face on small labels because it
  reads as "technical," applied to content with no data, no code, and no
  fixed-width alignment need. Mono is a signal that columns line up or
  characters are countable; used decoratively it spends that signal and
  the next real table has nothing left to say it with.
- **A label restating the content beneath it.** A typographic label
  added above a block that the block's own first line already names —
  structure applied as decoration rather than as information.

---

## 9. Examples

**Weak hierarchy (size-only):**
> Page title: `text-3xl regular gray-900`. Section heading: `text-2xl
> regular gray-900`. Card title: `text-xl regular gray-900`. Body:
> `text-lg regular gray-900`. Every level uses the same weight and color —
> only size differs, so the hierarchy reads as flat and mushy despite four
> distinct sizes being used.

**Strong hierarchy (multi-lever):**
> Page title: `text-4xl bold gray-900`, tight leading. Section heading:
> `text-xl semibold gray-900`, generous space above (`spacing-12`) to
> separate it from the prior section (proximity per `03-layout-system`).
> Card title: `text-base semibold gray-900`. Body: `text-base regular
> gray-600` — one full contrast step down from headings, at 65ch max-width.
> Four levels are unmistakably distinct despite spanning a narrower size
> range, because weight, color, and spacing are all doing hierarchy work
> alongside size.

---

## 10. Checklists

**Before finalizing a type system for a product:**
- [ ] Neither face is Inter, Roboto, Open Sans, or a `system-ui` stack —
      unless `inspiration-brief.md` explicitly demands a data-dense
      utilitarian interface, with the exception recorded
- [ ] An anatomical descriptor (not an outcome adjective) exists for each
      face, sourced per §5A.1's priority order
- [ ] Each family was resolved by querying `google-fonts.csv`, not
      recalled from memory (§5A.2), and its finer anatomy was confirmed
      against real typographic knowledge, not just the CSV's coarse tags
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

**Before shipping any text-heavy surface:**
- [ ] Hierarchy built from 2+ levers (size + weight/color/spacing), not
      size alone
- [ ] Body copy capped at ~50–75 characters per line
- [ ] No all-caps or heavy tracking on body copy or long headings
- [ ] No headline emphasis carried by accenting a single word (§8)
- [ ] Every all-caps micro-label above a heading survives the strip
      test — removing it loses something (§8)
- [ ] Heading levels match actual document structure, not just visual
      size
- [ ] Every text/background pairing passes accessibility contrast
      minimums
- [ ] No arbitrary in-between font sizes outside the defined scale
- [ ] Any multi-line display headline's actual rendered break points
      checked at every breakpoint — no line isolates an incomplete
      clause

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Hierarchy mechanism | Size is the only lever used | Size, weight, color, spacing combine deliberately |
| Readability | Lines too long/short, cramped or loose leading | Line length and leading tuned for comfortable reading |
| Typeface discipline | 3+ mismatched faces, or a single unexplained face | Exactly 2 faces (rare scoped 3rd) in a Display/Text split, deliberately paired |
| Evidence-based selection | Default font (Inter/Roboto/Open Sans/system-ui) with no recorded exception, or buzzword rationale ("clean," "modern") | Every family cites structural anatomy and a `google-fonts.csv` row, traced to an inspiration/register descriptor that predates the choice |
| Tracking discipline | Every element at `letter-spacing: normal` | Display tight-tracked, all-caps micro-labels loose-tracked, body left at default (§5A.4) |
| Structural correctness | Heading levels chosen for size | Heading levels match real document structure |
| Contrast/accessibility | Some text under contrast minimums | 100% of text/background pairs pass WCAG AA |
| Scale discipline | Arbitrary in-between sizes present | All sizes trace to the defined scale |

---

## 12. References

- Butterick's Practical Typography — line length, leading, and pairing
  fundamentals in practical, non-academic form.
- Refactoring UI (Wathan & Schoger) — hierarchy-through-weight-and-color
  techniques; see `references/refactoring-ui.md`.
- WCAG 2.1/2.2 contrast guidelines — see `30-accessibility-specialist` for
  the enforced minimums this skill must never violate.
- Robert Bringhurst, *The Elements of Typographic Style* — the classical
  reference for measure, leading, and type pairing.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/fonts/google-fonts.csv` — 1934 Google Fonts
  families with category, stroke, classifications, keywords, variable
  axes, subsets, and popularity rank. §5A makes querying this file
  **mandatory**, not optional, for every typeface decision — but only
  **after** the register and an anatomical descriptor are decided
  (§5A.1). Never scan the catalog first and reason backwards to a
  rationale, and never sort by `Popularity Rank` and take the top —
  both invert §1.4's sequence and produce a font chosen for availability
  or familiarity rather than for the product. The catalog itself stays
  advisory per CLAUDE.md §7 tier 5 (it never decides *what* a product
  should look like); what §5A makes non-optional is the *mechanism* —
  using it as the source of the actual family name, instead of naming
  one from memory.
- `references/knowledge/fonts/google-font-licenses.json` — resolved
  per-family license (OFL / Apache 2.0 / Ubuntu Font License) from
  `google/fonts`. Check it before a family ships; recorded in §5A.5's
  `design-dna.md` entry; see `48-asset-management`.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`
**Next skill in build order:** `05-color-system` — defines how the color
ramps from `design-tokens` are applied for hierarchy, state, and brand
expression across the surfaces this and the layout skill define.
