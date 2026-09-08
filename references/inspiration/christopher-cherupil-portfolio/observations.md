# Observations: Christopher Cherupil — Creative Developer portfolio

## Layout
Finding: Nine narrative `<section>`s, each named for the claim it makes
rather than for its position or content type: `hero`, `pixel-perfect`,
`animation`, `interactive`, `accessible`, `dimensions`, `photography`,
`travel`, `contact` — then a separate `work` section.
Evidence: `<section class="hero">`, `<section class="pixel-perfect">`,
`<section class="animation">`, `<section class="interactive">`,
`<section class="accessible">`, `<section class="dimensions">`,
`<section class="photography">`, `<section class="travel">`,
`<section class="contact">`, `<section class="work" id="work"
tabindex="-1">`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Sections carry a `data-focus` attribute with integer values
(`0`, `25`, `50`, `72`, `112`, `150`) — a per-beat scroll/focus offset
declared in markup rather than computed in the bundle.
Evidence: `data-focus="0|25|50|72|112|150"` in the HTML.
Evidence type: DOM-source evidence. Confidence: HIGH for existence;
INFERRED that it drives scroll-linked focus.

Finding: `position: sticky` appears 6 times and a `--sticky: after`
custom property exists — the scroll structure is sticky-section based,
not a scroll-hijacked single stage.
Evidence: CSS fingerprint counts. Evidence type: DOM-source evidence.
Confidence: MEDIUM (mechanism present; composition `Unknown`).

## Typography
Finding: One typeface for the entire site — Articulat CF, self-hosted as
four woff2 files, declared as `Articulat CF, system-ui, sans-serif`.
Evidence: 21 `font-family` declarations, all Articulat CF; four
`@font-face src: url(<hash>.woff2)`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The site's spine is **one continuous sentence broken across
sections**, not a set of independent section headlines: "Meet your next
creative developer. / I'm a pixel perfectionist with animation skills to
boot. / I love making things interactive and accessible too. / I've
worked in 2D, 3D…and 4D? / and still manage to make free time. / I'm up
for new adventures and I'd like to work with you."
Evidence: the document text in source order; individual words are
wrapped in their own elements with `&nbsp;` joins (`with&nbsp;`,
`animation&nbsp;`, `skills&nbsp;`, `to&nbsp;`, `boot.`), which is the
per-word split a text animation needs.
Evidence type: DOM-source evidence. Confidence: HIGH for the sentence;
INFERRED that the per-word wrapping serves an animation.

Finding: Exactly one `<h1>` and one `<h2>` ("Recent work and
experiments"); the six `<h3>`s are employers/projects (Apple, Sandbox,
Director, anotherdei.com, Centretek, Groove Commerce).
Evidence: heading extraction. Confidence: HIGH.

## Color
Finding: No CSS custom properties for colour at all — four `--*`
properties exist and none is a colour token. Colours are literal hex.
Evidence: `--cta`, `--item` ×2, `--sticky` are the only custom
properties in 45KB of CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: A near-monochrome base (`#000`, `#fff`, `#f9f9f9`, `#242424`,
`#1b1b1b`, `#121212`, `#c4c4c4`, `#484848`) carrying a set of *paired
tint/accent* colours that read as one per section: sky `#68BDE7` with
`#AEE8FA` and `#EAF4FE`; green `#6BD490` with `#A2F6CF` and `#ECFEEF`;
coral `#D66761` with `#F5C0B2` and `#FBE7E6`; plus deep grounds
`#0a1e31` (navy) and `#0f270c` (forest).
Evidence: the extracted colour set, with light/mid/deep members present
for each hue family.
Evidence type: DOM-source evidence. Confidence: HIGH for the values;
INFERRED that the grouping is per-section.

## Geometry
Finding: Radii mix fixed and viewport-relative: `8px`, `12px`, `16px`,
`20px`, `32px` alongside `2vw` and `4vw` — corner radius scales with the
viewport on the large surfaces.
Evidence: the extracted `border-radius` value set.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Surface
Finding: `will-change` is used 26 times against only one `@keyframes`
block (`pulse`) — nearly all motion is JavaScript/canvas-driven, with
CSS reserved for compositor hints.
Evidence: fingerprint counts. Evidence type: DOM-source evidence.
Confidence: HIGH.

