---
schema: 1
id: quick14-studio
source_type: url
source: https://www.quick14studio.com/
captured: 2026-09-08
tier: bundled
product_category: [agency, studio, design-tool]
screen_type: [landing-page, marketing, pricing]
platform: [desktop, responsive]
characteristics: [light, muted, structured, restrained, spacious]
components: [hero, navbar, footer, pricing-table, testimonial, faq-accordion, cta, logo-wall, card-grid, stepper]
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

# Quick14 — web design studio

A productized-service landing page whose entire structure is an offer sequence, notable for pricing tiers with **no "Most Popular" pill**, testimonials distributed singly at the section seams, and four near-identical warm creams used as section grounds. Its scarcity counter and struck-price anchor are the parts *not* to take.

## Strengths
- Complete offer IA in order: hero → logo wall → who it's for → 3-step process → work → pricing → reviews → objection FAQ → CTA → footer (11 named sections).
- `<h1>` states outcome + multiplier + deadline in one line ("Web Designs to double conversions in just 14 days"); the subhead owes the mechanism.
- Testimonials placed singly *between* sections — after the hero, after the services marquee, before pricing — each attributed to a named CEO with company, before the reviews section itself.
- Two pricing tiers with **no recommended-tier badge**; differentiated by a plain "who this is for" line, with turnaround stated as a line item inside each tier ("2-3 days" / "12-14 days (Per page 2-3 days)") and add-on pricing named.
- Objections pre-empted where they arise: Step 1 is "Book a 15-minute call… No BS, no sales pitch"; the FAQ answers four *purchase* objections, not product questions.
- The thin portfolio is explained rather than padded: "While new projects are loading… check out some of our non-NDA projects."
- Four near-identical warm creams (`#FFF5EE`, `#FCEBDF`, `#FFF4EB`, `#FFEADC`) separate sections without spending contrast; the single saturated colour `#FF6800` appears only in SVG ornaments and the logo, never as text or surface.
- Work items labelled buyer-type-first ("Solo-Founder / Wise Counsel / Full website design").
- Nav CTA is a keyboard shortcut: "Press B to Book a Call".

## Limitations
- **"4 Spots left" above the `<h1>` is an unverifiable scarcity claim** — `44-product-psychology` treats fabricated urgency as a rule violation. Do not transfer.
- **Struck-price anchoring** (`$3000+` beside `$4800+`) is transferable only where the higher figure is a genuine list price.
- Visual system largely unobservable: Webflow's external stylesheet was not fetched, so type, spacing, radii and the rendered use of the creams are all `Unknown`.
- Webflow's three default breakpoints only (991/767/479px).
- No `prefers-reduced-motion` handling visible alongside GSAP, a running marquee and Webflow interactions.
- The keyboard shortcut could not be tested and no touch fallback affordance was observable.

## Best used for
- Productized-service / agency landing pages — offer sequencing, pricing anatomy without template chrome, objection-led FAQ.
- Deciding where testimonials go.
- Section separation via near-identical grounds.
- Reserving an accent for ornament while type stays monochrome.

## Unsuitable for
- Any visual-system reference.
- The scarcity counter or the struck-price anchor as presented.
- A responsive-design reference.

## Dimension notes
**layout** — 11 named sections in offer order inside `main-wrapper`. Proof interleaved at the seams rather than pooled.
**typography** — Not observable this session (external Webflow stylesheet). One h1, eight h2s, each a plain-language question or label.
**color** — Six values total in the document: `#FF6800` (14×, SVG only), `#4d65ff` (1×), and four warm creams each used exactly 7 times.
**geometry** — Not observable this session.
**surface** — Ornament SVGs named by shape (`Star Element.svg`, `Plus Star.svg`).
**imagery** — Bespoke SVG per audience segment (Solo-Founders / Start-ups / Agencies); work labelled client-type-first.
**motion** — A 14-item services marquee; GSAP alongside Webflow's interaction runtime; no reduced-motion handling visible.
**hierarchy** — Keyboard-shortcut CTA; scarcity counter above the h1; outcome-bound headline; pricing with turnaround per tier and no "Most Popular" pill.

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
- Extracted patterns: `patterns/pricing/no-recommended-badge-two-tier.md`, `patterns/conversion/seam-distributed-testimonials.md`, `patterns/layout/near-identical-ground-sequence.md`
