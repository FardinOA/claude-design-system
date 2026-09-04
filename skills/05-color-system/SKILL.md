---
name: color-system
description: Use this skill whenever a color palette, color system, or color decision is being made for a UI — choosing brand colors, generating a palette, styling states (success/warning/danger/info), or picking any color value in a component. Governs the closed HSL-based color-ramp system (50–950 steps per hue, six semantic hue families) that every color in the product must be drawn from. Trigger on requests like "pick a color palette," "what color should this button be," "add a dark mode," "style the error state," or any front-end work involving hex values, brand colors, or theming — even if the user doesn't say "color" explicitly. Never use a random or one-off hex value; every color traces back to a generated ramp step.
---

# Skill 05 — Color System

**Role modeled:** Visual Designer / Design Systems Engineer, color
specialist
**Consulted:** whenever a specific color decision needs to be made —
brand palette definition, state colors, dark mode, or any component's
color usage
**Depends on:** `01-design-philosophy` (register), `02-design-tokens`
(the ramp structure and semantic token names this skill governs the
*use* of)
**Feeds into:** `09-component-design`, `14-dark-mode`,
`30-accessibility-specialist`

---

## 1. Purpose

`02-design-tokens` defines *that* a closed color token set exists. This
skill defines *how it's generated and used correctly*: how to build
perceptually even ramps, how to choose a brand hue that expresses the
right register, how state colors (success/warning/danger/info) stay
legible and distinct, and how the same system produces a correct dark mode
without a second design pass.

---

## 2. Philosophy

**Color is the fastest, least conscious signal a UI sends.** Before a user
reads anything, color has already told them "this is safe / this is
urgent / this is disabled / this is the button to press." Because it's
processed pre-cognitively, inconsistency in color usage is felt as
distrust before it's ever consciously diagnosed.

**A palette should be generated, not picked.** Individually eyeballed hex
values almost never form a perceptually even ramp — steps look uneven,
some too close together, some too far apart. Generating the ramp
mathematically (fixed hue, systematic lightness/saturation steps in HSL)
produces evenness that eyeballing can't reliably achieve.

**Saturation is a volume knob.** High saturation reads as urgent, energetic,
youthful. Low saturation (more muted, more gray-mixed) reads as premium,
calm, professional. This is one of the most direct levers for hitting the
emotional register from `design-philosophy` §3 — and it should be a
deliberate choice about the *whole palette's* saturation ceiling, not
inconsistent hue by hue.

**State colors need to work for people who can't rely on hue.** Roughly
1 in 12 men have some form of color vision deficiency. Success/warning/
danger must be distinguishable by more than hue alone — see
`accessibility-specialist`'s non-color-indicator rule, which this skill's
state-color choices must support (sufficient lightness/saturation
difference, plus icon/shape backup, never color alone).

**Dark mode is a lightness inversion with taste, not a filter.** A naive
"invert everything" dark mode produces harsh, over-saturated colors that
vibrate against black. A correct dark mode reduces saturation slightly and
raises the base surface off pure black (`gray-950`, not `#000`) to avoid
smearing/eye strain, while keeping brand hue recognizable.

---

## 3. Mental Models

**HSL as the Working Space.** Hue stays constant within a color family;
lightness and saturation step systematically to build the ramp. This is
why ramps should be authored in HSL (or a perceptually uniform space like
OKLCH where available) rather than picking hex values directly — hex
doesn't expose the lightness/saturation relationships that make a ramp
feel even.

**60-30-10 Distribution.** A time-tested ratio for color balance:
~60% dominant neutral (backgrounds, surfaces), ~30% secondary neutral or
supporting color (secondary surfaces, borders, text), ~10% accent/brand
(CTAs, key actions, brand moments). Products that saturate much more than
10% of the screen in brand color tend to feel loud/overwhelming rather
than premium.

**Semantic Distance.** Success, warning, danger, and info hues should sit
far enough apart on the hue wheel (and differ enough in lightness) that
they're distinguishable even with reduced color vision or a washed-out
display. Don't pick a warning-orange and danger-red that are near-adjacent
without a strong lightness/saturation gap between them.

**60/40 Brand Confidence.** A single, confidently deployed brand hue at
full saturation in a small number of high-stakes places (primary CTA,
active nav state) reads as more premium than the same hue smeared at 20%
opacity across many elements "for brand consistency." Concentration reads
as confidence; dilution reads as decoration.

**Color Strategy Before Values.** Decide the strategy before generating
a single hex. A palette isn't a set of colors that individually look
good — it's answers to seven questions, decided together, that the
actual values (ramps, gradients, glow) get derived from afterward:

