# Observations: Sreenidhi — Designer portfolio

## Layout
Finding: Eight named sections — `A-hero`, `work`, `craft`, `play`,
`tools`, `testimonials`, `trifecta`, `A-bigfoot`. The three content
registers are `Work` / `Craft` / `Play` (the only three `<h2>`s).
Evidence: section class/id extraction; heading extraction returns
exactly `Work`, `Craft`, `Play` as h2.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Class names are namespaced by page/section with an `A-` prefix
(`A-hero`, `A-tools`, `A-testimonials`, `A-trifecta`, `A-bigfoot`,
`A-about`, `A-section__placeholder`) alongside unprefixed component
classes (`testimonial-card__pagination`, `preview-card__url`,
`glass-line`) — a two-tier naming scheme separating page composition
from reusable components.
Evidence: the class list in the compiled CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The hero intro is grid-placed explicitly
(`grid-column: 1 / 3`) rather than centred or max-width-capped.
Evidence: `.A-hero__intro{grid-column:1 / 3; …}`.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: Three families with **strictly separated roles**:
`--serif: "Meraki", "Source Serif Pro", "EB Garamond", Georgia…` owns
every display size; `--sans: "Geist", "Inter", system-ui…` owns intro and
UI text; `--mono: "Geist Mono", ui-monospace, "SF Mono", Menlo…` owns
only small chrome.
Evidence: every `font-family:var(--serif)` rule is paired with
`font-size:var(--display-xl|lg|md|sm)`; `var(--sans)` appears on
`.A-hero__intro` with `--text-xl`; `var(--mono)` appears on exactly
`.nav__menu .plus`, `.btn-text .arrow`, `.service .arrow`,
`.testimonial-card__arrows`, `.testimonial-card__pagination`,
`.preview-card__url`, `.A-section__placeholder`,
`.A-testimonials__pagination`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Meraki ships as a **trial** file (`/fonts/merakitrial-regular.otf`)
— an unlicensed-for-production display face, in `.otf` rather than
`.woff2`.
Evidence: the single `@font-face src` on the site.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Geist and Geist Mono load from Google Fonts at four and two
weights respectively (`family=Geist:wght@300;400;500;600&family=Geist+
Mono:wght@400;500`).
Evidence: the Google Fonts URL. Confidence: HIGH.

Finding: Display sizes carry tight tracking and sub-1 leading
(`letter-spacing:-.03em` / `-.04em`; `line-height:1`, `.9`, and in one
case `.6`), while UI text uses a separate `--lh-ui` token.
Evidence: the `var(--serif)` rule bodies quoted above.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The `<h1>` is a two-clause aphorism — "Attention is currency. I
make things that earn it."
Evidence: h1 extraction. Confidence: HIGH.

## Color
Finding: **Every colour token is named after a material or optical
phenomenon, not after a shade number or a semantic role:** `--chrome-ink`,
`--chrome-edge`, `--chrome-contour-rgb`, `--chrome-deep-rgb`,
`--chrome-rim`, `--chrome-shadow`; `--glass-clear`, `--glass-clear-strong`,
`--glass-sky`, `--glass-sky-strong`; `--bloom-rgb`, `--bloom-soft-rgb`,
`--bloom-mid-rgb`, `--bloom-deep-rgb`; `--line-rgb`, `--line-bright-rgb`,
`--line-edge-rgb`.
Evidence: those exact declarations in the compiled CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Colours are stored as **bare RGB triplets** (`--navy-rgb: 27,
76, 120`; `--white-rgb: 255, 255, 255`; `--glass-sky-rgb: 180, 214, 244`)
with the solid form derived (`--navy: rgb(var(--navy-rgb))`) and every
translucent form composed at the point of use
(`--navy-dim: rgba(var(--navy-rgb), .5)`,
`--navy-ghost: rgba(var(--navy-rgb), .133)`,
`--glass-clear: rgba(var(--white-rgb), .55)`).
Evidence: those declarations. Confidence: HIGH.