## Imagery
Finding: **Every canvas ships a still fallback as a production asset.**
Each is a `<picture>` with three `srcset` media steps (`max-width:799px`,
`max-width:1199px`, `min-width:1200px`) each at 1x and 2x — six files per
section — named `images/fallback/<section>-bg-<size>--<dpr>x.png`.
Evidence: full `<picture>` markup for `hero-bg`, `pixel-bg`,
`animation-bg`, `interactive-bg`, `dimensions-bg` with all six sources
enumerated.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Lazily-loaded sections put the fallback inside `<noscript>`,
with an empty `<picture data-lazy="data-lazy">` as the JS-enabled
placeholder — so the no-JS path gets the still, and the JS path does not
download it.
Evidence: `<picture data-lazy="data-lazy"></picture> <noscript><picture>
<source srcset="images/fallback/animation-bg-small--1x.png, …">`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The `photography` section uses real photographs named after the
subjects (`photography--mitski.jpg`, `photography--frankie-cosmos.jpg`,
`photography--charlotte-gainsbourg.jpg`, `photography--tops.jpg`,
`photography--kero-kero-bonito.jpg`, `photography--mr-twin-sister.jpg`) —
concert photography of named artists, i.e. an actual body of work, not
stock or abstract art direction.
Evidence: the image filename list. Confidence: HIGH.

## Motion
Finding: Eight canvases, each with an id naming what it renders:
`hero-text-background`, `hero-indicator`, `pixel-grid`, `motion-path`,
`interactive-game`, `dimensions-tesseracts`, `adventures-mask`,
`anotherdei-background`. All eight carry `aria-hidden="true"`.
Evidence: the eight `<canvas id=… aria-hidden="true">` tags.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The rendering medium is chosen per beat, not globally: the
bundle creates `getContext("2d")` four times and
`getContext("webgl", {powerPreference: "high-performance"})` exactly
once. Seven canvases are 2D or unrendered; one is WebGL.
Evidence: string counts in `main.js`.
Evidence type: DOM-source evidence. Confidence: HIGH for the counts;
INFERRED that the single WebGL context serves `dimensions-tesseracts`.

Finding: One `IntersectionObserver`, nine `requestAnimationFrame` sites,
72 `scroll` references — scroll-linked rather than timeline-driven.
Evidence: string counts in `main.js`. Confidence: MEDIUM.

Finding: Reduced motion is handled at two levels — a global
`@media (prefers-reduced-motion: reduce)` and a *breakpoint-scoped* one,
`@media (max-width:799px) and (prefers-reduced-motion: reduce)`.
Evidence: both media queries in the stylesheet.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Only three easing curves ship — `cubic-bezier(.5,0,1,1)`,
`cubic-bezier(.5,1,.5,1)`, `cubic-bezier(0,.5,0,1)` — all of them
asymmetric, none the default `ease`/`ease-in-out`.
Evidence: the extracted curve set. Confidence: HIGH.

## Hierarchy
Finding: The claims and the demonstrations are the same objects. The
section that claims "pixel perfectionist" is `class="pixel-perfect"` and
contains `<canvas id="pixel-grid">`; the section that claims "animation
skills" contains `<canvas id="motion-path">`; "interactive" contains
`<canvas id="interactive-game">`; "2D, 3D…and 4D?" contains
`<canvas id="dimensions-tesseracts">`; "accessible" contains no canvas at
all — the claim is cashed out by the markup itself (`tabindex="-1"` skip
target, `aria-hidden` on every decorative canvas, `<noscript>` stills).
Evidence: section class ↔ canvas id ↔ copy correspondence, listed above.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The work section is a plain reverse-chronological employment
list with dates and a one-paragraph description each (Apple 2022–Present,
Sandbox 2021, Director 2021, anotherdei.com 2021, Centretek 2019–2021,
Groove Commerce 2015–2019) — no cards, no thumbnails, no metrics.
Evidence: document text. Confidence: HIGH.

Finding: The only award claim is stated inside a project description in
plain prose ("was awarded the Honorable Mention and Mobile Excellence
awards by AWWWARDS") — no badge, no logo wall.
Evidence: document text. Confidence: HIGH.