| Question | What it decides |
|---|---|
| **Dominant Field** | What is the main visual environment — the surface color that dominates the frame most of the time? |
| **Tonal Range** | How dark/light does the overall composition sit, and how much range does it use? |
| **Temperature** | What's the warm/cool relationship, and is it consistent or does it shift by context? |
| **Chromatic Structure** | Which colors in the system are neutral (structural) and which are expressive (meaningful)? |
| **Accent Strategy** | Where does high-chroma color appear, and how frequently (60-30-10, above)? |
| **Focal Color** | Which single color draws the eye first, and is that the color that *should* draw it first? |
| **Atmospheric Effects** | If gradients/glow/blur exist, what do they contribute to the strategy above — see §7's Atmospheric Effects Specification? |

**Category associations inform a hypothesis; they never substitute for
checking it.** "Blue reads as trust," "navy reads as enterprise," "gold
reads as luxury," "purple reads as AI" are real, learnable associations
— they may be one input into a Color Strategy answer. They are never
sufficient justification on their own, for the same reason
`63-design-territories` §5.1 rejects "premium" as a bare adjective: the
sentence "navy communicates trust and stability" is true of any fintech
product's palette and says nothing about *this* one. State the actual
mechanism instead — what about this product's content, audience, or
brand history makes this color strategy the right one — the same
Evidence Binding discipline `63-design-territories` §5.2 requires for
any other visual decision. A palette chosen because it matches the
Color Strategy answers above, which in turn trace to the product, is a
decision; a palette chosen because "gold = luxury" is a lookup.

**Palette Relationship Testing.** Individual colors pass or fail in
isolation (contrast, distinguishability) but a *palette* is evaluated as
a composition. After Color Strategy is answered and values are
generated, test the set as a system: relative lightness across the
ramp, relative saturation across hues, warm/cool balance, dominant-vs-
accent ratio, focal contrast, surface separation, text readability, and
how any atmospheric effect integrates with the rest. The diagnostic
question: **would this palette still have the same internal logic if
one color were randomly replaced?** If yes — if swapping the brand hue
for an arbitrary different one wouldn't actually break anything about
how the palette reads — the palette was likely assembled from category
association rather than designed as a set of deliberate relationships,
and it's worth re-deriving from the Color Strategy table above rather
than shipping as-is.

---

## 4. Principles

1. **Generate ramps, don't eyeball them.** Fixed hue, systematic HSL steps,
   checked for even perceptual spacing.
2. **Constrain the saturation ceiling deliberately**, tied to the register
   — this is a whole-palette decision, not per-color.
3. **State colors are never hue-only distinguishable** — pair with icon,
   shape, or text label, always.
4. **Concentrate brand color, don't dilute it.** Reserve full-saturation
   brand hue for the highest-stakes, lowest-frequency elements (primary
   actions); use neutral/muted tones everywhere else.
5. **Design dark mode as a genuine second pass on lightness/saturation**,
   not a mechanical inversion.
6. **Every color usage must resolve through the semantic layer**
   (`design-tokens` §5.1) — no direct hex, no direct primitive reference
   in components.
7. **Decide Color Strategy before generating values.** Dominant Field,
   Tonal Range, Temperature, Chromatic Structure, Accent Strategy,
   Focal Color, Atmospheric Effects (Mental Models §3) are answered
   first; the actual hex values are the output of those answers, not a
   starting point rationalized afterward.
8. **A category color association is evidence to weigh, never a
   sufficient reason.** "Blue = trust," "gold = luxury" may inform a
   hypothesis; the palette still has to pass the Palette Relationship
   Test (§3) and trace to something concrete about this product.
9. **A gradient or glow is specified, not vibed.** Purpose, location,
   color stops/source colors, opacity/intensity range, scale,
   blur/transition behavior, and interaction with surfaces and
   typography are recorded explicitly (§7's Atmospheric Effects
   Specification) before it ships — the same rigor as any other design
   decision, not a free pass because it "looks premium."

---

## 5. Rules

- Never pick a color by eye without checking it against the systematic
  ramp — a color that "looks close enough" to the adjacent step usually
  isn't a real, distinct step.
- Never justify a color or palette decision with a category association
  alone ("navy = enterprise," "purple = AI," "gold = luxury") — it may
  inform the Color Strategy table (§3), but the decision still needs a
  reason that traces to this product specifically.
- Never treat a gradient, glow, or blur effect's presence as the
  decision — specify its role, placement, stops, intensity, and
  interaction with surfaces/typography (§7) before it ships; an
  unspecified atmospheric effect is exactly as much a token leak as a
  raw hex value.
- Never rely on hue alone to distinguish state (success vs. danger, active
  vs. inactive) — always pair with a second signal (icon, shape, text).
