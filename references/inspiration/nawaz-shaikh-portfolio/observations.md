# Observations: Nawaz Shaikh

## Layout
Finding: The site has zero `<section>` elements with ids or classes;
Webflow's default three breakpoints are the only media queries.
Evidence: section extraction returned nothing; three `@media screen and
(max-width: …)` queries.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: Fonts load through `webfont.js` (Google's WebFont Loader) plus
a `fonts.googleapis.com` reference; no family name is readable in the
document.
Evidence: the script list and the single Google Fonts string.
Evidence type: Not observable this session. Confidence: HIGH.

## Color
Finding: Exactly one colour value appears in the document — `#4d65ff`, a
strong blue-violet, used once. Everything else lives in the external
stylesheet.
Evidence: colour extraction. Confidence: HIGH.

## Geometry / Surface
Finding: Not observable this session.

## Imagery
Finding: All imagery is Webflow-CDN-hosted with **export-tool default
filenames** — `Group%201%20(9).svg`, `Group%205%20(6).png`,
`Frame%202%20(13).png`, `Frame%203%20(14).png`,
`erasebg-transformed%20(26).png` — i.e. Figma frame names and a
background-removal tool's output, shipped unrenamed.
Evidence: the image URL list. Confidence: HIGH.

## Motion
Finding: Two `rive` references and 16 `translate3d` uses alongside
Webflow's interaction runtime. No `prefers-reduced-motion` handling is
visible in the document.
Evidence: fingerprint counts.
Evidence type: DOM-source evidence. Confidence: MEDIUM (external CSS not
fetched).

## Hierarchy
Finding: The hero splits into **two self-identification paths** rendered
as links — "you need a designer" and "you need a developer" — following
the `<h1>` fragment "Web designer &".
Evidence: anchor text extraction returns both as links; the `<h1>` is the
incomplete phrase "Web designer &".
Evidence type: DOM-source evidence. Confidence: HIGH that both links
exist; INFERRED that they are the primary path split.

Finding: The core argument is a **correction of the visitor's assumed
request**, stated as an `<h3>` pair: "You don't just need a website" /
"you need a website that performs." followed by "That's the difference
between a visitor and a customer."
Evidence: h3 extraction and following text. Confidence: HIGH.

Finding: The two services are stated as a promise sentence plus a
delivery sentence each — web design: "Bespoke websites, powerful designs
tailored to you." + "Designed in Figma, I create visually striking and
purpose-driven websites… Clean, responsive, and intuitive, every design
is built to engage, convert, and grow with you."; webflow development:
"Tailored Webflow development, seamless performance, and complete
control." + "I build custom Webflow sites… Optimized, scalable, and
maintenance-free."
Evidence: h2/document text. Confidence: HIGH.

Finding: Work items carry the platform as their only tag — "AIprise /
webflow / visit site"; "new age emails / webflow / visit site"; "Sule Hub
/ webflow / visit site" — and link out to the live site rather than to a
case study.
Evidence: document text and anchor text. Confidence: HIGH.

Finding: The about paragraph leads with an unrelated credential — "I'm
Nawaz Shaikh, a B.Com graduate specializing in Marketing and a passionate
Web Designer & Webflow Developer."
Evidence: document text. Confidence: HIGH.

Finding: **A decorative marquee is emitted as nine duplicate `<h2>`
elements**, all reading "webdesign - webflow -".
Evidence: h2 extraction returns that string nine consecutive times, out
of 14 `<h2>`s total on the page.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The `<h1>` is an incomplete phrase ("Web designer &"), so the
document's top-level heading does not state what the page is about.
Evidence: h1 extraction. Confidence: HIGH.
