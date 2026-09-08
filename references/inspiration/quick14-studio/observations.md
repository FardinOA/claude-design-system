# Observations: Quick14 — web design studio

## Layout
Finding: Eleven named sections in offer order: `home-hero-section`,
`brand-logo-section`, `service-section`, `process-section`,
`work-section`, `pricing-card-section`, `review-section`, `faq-section`,
`cta-section`, `footer`, inside `main-wrapper`.
Evidence: section class extraction.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Testimonials are **not** collected in one block — a single
quote with an attributed name and title appears between the hero and
"Who is it for?", another between "How it works?" and "Our work", another
between "Our work" and Pricing, before the `review-section` proper.
Evidence: document text order — Deborah (CEO at Phloxe) after the hero,
Dean Koštomaj (CEO at Twire.gg) after the services marquee, Alexander
(CEO at Mycoinlog) before Pricing.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: No `@font-face` or Google Fonts request in the document; type
comes from the external Webflow stylesheet. Not observable this session.
Evidence: zero `font-family` declarations and zero font URLs in the HTML.
Evidence type: Not observable this session. Confidence: HIGH that it is
unavailable, not that no webfont exists.

Finding: Heading structure is one `<h1>` and eight `<h2>`s, each a
plain-language question or label — "Who is it for?", "How it works?",
"Our work", "Simple & Transparent Pricing", "Hear why people recommend
us", "Questions? Answers".
Evidence: heading extraction. Confidence: HIGH.

## Color
Finding: Only six colour values appear in the document: one orange
(`#FF6800`, 14 uses, all as SVG `stroke`/`fill` on decorative marks and
the logo), one blue (`#4d65ff`, 1 use), and **four near-identical warm
creams** — `#FFF5EE`, `#FCEBDF`, `#FFF4EB`, `#FFEADC` — each used 7 times.
Evidence: the colour frequency extraction.
Evidence type: DOM-source evidence. Confidence: HIGH for the values;
INFERRED that the four creams are per-section grounds (each appearing an
identical 7 times suggests one repeating component set per ground).

Finding: The orange appears only inside inline SVG (`stroke="#FF6800"`
on star/plus ornaments and the logo), never as a text or surface colour
in the document.
Evidence: every `#FF6800` occurrence is inside an SVG attribute.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Geometry
Finding: No `border-radius` declarations in the document — geometry is
entirely in the external stylesheet. Not observable this session.

## Surface
Finding: Ornament SVGs are named for their shape rather than their
meaning (`Star Element.svg`, `Plus Star.svg`, `Vector 1613.svg`).
Evidence: the asset URL list. Confidence: HIGH.

## Imagery
Finding: The three audience segments each get a bespoke SVG
(`Solo-Founders.svg`, `Start-ups.svg`, `Agencies.svg`) rather than a
stock icon set.
Evidence: the asset URL list. Confidence: HIGH.

Finding: Work items are labelled by **client type first, then name, then
scope** — "Solo-Founder / Wise Counsel / Full website design"; "Startup /
Medflick / Full website design"; "Startup / Alqen / Dashboard design".
Evidence: document text. Confidence: HIGH.

## Motion
Finding: A services marquee runs 14 service names in a repeating loop
("User Interface, Branding, Graphic Design, Website Redesign, App Design,
Branding, Pitch Decks, No-Code Development, …" repeating).
Evidence: the duplicated service-name sequence in document text.
Evidence type: DOM-source evidence. Confidence: HIGH for the repetition;
INFERRED that it renders as a marquee.

Finding: GSAP ships alongside Webflow's own interaction runtime (4 GSAP
refs; 16 `translate3d`). No `prefers-reduced-motion` handling is visible
in the document.
Evidence: fingerprint counts.
Evidence type: DOM-source evidence. Confidence: MEDIUM (external
stylesheet not fetched).

## Hierarchy
Finding: The primary nav CTA is a **keyboard shortcut**: "Press B to
Book a Call", with the `B` set as its own element.
Evidence: document text `Press \n B \n to Book a Call`, present in both
the header and the mobile nav.
Evidence type: DOM-source evidence. Confidence: HIGH that it is
advertised; `Unknown` whether the key binding actually works.

Finding: A scarcity claim sits directly above the `<h1>`: "4 Spots left".
Evidence: document text, immediately preceding the h1.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The `<h1>` states an outcome, a multiplier and a deadline in one
line — "Web Designs to double conversions in just 14 days" — and the
subhead repeats the mechanism ("we analyze the market to craft websites
that increase your conversion rates and generates more revenue in just 14
days").
Evidence: h1 and following text. Confidence: HIGH.

Finding: Pricing shows a **struck anchor**: each tier lists two prices,
`$3000+` beside `$4800+` for Landing Page and `$5000+` beside `$8000+`
for Multi-Page, plus an add-on line ("No-Code Development: $1800" /
"$3000") and a turnaround promise per tier ("2-3 days turnaround" /
"12-14 days turnaround (Per page 2-3 days)").
Evidence: document text in the pricing section.
Evidence type: DOM-source evidence. Confidence: HIGH for the values;
INFERRED that the higher figure is a struck-through anchor.

Finding: The two pricing tiers carry **no "Most Popular" pill** and no
recommended-tier badge; the differentiator is stated in the tier
description ("Perfect for revamping your existing landing page" vs.
"Ideal for designing or redesigning multi-page websites").
Evidence: document text; no badge string in the pricing section.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The thin portfolio is explained rather than padded — "While new
projects are loading… check out some of our non-NDA projects."
Evidence: document text above the work grid. Confidence: HIGH.

Finding: Step 1 pre-empts the objection to booking a call — "Book a
15-minute call to see how we can help your business grow. No BS, no sales
pitch."
Evidence: document text. Confidence: HIGH.

Finding: The FAQ answers four purchase objections, not product
questions — turnaround, "What if I don't like my designs?", scope
restrictions, "Can you also implement the designs you create?".
Evidence: h3 extraction. Confidence: HIGH.