- Never use more than one hue at full saturation simultaneously on a
  single screen outside of data-visualization contexts (see
  `15-data-visualization`) — competing saturated colors fight for
  attention.
- Never invert a light-mode palette mechanically for dark mode — check
  every semantic token by eye in the dark context; naive inversion
  produces harsh, vibrating colors.
- Never let brand color exceed roughly 10% of a screen's visual area
  (60-30-10 model) outside of brand-moment surfaces (marketing hero,
  logo) — dilution reads as decoration, not confidence.
- Never ship a state color pairing (e.g., warning vs. danger) without
  checking they remain distinguishable in a color-blindness simulation.

---

## 6. Decision Trees

### 6.1 "What should the brand hue's saturation ceiling be?"

```
Where does the product's register sit (design-philosophy §3) on
quiet↔loud and understated↔expressive?
├─ Quiet / premium / clinical → Cap saturation lower (muted, desaturated
│  brand tones); reserve any high-saturation moment for a single
│  critical CTA only.
└─ Loud / playful / accessible → Higher saturation ceiling is
   appropriate across more surfaces, but 60-30-10 distribution still
   applies — loud doesn't mean everywhere.
```

### 6.2 "Is this a legitimate use of brand-saturated color?"

```
Is this the primary action on the screen, or a genuine brand moment
(logo, hero accent)?
├─ Yes → Full-saturation brand color is appropriate here.
└─ No  → Use a neutral, a muted tone, or a lower-emphasis semantic
         token instead. Reserve saturation for where it counts
         (Principle 4).
```

### 6.3 "How do I build dark mode for this palette?"

```
For each semantic token: does a naive lightness inversion produce a
color that still reads correctly against a near-black surface?
├─ Yes (rare, mostly true for pure neutrals) → Use it.
└─ No → Manually adjust: typically reduce saturation slightly, raise
   the base surface off pure black (surface-page → gray-950, not
   #000000), and re-check brand/state hues individually for harshness
   against the dark surface.
```

### 6.4 "Is this palette a designed system, or a category lookup?"

```
Run the Palette Relationship Test (§3): swap the brand hue (or the
dominant field) for a different, arbitrary one — does anything about
how the palette reads actually break?
├─ Yes, something breaks (contrast relationships, the accent no longer
│  stands out against the dominant field, warm/cool balance goes off) →
│  The palette is a designed system — the relationships are real and
│  load-bearing. Ship it.
└─ No, nothing breaks — the palette still "works" with a different hue
   dropped in → The palette is a category lookup wearing specific
   values (this is what "navy because enterprise" produces). Go back
   to the Color Strategy table (§3) and derive the values from an
   actual answer to Dominant Field / Temperature / Accent Strategy /
   Focal Color for this product, not from the category median.
```

This is a check on relationships, not on which colors were used — a
navy-and-gold palette that fails this test needs re-deriving from
Color Strategy; a navy-and-gold palette that passes (the relationships
are real and specific to this product) is exactly as valid as any
other palette. The test never penalizes a color for being a common
one, only for standing in with no relationship to the rest of the set.

---

## 7. Best Practices

- Author primitive ramps programmatically (a small script/tool that steps
  lightness/saturation at fixed intervals per hue) rather than manually
  picking each of the 11 steps.
- Run every state-color pairing through a color-blindness simulator
  (protanopia, deuteranopia, tritanopy) before finalizing.
- Test brand color concentration by taking a screenshot and roughly
  estimating the saturated-pixel percentage — if it's well above ~10%
  outside a marketing hero, that's a signal to desaturate secondary uses.
- When building dark mode, don't just flip lightness — nudge saturation
  down 5–15% for most hues; fully-saturated light-mode colors often look
  neon/harsh directly against dark surfaces.
- Keep a "color usage doc" mapping each semantic token to its intended
  use case, so a new contributor doesn't have to guess whether
  `feedback-warning` or `feedback-danger` is correct for a given
  situation.
- Treat a gradient fill as a saturation-ceiling decision, not a free
  visual upgrade: a gradient between two adjacent-hue ramp steps (never
  two arbitrary hex values) reads as warm/energetic and earns its place
  on a register where that warmth is the point (`09-component-design`'s
  Button Personality model — dating, wellness, social, lifestyle); it
  actively works against a quiet/clinical register the same way an
  uncapped saturation ceiling would.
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

- **Eyeballed ramps.** Picking 11 shades of blue by feel, resulting in
  visible unevenness — some steps nearly identical, others a big jump.
- **Hue-only state signaling.** A form field that turns red on error with
  no icon, no text change, nothing but the border color — invisible to
  colorblind users and easy to miss even for users with typical vision.
