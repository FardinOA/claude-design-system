# Observations: Gabe Abadilla

## Layout
Finding: Responsive design is expressed as **five closed device bands**,
each a paired min *and* max query, not a mobile-first cascade:
`(max-width:767px) and (min-width:320px)`,
`(max-width:1023px) and (min-width:768px)`,
`(max-width:1279px) and (min-width:1024px)`,
`(max-width:1799px) and (min-width:1280px)`, `(min-width:1800px)`. A
sixth block is `@media print`.
Evidence: the six extracted media queries.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: There are no `<section>` elements with ids or classes at all.
Evidence: section extraction returned zero results.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: Type comes entirely from Adobe Typekit (`use.typekit.net/
zbq2kwr.css`); no `@font-face` or `font-family` declaration appears in
the site's own CSS.
Evidence: the three stylesheet links and zero `font-family` matches in
`main.css`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The `<h1>` is a two-sentence paragraph, not a slogan: "Hello,
I'm a design director based in San Diego with over two decades of
experience. I design apps and websites for ambitious brands."
Evidence: h1 extraction. Confidence: HIGH.

Finding: The single `<h2>` is a credibility sentence with a duration in
it: "Trusted by industry leaders for 20+ years to design best-in-class
digital experiences."
Evidence: h2 extraction. Confidence: HIGH.

## Color
Finding: 22 colour values total, nearly all monochrome
(`#000`, `#fff`, `#222`, `#333`, `#444`, `#888`, `#999`, `#ccc`,
`#FAFAFA`, `#161618`, `#0A0A0B`), with a small set of case-study-specific
grounds (`#E8E6E3`, `#0C121D`, `#EAEFF5`, `#505662`) and exactly **one
saturated colour on the entire site**: `#0CAB8C`, used once.
Evidence: the colour frequency extraction over `main.css` + HTML.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Transparency is written in modern space-separated syntax —
`rgb(255 255 255 / 0.15)`, `rgb(0 0 0 / 0.10)` — alongside the legacy
`rgba(0, 0, 0, 0.1)`.
Evidence: the colour set. Confidence: HIGH.

## Geometry
Finding: Two radii only: `50px` and `100px` — both pill-scale. No small
radii, no `0`.
Evidence: the extracted radius set.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Surface
Finding: No `backdrop-filter`, no `mix-blend-mode`, no `clip-path`, no
`mask-image`, no `will-change` in the site's CSS. The only fingerprint
hits are `gsap` (6), `ScrollTrigger` (2) and `canvas` (1).
Evidence: fingerprint counts. Confidence: HIGH.

## Imagery
Finding: Case-study imagery ships in **desktop and mobile pairs per
frame** — `gabadilla_work_acapital_01.png` … `_04.png` alongside
`gabadilla_work_acapital_mobile_01.png` … `_03.png`.
Evidence: the image URL list. Confidence: HIGH.

Finding: Filenames are systematically namespaced
(`gabadilla_work_<client>_<frame>.png`) rather than exported with tool
defaults.
Evidence: the image URL list. Confidence: HIGH.

## Motion
Finding: GSAP + ScrollTrigger loaded from local files (`js/gsap.min.js`,
`js/ScrollTrigger.min.js`), not a CDN. One CSS keyframe, `blink`. Zero
`cubic-bezier` values in the CSS — all easing is GSAP's.
Evidence: script list, keyframe extraction, curve extraction.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: No `prefers-reduced-motion` query anywhere in the site's CSS,
alongside GSAP + ScrollTrigger.
Evidence: media query extraction. Confidence: HIGH.

## Hierarchy
Finding: Every project entry follows the same three-part template:
(1) a first-person sentence naming **what the designer personally led**
("As a Staff Product Designer on the Membership + Journey team, I led
design initiatives such as Monthly Review in the mobile app…"), (2) a
collaboration credit ("In collaboration with the Tonal product design
team", "In collaboration with Metajive", "In collaboration with TM"), and
(3) a discipline list (UX/UI Design · Art Direction · User Flows +
Diagrams · Interactive Prototypes · Motion Design · Data Visualization ·
User Interviews · Dev Collaboration + Review).
Evidence: document text, repeated identically across six projects.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The contribution verb varies deliberately by project — "I led
the design of…" for four entries versus "I provided website design
concepts for…" for two (Nourished, Tamara Mellon).
Evidence: document text. Confidence: HIGH.

Finding: The discipline list differs per project rather than repeating a
fixed capability set — the A.Capital entry lists six disciplines, the
Nike entry four, the Nourished entry four including "Moodboards".
Evidence: document text. Confidence: HIGH.

Finding: The entire navigation is `Email` (×3), `Linkedin`, `Contra` —
no menu, no page links, no CTA button.
Evidence: anchor text extraction. Confidence: HIGH.

Finding: An HTML5-Boilerplate legacy notice still ships: "You are using
an outdated browser. Please upgrade your browser or activate Google
Chrome Frame to improve your experience." Google Chrome Frame was
discontinued in 2014.
Evidence: document text. Confidence: HIGH.
