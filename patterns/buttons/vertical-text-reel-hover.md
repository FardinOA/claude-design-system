# Vertical Text-Reel Hover Button

**Category:** buttons
**Register fit:** pill / warm (per `09-component-design`'s Button Personality table — `radius-2xl`, gradient fill, energetic hover motion)
**Source:** User-provided, personal portfolio "Let's Talk" CTA, provided 2026-08-07

## Purpose

A CTA button that signals playfulness and craft on hover, for a
register where a bit of unexpected motion on the site's most-clicked
button is a feature, not a distraction — typically a personal/creative
portfolio, agency, or studio site's primary contact or "hire me" CTA.

## Why it works

Three stacked, identically-styled `<span>` children share one absolutely
positioned stack inside a `relative overflow-hidden` button:

1. A non-absolute, `opacity-0` span in normal flow — invisible, but it's
   what gives the button its width/height. Without it, the two
   `absolute` spans below would be removed from flow and the button
   would collapse to 0×0.
2. An `absolute`, vertically centered span — the visible resting-state
   label. On `group-hover`, its `top` animates from `50%` to `-5rem`,
   sliding it up and out, clipped by the button's `overflow-hidden`.
3. A second `absolute` span, parked below the button (`top: 5rem`) and
   invisible at rest. On `group-hover`, its `top` animates to `50%`,
   sliding it up into the spot the first span just vacated.

The result reads as a vertical "reel" or odometer swap — mechanically
identical to a marquee/ticker transition, just triggered by hover
instead of autoplay. `hover:scale-105` layers a second, independent
motion (slight scale-up) on top of the internal slide, so the hover
feels compound rather than single-axis. Because both spans contain the
*same* label + icon here, the effect is a pure motion signature (it
proves the button is alive/interactive) rather than a content reveal —
that's a deliberate sub-variant, not a limitation; see When to Use.

## When to use

- A single, low-repetition, high-visibility CTA (hero CTA, sticky nav
  "contact" button, footer CTA) where the product's register is
  expressive/creative and the brief calls for the button itself to be a
  moment of craft, not just a click target.
- Works especially well paired with a gradient fill and full/near-full
  radius (pill register) — the motion and the shape are both doing
  "warm/energetic" work together, consistent with `09-component-design`
  §3's register table.
- Can be adapted to show *different* text on hover (e.g. "Let's Talk" →
  "Say Hello") instead of a repeated label, turning it from a pure
  flourish into a content reveal — if doing that, size the vertical
  offset (see Implementation notes) to the taller of the two labels.

## When NOT to use

- Dense or repeated-instance UI — table row actions, dashboards, forms,
  any surface where this button appears many times on one screen. The
  500ms compound motion multiplies into noise at that repetition, and
  reads as trying too hard rather than premium (`01-design-philosophy`
  register logic — this pattern is a top-of-funnel/marketing register
  choice, not a utility-UI default).
- Sharp/clinical registers (fintech, dev tools, dense admin) — this is
  the pill/warm end of the Button Personality spectrum in
  `09-component-design`, not a neutral default.
- Anywhere `prefers-reduced-motion` is honored and no fallback exists
  (see Accessibility below) — don't ship this as the only interaction
  state.

## Implementation notes

- Requires, in order: `relative overflow-hidden group` on the button; a
  non-absolute `opacity-0` sizer span; two `absolute left-1/2
  -translate-x-1/2` spans with mirrored `top` values (one starts
  centered and exits upward, one starts below and enters to center).
- The offset used here (`-top-[5rem]` / `top-[5rem]`) is a fixed value
  tuned to this button's height — reusing this pattern at a different
  button size should scale the offset to roughly 1.5–2× the button's
  own height, not copy the `5rem` literally, or the exiting label won't
  fully clear the visible area (too short) or leave dead space before
  the entering label arrives (too tall).
- Both animated spans should share the same `transition-all duration-*`
  value so the exit and entry read as one synchronized motion, not two
  independently-timed ones.
- Dependency: `MessageSquareMore` from `lucide-react`; keep the icon set
  consistent with the rest of the product per `07-iconography` if this
  pattern is reused on other CTAs.
- **Known bug in the source as provided:** all three spans read `Let&apos;
  Talk`, missing the "s" (`Let&apos;s Talk`). Fix at the source before reusing
  — it's repeated three times so a find-replace across the component is
  enough.

## Accessibility considerations

- `aria-label="Let's Talk"` is doing necessary work here — the DOM
  contains three duplicate copies of the label text, and without an
  explicit accessible name a screen reader could announce the phrase
  three times. Keep an explicit `aria-label` any time this pattern is
  reused, and make sure it matches the button's *action* (not whichever
  of the two visual states happens to be showing) if the two spans ever
  show different text.
- The hover trigger is `group-hover:` only, which fires on pointer hover
  but not on keyboard focus by default. Add the equivalent transform
  under `group-focus-visible:` so keyboard users get the same affordance
  a mouse user gets, per `30-accessibility-specialist`'s parity
  requirement between hover and focus states.
- No `prefers-reduced-motion` guard exists in the source as provided.
  Per `30-accessibility-specialist`, wrap the sliding transition (not
  necessarily the color/gradient) in `@media (prefers-reduced-motion:
  reduce)` and fall back to a simple opacity or color shift so motion-
  sensitive users still get a hover state, just not the reel.
