---
name: dark-mode
description: Use this skill whenever a dark theme is being designed or implemented. Governs the token-remap-only approach to dark mode, contrast re-verification, and the specific visual adjustments (elevation via lightness not shadow, desaturation) dark surfaces need. Trigger on requests like "add dark mode," "this doesn't look right in dark theme," "support theme switching" — even if not explicitly named.
---

# Skill 14 — Dark Mode

**Role modeled:** Design Systems Engineer, theming specialist
**Consulted:** whenever dark mode is designed or a theming system is built
**Depends on:** `02-design-tokens`, `05-color-system` §6.3
**Feeds into:** `26-react-architect` (theme implementation),
`30-accessibility-specialist`

---

## 1. Purpose

Dark mode done correctly is a token remap. Dark mode done incorrectly is a
second design pass disguised as a CSS filter. This skill makes explicit
what has to be true of the token system (`design-tokens`) for the remap
approach to actually work, and what still needs manual, deliberate tuning.

---

## 2. Philosophy

**If dark mode requires touching component code, the token layer failed.**
Per `design-tokens` §4, semantic tokens should be the only thing a theme
switch needs to repoint. If a component has hardcoded light-mode
assumptions, that's a token-system bug surfacing, not a dark-mode-specific
one.

**Elevation works differently in the dark.** In light mode, elevation is
communicated by shadow (`design-tokens` §5.5). In dark mode, shadows are
far less visible against a dark background — elevation there is better
communicated by *raising surface lightness* (a card slightly lighter than
its page background) more than by shadow alone.

**Dark mode is not "high contrast at night."** Pure white text on pure
black background creates harsh contrast that causes eye strain over long
reading sessions — see `05-color-system` §2 on avoiding pure black
surfaces and over-saturated colors in dark contexts.

---

## 3. Mental Models

**Elevation via Lightness.** Light mode: higher elevation = more shadow.
Dark mode: higher elevation = lighter surface tone (each elevation step
gets a slightly lighter gray than the one below it), with shadow playing
a secondary, subtler role.

**Perceived Brightness Parity.** A color that reads as "confident brand
blue" in light mode may read as glowing/neon against a dark background at
the same saturation. Match *perceived* brightness/energy across modes,
which usually means slightly desaturating and/or lightening brand hues
for dark contexts (`05-color-system` §6.3).

**Two Themes, One Source.** Both light and dark values for every semantic
token should be authored together, at token-creation time, by the same
person making the same design decision — not dark mode retrofitted weeks
later by someone else.

---

## 4. Principles

1. **Dark mode is achieved by repointing semantic tokens**, never by
   touching component code.
2. **Elevation shifts from shadow-led to lightness-led** in dark
   contexts.
3. **No pure black backgrounds, no pure white text** — use near-black
   surfaces and near-white (slightly warm or cool per brand) text.
4. **Every color needs a dark-mode-specific check**, not an automatic
   inversion.
5. **Both modes are authored together**, not sequentially.

---

## 5. Rules

- Never ship a dark mode that required editing component-level styles
  beyond token references — if that was necessary, fix the token
  architecture instead.
- Never use `#000000` as a surface background or `#FFFFFF` as primary text
  in dark mode.
- Never carry a light-mode shadow value unchanged into dark mode without
  checking it's still visible/appropriate against the dark surface.
- Never ship a brand or state color in dark mode without visually
  checking it isn't harsh/neon against the dark background.
- Never test dark mode only in isolated component previews — check full
  real screens, since elevation and contrast problems often only appear
  in context.

---

## 6. Decision Trees

### 6.1 "How do I represent this element's elevation in dark mode?"
```
Does it currently use a shadow token to signal elevation in light mode?
├─ Yes → Add a corresponding lightness step for the dark surface value
│        (e.g., surface-raised is one step lighter than surface-page),
│        and keep the shadow as a secondary, more subtle cue.
```

