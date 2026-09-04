---
schema: 1
id: mana-yerba-mate
source_type: url
source: https://en.manayerbamate.com/
captured: 2026-08-08
tier: bundled
product_category: [d2c, ecommerce]
screen_type: [landing-page, marketing, catalog]
platform: [desktop, responsive, mobile]
characteristics: [motion-led, saturated, illustration-led, decorative]
components: [navbar, footer, card-grid, carousel, cta]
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

# MANA Yerba Maté

A warm, French-Canadian craft D2C beverage brand whose scroll-storytelling and micro-interaction layer is confirmed on a standard GSAP + ScrollTrigger + Lenis stack — an awards-register production layered onto a conventional Shopify commerce structure, and far more reconstructible from source than a WebGL site.

## Strengths
- A bounded horizontal-scroll "steps" narrative interlude (`.scrollHoriHome .etape`, 60vw stages with one 100vw `.etapeSpe`) inside an otherwise vertically-scrolling page — GSAP ScrollTrigger horizontal-pin.
- A bespoke per-card SVG clip-path mask hover reveal (`#svgMaskThumb1`…`14`, a uniquely-shaped mask per product, not one reused shape) paired with a dual-CTA reveal on an overshoot ease (`cubic-bezier(.65,0,.09,1.38)` — the `1.38` produces a real spring past the resting position).
- A calibrated overshoot-bounce button micro-interaction with two intensity variants.
- A footer mini-game Easter egg with a confirmed separate mobile trigger.
- A full credited production team — a deliberately-crafted production, not a template.

## Limitations
- Leaked developer/debug artifacts (`.etape { border: 1px solid red }`).
- The bespoke per-card mask is a False Friend past a small curated catalog — unsustainable production cost at scale.
- Specific copy voice, color values and mask shapes are not for reuse.

## Best used for
- A D2C/consumer brand wanting warm, craft-conscious scroll storytelling.
- A small curated catalog needing distinctive, non-generic card-hover treatment.
- A validated, reconstructible example of a GSAP/ScrollTrigger/Lenis stack.

## Unsuitable for
- A large e-commerce catalog (the bespoke-per-card mask doesn't scale).

## Dimension notes
**color** — A French-named role-based token system in compiled CSS (`.c-beige`/`.c-jaune`/`.c-rose` each mapping to multiple warm hexes contextually — `#f6b1cf`, `#fef7e6`, `#ffd372`), plus `.c-bleu` `#88c1f8`, `.c-noir` `#0e0e0e` (with a `-webkit-text-stroke` outline variant), `.c-orange` `#f15b40`. A warm, candy-adjacent multi-hue palette.
**typography** — Neue Montreal 2020 (licensed premium geometric sans, three weights via `@font-face`).
**motion** — Confirmed: GSAP (322 refs), ScrollTrigger (58), Lenis (31 — the whole site's scroll feel is eased/momentum-based). Horizontal-scroll steps sequence, `.parallax` / `.parallaxEtoile` layers, per-card mask hover with bouncy dual-CTA reveal.
**geometry** — 3-column product grid (`width: 33.33%`, `aspect-ratio: 505/690`), thin black table-style top/right borders dropping the right border on `nth-child(3n)`.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/storytelling/horizontal-scroll-steps-sequence.md`, `patterns/hero/bespoke-card-svg-mask-hover-reveal.md`, `patterns/buttons/overshoot-bounce-microinteraction.md`, `patterns/footer/footer-delight-easter-egg.md`
