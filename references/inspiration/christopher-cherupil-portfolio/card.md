---
schema: 1
id: christopher-cherupil-portfolio
source_type: url
source: https://cherupil.com/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, creative-software, studio]
screen_type: [landing-page, about]
platform: [desktop, responsive]
characteristics: [motion-led, dimensional, light, minimal, typography-led, layered]
components: [hero, navbar, footer, gallery, timeline, cta]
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

# Christopher Cherupil — Creative Developer portfolio

A nine-beat scroll narrative in which every section is named for the claim it makes and contains the canvas that proves it — and in which every one of those eight canvases ships six authored still frames (3 breakpoints × 2 DPR) as production assets.

## Strengths
- Claim and demonstration are the same object: `class="pixel-perfect"` contains `<canvas id="pixel-grid">`; `class="animation"` contains `motion-path`; `class="interactive"` contains `interactive-game`; `class="dimensions"` contains `dimensions-tesseracts`.
- The "accessible" claim is cashed out in markup rather than in a canvas — `tabindex="-1"` skip target, `aria-hidden="true"` on all eight decorative canvases, `<noscript>` stills.
- The still layer is a deliverable: `images/fallback/<section>-bg-<small|medium|large>--<1|2>x.png`, six files per animated section, `<noscript>`-wrapped where lazy-loaded.
- Rendering medium chosen per beat: `getContext("2d")` ×4, `getContext("webgl", {powerPreference:"high-performance"})` ×1 across eight canvases.
- The copy is one continuous sentence split across the nine beats, per-word wrapped — scrolling is reading, and no beat is droppable.
- Reduced motion handled twice: globally, and scoped to `max-width:799px`.
- Deliberately small system: one typeface (Articulat CF, 4 woff2), three asymmetric easing curves, one CSS keyframe.

## Limitations
- No canvas was observed drawing; all visual content, pacing and whether `interactive-game` is playable are `Unknown`.
- Zero colour custom properties in 45KB of CSS — literal hex throughout, so the palette cannot be themed or reused.
- Eight canvases plus a WebGL context with no performance evidence available this session.
- The structure only exists for products whose claims can be performed in a browser.

## Best used for
- Creative-developer / studio / creative-software portfolios where the medium is the proof.
- Deciding what an immersive build's still, reduced-motion and no-JS layer must contain.
- Per-beat medium selection instead of one engine for a whole site.
- Building accessibility into an immersive layer from the markup outward.

## Unsuitable for
- Products whose claims aren't demonstrable in the browser.
- Any statement about how these animations look.
- A colour-token reference.

## Dimension notes
**layout** — Nine claim-named sections (`hero`, `pixel-perfect`, `animation`, `interactive`, `accessible`, `dimensions`, `photography`, `travel`, `contact`) plus a `work` section with `tabindex="-1"`. Scroll offsets declared in markup as `data-focus="0|25|50|72|112|150"`. Sticky-section based (`position:sticky` ×6), not scroll-hijacked.
**typography** — One family only, Articulat CF, four self-hosted woff2. One h1, one h2, six h3s (employers/projects). The spine is a single sentence across nine beats, per-word wrapped with `&nbsp;` joins.
**color** — Near-monochrome base (`#000`, `#fff`, `#f9f9f9`, `#242424`, `#1b1b1b`, `#c4c4c4`) carrying three tint/mid/deep hue families — sky `#EAF4FE`/`#AEE8FA`/`#68BDE7`, green `#ECFEEF`/`#A2F6CF`/`#6BD490`, coral `#FBE7E6`/`#F5C0B2`/`#D66761` — plus deep grounds `#0a1e31` and `#0f270c`. No colour custom properties at all.
**geometry** — Fixed radii (`8/12/16/20/32px`) mixed with viewport-relative `2vw` / `4vw` on large surfaces.
**surface** — `will-change` ×26 against one CSS keyframe: CSS holds compositor hints, canvas holds the motion.
**imagery** — Six authored PNG stills per animated section; real concert photography named after its subjects (Mitski, Frankie Cosmos, Charlotte Gainsbourg, TOPS, Kero Kero Bonito, Mr Twin Sister) rather than stock or abstract art direction.
**motion** — Eight `aria-hidden` canvases with descriptive ids; 72 `scroll` refs, 9 `requestAnimationFrame`, 1 `IntersectionObserver`; three asymmetric easing curves, none of them a browser default.
**hierarchy** — Work is a plain reverse-chronological list with dates and one paragraph each — no cards, thumbnails or metrics. The one award (AWWWARDS Honorable Mention + Mobile Excellence) is stated in prose inside a project description, with no badge.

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
- Extracted patterns: `patterns/storytelling/claim-named-section-demonstration.md`, `patterns/backgrounds/authored-still-layer-per-canvas.md`, `patterns/storytelling/single-sentence-scroll-spine.md`, `patterns/motion/per-beat-rendering-medium.md`
