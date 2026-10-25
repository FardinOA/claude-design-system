---
name: color-system
description: Use this skill whenever a color palette or color decision is made for a UI — brand colors, a generated palette, state colors (success/warning/danger/info), dark mode, or any color value in a component. Trigger on "pick a color palette," "what color should this button be," "add a dark mode," "style the error state," or any work on hex values or theming, even if "color" goes unsaid.
---

# Skill 05 — Color System

This file holds what applies to every color decision; staged
procedures and catalogs are satellites, read on their trigger:

| File | Holds | Read when |
|---|---|---|
| `conception.md` | §3.2–§3.5 Stages 1–3 (environment, accent, category evidence, directions), §6.6 | No `design-dna.md` exists and a palette direction must be conceived (§3.0's second entry path) |
| `palette-specification.md` | §3.6–§3.9, §3.11, §3.14, §6.4, two of §10's checklists (relationship spec, values, OKLCH/HSL, relationship test, coherence review, gradients, swap test) | Generating or revising palette values or ramps, on either entry path |
| `no-context-baseline.md` | §3.10 (baseline requirements, six environment families, L/C ranges) | A palette is requested with little or no product context (§6.5) |
| `best-practices.md` | §7 (ramp tooling, simulator/concentration checks, dark-mode chroma, Atmospheric Effects Specification) | Generating ramps, tuning dark mode, or shipping any gradient/glow/blur |
| `anti-patterns.md` | §8 | Reviewing an existing palette, or diagnosing why one reads as generic |
| `examples.md` | §9 (staged conception — ILLUSTRATIVE ONLY — state color, concentration) | A worked example would clarify a step |
| `philosophy.md` | §2 (rationale) | Explaining a color decision, or extending this skill |
| `references.md` | §12 | Citing an external source or tool |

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

→ moved to `philosophy.md`. Read it when explaining a rule or extending this skill.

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

→ moved to `conception.md`. Read it when no `design-dna.md` exists (§3.0's second path).

### 3.3 Stage 2 — Define Accent Strategy

→ moved to `conception.md`. Read it when no `design-dna.md` exists.

### 3.4 Category Shortcut Reasoning Is Not Enough

→ moved to `conception.md`. Read it when a category association is weighed as evidence.

### 3.5 Stage 3 — Generate Candidate Palette Directions

→ moved to `conception.md`. Read it when generating candidate directions.

### 3.6 Stage 4 — Color Relationship Specification

→ moved to `palette-specification.md`. Read it when a direction is selected or inherited from `design-dna.md`.

### 3.7 Stage 5 — Generate Candidate Values, Then Select

→ moved to `palette-specification.md`. Read it when generating candidate values.

### 3.8 Working Space: OKLCH Preferred, HSL Fallback

→ moved to `palette-specification.md`. Read it when authoring ramps.

### 3.9 Palette Relationship Testing

→ moved to `palette-specification.md`. Read it when testing a palette as a system.

### 3.10 The No-Context Default: A Baseline, Not a Hallucinated Identity

→ moved to `no-context-baseline.md`. Read it when §6.5 routes to the baseline.

### 3.11 Palette Coherence Review

→ moved to `palette-specification.md`. Read it before systemizing a palette into ramps.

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

→ moved to `palette-specification.md`. Read it when a gradient or glow is in the palette.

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

→ moved to `palette-specification.md`. Read it when running §3.9's swap test.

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

→ moved to `conception.md`. Read it when checking candidate directions for distinctness.

---

## 7. Best Practices

→ moved to `best-practices.md`. Read it when generating ramps, tuning dark mode, or shipping any gradient/glow/blur (it holds the Atmospheric Effects Specification).

---

## 8. Anti-patterns

→ moved to `anti-patterns.md`. Read it when reviewing an existing palette.

---

## 9. Examples

→ moved to `examples.md`. Read it when a worked example would help.

---

## 10. Checklists

The two palette-generation checklists ("Before generating any palette
values", "Before finalizing a palette") → moved to
`palette-specification.md`. Read them when generating or finalizing a
palette. The checklist below applies to every color decision.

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

→ moved to `references.md`. Read it when citing a source.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`, `04-typography`
**Next skill in build order:** `06-spacing-system` — the dedicated deep
dive on spacing rhythm, density, and the relationship between the
component-level and section-level spacing scales introduced in
`design-tokens`.
