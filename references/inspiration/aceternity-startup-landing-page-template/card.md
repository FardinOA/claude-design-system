---
schema: 1
id: aceternity-startup-landing-page-template
source_type: url
source: https://startup-landing-simple-aceternity.vercel.app/
captured: 2026-08-08
tier: bundled
product_category: [developer-tools, b2b-saas]
screen_type: [landing-page, marketing, pricing]
platform: [desktop, responsive]
characteristics: [structured, grid-driven, motion-led, layered]
components: [hero, feature-grid, pricing-table, code-block]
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

# Aceternity "Startup Landing Page Template"

A purchasable UI template whose contribution is a genuinely distinctive parametric hero background — a rotated (-45°) grid built from a reusable CSS custom-property-driven dashed-and-faded line technique, with small traveling gradient-spark accents.

## Strengths
- `BackgroundGrids` / `GridLineVertical`: a diagonal line field where the dash effect is a tiled 1px×5px gradient (not a border or SVG), the edge fade is a double linear-gradient mask combined via `mask-composite: exclude`, and every tunable (color, density, width, fade distance, offset, dark-mode color) is a CSS custom property — a genuinely reusable component.
- A confirmed *structural* responsive change: `grid-cols-2 md:grid-cols-4` on the background pattern itself, not just a resize.
- A method for confirming an animation's CSS-vs-JS mechanism without a renderer (check the compiled stylesheet for `@keyframes`; here, none — `beamRef` naming implies JS-driven `transform`).
- A literal CLI-command visual as a category-honest proof device.

## Limitations
- It is a template — the meme-literate copy voice ("we are so back") and specific pricing numbers are not for reuse.
- Ships an unaudited content bug (a "Everything in Pro Plan" bullet inside the Pro tier's own list).
- False Friend: the rotated grid applied without enough hero negative space, or without adjusting `overflow-hidden` containment.

## Best used for
- A technical/developer-facing hero needing a distinctive-but-legible background (feeds `45-art-director`'s Background Decision Stack "a beam" motion-element option).

## Unsuitable for
- Content-dense sections or non-technical registers.
- A real-product positioning or copy-voice reference.

## Dimension notes
**color** — Genuine light/dark dual base (`bg-neutral-50 dark:bg-neutral-900` — the first confirmed dual theme across the Aceternity set). Beam accent `from-orange-500 via-yellow-500 to-transparent`.
**geometry** — `rounded-full` on the beam elements (pill-shaped streaks, not sharp lines).
**layout / grid** — The background grid is a real content-bearing responsive structure: 2 diagonal columns on mobile, 4 on desktop, `gap-10`.
**motion** — Four beam elements at `translateX` -400/-200/+200/+400px, all `rotate(-45deg)`; motion mechanism strong-inferred JS (no `@keyframes`, `beamRef` naming). Actual travel behaviour `Unknown`.
**surface** — A `--offset: 150px` over-extends each line past the container edges so the mask fade has room, avoiding a hard clip.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/backgrounds/rotated-grid-traveling-beam.md`
