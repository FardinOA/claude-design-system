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

---

## 5. Rules

- Never pick a color by eye without checking it against the systematic
  ramp — a color that "looks close enough" to the adjacent step usually
  isn't a real, distinct step.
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

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`, `04-typography`
**Next skill in build order:** `06-spacing-system` — the dedicated deep
dive on spacing rhythm, density, and the relationship between the
component-level and section-level spacing scales introduced in
`design-tokens`.
