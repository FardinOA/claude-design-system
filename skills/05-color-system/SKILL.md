---
name: color-system
description: Use this skill whenever a color palette, color system, or color decision is being made for a UI — choosing brand colors, generating a palette, styling states (success/warning/danger/info), or picking any color value in a component. Governs the full path from color conception (neutral environment, accent strategy, candidate palette directions) through the closed OKLCH-preferred (HSL-fallback) ramp system (50–950 steps per hue, six semantic hue families) that every color in the product must be drawn from. Trigger on requests like "pick a color palette," "what color should this button be," "add a dark mode," "style the error state," or any front-end work involving hex values, brand colors, or theming — even if the user doesn't say "color" explicitly. Never jump straight to a brand hue or a category association ("blue = trust," "navy = enterprise," "gold = luxury," "purple = AI"); conceive the color environment first, and never use a random or one-off hex value — every color traces back to a generated ramp step.
---

# Skill 05 — Color System

**Role modeled:** Visual Designer / Design Systems Engineer, color
specialist
**Consulted:** whenever a specific color decision needs to be made —
brand palette definition, state colors, dark mode, or any component's
color usage
**Depends on:** `01-design-philosophy` (register), `02-design-tokens`
(the ramp structure and semantic token names this skill governs the
*use* of), `63-design-territories` (when it has already run, its
selected territory pre-answers this skill's Neutral Environment and
Accent Strategy stages — see §3.0)
**Feeds into:** `09-component-design`, `14-dark-mode`,
`30-accessibility-specialist`

---

## 1. Purpose

`02-design-tokens` defines *that* a closed color token set exists. This
skill defines *how it's conceived and generated correctly* — and those
are two different jobs done in order.

The first job is **conception**: deciding what color environment this
product should inhabit — its neutral canvas, its tonal range, its
temperature, whether and how an accent appears — before a single hex
value exists. The second job is **systemization**: turning a conceived
direction into perceptually even ramps, semantic tokens, verified
contrast, state colors, and a correct dark mode.

This skill has historically been strong at the second job and weak at
the first — good at turning "navy and gold" into a rigorous token
system, not as good at questioning whether navy and gold was ever the
right direction for this product. §3 exists to fix that: it makes
conception an explicit, staged process that happens *before*
generation, so the ramp/token machinery in §7 and `02-design-tokens`
is the output of a real decision, not the thing doing the deciding.

---

## 2. Philosophy

**Color is the fastest, least conscious signal a UI sends.** Before a user
reads anything, color has already told them "this is safe / this is
urgent / this is disabled / this is the button to press." Because it's
processed pre-cognitively, inconsistency in color usage is felt as
distrust before it's ever consciously diagnosed.

**Conceive the environment before picking the accent.** The question
that starts a palette is never "what's the brand color?" It's "what
visual color environment should this product inhabit?" — what the
canvas feels like, how light or dark it sits, whether it's warm or
cool, how surfaces separate from each other. An accent chosen before
that environment exists has nothing real to contrast against; it's
just a hex value looking for a home. See §3.

