---
schema: 1
id: minh-pham-portfolio
source_type: url
source: https://minhpham.design/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, creative-software]
screen_type: [landing-page, about]
platform: [desktop, responsive]
characteristics: [motion-led, editorial, decorative]
components: [hero, navbar, footer, timeline, testimonial, list, progress]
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

# Minh Pham — multidisciplinary designer

A **voice and copy reference only** — its visual system is unobservable from source. Kept for two devices: every social link is labelled by what it actually contains rather than by the platform ("Serious me", "Mostly dog stories", "The Jurassic Park"), and every capability description undercuts the capability it describes.

## Strengths
- **Link glosses**: Dribbble → "Fake works", Youtube → "Random tutorials", Linkedin → "Serious me", Instagram → "Not Tiktok", Facebook → "Mostly dog stories", Behance → "The Jurassic Park". Cheap, transferable, makes a footer readable.
- Capability descriptions that undercut the capability, each specific to the skill: "3D — I can produce anything that my 16″ laptop can render"; "Motion — I use fancy motion that makes my design more interesting that it actually is"; "Tutorial — I thought I'd make millions of $ from Youtube but I didn't". The self-description carries the same move ("a **selectively skilled** product designer").
- Two `<h1>`s in one document — "making good shit since 2009" and "Hiding bad shit since 2009" — a headline pair whose second half reframes the first.
- Six enterprise clients (Ford, UFC, Lincoln, Royal Caribbean, SleepiQ, NFL) as bare headings with no supporting prose: the names are the whole claim.
- Employment history uses `NOW` as the current marker rather than a year — a timeline that never goes stale.

## Limitations
- **The visual system is entirely unobservable**: no linked stylesheet, zero `font-family` declarations, three colour values (`#0d0d0d`, `#160`, `#B7AB98`), zero media queries and zero keyframes in the document — all injected by `app.bundle.js`. Do not cite this entry for layout, type, colour, geometry or motion.
- **The self-deprecating register is the most context-dependent finding in this library.** It works because a decade of Ford/UFC/NFL work sits on the same page; transplanted onto a practice still establishing competence, the identical copy reads as a disclaimer.
- No JS, no page — no visible no-JS or slow-connection path.
- Full contact details published in plain text (phone number; email behind Cloudflare obfuscation only).
- Duplicate `<h1>` in one document has SEO/social-preview consequences that were not evaluated.

## Best used for
- Copywriting and voice: link glosses, capability descriptions, timeline markers, headline pairs.
- Deciding when client names should stand alone.
- A worked example of register risk — read alongside the Limitations.

## Unsuitable for
- Any visual, layout, typographic, colour or motion reference.
- Practices whose competence is not already evidenced on the same page; enterprise or regulated contexts.

## Dimension notes
**layout** — A percentage-counter preloader (`Start / 00 / %`); five capability entries each duplicated in source, consistent with a marquee or hover layer.
**typography** — Not observable this session.
**color** — Three values in the document; the system is `Unknown`.
**geometry / surface** — Not observable this session.
**imagery** — Named portrait photographs for testimonials (`linh-le.jpg`, `michael-glass.jpg`, `peter-smart.jpg`), an animated `logo.gif`, a circular-text mark (`ic-text-ring.svg`).
**motion** — Lenis is the only fingerprint in the document (6 refs); bundles not analysed.
**hierarchy** — Link glosses; self-undercutting capability copy; bare client names; `NOW` timeline marker; contact details published in full.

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
- Extracted patterns: `patterns/navigation/link-gloss-labels.md`
