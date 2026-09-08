---
schema: 1
id: nawaz-shaikh-portfolio
source_type: url
source: https://thenawazshaikh.webflow.io/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, agency]
screen_type: [landing-page, marketing]
platform: [desktop, responsive]
characteristics: [sparse, minimal, structured]
components: [hero, navbar, footer, cta, card-grid, tag]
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

# Nawaz Shaikh — freelance web designer & Webflow developer

A short freelance service page kept for one good copy device and one instructive markup defect: the hero splits into two links the visitor picks as a statement about themselves ("you need a designer" / "you need a developer"), and a decorative marquee ships as **nine duplicate `<h2>` elements**.

## Strengths
- **Self-identification path split**: after the `<h1>` fragment "Web designer &", two links read "you need a designer" and "you need a developer" — routing by need without a service taxonomy.
- **Reframe-shaped positioning**: "You don't just need a website / you need a website that performs. That's the difference between a visitor and a customer." The buyer's request is restated correctly rather than described back.
- **Two-sentence service blocks** — one promise sentence, one delivery sentence, no filler.
- Work items tagged only with the build platform and linking to the **live site** rather than to a case study — appropriate for implementation-led freelance work.

## Limitations
- **A decorative marquee is emitted as nine duplicate `<h2>`s** ("webdesign - webflow -"), nine of the page's fourteen h2s — nine identical headings in the document outline for a screen-reader user navigating by heading. A markup anti-example (`67-markup-defect-sweep`).
- **The `<h1>` is an incomplete phrase** ("Web designer &") — the top-level heading does not state what the page is about, affecting the accessibility tree, search snippets and social previews.
- Every image ships with an export-tool default filename (`Group 1 (9).svg`, `Frame 2 (13).png`, `erasebg-transformed (26).png`).
- **Visual system not observable this session** — Webflow's external stylesheet was not fetched; exactly one colour value (`#4d65ff`) appears in the whole document, and no font family is readable.
- No `prefers-reduced-motion` handling visible alongside Webflow interactions, Rive and a running marquee.
- The about paragraph leads with an unrelated credential ("a B.Com graduate specializing in Marketing") — attention spent without supporting the claim.

## Best used for
- Hero path-splitting by visitor self-identification.
- Reframe-shaped positioning copy for symptom-level buyer requests.
- Two-sentence service blocks.
- **As a worked anti-example** for marquee markup, incomplete `<h1>`s and export-default asset naming.

## Unsuitable for
- Any visual, typographic or colour reference.
- A markup-quality or accessibility model.

## Dimension notes
**layout** — Zero identified `<section>` elements; Webflow's three default breakpoints (991/767/479px).
**typography** — Not observable (WebFont Loader + external stylesheet).
**color** — One value in the document: `#4d65ff`.
**geometry / surface** — Not observable this session.
**imagery** — Webflow-CDN-hosted assets with export-tool default filenames.
**motion** — Webflow interaction runtime, 2 Rive references, 16 `translate3d`; no reduced-motion handling visible.
**hierarchy** — Self-identification path split; the reframe; platform-tagged work linking to live sites; the incomplete `<h1>` and the nine-h2 marquee.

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
- Extracted patterns: `patterns/hero/self-identification-path-split.md`
