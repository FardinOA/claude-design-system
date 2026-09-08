---
schema: 1
id: lakshya-sangwani-portfolio
source_type: url
source: https://lakshya.co/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, studio, media]
screen_type: [landing-page, catalog]
platform: [desktop, responsive]
characteristics: [image-led, monochrome, minimal, sparse, high-contrast, restrained]
components: [navbar, footer, gallery, card-grid]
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

# Lakshya Sangwani — designer & creative director

A portfolio reduced to one `<h1>` sentence, four nav items and thirteen links across 1.7MB of page — everything else is 3840px lossless imagery at one consistent ~16:9 crop. The clearest example in this library of the work carrying the entire argument, and a useful caution about reading palettes off site-builder output.

## Strengths
- One `<h1>` third-person sentence ("Lakshya Sangwani is a designer and creative director working across brand, web, and visual culture"), zero `<h2>`/`<h3>`, no services list, no logos, no testimonials, no CTA button.
- A single crop ratio (~16:9, 3840×2151–2160) across the whole body of work — the portfolio reads as one exhibition rather than an accumulation.
- Nav is four items (wordmark, Information, Playground, Contact); the footer adds three. `Playground` sits at top level beside `Information`, giving experiments the same weight as the biography.
- Palette is black, white and one 40% black.

## Limitations
- **Asset weight**: every image served at 3840px with `lossless=1`, from sources up to 7510×4224. A deliberate fidelity choice with a real, here-unquantified performance cost — measure LCP before borrowing it.
- `will-change` used **729 times** — the highest count in this batch by an order of magnitude, and a documented way to lose compositor performance by over-promoting layers.
- One `prefers-reduced-motion` reference in 1.70MB, next to a `cursor:none` custom cursor.
- Nothing is inspectable as a system: no readable type scale, no geometry, no tokens (Framer emits hashed per-node variables).
- **Method caution**: `rgb(0, 153, 255)` appears 805 times but is Framer's own default `#09f`, not a design decision. Colour frequency on a site-builder page measures the platform as much as the design — identify the builder before reading a palette off compiled CSS.

## Best used for
- Visual-practice portfolios (art direction, brand, photography) where the work is self-evidently the argument.
- Crop-ratio discipline across a body of work.
- Portfolio nav minimalism.

## Unsuitable for
- Any product that must explain itself, convert, or argue a service.
- A performance reference.
- Type, geometry or token guidance.

## Dimension notes
**layout** — One h1, no other headings, 13 links, one readable section class in 1.70MB.
**typography** — Only `'Fragment Mono'` is named; any display face loads through Framer's hashed woff2 set and is `Unknown`.
**color** — Black, white, `rgba(0,0,0,0.4)` (640 uses). The 805 `rgb(0,153,255)` occurrences are the platform default.
**geometry** — Not observable.
**surface** — `will-change` ×729; `position:sticky` ×1; `perspective` ×2.
**imagery** — Uniform ~16:9 crop, 3840px wide, `lossless=1`; several sources far larger.
**motion** — Not observable; one `cursor:none` reference.
**hierarchy** — The one-sentence h1 is the entire textual argument. `Playground` at top level.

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
- Extracted patterns: `patterns/layout/single-crop-ratio-portfolio.md`
