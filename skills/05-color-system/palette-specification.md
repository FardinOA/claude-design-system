# Skill 05 — Color System — §3.6–§3.9, §3.11, §3.14 Palette Specification, §6.4, and two of §10's checklists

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

---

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

---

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

---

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

---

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

---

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

---

## 10. Checklists

(The first two of §10's three checklists. "Before shipping any color
usage" stays in `SKILL.md`.)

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
