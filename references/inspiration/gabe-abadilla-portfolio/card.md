---
schema: 1
id: gabe-abadilla-portfolio
source_type: url
source: https://gabadilla.com/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, agency]
screen_type: [landing-page, about, detail-view]
platform: [desktop, responsive]
characteristics: [light, monochrome, restrained, minimal, editorial, image-led]
components: [hero, gallery, list, footer, tag]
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

# Gabe Abadilla — Design Director

The library's reference for **attribution discipline**: every project states what the designer personally led, who they did it with, and which disciplines it exercised — with the verb and the discipline list varying by what actually happened. No nav, no CTA button, and exactly one saturated colour on the whole site.

## Strengths
- A three-part template applied identically across six projects: first-person contribution sentence → collaboration credit ("In collaboration with Metajive" / "with the Tonal product design team") → a per-project discipline list.
- The contribution verb varies with actual depth: "I led the design of…" on four projects, "I provided website design concepts for…" on two.
- The discipline list differs per project (six items on A.Capital, four on Nike, "Moodboards" on Nourished) — evidence rather than a fixed skills section.
- `<h1>` is a two-sentence paragraph, not a slogan; the single `<h2>` is a credibility sentence with a duration in it ("Trusted by industry leaders for 20+ years…").
- 22 colour values, essentially monochrome, with exactly one saturated colour (`#0CAB8C`) used once — the client work carries all the colour.
- Two radii only, both pill-scale (`50px`, `100px`) — no intermediate "slightly rounded" default.
- Five **closed device bands** with paired min *and* max queries (320–767, 768–1023, 1024–1279, 1280–1799, 1800+) plus `@media print`: exactly one rule set applies at any viewport.
- Desktop and mobile frame pairs per case study, systematically named `gabadilla_work_<client>_<frame>.png`.
- Navigation is three contact links (Email, LinkedIn, Contra). No menu, no CTA button, no `<section>` elements with ids at all.

## Limitations
- The HTML5-Boilerplate "activate Google Chrome Frame" notice still ships — a product retired in 2014. Harmless, but a maintenance tell.
- No `prefers-reduced-motion` handling anywhere, alongside GSAP + ScrollTrigger.
- Typography entirely unobservable: faces live behind Adobe Typekit and the site's own CSS declares no `font-family`.
- Modernizr 2.6.2 (2012) ships.
- Five closed bands is a high-maintenance responsive model — every new component needs a decision in each band.
- Nothing observed rendered; all GSAP motion is `Unknown`.

## Best used for
- Portfolio and case-study writing: contribution, credit and per-project discipline lists.
- Senior-practitioner positioning where specificity replaces slogan.
- A worked example of the closed-device-band responsive model and its costs.
- Restraint: how little chrome a portfolio needs.

## Unsuitable for
- Typography, motion, accessibility or modern-build reference.

## Dimension notes
**layout** — Five closed device bands plus print; zero identified `<section>` elements.
**typography** — Adobe Typekit only; no `font-family` in the site's own CSS. Paragraph `<h1>`, credibility-sentence `<h2>`.
**color** — 22 values, near-monochrome, one saturated colour used once. Transparency written in both modern (`rgb(255 255 255 / 0.15)`) and legacy (`rgba(0,0,0,0.1)`) syntax.
**geometry** — `50px` and `100px` only.
**surface** — No `backdrop-filter`, `mix-blend-mode`, `clip-path`, `mask-image` or `will-change` anywhere.
**imagery** — Desktop/mobile frame pairs; systematic filename namespacing.
**motion** — Locally-hosted GSAP + ScrollTrigger; one CSS keyframe (`blink`); zero `cubic-bezier` in CSS; no reduced-motion handling.
**hierarchy** — Attribution template across six projects; three contact links as the entire navigation.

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
- Extracted patterns: `patterns/layout/contribution-credit-discipline-template.md`, `patterns/layout/closed-device-band-responsive.md`