Finding: Alpha itself is tokenised where it is a design decision —
`rgba(255,255,255,var(--chrome-rim, .4))` and
`rgba(8,16,50,var(--chrome-shadow, .05))` take the opacity from a
custom property with a fallback.
Evidence: those literal values in the CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The palette is a single blue-navy band —
`--navy-rgb: 27,76,120`, `--chrome-ink: #27517e`,
`--chrome-edge-rgb: 140,198,247`, `--bloom-deep-rgb: 56,124,198`,
`--bloom-rgb: 74,140,208`, `--bloom-mid-rgb: 86,156,226`,
`--bloom-soft-rgb: 120,178,232` — seven steps of one hue plus white,
black and a `#030712` ink.
Evidence: the token list. Confidence: HIGH.

## Geometry
Finding: Radii are irregular and specific — `3px`, `4px`, `6px`, `8px`,
`10px`, `29px`, `36px`, `50%`, `0` — rather than a doubling scale.
`29px` and `36px` in particular are measured-to-a-component values.
Evidence: the extracted `border-radius` set.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Surface
Finding: The surface language is explicitly optical: a `glass-sweep`
keyframe, a `.glass-line:after` animation, `bloom` / `burst` /
`burstFinale` keyframes, and `backdrop-filter` used 10 times.
Evidence: keyframe names and fingerprint counts.
Evidence type: DOM-source evidence. Confidence: HIGH for existence;
`Unknown` for appearance.

## Imagery
Finding: The work list is text-first — six client entries each written
as `<name><one-line description>` (`PassionBits` "Mobile invoicing",
`Golden Group` "Real-estate site", `Whering` "Wardrobe redesign",
`Atelia` "AI try-on app", `Tofha` "Gifting storefront", `SKU Coverage`
"AI imagery ops") — the descriptor is three words, not a case-study
teaser.
Evidence: anchor text extraction. Confidence: HIGH.

## Motion
Finding: Smooth scrolling via Lenis (11 references), with an explicit
`@media (prefers-reduced-motion: reduce){html{scroll-behavior:auto}}` and
a `.lenis.lenis-smooth{scroll-behavior:auto!important}` reset.
Evidence: those rules. Confidence: HIGH.

Finding: Reduced motion is handled **per effect**, not globally:
`@media (prefers-reduced-motion: reduce){.burst-layer{display:none}}` and
`@media (prefers-reduced-motion: reduce){.glass-line:after{animation:none;
opacity:0}}` are separate blocks that make different decisions — one
removes the element, the other stops the animation *and* zeroes opacity.
Evidence: both blocks quoted from the compiled CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Ten distinct `cubic-bezier` curves ship, including an overshoot
(`.12,.8,.2,1.25`), two near-symmetric "power" curves (`.65,0,.35,1`,
`.76,0,.24,1`) and a hard accelerate (`.5,.02,.86,.28`).
Evidence: the extracted curve set. Confidence: HIGH.

Finding: Seven keyframes — `A-tabfade`, `bloom`, `burst`, `burstFinale`,
`glass-sweep`, `marquee`, `tools-scroll` — of which two (`marquee`,
`tools-scroll`) are continuous loops.
Evidence: keyframe extraction. Confidence: HIGH.

## Hierarchy
Finding: Three content registers get equal structural weight — `Work`
(client projects), `Craft` (Animations / Design Tooling / Preview Deck),
`Play` (experiments: "Cloud Nine Interactive Shader", "Horsin' Around
Needlework Animation", "Sightlines Generative Globe") — and each `Play`
item's label states the *technique*, not a project name.
Evidence: h2/h3 extraction and anchor text. Confidence: HIGH.

Finding: Writing is summarised by its argument, not its title —
"Duolingo Streak: Modeling what the streak freeze actually does to the
retention loop"; "Designing in States: Designing a checkout the way you'd
design component states: every one, even the ones that break."
Evidence: anchor text. Confidence: HIGH.

Finding: The nav CTA is `↳ Let's Talk` — a returns/enter glyph prefix
rather than a button chrome. `See all →` and per-item `↗` glyphs carry
navigation affordance in text.
Evidence: anchor text extraction; `.btn-text .arrow{font-family:var(--mono)}`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: **Chrome-tell exposure.** Several of this site's small
typographic devices match `CLAUDE.md` §4's Cluster 8 list: monospace on
small labels with nothing data-like to signal (`.nav__menu .plus`,
`.testimonial-card__pagination`, `.service .arrow`) and an arrow glyph
appended to button text (`See all →`, `↳ Let's Talk`, `↗`). Recorded as
an observation, not as praise.
Evidence: the mono selector list and the anchor text list.
Evidence type: DOM-source evidence. Confidence: HIGH.