### 6.2 "Does this color need dark-mode-specific tuning?"
```
Check it directly against the dark surface — does it look harsh,
neon, or low-contrast?
├─ Harsh/neon → Reduce saturation and/or lightness slightly for the
│               dark-mode token value.
├─ Low-contrast → Increase lightness for the dark-mode token value.
└─ Looks correct → Use as-is, but document that it was checked, not
                    assumed.
```

---

## 7. Best Practices

- Build a theme-switch toggle early in development specifically to catch
  hardcoded light-mode values that bypassed the token layer.
- Check text/background contrast (WCAG AA) independently for both modes
  — a pairing that passes in light mode doesn't guarantee it passes in
  dark.
- Review full, real screens in dark mode, not just isolated component
  states — elevation and grouping cues often only reveal problems in
  context.
- Keep a slightly warm or cool tint (not pure neutral gray) in dark
  surfaces if the brand has a hue lean, for consistency with the light
  theme's character.
- When a gradient sits against a dark canvas (hero wash, card surface,
  active-state fill), interpolate it in OKLCH — `linear-gradient(in
  oklch, …)` — not the browser-default sRGB. sRGB routes the midpoint
  through a desaturated gray dead zone that reads far more strongly
  against dark than against light; OKLCH holds perceptual lightness and
  chroma across the transition. Endpoints are still adjacent ramp steps
  (`05-color-system` §7), never two arbitrary hex values.
- Tint dark-mode ambient shadows with a trace of the brand hue, the same
  as light mode (`02-design-tokens` §5.5). Against a near-black surface a
  pure-black shadow is nearly invisible and what little reads looks like
  grime; a faint brand-hued ambient shadow — with the lightness step
  doing the real elevation work — keeps the canvas from looking flat and
  dirty.

---

## 8. Anti-patterns

- **CSS filter inversion.** Applying an automatic `invert()` filter or
  purely mechanical light-to-dark conversion instead of authored dark
  tokens.
- **Pure black backgrounds.** `#000000` page backgrounds causing harsh
  contrast and smearing against light text.
- **Untested state/brand colors.** Shipping the exact same saturated
  brand blue in dark mode without checking it doesn't glow unpleasantly
  against the dark surface.
- **Component-level dark-mode overrides.** `if (darkMode) { color:
  '#fff' }` scattered through component code instead of the theme being
  entirely token-driven.
- **Shadow-only elevation in dark mode.** Keeping light mode's
  shadow-based elevation system unchanged, where it's barely visible
  against a dark background.
- **sRGB gradient dead zone.** A gradient against a dark surface left on
  the browser-default sRGB interpolation, going visibly gray and muddy
  through its midpoint instead of interpolating in OKLCH.

---

## 9. Checklists

- [ ] Dark mode achieved via token repoint only, zero component code
      changes
- [ ] No pure black surfaces, no pure white primary text
- [ ] Elevation communicated via lightness steps, shadow secondary
- [ ] Ambient shadows carry a faint brand-hue tint, not pure black
- [ ] Gradients against dark surfaces interpolate in OKLCH, endpoints are
      adjacent ramp steps
- [ ] Every brand/state color individually checked against dark surfaces
- [ ] WCAG AA contrast re-verified independently for dark mode
- [ ] Full real screens reviewed in dark mode, not just isolated
      components

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Architecture | Component-level dark-mode overrides | Pure token-remap implementation |
| Surface quality | Pure black/white, harsh contrast | Tuned near-black/near-white, comfortable contrast |
| Elevation | Shadow-only, barely visible | Lightness-led elevation system |
| Color tuning | Mechanically inverted | Individually checked and tuned per color |

---

## 11. References

- `05-color-system` §6.3 — the dark-mode palette-tuning decision tree
  this skill operationalizes.
- Material Design 3 dark theme guidelines — elevation-via-lightness
  reference implementation.

---

**Next in build order:** `15-data-visualization`.