**A palette should be generated, not picked.** Individually eyeballed hex
values almost never form a perceptually even ramp — steps look uneven,
some too close together, some too far apart. Generating the ramp
mathematically — in a perceptually uniform space (OKLCH preferred; HSL
where tooling doesn't support OKLCH) with systematic lightness/chroma
steps — produces evenness that eyeballing can't reliably achieve.

**Reason in lightness + chroma + hue, not hue + shade.** HSL's
"saturation" and "lightness" don't track how a color actually looks —
the same S/L pair produces wildly different perceived brightness across
hues. OKLCH's lightness (L) and chroma (C) are perceptually uniform,
which means a palette's *relationships* — this step is lighter than
that one, this accent has more chroma than that neutral — hold true by
eye, not just by number. This is why §3 asks for a lightness
relationship, a chroma hierarchy, and a hue relationship as three
separate, explicit decisions, rather than "pick a hue, then generate
shades."

**Saturation/chroma is a volume knob.** High saturation reads as urgent,
energetic, youthful. Low saturation (more muted, more gray-mixed) reads
as premium, calm, professional. This is one of the most direct levers
for hitting the emotional register from `design-philosophy` §3 — and it
should be a deliberate choice about the *whole palette's* chroma
ceiling, not inconsistent hue by hue.

**State colors need to work for people who can't rely on hue.** Roughly
1 in 12 men have some form of color vision deficiency. Success/warning/
danger must be distinguishable by more than hue alone — see
`accessibility-specialist`'s non-color-indicator rule, which this skill's
state-color choices must support (sufficient lightness/chroma
difference, plus icon/shape backup, never color alone).

**Dark mode is a lightness inversion with taste, not a filter.** A naive
"invert everything" dark mode produces harsh, over-saturated colors that
vibrate against black. A correct dark mode reduces chroma slightly and
raises the base surface off pure black (`gray-950`, not `#000`) to avoid
smearing/eye strain, while keeping brand hue recognizable.

---

## 3. Mental Models

### 3.0 Relationship to `63-design-territories`

Two different entry points reach this skill, and they start at
different stages:

- **A `design-dna.md` already exists** (the product went through
  `63-design-territories`). Its Color Strategy answers, canvas/surface
  treatment, and accent role are already decided at the territory
  level — this skill inherits them rather than re-deriving them, and
  starts at §3.6 (Color Relationship Specification) to turn the
  selected territory's color language into actual values, ramps, and
  tokens.
- **No territory decision exists** (a standalone color request, a
  small task, a single component's color, an early-stage product with
  no `design-dna.md` yet). This skill runs its own lightweight version
  of §3.1–§3.5 itself — the Neutral Environment and Accent Strategy
  questions still have to be answered by *something* before values get
  generated; if `63-design-territories` hasn't answered them, this
  skill does.

Either way, the order in the rest of this section — environment before
accent, accent before directions, directions before values, values
before ramps — is not optional in either entry path.

### 3.1 The Conception-Before-Systemization Order

```
PRODUCT CONTEXT
      ↓
COLOR CONCEPTION           (§3.2 – §3.4: neutral environment, accent
      ↓                     strategy — what environment, not what hex)
CANDIDATE PALETTE
DIRECTIONS                 (§3.5: 3–5 genuinely distinct directions)
      ↓
DIRECTION SELECTION        (§3.9 Palette Relationship Test, scored —
      ↓                     never the first familiar combination)
COLOR RELATIONSHIP
SPECIFICATION              (§3.6: how each value relates to the others,
      ↓                     written before a single hex exists)
CANDIDATE VALUES            (§3.7: actual hex/OKLCH values, evaluated
      ↓                     as complete candidate palettes)
PALETTE COHERENCE REVIEW    (§3.11: the gate before anything is
      ↓                     systemized)
RAMP GENERATION              (§3.12, `02-design-tokens` — OKLCH
      ↓                     preferred, HSL fallback)
SEMANTIC TOKENS
```

Do not start this process with "what's the brand color?" or "what hex
should the button be?" — those are Stage 5 and Stage 6 questions.
Starting there is precisely how a category association ("blue =
trust") ends up standing in for a whole palette's worth of decisions
that were never actually made.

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

### 3.6 Stage 4 — Color Relationship Specification

Once a direction is selected (§3.9's Palette Relationship Test, scored
— never the first familiar combination), specify the relationships
*before* generating hex/OKLCH values. Define, in order:

1. Canvas
2. Primary surface
3. Raised surface
4. Primary text
5. Secondary text
6. Border
7. Interactive accent
8. Accent hover/active
9. Optional atmospheric colors

For **each**, state its relationship to the others — not its hex value
yet:

The required *form* of that statement, with the decision left open:

> **Canvas:** [lightness position] with [chroma amount] at [temperature
> direction] — because [what this surface holds].
> **Surface:** separated from the canvas by [lightness step /
> temperature step / border only] — chosen because [why that mechanism
> and not the other two].
> **Text:** [lightness position] in [same / different] hue family as the
> canvas, avoiding absolute black or white.
> **Accent:** [chroma level] at [temperature relative to the canvas],
> whose contrast against the environment comes from [temperature /
> lightness / chroma] — the palette's single contrast mechanism.

Fill every bracket from Stage 1–2's decisions. Two products that filled
these brackets differently are both correct; two products that filled
them identically without different evidence behind them means one of
them was not actually derived (§3.9).

**Do not treat any one filling of this template as the model answer** —
including warm-canvas/cool-accent, which is one of six environment
families (§3.10), not the demonstrated correct one.

This relationship reasoning is required before a value is finalized.
This is also, unchanged from the prior version of this skill, the
**Color Strategy table** — the same seven questions (Dominant Field,
Tonal Range, Temperature, Chromatic Structure, Accent Strategy, Focal
Color, Atmospheric Effects), now explicitly positioned as Stage 4
rather than the starting point:

| Question | What it decides |
|---|---|
| **Dominant Field** | What is the main visual environment — the surface color that dominates the frame most of the time? |
| **Tonal Range** | How dark/light does the overall composition sit, and how much range does it use? |
| **Temperature** | What's the warm/cool relationship, and is it consistent or does it shift by context? |
| **Chromatic Structure** | Which colors in the system are neutral (structural) and which are expressive (meaningful)? |
| **Accent Strategy** | Where does high-chroma color appear, and how frequently (§3.13's 60-30-10)? |
| **Focal Color** | Which single color draws the eye first, and is that the color that *should* draw it first? |
| **Atmospheric Effects** | If gradients/glow/blur exist, what do they contribute — see §7's Atmospheric Effects Specification? |

### 3.7 Stage 5 — Generate Candidate Values, Then Select

With relationships specified, generate actual values. When no brand
constraint exists, generate **multiple complete candidate palettes**
within the selected direction — don't finalize the first set of values
that satisfies the relationship spec.

```
PALETTE A
Canvas character:
Tonal relationship:
Temperature:
Accent strategy:
Atmospheric strategy:
Values: canvas / surface / text / secondary / border / accent

PALETTE B
...
```

Evaluate candidates against: internal coherence, product
appropriateness, distinctiveness, accessibility, flexibility, and
relationship to composition (how the values behave once laid out, not
just as swatches). Select the strongest candidate — not the first
familiar combination the process produced.

### 3.8 Working Space: OKLCH Preferred, HSL Fallback

Author ramps in **OKLCH** where tooling supports it; fall back to HSL
where it doesn't. Either way, hue should stay constant within a color
family while the other two axes step systematically — the difference
is what those other two axes mean:

- **OKLCH** — lightness (L) and chroma (C) are perceptually uniform.
  Reason explicitly in three separate relationships: a **lightness
  relationship** (how each step compares in perceived brightness), a
  **chroma hierarchy** (which colors are more/less saturated, and
  why), and a **hue relationship** (constant within a family;
  deliberate if it shifts across a gradient, per §3.14). This is a
  better conceptual model for palette coherence than "same hue,
  different lightness," because it forces the chroma decision to be
  made on purpose instead of falling out of whatever the lightness
  step happened to produce.
- **HSL** — usable, and it's what most of this system's existing
  tooling assumes, but its saturation/lightness values don't track
  perceived brightness evenly across hues — the same S/L pair looks
  different in yellow than in blue. Treat HSL-generated ramps as a
  fallback that still needs a by-eye check for the unevenness OKLCH
  avoids by construction.

### 3.9 Palette Relationship Testing

Individual colors pass or fail in isolation (contrast,
distinguishability) but a *palette* is evaluated as a composition.
After a direction is selected and values are generated, test the set
as a system: relative lightness across the ramp, relative chroma
across hues, warm/cool balance, dominant-vs-accent ratio, focal
contrast, surface separation, text readability, and how any
atmospheric effect integrates with the rest.

The diagnostic question: **would this palette still have the same
internal logic if one color were randomly replaced?** If yes — if
swapping the accent hue for an arbitrary different one wouldn't
actually break anything about how the palette reads — the palette was
likely assembled from category association rather than designed as a
set of deliberate relationships, and it's worth re-deriving from
§3.2–§3.6 rather than shipping as-is. See §6.4 for the full decision
tree.

### 3.10 The No-Context Default: A Baseline, Not a Hallucinated Identity

If a palette is requested with little or no product context, do not
invent a category identity to fill the gap. Two valid responses:

1. **Ask for context**, when a useful answer genuinely depends on it
   (a brand-defining palette, a product launch).
2. **Give a versatile baseline palette explicitly labeled as a
   scaffold**, when a reasonable answer can be given without context
   (a prototype, a placeholder, a "just get me something coherent to
   start from" request).

The baseline must prioritize coherent neutral relationships, strong
text hierarchy, one controlled accent, accessibility, and flexibility
across common product types — and must **not** reach for a category
identity it has no evidence for. Specifically, never default to: dark
navy + gold, black + electric blue, a blue→purple gradient, generic
startup indigo, or black + neon accent — these are exactly the
category-median outputs §3.4 exists to prevent, and defaulting to one
"because no context was given" is not a neutral choice, it's the
median choice.

**What a baseline must satisfy** — these are the requirements, not a
palette. There is deliberately no worked "default palette" in this
skill; a concrete one printed here would be copied instead of derived,
and a memorized answer is exactly what §3.4 exists to prevent (see
`tests/example-leakage-report.md` for the measured evidence that this
happens).

A baseline is complete when it can answer all six:

| Requirement | Test |
|---|---|
| Canvas is off the extremes | Not pure white, not pure black — it carries a stated lightness and a stated chroma, however small |
| Surface separates from canvas by a named mechanism | Lightness step, temperature step, or border — state which one, and use it consistently |
| Text hierarchy is two steps, both passing contrast | Primary and secondary sit in the same hue family at different lightness, both verified against the canvas (§5) |
| Exactly one accent, with a role | Named use (interactive? status? brand moment?) and named non-uses |
| The accent's contrast mechanism is stated | Temperature, lightness, or chroma — one of the three, chosen deliberately (§3.6) |
| Dark mode is tuned, not inverted | §6.3 — accent lightness/chroma re-derived for a dark surface |

**Choosing the environment when there is no context.** Run Stage 1
(§3.2) as normal. With no product evidence, the deciding input is what
the *surface itself* will hold — reading length, data density, image
presence, session duration — not a guess at a category. The full range
of legitimate answers is at least six, and a no-context request does
not narrow it to one:

```
warm light          cool light          near-achromatic light
warm dark           cool dark           chromatic / expressive
```

Rotate deliberately. If the last several palettes you produced sat in
one of these families, that is evidence you are producing a habit, not
a decision — pick from a different family and check whether it serves
the surface as well or better. None of the six is the safe one; each
has a register it suits and a register it fights.

**Illustrative ranges, not values.** When a baseline needs concrete
numbers, generate them inside these ranges rather than reusing a
canonical set:

| Token | Lightness (L) | Chroma (C) |
|---|---|---|
| canvas (light) | ~92–99 | ~0–0.03 |
| canvas (dark) | ~12–25 | ~0–0.02 |
| text primary | ≥60 L separation from canvas | ~0–0.02 |
| accent | wherever contrast requires against *this* canvas | typically 0.08–0.18; higher only with a stated reason |

Hue is determined by the temperature direction chosen above, not
supplied here. Two palettes built from these ranges with different
temperature decisions are both correct; a palette that matches a
previous project's exact values is a copy regardless of how well it is
justified afterward.

Whatever the environment, the point holds: a no-context answer is still
a set of relationships rather than a swatch collection, and it still
owes §3.9's test.

### 3.11 Palette Coherence Review

Before systemizing (§3.12 onward), run this review on the selected
direction and its values:

1. What is the dominant color environment?
2. What colors are neutral?
3. What color creates the primary contrast?
4. Why does the accent belong with these neutrals?
5. Is the warm/cool relationship intentional?
6. Is the chroma hierarchy intentional?
7. Is the tonal hierarchy clear?
8. Could this palette be swapped with a generic category palette
   without changing the design logic? (§3.9's swap test)
9. Did the model select a familiar industry color by default? (§3.4)
10. Does every color have a role?

If the honest answer is "this is just a dark background + a generic
accent + white text, with no stronger relationship strategy behind
it," do not proceed to ramp generation. Return to §3.2–§3.5 and
explore alternatives — this is the same non-negotiable §1.4 of
`CLAUDE.md` states for visual territories generally, applied at the
color layer specifically.

### 3.12 60-30-10 Distribution

A time-tested ratio for color balance: ~60% dominant neutral
(backgrounds, surfaces), ~30% secondary neutral or supporting color
(secondary surfaces, borders, text), ~10% accent/brand (CTAs, key
actions, brand moments). Products that saturate much more than 10% of
the screen in accent color tend to feel loud/overwhelming rather than
premium.

### 3.13 60/40 Brand Confidence

A single, confidently deployed accent at full chroma in a small number
of high-stakes places (primary CTA, active nav state) reads as more
premium than the same hue smeared at 20% opacity across many elements
"for brand consistency." Concentration reads as confidence; dilution
reads as decoration.

### 3.14 Gradient and Glow Are Derived, Not Vibed

Gradients and glow are valid palette expressions — they are not
prohibited, and their mere presence is never itself a finding (see
`64-ai-aesthetic-detector` §4's Intentional vs. Generic Application
test). What's required is that they're **derived from the selected
palette direction**, not assembled from whichever hues are currently
fashionable together.

Do not default to `blue → purple` or `purple → pink` gradients unless
the selected direction's hue relationship (§3.6, §3.8) actually
supports that specific pairing — those two combinations specifically
are common enough to be their own category default, and reaching for
one because it "looks premium" is the same shortcut §3.4 rejects for
solid colors. A gradient must specify, per §7's Atmospheric Effects
Specification: participating hues, hue relationship, lightness
relationship, saturation/chroma relationship, and spatial purpose.
Glow should inherit from an existing palette color or a deliberate,
specified atmospheric color — never an unrelated hue introduced for
its own sake.

---

## 4. Principles

1. **Conceive the environment before generating a value.** Neutral
   environment (§3.2) and accent strategy (§3.3) are answered before
   any hex or OKLCH value is written down — the ramp/token system is
   the output of this decision, never the thing that makes it.
2. **Generate ramps, don't eyeball them.** Fixed hue, systematic
   OKLCH (preferred) or HSL steps, checked for even perceptual
   spacing.
3. **Constrain the chroma ceiling deliberately**, tied to the register
   — this is a whole-palette decision, not per-color.
4. **State colors are never hue-only distinguishable** — pair with icon,
   shape, or text label, always.
5. **Concentrate accent color, don't dilute it.** Reserve full-chroma
   accent for the highest-stakes, lowest-frequency elements (primary
   actions); use neutral/muted tones everywhere else.
6. **Design dark mode as a genuine second pass on lightness/chroma**,
   not a mechanical inversion.
7. **Every color usage must resolve through the semantic layer**
   (`design-tokens` §5.1) — no direct hex, no direct primitive reference
   in components.
8. **Generate at least 3 candidate palette directions before
   selecting one**, unless the direction is already constrained by an
   existing brand or a selected `design-dna.md` territory — and make
   sure the directions differ at the level of color *relationships*
   (§3.5), not just which accent hue got swapped in.
9. **A category color association is evidence to weigh, never a
   sufficient reason on its own.** "Blue = trust," "gold = luxury" may
   inform a hypothesis; require at least two additional,
   product-specific pieces of evidence (§3.4) before it factors into a
   decision, and the palette still has to pass the Palette
   Relationship Test (§3.9).
10. **A gradient or glow is specified and derived, not vibed.**
    Purpose, location, color stops/source colors, opacity/intensity
    range, scale, blur/transition behavior, and interaction with
    surfaces and typography are recorded explicitly (§7's Atmospheric
    Effects Specification), and the hue relationship traces to the
    selected palette direction (§3.14) — not to whichever gradient is
    currently fashionable.

---

## 5. Rules

- Never generate a hex or OKLCH value before answering Stage 1
  (Neutral Environment, §3.2) and Stage 2 (Accent Strategy, §3.3) —
  an accent chosen before its environment exists has nothing to
  contrast against.
- Never pick a color by eye without checking it against the systematic
  ramp — a color that "looks close enough" to the adjacent step usually
  isn't a real, distinct step.
- Never justify a color or palette decision with a category association
  alone ("navy = enterprise," "purple = AI," "gold = luxury") — it may
  inform Stage 1–3, but the decision needs at least two additional,
  independent, product-specific reasons (§3.4).
- Never generate fewer than 3 candidate palette directions when the
  direction isn't already constrained by brand or a selected
  `design-dna.md`, and never let those "directions" vary only in
  accent hue while sharing an identical canvas/tonal/temperature
  structure — that's a recolor, not a direction (§3.5).
- Never answer a no-context "give me a palette" request by hallucinating
  an industry identity (dark navy + gold, black + electric blue, a
  blue→purple gradient, generic startup indigo, black + neon) — either
  ask for context, or give the explicit versatile baseline (§3.10).
- Never treat a gradient, glow, or blur effect's presence as the
  decision — specify its role, placement, stops, intensity, and
  interaction with surfaces/typography (§7) before it ships, and
  derive its hue relationship from the selected direction (§3.14) —
  an unspecified or off-direction atmospheric effect is exactly as
  much a token leak as a raw hex value.
- Never rely on hue alone to distinguish state (success vs. danger, active
  vs. inactive) — always pair with a second signal (icon, shape, text).
- Never use more than one hue at full chroma simultaneously on a
  single screen outside of data-visualization contexts (see
  `15-data-visualization`) — competing saturated colors fight for
  attention.
- Never invert a light-mode palette mechanically for dark mode — check
  every semantic token by eye in the dark context; naive inversion
  produces harsh, vibrating colors.
- Never let accent color exceed roughly 10% of a screen's visual area
  (60-30-10 model) outside of brand-moment surfaces (marketing hero,
  logo) — dilution reads as decoration, not confidence.
- Never ship a state color pairing (e.g., warning vs. danger) without
  checking they remain distinguishable in a color-blindness simulation.

---

## 6. Decision Trees

### 6.1 "What should the accent's chroma ceiling be?"

```
Where does the product's register sit (design-philosophy §3) on
quiet↔loud and understated↔expressive?
├─ Quiet / premium / clinical → Cap chroma lower (muted, desaturated
│  accent tones); reserve any high-chroma moment for a single
│  critical CTA only.
└─ Loud / playful / accessible → Higher chroma ceiling is
   appropriate across more surfaces, but 60-30-10 distribution still
   applies — loud doesn't mean everywhere.
```

### 6.2 "Is this a legitimate use of full-chroma accent color?"

```
Is this the primary action on the screen, or a genuine brand moment
(logo, hero accent)?
├─ Yes → Full-chroma accent color is appropriate here.
└─ No  → Use a neutral, a muted tone, or a lower-emphasis semantic
         token instead. Reserve chroma for where it counts
         (Principle 5).
```

### 6.3 "How do I build dark mode for this palette?"

```
For each semantic token: does a naive lightness inversion produce a
color that still reads correctly against a near-black surface?
├─ Yes (rare, mostly true for pure neutrals) → Use it.
└─ No → Manually adjust: typically reduce chroma slightly, raise
   the base surface off pure black (surface-page → gray-950, not
   #000000), and re-check accent/state hues individually for harshness
   against the dark surface.
```

### 6.4 "Is this palette a designed system, or a category lookup?"

```
Run the Palette Relationship Test (§3.9): swap the accent hue (or the
dominant field) for a different, arbitrary one — does anything about
how the palette reads actually break?
├─ Yes, something breaks (contrast relationships, the accent no longer
│  stands out against the dominant field, warm/cool balance goes off) →
│  The palette is a designed system — the relationships are real and
│  load-bearing. Ship it.
└─ No, nothing breaks — the palette still "works" with a different hue
   dropped in → The palette is a category lookup wearing specific
   values (this is what "navy because enterprise" produces). Go back
   to §3.2–§3.6 and derive the values from an actual answer to Canvas
   Character / Temperature / Accent Strategy / Focal Color for this
   product, not from the category median.
```

This is a check on relationships, not on which colors were used — a
navy-and-gold palette that fails this test needs re-deriving from
§3.2–§3.6; a navy-and-gold palette that passes (the relationships are
real and specific to this product) is exactly as valid as any other
palette. The test never penalizes a color for being a common one, only
for standing in with no relationship to the rest of the set.

### 6.5 "Do I have enough context to conceive a direction, or should I use the baseline?"

```
Is there a product-specific input to conceive from — content, audience,
brand assets, a selected design-dna.md territory, an inspiration brief,
or a stated register?
├─ Yes → Run Stage 1–5 (§3.2–§3.7) for real. Do not shortcut to a
│  category association even though one might come to mind quickly.
└─ No, genuinely no context exists → Either ask for context (when the
   answer needs to be brand-defining), or hand back the explicit
   versatile baseline (§3.10), clearly labeled as a scaffold —
   never a hallucinated industry identity standing in for missing
   context.
```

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

---

## 7. Best Practices

- Author primitive ramps programmatically — a small script/tool that
  steps lightness and chroma at fixed intervals per hue in OKLCH where
  available (e.g. via `culori` or `colorjs.io`), HSL otherwise — rather
  than manually picking each of the 11 steps.
- Run every state-color pairing through a color-blindness simulator
  (protanopia, deuteranopia, tritanopy) before finalizing.
- Test accent color concentration by taking a screenshot and roughly
  estimating the saturated-pixel percentage — if it's well above ~10%
  outside a marketing hero, that's a signal to desaturate secondary uses.
- When building dark mode, don't just flip lightness — nudge chroma
  down 5–15% for most hues; fully-saturated light-mode colors often look
  neon/harsh directly against dark surfaces.
- Keep a "color usage doc" mapping each semantic token to its intended
  use case, so a new contributor doesn't have to guess whether
  `feedback-warning` or `feedback-danger` is correct for a given
  situation.
- Treat a gradient fill as a chroma-ceiling decision, not a free
  visual upgrade: a gradient between two adjacent-hue ramp steps that
  the selected direction's hue relationship actually supports (never
  two arbitrary hex values, and never a default `blue→purple` or
  `purple→pink`, per §3.14) reads as warm/energetic and earns its
  place on a register where that warmth is the point
  (`09-component-design`'s Button Personality model — dating, wellness,
  social, lifestyle); it actively works against a quiet/clinical
  register the same way an uncapped chroma ceiling would.
- Run the Palette Relationship Test (§6.4) as an explicit step before
  calling a palette final, not just when something feels off — the
  failure mode it catches (a palette that would survive a random hue
  swap) doesn't announce itself by looking bad.
- Write an **Atmospheric Effects Specification** for every gradient,
  glow, or blur effect that ships, the same way a component gets a spec
  before it's built:

  | Field | What it records |
  |---|---|
  | Purpose | What this effect is *for* — focal draw, depth cue, state signal, ambient mood |
  | Location | Which surfaces/elements carry it, and which explicitly don't |
  | Color stops / source colors | Adjacent ramp steps or named sources — never arbitrary hex values |
  | Opacity / intensity range | The actual min/max, not "subtle" |
  | Scale | Size relative to its container/viewport |
  | Blur / transition behavior | Radius, easing, whether it animates |
  | Interaction with surfaces | How it behaves crossing a card edge, a text block, a theme boundary |
  | Interaction with typography | Minimum guaranteed contrast under the effect, checked, not assumed |
  | Responsive behavior | Whether/how it scales or drops at smaller viewports |

  An effect without this spec is the atmospheric equivalent of an
  unnamed one-off hex value — `02-design-tokens`' token-before-values
  rule extends here.

---

## 8. Anti-patterns

- **Accent-first thinking.** Picking the brand/accent hue before the
  neutral environment (§3.2) is established, then reverse-fitting a
  canvas and surfaces around it — inverts the required order and
  usually produces an environment that only makes sense because the
  accent was already fixed.
- **Eyeballed ramps.** Picking 11 shades of blue by feel, resulting in
  visible unevenness — some steps nearly identical, others a big jump.
- **Hue-only state signaling.** A form field that turns red on error with
  no icon, no text change, nothing but the border color — invisible to
  colorblind users and easy to miss even for users with typical vision.
- **Accent color everywhere.** Every button, every link, every active
  state, every icon in full-chroma accent color — no concentration,
  no hierarchy, reads as loud rather than confident.
- **Mechanically inverted dark mode.** Light-mode hex values run through
  an automatic invert filter — produces muddy, harsh, or washed-out
  results instead of a deliberately tuned dark palette.
- **Near-adjacent state hues.** Warning and danger colors close enough in
  hue/lightness that they're hard to tell apart even for users with
  typical color vision, let alone reduced vision.
- **Pure black dark-mode surfaces.** `#000000` backgrounds that cause
  harsh contrast smearing and eye strain against light text — nearly
  every production dark mode uses a near-black (`gray-950`) instead.
- **Category-association palette.** Choosing navy because "navy =
  enterprise" or purple because "purple = AI," with no Stage 1–4
  process (§3.2–§3.6) behind it and no check against the Palette
  Relationship Test (§6.4) — passes a glance, fails as soon as the hue
  is swapped for another and nothing about the design actually
  changes.
- **Directions that are recolors.** Generating "3 distinct directions"
  that are actually one canvas/tonal/temperature structure with three
  different accent hues swapped in (§3.5, §6.6) — satisfies the letter
  of "generate multiple directions" while producing no real
  alternative to evaluate.
- **Hallucinated no-context identity.** Answering a bare "give me a
  color palette" with a confident, fully-realized industry identity
  (fintech navy, AI-startup violet, luxury gold) instead of either
  asking for context or handing back the explicit versatile baseline
  (§3.10) — the confidence is unearned when no product context was
  ever given.
- **Undocumented atmospheric effect.** A gradient or glow shipped with
  no recorded purpose, color stops, intensity range, or interaction
  behavior (§7) — impossible for anyone downstream to tell whether it's
  intentional or evaluate it for coherence, and impossible to maintain
  consistently across the product.
- **Default fashionable gradient.** Reaching for `blue → purple` or
  `purple → pink` because it's a common, attractive pairing, without
  checking it against the selected direction's actual hue relationship
  (§3.14) — the atmospheric-effects version of the category-association
  anti-pattern above.
- **Penalizing a technique for being common.** Rejecting a dark surface,
  gradient, or glow because it's frequently used elsewhere, rather than
  checking whether *this* instance is executed with a defined role and
  real color relationships (`64-ai-aesthetic-detector` §4.1) — a
  common technique executed well is not the failure this skill exists
  to catch.

---

## 9. Examples

**Category-shortcut conception (weak):**
> Prompt: "Design a palette for an AI writing assistant."
> Response: "Purple/violet, since AI products read as futuristic and
> intelligent. Canvas: `#0F0A1E`. Accent: `#8B5CF6`."
> This skips Stage 1–3 entirely — no neutral environment was conceived,
> no accent strategy was decided, no alternative direction was
> generated. It would look identical for any other AI product, because
> nothing about *this* one was actually consulted.

**Staged conception (strong).** Two products, the *same* staged
procedure, deliberately different outcomes — the point of the pair is
that Stage 3's selection is decided by Stage 1's evidence, so a skill
that always lands in the same environment family is not running the
procedure.

> ⚠️ **ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT.** These
> demonstrate the shape of the reasoning. Neither selected direction is
> a recommended starting point, and reproducing either one's environment
> on a different product is the failure mode §3.10 and
> `64-ai-aesthetic-detector` §4 both exist to catch.

> **Product 1 — a field-inspection app used outdoors on phones.**
> Stage 1: content is short checklists and photos, read in
> unpredictable daylight, sessions of a few minutes, often gloved and
> one-handed — the deciding constraint is legibility under glare, not
> reading comfort, which pushes toward maximum lightness separation and
> away from any low-chroma subtlety that direct sun would erase.
> Stage 2: one accent, status role (pass/fail/blocked), concentrated —
> and it must survive being washed out, so chroma is high rather than
> restrained.
> Stage 3: (A) near-achromatic high-contrast canvas / high-chroma status
> accent (lightness contrast, maximum), (B) cool-light canvas /
> saturated warm accent (temperature contrast), (C) dark canvas /
> luminous accent (for glare-free night inspections).
> **(A) selected** — glare tolerance outranks refinement here, and
> lightness contrast is the only mechanism that holds when the screen is
> half-washed out.

> **Product 2 — a live audio-mixing console for stage engineers.**
> Stage 1: used in dark venues for hours, beside physical hardware, with
> the operator's eyes adapting between a lit stage and the screen — a
> light canvas would destroy dark adaptation and blind the operator,
> which is a functional failure, not a stylistic one.
> Stage 2: accents are channel-state signals read peripherally at a
> glance (armed, clipping, muted), so they must be distinguishable by
> hue *and* by lightness, since peripheral vision resolves neither well.
> Stage 3: (A) near-black canvas / single luminous accent, (B) dark
> desaturated-cool canvas / multi-hue state accents at controlled
> chroma, (C) mid-dark neutral canvas / lightness-stepped states.
> **(B) selected** — one accent cannot carry three simultaneous channel
> states, and (A)'s near-black would lose the surface separation the
> console's dense channel strips need.
>
> Note what did *not* decide it: "dark feels professional." Dark was
> selected because dark adaptation is a physical constraint of the
> venue. The same product used in a daylit broadcast studio would run
> this procedure and legitimately land somewhere else.

> In both cases, only now do actual values get generated (§3.6–§3.7).

**Weak state color usage:**
> Error state: input border turns from `gray-300` to `red-500`. Nothing
> else changes. A colorblind user, or a user glancing quickly, has no
> reliable signal that something's wrong.

**Strong state color usage:**
> Error state: input border turns `danger-500`, a small danger-colored
> icon appears at the field's trailing edge, and inline text below the
> field reads the specific error in `danger-700` at `text-sm`. Three
> independent signals (color + icon + text) confirm the same state — see
> `accessibility-specialist` for the underlying non-color-indicator rule
> this satisfies.

**Brand concentration done well:**
> A SaaS dashboard uses `accent-600` in exactly two places on the primary
> screen: the "Create" primary button and the active state of the current
> nav item. Everything else — links, icons, secondary buttons — uses
> neutral grays or a single muted `info` tone. The two accent-colored
> elements are unmistakable at a glance specifically because nothing else
> on screen competes with them.

---

## 10. Checklists

**Before generating any palette values (Color Conception, §3.1–§3.9):**
- [ ] Neutral environment established — canvas character, tonal range,
      temperature relationship, surface relationship (§3.2)
- [ ] Accent strategy decided — necessity, count, role, chroma, contrast
      axis, concentration (§3.3)
- [ ] Any category association is one of at least three total pieces
      of evidence, never the sole reason (§3.4)
- [ ] 3–5 genuinely distinct candidate directions generated, unless
      brand/`design-dna.md` already constrains the direction (§3.5,
      §6.6) — differing in relationships, not just accent hue
- [ ] Selected direction's Color Relationship Specification written
      (§3.6) before any hex/OKLCH value
- [ ] Multiple candidate value sets generated within the direction and
      evaluated, not just the first that satisfied the spec (§3.7)

**Before finalizing a palette (systemization):**
- [ ] Palette Coherence Review's 10 questions answered (§3.11) — a
      "yes" on the swap-test question sends it back to §3.2–§3.5
- [ ] Ramps generated systematically (OKLCH preferred, HSL fallback),
      not eyeballed
- [ ] Chroma ceiling chosen deliberately, tied to register
- [ ] State colors (success/warning/danger/info) checked in a
      color-blindness simulator for distinguishability
- [ ] Dark-mode values tuned by eye per token, not mechanically inverted
- [ ] Dark-mode base surface is near-black (e.g., gray-950), not pure
      black

**Before shipping any color usage:**
- [ ] Every color resolves through a semantic token (design-tokens §5.1)
- [ ] No state is signaled by hue alone — icon/shape/text backup present
- [ ] Accent-saturated color stays roughly within 60-30-10 distribution
      outside of dedicated brand moments
- [ ] Text/background contrast passes WCAG AA at minimum (see
      accessibility-specialist)
- [ ] Every gradient/glow/blur effect has an Atmospheric Effects
      Specification (§7) — purpose, location, stops, intensity, scale,
      blur/transition, surface/typography interaction, responsive
      behavior — and its hue relationship traces to the selected
      direction (§3.14), not a default fashionable pairing

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Conception rigor | Palette invented directly from a category adjective or the first familiar hue that came to mind, no environment/accent staging | Full Stage 1–5 process run (§3.2–§3.7); Palette Coherence Review (§3.11) passed before ramp generation |
| Direction diversity | "3 directions" that are one structure with three accent swaps | Candidate directions differ in canvas, tonal range, temperature, or contrast model (§3.5, §6.6) |
| Ramp evenness | Visibly uneven, eyeballed steps | Systematically generated, perceptually even ramp (OKLCH preferred) |
| State distinguishability | Hue-only signaling | Color + icon/shape/text redundancy on every state |
| Accent concentration | Saturated color everywhere | Concentrated in the ~10% highest-stakes moments |
| Dark mode quality | Naive inversion, harsh/muddy | Deliberately tuned per token, comfortable to view |
| Accessibility | Some pairs fail contrast | 100% of text/background pairs pass WCAG AA |
| Register fit | Chroma/hue mismatched to product feel | Palette chroma and hue clearly support the register |
| Palette coherence | Passes the Palette Relationship Test's failure condition — swap a hue, nothing breaks | Fails to swap cleanly; relationships are real and product-specific (§6.4) |
| Atmospheric effect discipline | Gradient/glow present with no recorded purpose or spec, or a default blue→purple/purple→pink pairing | Every atmospheric effect has a §7 Specification, a defined role, and a hue relationship derived from the selected direction (§3.14) |

---

## 12. References

- WCAG 2.1/2.2 color contrast requirements — enforced floor, see
  `30-accessibility-specialist`.
- OKLCH color space — perceptually uniform lightness/chroma/hue;
  `oklch.com` for interactive exploration, `culori` or `colorjs.io` for
  programmatic ramp generation. This skill's preferred working space,
  per §3.8.
- Material Design 3 color system (HCT color space, tonal palettes) — see
  `references/material3.md`.
- Refactoring UI (Wathan & Schoger) — practical palette-building
  guidance; see `references/refactoring-ui.md`.
- Coblis / color-blindness simulators — practical tool reference for
  state-color validation.
- `63-design-territories` §5.4, `64-ai-aesthetic-detector` §4.1 — the
  Intentional vs. Generic Application test that a territory's or a
  shipped surface's expressive/material color use is checked against;
  this skill is where the underlying Color Conception (§3), Color
  Relationship Specification, and Atmospheric Effects Specification
  actually get written down.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`, `04-typography`
**Next skill in build order:** `06-spacing-system` — the dedicated deep
dive on spacing rhythm, density, and the relationship between the
component-level and section-level spacing scales introduced in
`design-tokens`.
