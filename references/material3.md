# Reference — Material Design 3 (Material You)

Condensed notes on Google's Material Design 3 system. Cited by
`01-design-philosophy` and `02-design-tokens` as backing material for
systematic, token-driven design at scale — the primitive → semantic →
component token layering this plugin's own token system mirrors.

---

## Core Idea: Material You

Material 3 (M3) shifted from one fixed visual style (Material 2's flat,
colorful cards-and-shadows look) to a **systematic, personalizable
design language** — the system generates a cohesive palette and applies
it consistently, rather than every product hand-picking colors that
happen to look fine together. The mechanism generalizes even for teams
not using Android's wallpaper-based personalization: define key colors,
derive everything else from them algorithmically.

---

## The Color System

**HCT color space (Hue, Chroma, Tone).** M3's color generation uses HCT
instead of HSL/HSB specifically because HCT is *perceptually accurate*
— two colors with the same Tone value will read as equally light/dark
to the human eye, which HSL's Lightness value doesn't reliably
guarantee. This is the same problem `05-color-system` addresses when it
says "saturation kills lightness" and recommends compensating —
HCT is the more rigorous fix to the same underlying issue.

**Key colors → tonal palettes → roles.** The flow:
1. Pick a small number of **key colors** (Primary, Secondary, Tertiary,
   Neutral, Neutral Variant, Error) — usually just Primary is
   hand-chosen; the rest can be algorithmically derived from it.
2. Each key color generates a **tonal palette** — 13 tones from 0 (black)
   to 100 (white), evenly spaced perceptually (per HCT) — directly
   analogous to `02-design-tokens`'s 50-950 primitive ramp.
3. Tones get mapped to **semantic roles**: `primary`, `on-primary`
   (text/icons on top of primary), `primary-container`, `on-primary-
   container`, and equivalents for each key color, plus `surface`,
   `on-surface`, `outline`, etc. — this is the same primitive-to-
   semantic layering `02-design-tokens` §5.1 already requires, just
   with different role names.

**Dynamic color.** On Android, the palette can be derived live from a
user's wallpaper — the point isn't the wallpaper mechanism specifically,
it's that the *entire palette is derivable from a small seed*, which is
exactly why a design system with 6 well-chosen key colors can produce a
coherent, complete palette instead of needing hundreds of manually
chosen values.

## Elevation: Tone, Not Just Shadow

M3's most distinctive departure from M2: elevation is communicated
through **surface tint** (a subtle overlay of the primary color, more
opaque at higher elevation) in addition to traditional shadow — not
shadow alone. This matters especially in dark mode, where shadows are
much less visible against dark backgrounds; a tonal shift reads clearly
regardless of surrounding lightness. `02-design-tokens` §5.5 treats
elevation as z-axis *meaning*, not decoration — M3's tonal elevation is
one concrete mechanism for expressing that meaning in dark mode where
shadow alone under-communicates it.

## Typography Scale

M3 defines five type "roles," each in three sizes (Large/Medium/Small):
**Display** (largest, most impactful — hero-scale), **Headline**
(high-emphasis, shorter text), **Title** (medium-emphasis), **Body**
(reading text, longest content), **Label** (UI text — buttons, captions).
Fifteen total sizes, systematically related — the same "closed scale,
not picked per-instance" discipline as `02-design-tokens` §5.2, just
with more granular semantic naming per role than this plugin's flatter
`text-xs` … `text-6xl` scale.

## Shape System

A closed set of corner-radius tokens (`none`, `extra-small`, `small`,
`medium`, `large`, `extra-large`, `full`), applied by component role —
buttons and chips typically fully rounded, cards typically medium/large
radius — the same closed-scale discipline as `02-design-tokens` §5.4,
with the added M3 idea that shape itself (not just color) can express
brand personality: sharper corners read more formal/technical, fuller
rounding reads friendlier.

## Motion

M3 defines specific **easing and duration tokens** (the same idea as
`02-design-tokens` §5.7) plus named transition *patterns*, not just
curves:
- **Container transform** — one element visually morphs into the
  destination screen/element (a card expanding into a full-screen
  detail view), preserving spatial continuity rather than cutting.
- **Shared axis** — screens transition along a shared x/y/z axis when
  there's a clear sense of sequence or hierarchy (forward/back,
  in/out).
- **Fade through** — used when the incoming and outgoing content aren't
  strongly related, avoiding a jarring direct cross-fade.

The underlying principle is the same as `19-motion-principles`: the
*type* of transition should communicate the actual relationship between
the before and after states, not be chosen for visual flair.

## Adaptive Layout

M3 defines **window size classes** (Compact, Medium, Expanded) rather
than fixed device breakpoints — the same "breakpoints are content
decisions, not device targets" principle `13-responsive-design`
already states, expressed as a named, closed set of size classes each
component's layout logic responds to.

---

## References

- Material Design 3 — m3.material.io
- `02-design-tokens` §5.1, §5.5 — the primitive → semantic color
  layering and elevation-as-meaning principles M3's system parallels.
- `13-responsive-design` — the breakpoints-as-content-decisions
  principle M3's window size classes formalize.
- `19-motion-principles` — the "motion communicates relationship, not
  decoration" principle M3's named transition patterns encode.
