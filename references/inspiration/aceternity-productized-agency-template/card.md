---
schema: 1
id: aceternity-productized-agency-template
source_type: url
source: https://productized-agency-template-acetern.vercel.app/
captured: 2026-08-08
tier: bundled
product_category: [developer-tools, agency]
screen_type: [landing-page, marketing, pricing]
platform: [desktop, responsive]
characteristics: [editorial, layered, decorative, spacious]
components: [hero, card-grid, comparison-table, pricing-table, testimonial]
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

# Aceternity "Productized Agency Template"

A template whose hero uses a third, distinct Aceternity background technique — a warm, additively-blended SVG "glow" — matched to a genuinely warmer, more editorial register; unusually, its content reads as Aceternity's real agency-services page, not fictional demo filler.

## Strengths
- A layered additive-blend glow: three overlapping trapezoid shapes at independently-tuned Gaussian-blur radii (`stdDeviation` 300 / 200 / 80), composited with `mix-blend-mode: plus-lighter`, in warm orange/pale-yellow/amber — additive blending is what makes it read as "glowing light" rather than "blurry shape".
- An "Us vs. Them" comparison table for services differentiation against generic incumbent behavior — distinct from Huly's named-competitor mapping.
- A split-testimonial narrative structure (proof → founder bio → more proof) — the first genuine arc deviation across the Aceternity set.

## Limitations
- The library's clearest content-bleed finding: verbatim FAQ questions leaked from the unrelated Nodus/Notus template.
- Scarcity/capacity messaging without confirmed genuine constraints.
- The warm SVG palette (`#FA9A63` / `#FFD99F` / `#F6B253`) is a False Friend if copied onto a cold/technical register.

## Best used for
- A creative/design agency, consultancy, or premium consumer product needing a warm, organic hero atmosphere (feeds `45-art-director`'s Background Decision Stack "ambient gradient blob" option).
- Any services business wanting an honest, non-named-competitor differentiation table.

## Unsuitable for
- A source for the specific SVG color values, case-study content, or founder biography.
- Evidence that Aceternity templates are generally fictional — this one is the exception.

## Dimension notes
**color** — Token-driven (`bg-background` shadcn-style), only 26 `dark:` classes so dark coverage is partial. Hero accents `#FA9A63` / `#FFD99F` / `#F6B253` — the first warm-toned Aceternity hero palette.
**surface** — A soft additive "aurora glow" behind the hero headline, `opacity:0` in SSR HTML (JS-driven fade-in, no relevant `@keyframes` in compiled CSS).
**geometry** — `rounded-full` (482, mostly avatars/pills), `rounded-3xl` (53 — first template in the set to lean on the largest standard radius, consistent with the softer editorial register).
**typography** — Three font families loaded (`inter`, `geist_mono`, `dm_mono`) — deliberate monospace accents somewhere on the page.
**layout** — Portfolio/case-study grid, founder-bio block, project-based capacity-constrained pricing — genre-correct for a real productized agency.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/backgrounds/layered-additive-blend-glow.md`, `patterns/conversion/us-vs-them-comparison-table.md`
