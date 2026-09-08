# Observations: Ayushi Sharma

## Layout
Finding: Case studies follow one template: a **problem sentence**, then
an **action sentence**, then a set of **labelled result rows**.
E.g. Paytm Bonds App — "Bonds in India had high barrier to entry." /
"Created a visual language and design system that made bonds as intuitive
as stocks." / `Timeline: 16 months`, `Conversions: +12%`,
`User Satisfaction: Strong!`.
Evidence: document text, repeated across five projects.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The **result-row labels change per project** rather than being
a fixed metric set: `Timeline / Conversions / User Satisfaction` on one;
`Timeline / CTR / Creatives tested` on the campaign
(`CTR: 2.4x (5% → 12%)`, `Creatives tested: 500+ on 20+ properties`);
`Grade / User responses / Token variables` on the academic projects.
Evidence: document text. Confidence: HIGH.

Finding: One project (ancestra AI) renders a **persona specification** in
that same labelled-row format — `Name: Miara`, `Ancestry: South Asian`,
`Goal: Healthy aging`, `Insight: Bone Health Risk`,
`Linked to: Vitamin D genes`, `Action: DEXA scan` — so the result-row
component is reused to show a *system's output* rather than a metric.
Evidence: document text. Confidence: HIGH.

Finding: The `Art` nav item expands into a six-item sub-list —
`+ Explorations`, `+ AI`, `+ Fun`, `+ Paint`, `+ Pottery`,
`+ Explorations` — each prefixed with a literal `+`.
Evidence: anchor text extraction. Confidence: HIGH.

## Typography
Finding: **Seven families ship**, dominated by a handwriting face:
`Nanum Pen Script` (93 references — the most-used family on the site),
`Inter` (28), `Rubik` (24), `Work Sans` (18), `Mulish` (15), `Kanit` (12),
`Lato` (4), `Darker Grotesque` (3). Next.js font fallbacks are generated
for Work Sans, Kanit, Darker Grotesque, Mulish, Lato and Rubik.
Evidence: `font-family` frequency extraction; the `--font-work-sans`
variable; 20+ `@font-face` entries under `../media/`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The `<h1>` is a two-clause claim with a line break in it:
"Designing how products earn trust, across visual, brand & growth."
Evidence: h1 extraction. Confidence: HIGH.

## Color
Finding: A near-black ground `#100f11` with a fine-grained neutral ladder
(`#141414`, `#161616`, `#1a1a1a`, `#1e1e1e`, `#272727`, `#2a2a2a`,
`#2b2b2b`, `#3a3a3a`, `#717171`, `#8a8a8a`, `#a0a0a0`, `#b4b4b4`,
`#e8e8e8`, `#f0f0f0`, `#f4f4f4`) — 15+ steps of grey.
Evidence: colour frequency extraction. Confidence: HIGH.

Finding: Accents are project-scoped rather than global: `#B787FF`
(violet, 3 uses), `#e2c98a` (gold, 2), `#88AE54` (green, 2), plus
LinkedIn's own `#0a66c2` / `#084d92` on the social link and a
`#1457cc` blue.
Evidence: colour frequency extraction.
Evidence type: DOM-source evidence. Confidence: HIGH for the values;
INFERRED that they are per-project.

## Geometry
Finding: 25 distinct radii including non-round values — `14.451px`,
`28.4px`, `19px`, `21px`, `26px`, `27px`, `34px`, `37px` — which are
exported measurements, not authored steps.
Evidence: the extracted radius set.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Surface
Finding: `backdrop-filter` 11 uses, `mask-image` 2, `will-change` 7 —
restrained layering compared with the rest of this batch.
Evidence: fingerprint counts. Confidence: HIGH.

## Imagery
Finding: Rive ships (6 refs) alongside a `draw` keyframe and `showFrame`
/ `frameSwap` keyframes — an image-sequence or frame-swap device plus
vector animation.
Evidence: fingerprint counts and keyframe names.
Evidence type: DOM-source evidence. Confidence: MEDIUM for the reading.

## Motion
Finding: 11 keyframes, several named for the element they animate:
`Navbar-module__O8Na-a__navTipScroll`, `resumePop`, `resumeShine`,
`toniqFloat`, `showFrame`, `frameSwap`, `draw`, `float`, `marquee`,
`fadeIn`, `fadeUp`.
Evidence: keyframe extraction. Confidence: HIGH.

Finding: Both reduced-motion directions are queried —
`@media (prefers-reduced-motion: reduce)` **and**
`@media (prefers-reduced-motion: no-preference)` — meaning motion is
opt-in on the `no-preference` branch rather than opt-out.
Evidence: the extracted media query set.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: A `navTipScroll` animation on the navbar suggests an onboarding
hint for the nav itself.
Evidence: the CSS-module-scoped keyframe name.
Evidence type: DOM-source evidence. Confidence: MEDIUM (name only).

## Hierarchy
Finding: **A non-metric sits in the metrics row.** `User Satisfaction:
Strong!` and `Grade: 4.3 GPA` occupy the same slot as `Conversions: +12%`
and `CTR: 2.4x (5% → 12%)`.
Evidence: document text. Confidence: HIGH.

Finding: The `<h1>` and its subhead appear twice in the document,
consistent with a mobile/desktop variant pair.
Evidence: h1 extraction returns the same sentence twice with different
line-break positions. Confidence: MEDIUM.

Finding: The nav carries the designer's location as part of the wordmark
— "Ayushi Sharma / San Francisco, US".
Evidence: anchor text. Confidence: HIGH.