- **Brand color everywhere.** Every button, every link, every active
  state, every icon in full-saturation brand color — no concentration,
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
  enterprise" or purple because "purple = AI," with no Color Strategy
  table (§3) behind it and no check against the Palette Relationship
  Test (§6.4) — passes a glance, fails as soon as the hue is swapped
  for another and nothing about the design actually changes.
- **Undocumented atmospheric effect.** A gradient or glow shipped with
  no recorded purpose, color stops, intensity range, or interaction
  behavior (§7) — impossible for anyone downstream to tell whether it's
  intentional or evaluate it for coherence, and impossible to maintain
  consistently across the product.
- **Penalizing a technique for being common.** Rejecting a dark surface,
  gradient, or glow because it's frequently used elsewhere, rather than
  checking whether *this* instance is executed with a defined role and
  real color relationships (`64-ai-aesthetic-detector` §4.1) — a
  common technique executed well is not the failure this skill exists
  to catch.

---

## 9. Examples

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
> A SaaS dashboard uses `brand-600` in exactly two places on the primary
> screen: the "Create" primary button and the active state of the current
> nav item. Everything else — links, icons, secondary buttons — uses
> neutral grays or a single muted `info` tone. The two brand-colored
> elements are unmistakable at a glance specifically because nothing else
> on screen competes with them.

---

## 10. Checklists

**Before finalizing a palette:**
- [ ] Color Strategy table answered (§3) — Dominant Field, Tonal Range,
      Temperature, Chromatic Structure, Accent Strategy, Focal Color,
      Atmospheric Effects — before values were generated
- [ ] Any category color association is backed by a product-specific
      reason, not left as the sole justification (§5)
- [ ] Palette Relationship Test run (§6.4) — the set doesn't survive a
      random hue swap unchanged
- [ ] Ramps generated systematically (HSL steps), not eyeballed
- [ ] Saturation ceiling chosen deliberately, tied to register
- [ ] State colors (success/warning/danger/info) checked in a
      color-blindness simulator for distinguishability
- [ ] Dark-mode values tuned by eye per token, not mechanically inverted
- [ ] Dark-mode base surface is near-black (e.g., gray-950), not pure
      black

**Before shipping any color usage:**
- [ ] Every color resolves through a semantic token (design-tokens §5.1)
- [ ] No state is signaled by hue alone — icon/shape/text backup present
- [ ] Brand-saturated color stays roughly within 60-30-10 distribution
      outside of dedicated brand moments
- [ ] Text/background contrast passes WCAG AA at minimum (see
      accessibility-specialist)
- [ ] Every gradient/glow/blur effect has an Atmospheric Effects
      Specification (§7) — purpose, location, stops, intensity, scale,
      blur/transition, surface/typography interaction, responsive
      behavior

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Ramp evenness | Visibly uneven, eyeballed steps | Systematically generated, perceptually even ramp |
| State distinguishability | Hue-only signaling | Color + icon/shape/text redundancy on every state |
| Brand concentration | Saturated color everywhere | Concentrated in the ~10% highest-stakes moments |
| Dark mode quality | Naive inversion, harsh/muddy | Deliberately tuned per token, comfortable to view |
| Accessibility | Some pairs fail contrast | 100% of text/background pairs pass WCAG AA |
| Register fit | Saturation/hue mismatched to product feel | Palette saturation and hue clearly support the register |
| Palette coherence | Passes the Palette Relationship Test's failure condition — swap a hue, nothing breaks | Fails to swap cleanly; relationships are real and product-specific (§6.4) |
| Atmospheric effect discipline | Gradient/glow present with no recorded purpose or spec | Every atmospheric effect has a §7 Specification and a defined role |

---

## 12. References

- WCAG 2.1/2.2 color contrast requirements — enforced floor, see
  `30-accessibility-specialist`.
- Material Design 3 color system (HCT color space, tonal palettes) — see
  `references/material3.md`.
- Refactoring UI (Wathan & Schoger) — practical palette-building
  guidance; see `references/refactoring-ui.md`.
- Coblis / color-blindness simulators — practical tool reference for
  state-color validation.
- `63-design-territories` §5.4, `64-ai-aesthetic-detector` §4.1 — the
  Intentional vs. Generic Application test that a territory's or a
  shipped surface's expressive/material color use is checked against;
  this skill is where the underlying Color Strategy and Atmospheric
  Effects Specification actually get written down.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`, `04-typography`
**Next skill in build order:** `06-spacing-system` — the dedicated deep
dive on spacing rhythm, density, and the relationship between the
component-level and section-level spacing scales introduced in
`design-tokens`.
