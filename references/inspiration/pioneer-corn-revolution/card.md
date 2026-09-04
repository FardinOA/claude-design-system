---
schema: 1
id: pioneer-corn-revolution
source_type: url
source: https://cornrevolution.resn.global/
captured: 2026-08-08
tier: bundled
product_category: [studio, agency]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [dark, motion-led, dimensional]
components: [navbar, cta]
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

# Pioneer "Corn Revolution" (built by Resn)

A B2B agricultural-science campaign whose narrative mirrors its product's real multi-stage process (genetic screening → breeding refinement → field testing), delivered through a confirmed Three.js/WebGL/custom-shader production gated by a hard WebGL requirement with zero content fallback.

## Strengths
- A process-demonstration narrative arc — structuring a marketing story around a product's actual real-world multi-stage process, reconstructed from UI-copy strings in the JS bundle.
- A personalized condition/scenario proof selector (Wind / Drought / Disease, each with real sourced statistics) as a stronger alternative to one aggregate performance claim.
- A tactile draggable/spinnable 3D product object as the reveal.
- A direct architectural contrast against Lusion: a hard WebGL gate with no fallback vs Lusion's full-DOM-with-WebGL-enhancement.

## Limitations
- The most capability-constrained study in the library: ~15KB initial HTML with zero page content; everything reconstructed from JS string literals. No visual/animation behaviour observed.
- The hard WebGL gate with zero content fallback is a real, structural accessibility risk — a False Friend adopted without weighing audience device capability.
- The requested "text hover effect" could not be confirmed as CSS (only 2 unrelated `:hover` rules in the whole bundle); `Raycast` + `setColor` evidence points to a WebGL-driven mechanism.

## Best used for
- A science/process-driven B2B product needing a credible, interactive proof strategy.
- A team weighing a hard-technology-gate architectural decision (read alongside the Lusion study's opposite choice).

## Unsuitable for
- A source for the specific statistics, color values, or any assumed visual/animation behavior.
- Validation that a hard WebGL gate with no fallback is a safe default.

## Dimension notes
**color** — Real hex values embedded in the JS bundle: a two-family palette — earthy naturalistic tones (`#5f661e` husk green, `#be8b42` kernel gold, `#4e2e10` soil brown, `#224528` forest green) paired with a vivid mint/aqua accent family (`#d9fff5`, `#b5fff6`, `#41be91`) — a "nature meets data" contrast matching the narrative.
**motion** — Confirmed: Three.js raycasting (`Raycast`/`raycast`, 13 occurrences) + `setColor` (10) — hover color changes computed in JS against a Three.js material, not a CSS pseudo-class. A bespoke scroll-snap section system.
**imagery** — A 3D corn-kernel object as the interactive product reveal (draggable/spinnable).

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/storytelling/process-demonstration-narrative-arc.md`, `patterns/conversion/personalized-scenario-proof-selector.md`
