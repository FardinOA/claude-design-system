# Observations: Framer Lab

## Layout
Finding: Five exact, non-overlapping breakpoint **bands**, expressed as
paired min/max queries with `.98px` upper bounds:
`(max-width:719.98px)`, `(min-width:720px) and (max-width:1099.98px)`,
`(min-width:1100px) and (max-width:1439.98px)`,
`(min-width:1440px) and (max-width:1919.98px)`, `(min-width:1920px)`.
Evidence: the 13 extracted media queries.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Each band gets its own DOM subtree — the `<h1>` appears twice
and several `<h2>`s two to three times, as do all six benefit cards.
Evidence: heading extraction returns `Framer Development Agency for B2B,
SaaS & tech Startups` ×2, `Selected Framer Case Studies` ×2, `Why most
agencies choose us?` ×2, `Launch in Days, Not Months…` ×3; each benefit
title and body appears three times consecutively.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: 20+ woff2 files load from `framerusercontent.com` with opaque
hashed names; the declared stack falls back to `Inter, Inter Placeholder,
sans-serif` through Framer's `--framer-font-family` variable chain.
Evidence: the `@font-face` list and the `var(--framer-link-hover-font-
family, var(--framer-link-font-family, var(--framer-font-family,
Inter, …)))` fallback chains.
Evidence type: DOM-source evidence. Confidence: HIGH that the chain
exists; the actual rendered families are `Unknown` (hashed filenames).

## Color
Finding: A near-black ground (`rgb(10, 11, 13)` / `#0a0b0d`) with a
five-step surface ladder above it — `rgb(21,21,21)`, `rgb(22,23,23)`,
`rgb(24,24,24)`, `rgb(26,27,28)`, `rgb(30,31,32)`, `rgb(37,38,41)` /
`#252629`, `rgb(51,52,53)` — i.e. elevation expressed as ~1–3 point
lightness steps rather than as shadow.
Evidence: the colour frequency extraction.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Borders and dividers are almost entirely
`rgba(255, 255, 255, 0.2)` — 1361 uses, by far the most frequent value on
the page.
Evidence: colour frequency extraction. Confidence: HIGH.

Finding: One accent, orange, present as a four-step ramp:
`rgb(196, 96, 22)`, `rgb(241, 127, 50)`, `rgb(242, 138, 61)`,
`rgb(255, 145, 71)`, `rgb(255, 162, 101)`, with
`rgba(255, 181, 126, 0.9)` and a very low-alpha brown tint
`rgba(107, 56, 17, 0.06)` for accent-tinted surfaces.
Evidence: colour frequency extraction. Confidence: HIGH.

## Geometry
Finding: Five radii — `3px`, `5px`, `8px`, `16px`, `20px` — plus
`inherit` for nested elements.
Evidence: the extracted radius set. Confidence: HIGH.

## Surface
Finding: `backdrop-filter` 28 uses, `clip-path` 19, `will-change` 65,
zero `@keyframes`. Depth is composited surfaces plus runtime motion.
Evidence: fingerprint counts. Confidence: HIGH.

## Imagery
Finding: Case-study imagery is served at one fixed aspect —
`?width=1174&height=880` (4:3) — on nine of the case-study cards, with
full-bleed hero images at `?width=2910&height=1664`.
Evidence: the `framerusercontent.com/images/…?width=…&height=…` list.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: 21 `rive` references — interactive vector animation, not video
or Lottie.
Evidence: fingerprint count. Confidence: MEDIUM (string present; usage
`Unknown`).

## Motion
Finding: Zero CSS keyframes; two `cubic-bezier` values, one of which is
a template literal (`cubic-bezier(${e}, ${r}, ${t}, ${o})`) — easing is
generated at runtime.
Evidence: the extracted curve set. Confidence: HIGH.

Finding: One `prefers-reduced-motion` reference in 770KB of document.
Evidence: fingerprint count.
Evidence type: DOM-source evidence. Confidence: MEDIUM (Framer's runtime
may handle more).

## Hierarchy
Finding: The proof number leads the hero, above the `<h1>` — "50+
Successful Framer Sites Launched".
Evidence: document text order. Confidence: HIGH.

Finding: Case-study cards carry **discipline tags** rather than client
categories — `DESIGN & DEVELOPMENT`, `MOTION DESIGN`, `DEVELOPMENT`,
`MIGRATION` — so the grid reads as a capability matrix.
Evidence: document text under each case study. Confidence: HIGH.

Finding: The six differentiators are each stated as a *removal* —
"No juniors, no subcontracting", "No salaries, no overhead", "no account
managers in the middle" — three of six lead with what the buyer does not
get.
Evidence: document text of the benefits section. Confidence: HIGH.

Finding: A **numeric day-ladder** ships as a rendered element: `0.5D`,
`1.0D`, `1.5D` … `15.0D`, sitting directly above "Launch in Days, Not
Months / Deliver Projects Faster Than Ever."
Evidence: the literal token sequence in document text.
Evidence type: DOM-source evidence. Confidence: HIGH that the values
render; `Unknown` whether it animates or is interactive.

Finding: The service architecture is **one page per migration source** —
`./services/figma-to-framer`, `./services/webflow-to-framer`,
`./services/wix-to-framer`, `./services/wordpress-to-framer`, plus
`white label framer dev`.
Evidence: the footer link list. Confidence: HIGH.
