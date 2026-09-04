---
schema: 1
id: noomo-xr
source_type: url
source: https://xr.noomoagency.com/
captured: 2026-08-08
tier: bundled
product_category: [agency, studio, media]
screen_type: [landing-page, marketing]
platform: [desktop, responsive, mobile]
characteristics: [dark, motion-led, editorial, layered, decorative]
components: [navbar, footer, form, card]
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

# Noomo — The Future of Extended Reality

An agency scroll-narrative microsite structured as nine numbered "seconds" vignettes (`2sec`…`10sec`), a literal narrative clock that mirrors its own subject matter — time, immediacy, presence.

## Strengths
- A numbered-sequence narrative device where the structure itself reinforces the theme, reinforced by a VCR-timestamp display font.
- A bespoke hand-written JS technique that keeps a CSS `mask-size`/`mask-position` continuously synced to a *different* element's live bounding box — a moving reveal window, no animation library.
- A dedicated mobile `IntersectionObserver` animation sequence — genuine craft beyond Webflow's template defaults.
- A precisely-tuned `grained` film-grain texture layer (`grainOpacity: 0.08`, `animate: true`) — atmosphere, not a heavy effect.
- A short, deliberately-scoped forced intro scroll-lock (3s) with its tradeoff named explicitly.

## Limitations
- One avoidable rough edge: a full-page reload as the form success state instead of an in-place confirmation.
- The mask reveal's exact visual content, timing, and easing were never observed.

## Best used for
- A creative-agency showcase or editorial scroll-narrative needing a structural device that echoes its content.
- Any product needing a reveal effect synced to a moving/resizing element.
- A single-visit portfolio/campaign considering a brief intro scroll-lock.

## Unsuitable for
- A frequently-revisited product (the forced scroll-lock is a False Friend outside single-visit showcases).
- A source for the specific vignette copy or typeface choices.

## Dimension notes
**layout** — Scroll-driven single-page narrative, explanatory grounding before speculative content, closing contact CTA; the nine `Nsec` stages are the spine.
**typography** — Vcr Osd Mono (retro camcorder-timestamp display face) for the stage labels, Raleway for body — deliberate legibility contrast.
**surface** — Animated fine-grain film texture over the whole page at 8% opacity.
**motion** — Confirmed: three near-identical bounding-box → `mask` sync scripts (re-run on load, on `MutationObserver`, and a 1s fallback interval); a mobile `.mob-buildings` → `mask-animate` / `glasses-animate` sequence. A `._10sec-heart` / `._10sec-heart-hover` opacity crossfade mimics a social "like".
**hierarchy** — Each vignette is a self-contained scene; the counting frame carries continuity between them.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/storytelling/numbered-sequence-narrative-device.md`, `patterns/motion/live-synced-css-mask-bounding-box.md`, `patterns/motion/forced-intro-scroll-lock.md`
