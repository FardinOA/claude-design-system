---
schema: 1
id: lusion
source_type: url
source: https://lusion.co/
captured: 2026-08-08
tier: bundled
product_category: [agency, studio, creative-software]
screen_type: [landing-page, marketing]
platform: [desktop, responsive]
characteristics: [dark, motion-led, dimensional, minimal, high-contrast]
components: [navbar, footer, gallery, card]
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

# Lusion

A WebGL/Three.js creative-studio site built around one persistent full-page canvas with real compiled shader code, paired with a confident minimal-copy voice and a deliberate near-absence of conventional trust signals.

## Strengths
- A single persistent `<canvas>` at the top of `<body>` carries 3D state across scroll and navigation instead of re-initialising per section.
- Entire sections alternate black / white backgrounds (`is-white-bg` / `is-black-bg`) as a content-independent narrative "chapter" signal.
- A scoped custom cursor swap for one interactive context (video-overlay dismissal), not a site-wide cursor replacement.
- A rare, well-evidenced case where minimising trust signals is the *right* call for a directly-evaluable portfolio-as-proof category.
- Typographic register: premium display sans (Aeonik) + custom-branded mono (LusionMono) for discipline-tag labels.

## Limitations
- The most capability-constrained study in the library: the 3D scenes, scroll choreography, and any WebGL button effects render at runtime and could not be observed — technology confirmed, visual/behavioural execution almost entirely `Unknown`.
- The color tokens are vivid and specific (`--color-blue: #1a2ffb`, `--color-green: #c1ff00`) — not transferable values.

## Best used for
- A persistent full-page WebGL canvas architecture for products needing 3D continuity across scroll/navigation.
- Background-color section alternation as a robust chapter-signal device — independent of whether WebGL is involved.
- A scoped, context-specific custom cursor.

## Unsuitable for
- Evidence of what Lusion's 3D scenes or animations actually look like — none was observed.
- A trust-signal-minimisation reference for SaaS or regulated products, where the same omission is a liability.

## Dimension notes
**color** — A real named token system confirmed in compiled CSS: `#000000` / `#fff` / `#1a2ffb` blue / `#c1ff00` lime / `#8832f7` purple / `#ff4c41` red. The lime accent is distinct from every other reference in this library.
**typography** — Aeonik (premium humanist display sans) for primary content; LusionMono + IBMPlexMono for metadata-style discipline tags. Editorial-display-sans + branded-technical-mono is a deliberate pairing.
**surface** — Alternating full-section black and white grounds as the primary structural device.
**motion** — Confirmed: Three.js (144 namespace refs), real GLSL shaders compiled and shipped, a `transition-overlay` canvas near a video-hover custom cursor. All runtime behaviour unobserved.
**geometry** — Not recoverable beyond two minor DOM `@keyframes` (`arrow-animation`, `text-animation`) — small decoration reveals, not a major device.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/backgrounds/persistent-full-page-canvas.md`, `patterns/storytelling/background-color-section-alternation.md`, `patterns/motion/custom-cursor-contextual-swap.md`
