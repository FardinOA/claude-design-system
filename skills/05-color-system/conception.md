# Skill 05 — Color System — §3.2–§3.5 Color Conception (Stages 1–3) and §6.6

### 3.2 Stage 1 — Establish the Neutral Environment

Before any accent is chosen, decide what the *neutral* environment is —
the canvas, surfaces, borders, and text the accent will sit inside.
Four questions, in order, values deliberately withheld until §3.7:

**Canvas character.** What kind of neutral is this — warm neutral, cool
neutral, mineral, paper-like, atmospheric dark, soft tinted,
high-contrast monochrome? This is a description of a *quality*, not a
hex code yet.

**Tonal range.** Does the interface live primarily in very light tones,
middle tones, very dark tones, a wide tonal range, or a deliberately
compressed one?

**Temperature relationship.** Predominantly warm, predominantly cool,
neutral-with-warm-accent, neutral-with-cool-accent, or an intentionally
mixed warm/cool relationship (e.g., a warm canvas with a cool focal
element, for temperature contrast as the primary attention mechanism)?

**Surface relationship.** How do canvas, primary surface, raised
surface, border, and text relate to each other? For example:

> canvas → slightly different surface → restrained elevation →
> high-contrast text

or:

> deep atmospheric canvas → softly lifted surfaces → low-chroma borders
> → luminous focal elements

These four answers are the neutral environment. They must be settled
*before* the accent is chosen — an accent's job is to sit inside this
environment, and it can't be evaluated against an environment that
doesn't exist yet.

---

### 3.3 Stage 2 — Define Accent Strategy

Only once §3.2 is answered, decide the accent:

- **Is an accent necessary at all?** Not every product needs one —
  some interfaces work entirely through the neutral environment's own
  tonal and structural contrast.
- **How many accents are necessary?** One controlled accent is the
  default; more than one requires a stated reason (state semantics,
  a multi-brand context, a data-viz need) — see `15-data-visualization`
  for the case where more hues are legitimately required.
- **What is the accent's role** — structural (marks hierarchy/state),
  interactive (marks actionability), expressive (carries brand
  personality), or atmospheric (mood/depth, e.g. a glow or gradient
  field)? A single accent can carry more than one role, but the roles
  should be named, not assumed.
- **High or low chroma?** Tied to the register (`design-philosophy`
  §3) and the chroma ceiling decided for the whole palette (§4
  Principle 2).
- **What does it contrast through** — hue, temperature, saturation/
  chroma, or lightness? A cool accent against a warm canvas contrasts
  through temperature; a saturated accent against a desaturated canvas
  contrasts through chroma; these produce different feelings and are
  not interchangeable defaults.
- **How concentrated should it be?** Concentrated in key interactions,
  distributed as small highlights, used as an atmospheric field,
  introduced through a gradient, or largely absent — see §3.13's
  60/40 Brand Confidence model. Do not assume every product needs one
  obvious brand-colored button; that assumption is itself a category
  default.

---

### 3.4 Category Shortcut Reasoning Is Not Enough

"Blue reads as trust," "navy reads as enterprise," "gold reads as
luxury," "purple reads as AI," "dark reads as technical" are real,
learnable associations. They may be **one** consideration feeding
Stage 1 or Stage 2. They are never, on their own, sufficient to select
a color — the sentence "navy communicates trust and stability" is true
of any fintech product's palette and says nothing about *this* one.

**Require at least two additional, independent pieces of evidence**
before a category association is allowed to influence a decision —
for example: product content, audience context, brand assets,
composition, imagery, the selected visual direction (`design-dna.md`,
if one exists), relevant inspiration (`inspiration-brief.md`, if one
exists), or an intended contrast strategy (§3.2's temperature/chroma/
lightness question). "Blue, because the product is a trust category,
*and* the existing brand mark is already a cool cyan, *and* the content
is dense financial data that benefits from a calm, low-chroma field" is
a decision. "Blue, because trust" is a lookup wearing a decision's
clothes.

This is the same discipline `63-design-territories` §5.2's Evidence
Binding applies to every other visual decision: an input that existed
*before* the decision, not a justification invented to fit it after
the fact.

---

### 3.5 Stage 3 — Generate Candidate Palette Directions

When the color direction isn't already constrained by an existing
brand or a selected `design-dna.md` territory, generate **3 to 5
genuinely distinct** directions before selecting one. "Distinct" means
differing at the level of color *relationships*, not just which accent
hue got dropped into an otherwise-identical structure.

This is not a genuine set of directions:

> Direction A: navy canvas + gold accent
> Direction B: navy canvas + orange accent
> Direction C: navy canvas + purple accent

That's one direction with three accent swaps. Vary instead:

- canvas temperature
- tonal range
- neutral character (warm/cool/mineral/paper-like/atmospheric)
- accent strategy (necessity, role, concentration)
- chromatic intensity (the chroma ceiling)
- warm/cool relationship (uniform vs. intentionally mixed)
- contrast model (hue-contrast vs. temperature-contrast vs.
  lightness-contrast vs. chroma-contrast)

For each direction, describe — in prose, in observable relationships,
never in adjectives like "premium," "modern," "elegant," or
"sophisticated" — nine things:

| # | Field | What it describes |
|---|---|---|
| 1 | Canvas character | The neutral quality of the dominant surface |
| 2 | Surface strategy | How surface/raised-surface/border separate from canvas |
| 3 | Tonal range | Light/middle/dark/wide/compressed |
| 4 | Temperature | Warm/cool/mixed, and where the mix happens |
| 5 | Primary contrast strategy | Hue, temperature, chroma, or lightness — which one carries attention |
| 6 | Accent role | Structural, interactive, expressive, atmospheric, or absent |
| 7 | Accent concentration | Where and how often the accent appears |
| 8 | Atmospheric effects | Gradient/glow/blur, if any, and what they contribute |
| 9 | Why it fits *this* product | The evidence, per §3.4 — not an adjective |

---

### 6.6 "Are these candidate directions actually distinct, or is this one direction with three accents?"

```
For each pair of candidate directions: do they differ in canvas
character, tonal range, temperature relationship, or contrast model
(§3.5) — not just in which hue was dropped into an identical
structure?
├─ Yes, structurally distinct → Valid candidate set; proceed to
│  selection (§3.9).
└─ No, only the accent hue changed → Not a genuine direction set.
   Regenerate at least one candidate by varying canvas temperature,
   tonal range, neutral character, or contrast model — not the accent
   alone.
```
