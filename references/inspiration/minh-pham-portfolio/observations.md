# Observations: Minh Pham

## Layout
Finding: The page opens with a preloader that shows a running counter —
`Start` / `00` / `%`.
Evidence: document text, before the nav.
Evidence type: DOM-source evidence. Confidence: HIGH that the markup
exists; `Unknown` how it behaves.

Finding: The capability section (`What i do`) has five entries — 3D,
Visual, Motion, Product, Tutorial — each appearing twice in source,
consistent with a duplicated marquee or hover-state layer.
Evidence: each `<h2>` and its description appears exactly twice
consecutively; 44 `<h2>`s resolve to ~22 unique values.
Evidence type: DOM-source evidence. Confidence: HIGH for the duplication;
INFERRED for the mechanism.

## Typography
Finding: Zero `font-family` declarations in the document; type ships
inside the JS bundle. Not observable this session.

Finding: The `<h1>` exists in **two versions in the same document** —
"making good shit since 2009" and "Hiding bad shit since 2009".
Evidence: h1 extraction returns both.
Evidence type: DOM-source evidence. Confidence: HIGH that both are
present; INFERRED that one replaces the other on interaction or scroll.

## Color
Finding: Only three colour values appear in the document: `#0d0d0d`,
`#160` and `#B7AB98` (a warm sand). The system is `Unknown`.
Evidence: colour extraction. Confidence: HIGH that these are all that is
in the HTML.

## Geometry / Surface
Finding: Not observable this session — no CSS in the document.

## Imagery
Finding: The asset set includes named portrait photographs
(`linh-le.jpg`, `michael-glass.jpg`, `peter-smart.jpg`) — testimonials
attributed to real, named people — plus an animated `logo.gif`, a
`planet-1-1.png`, and an `ic-text-ring.svg` (a circular-text mark) and
`ic-touch.svg`.
Evidence: the image URL list. Confidence: HIGH.

## Motion
Finding: Lenis is the only motion fingerprint in the document (6 refs).
No GSAP, no Framer Motion, no keyframes in the HTML.
Evidence: fingerprint counts. Confidence: MEDIUM (bundles not analysed).

## Hierarchy
Finding: **Every capability description undercuts the capability it
describes**, in the designer's own voice:
- 3D — "I can produce anything that my 16" laptop can render"
- Visual — "I search the internet for visual references and then combine
  them to create my own work."
- Motion — "I use fancy motion that makes my design more interesting that
  it actually is"
- Product — "I utilize common design best practices, test, and re-iterate
  until it works (hopefully)."
- Tutorial — "I thought I'd make millions of $ from Youtube but I didn't"
Evidence: document text under `What i do`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The self-description carries the same move — "I'm a
**selectively skilled** product designer with strong focus on producing
high quality & impactful digital experience."
Evidence: document text under `About me`. Confidence: HIGH.

Finding: **Every social link is labelled by what it actually contains,
not by the platform's name**: Dribbble → "Fake works", Youtube → "Random
tutorials", Linkedin → "Serious me", Instagram → "Not Tiktok", Facebook →
"Mostly dog stories", Behance → "The Jurassic Park".
Evidence: anchor text extraction, where each platform name is
immediately followed by its gloss. Confidence: HIGH.

Finding: The work list is six named enterprise clients as `<h2>`s (Ford,
UFC, Lincoln, Royal Caribbean, SleepiQ, NFL) with no descriptions in the
document — the client name is the entire claim.
Evidence: h2 extraction. Confidence: HIGH.

Finding: The employment history is a plain year-labelled list with `NOW`
as the current marker (`NOW / Design Lead / Fantasy Interactive`, `NOW /
Self-lead Designer / Fantasy Interactive`, `2016 / Senior Product
Designer / Interactive Labs`, `2016 / Regular Web Designer`).
Evidence: document text. Confidence: HIGH.

Finding: Contact details are published in full — phone number
(+84 366 138 837) and email (Cloudflare-obfuscated), each appearing twice.
Evidence: anchor text. Confidence: HIGH.
