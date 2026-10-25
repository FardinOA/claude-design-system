# Skill 04 — Typography: §2 Philosophy and §3 Mental Models

Rationale behind the rules in `SKILL.md` §4–§5.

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
