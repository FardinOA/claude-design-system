---
schema: 1
id: framer-lab-agency
source_type: url
source: https://www.framerlab.dev/
captured: 2026-09-08
tier: bundled
product_category: [agency, studio, b2b-saas]
screen_type: [landing-page, marketing, comparison]
platform: [desktop, responsive]
characteristics: [dark, layered, structured, saturated, high-contrast]
components: [hero, navbar, footer, card-grid, faq-accordion, cta, logo-wall, tag, badge]
dim_layout: neutral
dim_typography: neutral
dim_color: neutral
dim_geometry: neutral
dim_surface: neutral
dim_imagery: neutral
dim_motion: neutral
dim_hierarchy: neutral
confidence: source-derived
---

# Framer Lab — Framer development agency

A specialist-agency landing page whose best ideas are all in the argument, not the surface: a numeric day-ladder (`0.5D` … `15.0D`) rendered as the graphic for "Launch in Days, Not Months", differentiators stated as named removals, and one service page per migration source. Its Framer-emitted markup duplicates every heading per breakpoint, which is the part to avoid.

## Strengths
- The claim about speed is rendered as its own scale: a `0.5D`/`1.0D`/…/`15.0D` ladder sits directly above "Launch in Days, Not Months".
- Three of six differentiators are specific removals — "No juniors, no subcontracting", "No salaries, no overhead", "no account managers in the middle".
- The proof number leads the hero, above the `<h1>`: "50+ Successful Framer Sites Launched".
- Case studies tagged by discipline (`DESIGN & DEVELOPMENT`, `MIGRATION`, `MOTION DESIGN`, `DEVELOPMENT`) rather than by client industry — the grid reads as a capability matrix.
- One service page per migration *source* (`figma-to-framer`, `webflow-to-framer`, `wix-to-framer`, `wordpress-to-framer`, plus white-label) — IA matched to how the buyer searches.
- Elevation on a near-black ground (`rgb(10,11,13)`) built from a five-step lightness ladder (`rgb(21,21,21)` → `rgb(51,52,53)`) with `rgba(255,255,255,0.2)` doing almost all border work (1361 uses) — no shadow.
- A four-step orange accent ramp (`rgb(196,96,22)` → `rgb(255,162,101)`) with a 6%-alpha brown (`rgba(107,56,17,0.06)`) for accent-tinted surfaces.

## Limitations
- **Breakpoint-duplicated DOM**: Framer emits a separate subtree per breakpoint band, so the `<h1>` ships twice and every benefit card three times — repeated headings in the accessibility tree and duplicated body copy for SEO. An anti-example on this point.
- One `prefers-reduced-motion` reference in 770KB, alongside Rive (21 refs), runtime-generated easing and 65 `will-change` declarations.
- Typography unreadable from source: 20+ hashed woff2 files behind a `--framer-font-family` chain ending in Inter.
- Zero CSS keyframes — all motion is runtime and nothing about it is inspectable or portable.
- Layout, breakpoints and DOM are the platform's decisions, not the designer's.

## Best used for
- Agency / productized-service positioning: proof-number placement, removal-shaped differentiators, discipline tagging, migration-service IA.
- Dark-surface elevation from lightness steps rather than shadow.
- Rendering a quantitative claim as its own scale.

## Unsuitable for
- Markup-quality or accessibility guidance.
- Typography or motion reference.

## Dimension notes
**layout** — Five exact non-overlapping breakpoint bands with `.98px` bounds (`max-width:719.98px`; 720–1099.98; 1100–1439.98; 1440–1919.98; `min-width:1920px`), each with its own DOM subtree.
**typography** — 20+ hashed woff2 from `framerusercontent.com` behind nested `--framer-*-font-family` fallbacks ending in Inter. Rendered families `Unknown`.
**color** — Near-black ground `#0a0b0d`; five-step surface ladder; one border alpha at 1361 uses; four-step orange accent ramp plus a 6%-alpha tint.
**geometry** — Five radii (`3/5/8/16/20px`) plus `inherit` for nested elements.
**surface** — `backdrop-filter` ×28, `clip-path` ×19, `will-change` ×65, zero keyframes.
**imagery** — Case-study cards at one fixed 4:3 crop (`?width=1174&height=880`); hero images at `?width=2910&height=1664`. 21 Rive references.
**motion** — Runtime-generated easing (`cubic-bezier(${e}, ${r}, ${t}, ${o})`); nothing inspectable.
**hierarchy** — Proof number above the h1; discipline-tagged case studies; removal-shaped benefits; the day-ladder.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Observations: `observations.md`
- Implications: `implications.md`
- Full case study: not run
- Screenshots: none obtainable this session
- Extracted patterns: `patterns/conversion/removal-shaped-differentiators.md`, `patterns/conversion/quantity-scale-as-graphic.md`, `patterns/layout/per-source-migration-service-pages.md`
