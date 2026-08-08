# Design Reference Study — Lusion

## Reference

Lusion — a real, independent 3D/interactive web studio, studied at
`https://lusion.co/`. See `reference.md` for full Observation
Capability detail: this is the most capability-constrained study in
this library to date, because the site is built around Three.js/WebGL
(confirmed directly in the compiled JS bundle), meaning most of what a
visitor actually sees is generated at runtime inside a `<canvas>`
element rather than expressed as inspectable DOM/CSS. Marketing copy
below is paraphrased or quoted only in short phrases, consistent with
this library's standing practice.

---

## 1. Executive Summary

The request asked for eight things: background, storytelling,
animations, scroll animations, graphics, WebGL buttons, header, and
footer. This study can speak with real confidence to three of those
(header, footer, and the site's confirmed technology stack) and can
only partially speak to the rest — not because they weren't
investigated, but because they're implemented in exactly the layer
(WebGL/canvas/shader code) this session's tools cannot execute or
render. What this study *can* confirm, directly from source: the site
runs a single, persistent, full-page WebGL canvas (not a series of
smaller per-section canvases) built on Three.js with real, compiled
GLSL shaders; it alternates entire sections between black and white
backgrounds as a "chapter" signal (`is-white-bg`/`is-black-bg` classes
confirmed in the compiled CSS); it pairs a premium display sans
(Aeonik) with a custom-branded monospace (LusionMono) for a technical/
editorial typographic register; and it uses at least one confirmed
custom cursor treatment for video-hover states. What this study
*cannot* confirm, and does not guess at: what the 3D scenes actually
look like, how the camera moves on scroll, what any WebGL-driven
button or hover effect actually does, or how any of it performs. This
is the intended, disciplined outcome for a WebGL-first site under this
session's evidence constraints — not a gap to paper over.

---

## 2. Observation Capability

Summarized from `reference.md`: raw `curl`+`grep`/`python` extraction
of the HTML, compiled CSS, and compiled JS bundle. No screenshots, no
rendering, no interaction, no scrolling. Three.js/WebGL/GLSL shader
usage is directly confirmed via string fingerprints in the compiled JS
— a technology-stack confirmation, not a visual-behavior one. Every
finding below is OBSERVED / SOURCE-DERIVED / INFERRED / `Unknown`.

---

## 3. Product & Business Context

```text
Product: Lusion, an independent 3D/interactive web design studio.
Category: creative/digital agency — 3D visual storytelling, immersive
  websites, interactive digital experiences (SOURCE-DERIVED, from the
  page's own meta description).
Primary audience: brands and marketing/creative teams commissioning
  premium, visually distinctive campaign or brand websites.
Business model: project-based agency services.
Primary conversion: contact ("Let's talk" / "Let's work together") —
  two distinct emails found in the footer (a general-enquiries address
  and a separate new-business address), suggesting a deliberate triage
  between existing-client and new-client contact.
Product maturity: an established studio — the footer references an
  "R&D" subdomain (`labs.lusion.co`) as a separate experimental
  offshoot from the main site, and the featured-work list includes
  named, recognizable-sounding brand engagements (project names
  reference Porsche and Meta among the six featured projects) —
  OBSERVED from the project list text, not independently verified
  against Lusion's actual client history.
Competitive category: award-winning creative/WebGL studio — the
  site's own title tag explicitly claims "Award Winning," and the
  register (heavy 3D, shader work, an R&D subdomain) is consistent
  with the Awwwards/FWA-adjacent creative-studio genre this library's
  `33-awwwards-judge` skill's Genre Comparison Test targets.
Register: premium, technical, spectacle-forward — distinct from every
  other reference in this library so far, including the Aceternity
  templates, which (even at their most polished) were built from
  conventional web components; this site's core medium is closer to
  real-time 3D graphics than to a typical marketing page.
Evidence: OBSERVED (page copy, meta tags) + SOURCE-DERIVED (JS bundle
  fingerprints). Confidence: HIGH on positioning/category; MEDIUM on
  client-history claims (project names read as real but weren't
  independently verified).
```

---

## 4. Product DNA

```text
Product category: creative/digital agency, 3D & WebGL specialization.
Audience: brand/marketing teams commissioning premium campaign sites.
Business model: project-based agency services.
Primary conversion goal: contact/inquiry, triaged by relationship
  stage (general vs. new business).
User intent: evaluate craft/spectacle quality before commissioning
  work — this is a portfolio-as-proof site, where the site's own
  execution quality *is* the primary sales argument, more directly
  than for almost any other reference in this library.
Emotional register: bold, confident, high-craft, spectacle-forward —
  "Bold Ideas, Brought to Life" (a short, paraphrased-length quote of
  the hero's own framing) — the site explicitly positions itself
  against generic/trend-following work in its own "Our Approach" copy.
Brand personality: technical-creative hybrid — reinforced by pairing a
  premium display typeface with a custom-named monospace font used for
  metadata-style labels (project tags formatted as
  "web • design • development • 3d • animation").
Trust strategy: portfolio quality itself, plus an implied awards/
  recognition claim in the page title — no client-logo strip, no
  testimonials, no stats were found in this session's extraction,
  which is itself notable (see §22) — a studio at this register
  apparently doesn't lean on conventional SaaS-style trust signals at
  all.
Differentiation strategy: visual/technical spectacle as the argument,
  stated directly in the site's own "Our Approach" section (paraphrase:
  the studio frames its work as deliberately not chasing trends or
  producing generic-looking output).
Information density: low-to-moderate in text (a single-page structure
  with short, confident copy blocks), very high in implied visual/
  technical density (a persistent WebGL scene, per-project 3D/motion
  work).
Content strategy: short, confident statements over detailed feature
  copy — the entire visible page-text extraction for this study was
  under 70 short strings, far less textual content than any SaaS
  reference in this library, consistent with a portfolio site whose
  actual argument is visual, not written.
Visual personality: `Unknown` in rendered detail (§13); confirmed,
  from source, to run on a real, custom color-token system (black,
  a saturated blue `#1a2ffb`, a lime-green accent `#c1ff00`, off-
  whites, purple, red) rather than a generic Tailwind default palette.
Motion personality: confirmed WebGL/Three.js-driven, with real
  compiled shader code — beyond that, `Unknown`.
Interaction personality: at least one confirmed custom-cursor
  treatment (a close-icon-styled SVG cursor for video-hover states);
  a canvas element positioned near a sound-toggle button, suggestively
  but not confirmedly WebGL-driven (§13, §17).
Conversion strategy: a single, consistent contact-focused CTA
  ("Let's talk" in the header, "Let's work together" in a closing
  section), with the general/business-inquiry email split doing the
  actual audience triage rather than multiple differentiated CTAs.
Evidence: mixed OBSERVED/SOURCE-DERIVED/INFERRED. Confidence: HIGH on
  copy/structure/technology confirmation; `Unknown` on nearly all
  rendered visual/interactive specifics.
```

**What makes this feel like *this* studio rather than a generic
creative agency?** On the evidence available: the pairing of a
confident, short, unhedged copy voice ("Bold Ideas, Brought to Life,"
"Is Your Big Idea Ready to Go Wild?") with a genuinely confirmed,
non-trivial technical foundation (real Three.js, real compiled
shaders, a custom-branded monospace font) — the site backs its
spectacle-forward claims with actual engineering evidence, not just
adjectives, which is precisely the kind of claim this skill's
methodology is built to check rather than take on faith.

---

## 5. Category Context

```text
Primary category: creative/digital agency — 3D & WebGL specialization.
Secondary categories: portfolio/showcase site, awards-circuit
  (Awwwards/FWA-adjacent) site.
```

**Category conventions followed:** a persistent, full-page WebGL
canvas as the primary visual medium is a genuine, well-established
convention in this specific genre (award-winning creative-studio
sites), not a deviation — this is close to the *defining* convention
of the category, the same way a dark theme is a convention (not a
differentiator) for developer-tooling SaaS. A "Play Reel" CTA, a
project grid with concept/discipline tags, and a "See all projects"
link are all standard portfolio-site conventions, executed here.

**Category deviations:** the near-total absence of conventional SaaS-
style trust signals (no client-logo strip, no testimonials, no stats)
is worth naming explicitly — most references in this library treat
that as a gap (§38 elsewhere); here, it plausibly isn't one, because
the category's actual trust mechanism is the work itself, viewed
directly, which a testimonial or logo strip would only dilute.

**Differentiation opportunities for another product in this
category:** the black/white section-alternation technique (§13, §26)
and the general/business-inquiry email split are both directly
transferable to any portfolio or agency site wanting a clear visual
"chapter" signal and a simple audience-triage mechanism, without
needing WebGL at all.

---

## 6. Experience Map

```text
Entry → header: logo, primary nav (Home/About us/Projects/Contact),
  a "Let's talk" CTA, a hamburger-style menu toggle.
First impression → hero: a short positioning statement ("We create 3D
  visual storytelling and interactive web experiences that help brands
  stand out") + a "scroll to explore" prompt, over the persistent
  WebGL canvas (§13).
Primary argument → "Our Approach" section: a short statement of intent
  (paraphrase: not chasing trends, aiming for visually distinctive,
  memorable work) + a "Play Reel" CTA.
Proof → "Featured Work": six named projects, each tagged with its
  discipline mix (e.g. "web • design • development • 3d • animation"),
  linking presumably to individual case studies (not fetched this
  session) + "See all projects."
Reinforcement → a second positioning section (paraphrase: creative
  direction, 3D craft, and interactive development combined into
  tailored digital journeys) + an invitational, scroll-driven prompt
  ("Step into a new world and let your imagination run wild").
Conversion → a closing CTA section ("Is Your Big Idea Ready to Go
  Wild?" / "Let's work together!") + footer.
Post-click experience → `Unknown` (no project/case-study page was
  fetched this session).
```
Evidence: OBSERVED (page-copy extraction). Confidence: HIGH on
structure/order; the *emotional* pacing between sections is read
directly from short copy, not inferred from anything unseen.

## 7. Experience Arc

The default Arrival → Orientation → Curiosity → Understanding → Proof
→ Desire → Confidence → Action arc fits loosely, but this site's real
arc is closer to **Arrival → Spectacle (the WebGL scene itself,
`Unknown` in content but structurally the very first thing a visitor
encounters) → Positioning statement → Proof (the work grid) →
Reinforced positioning → Invitation → Action**. Notably thin on
"Confidence"-building content in the conventional sense (no
testimonials/logos/stats, per §5) — for this category specifically,
the proof-of-work grid *is* the confidence-building mechanism, not a
separate beat.

---

## 8. Emotional Register

```text
serious ↔ playful: confident and serious in copy tone ("Bold Ideas,
  Brought to Life"), with one small playful/warm touch ("Built by
  Lusion with ❤️" in the footer) — SOURCE-DERIVED, OBSERVED directly.
quiet ↔ loud: `Unknown` visually; copy is short and declarative rather
  than either quiet or loud in a textual sense.
premium ↔ accessible: premium — the "Award Winning" framing, the
  R&D/Labs subdomain, and the absence of any pricing/self-serve
  signals all point to a high-consideration, premium-positioned
  service.
warm ↔ clinical: mostly clinical/confident in copy, with the one
  footer heart-emoji as a small warmth signal.
editorial ↔ functional: editorial-leaning — short, crafted statements
  rather than feature-bullet copy, consistent with a portfolio site
  whose job is taste-signaling more than feature communication.
traditional ↔ experimental: experimental, on the strength of the
  confirmed WebGL/shader foundation alone, even though this session
  can't confirm what that experimentation actually produces visually.
minimal ↔ expressive: textually minimal (very little copy), presumably
  visually expressive (`Unknown`, consistent with the category and the
  confirmed technology, not independently verified).
trustworthy ↔ energetic: energetic/spectacle-forward, per §5's
  category-context reasoning.
crafted ↔ technical: both, deliberately — the pairing of an editorial
  typographic voice with genuine, confirmed shader-level technical
  work is this site's clearest register signature.
```
Evidence: mixed OBSERVED (copy, fonts) / SOURCE-DERIVED (JS
fingerprints). Confidence: MEDIUM-HIGH on copy-driven axes; LOW on any
axis that would require having seen the site rendered.

---

## 9. Information Architecture

```text
Header → Home / About us / Projects / Contact / Let's talk
   ↓
Homepage → Hero → Our Approach → Featured Work (6 projects) →
  Reinforced positioning → Closing CTA
   ↓
Footer → Address, social links, dual contact emails, Labs (R&D)
  subdomain, copyright
```
A conventional, single-path portfolio-site IA — the site's
distinctiveness (per every other section of this study) is concentrated
in execution/spectacle, not in structural novelty.

## 10. Section-by-Section Design Anatomy

```text
1. Header — Purpose: wayfinding + primary contact CTA. Content: logo,
   Home/About us/Projects/Contact, "Let's talk," a menu toggle
   (Menu/Close states confirmed in the text extraction). Role:
   navigation, conversion. Notable: on project-detail pages, the
   header confirmed (via CSS ID evidence,
   `#header-center-project-back-btn`) swaps to include a "back"
   button and project-context UI — a context-sensitive header, not a
   single fixed state across the whole site. Evidence: OBSERVED
   (CSS/text), full behavior `Unknown`.

2. Hero — Purpose: state the studio's core positioning over the
   primary WebGL scene. Content: a short capability statement + a
   "scroll to explore" prompt. Role: orientation, spectacle
   demonstration. Background: §13. Evidence: OBSERVED (copy);
   `Unknown` (visual).

3. Our Approach — Purpose: state creative philosophy/differentiation
   directly, plus a "Play Reel" CTA (implying embedded or linked video
   showreel content — not fetched this session). Role: differentiation,
   demonstration. Evidence: OBSERVED (copy).

4. Featured Work — Purpose: proof via named, tagged project examples.
   Content: 6 projects, each with a name and a discipline-tag line
   (format: "discipline • discipline • discipline"). Role: proof,
   demonstration — the site's primary trust mechanism (§5). Evidence:
   OBSERVED.

5. Reinforced positioning — Purpose: restate differentiation with more
   specific process language (creative direction, 3D craft, interactive
   development) before the close. Role: differentiation, reinforcement.
   Evidence: OBSERVED (copy).

6. Closing CTA — Purpose: convert. Content: an invitational headline +
   "Let's work together!" Role: conversion. Evidence: OBSERVED.

7. Footer — Purpose: utility close + secondary trust (address, real-
   world presence). Content: a physical UK address (Bristol), social
   links (Twitter/X, Instagram, LinkedIn), two distinct contact emails
   (general enquiries vs. new business), a link to `labs.lusion.co`
   (an R&D/experiments subdomain), copyright, and a "Built by Lusion
   with ❤️" signature line. Role: trust, navigation. Evidence:
   OBSERVED — see §26 for why this is promoted as a pattern.
```

## 11. Transition Intelligence

```text
Section-to-section transitions could not be observed live (§2). One
structural device is confirmed from source, though: sections carry
`is-white-bg` / `is-black-bg` classes (confirmed in the compiled CSS),
meaning the page's background color is not fixed for the whole
document — it changes per section. This is a real, evidenced
transition-adjacent technique even without knowing its live visual
execution: a black-to-white (or white-to-black) background swap at a
section boundary is a strong, unambiguous "new chapter" signal,
independent of whatever WebGL content sits on top of it. See §26 for
this promoted as a pattern.
```
Live transition behavior (fade speed, whether the WebGL scene itself
transitions, any accompanying camera movement) is explicitly `Unknown`
— not guessed at.

---

## 12. Storytelling & Narrative Arc

The site's structural narrative (§7) is a fairly conventional single-
path portfolio arc. Its *storytelling* claim, per its own positioning
copy, is squarely about the WebGL/3D content itself — but that is
exactly the content this session cannot observe. What can be said with
confidence: the black/white section-alternation device (§11) is a
real, source-confirmed storytelling mechanism independent of the WebGL
layer — a legible chapter/mood signal any reader (sighted or, per
§18's caveat, potentially not) could register even without the 3D
content rendering at all, which is a meaningfully robust piece of
narrative design in its own right.

## 13. Visual Design & Design System Extraction — including Background, Graphics, and WebGL Findings

```text
## Typography
Two confirmed custom/branded typefaces, read directly from
  `font-family` declarations in the compiled CSS: **Aeonik** (a
  well-known premium display/humanist sans, popular in the awards-
  site/creative-studio genre) for primary content, and **LusionMono**
  (a custom-branded monospace — either a licensed custom cut or a
  renamed base font under the studio's own name) paired with
  IBMPlexMono, almost certainly used for the project discipline-tag
  labels ("web • design • development • 3d • animation") given their
  metadata-like, technical formatting. This specific pairing —
  editorial display sans + branded technical mono — is a genuine,
  citable, OBSERVED design-system decision, not a default.

## Color
A real, named color-token system confirmed directly in the compiled
  CSS: `--color-black: #000000`, `--color-white: #fff`,
  `--color-blue: #1a2ffb` (a saturated, fully-saturated blue, not a
  muted brand blue), `--color-dark-blue: #071bdf`,
  `--color-green: #c1ff00` (a vivid, high-visibility lime — a strong,
  unusual accent choice, distinct from every other reference in this
  library), `--color-purple: #8832f7`, `--color-red: #ff4c41`,
  `--color-error: #e90000`, plus off-white/grey-blue variants. A
  `--color-project-details-logo-color: #f0f` (magenta) placeholder
  value was also found — almost certainly a per-project dynamic-color
  slot with an intentionally "obviously wrong" fallback, not a shipped
  brand color.

## Shape / Motion (DOM-level, non-WebGL)
Two confirmed CSS `@keyframes` — `arrow-animation` and
  `text-animation` — both simple two-frame vertical `translate3d`
  shifts (0% → 33% → hold), applied near an
  `#end-section-title-top-decoration` element — almost certainly a
  small underline/decoration reveal or a scroll-indicator nudge
  animation, not a major visual device. This is the *only* animation
  on the entire site this session can describe with any structural
  precision — everything else meaningful is inside the WebGL layer.

## THE WEBGL / GRAPHICS / BACKGROUND LAYER — what could and could not
## be confirmed (this study's central capability-constrained finding)

**Confirmed, directly from the compiled JavaScript bundle (OBSERVED):**
- **Three.js is in active use** — 144 distinct `THREE.` namespace
  references found via direct string search.
- **Real WebGL/WebGL2 contexts are created** — `webgl`/`webgl2`
  context-creation strings found directly.
- **Real, compiled GLSL shader code exists** — `fragmentShader`,
  `vertexShader`, and `precision mediump` strings found directly (133
  and 103 occurrences respectively) — this is not a generic library
  import; actual custom shader programs are compiled and shipped.
- **A single, persistent `<canvas id="canvas">`** sits at the very top
  of `<body>`, before any other content — structurally, this confirms
  the site uses one full-page canvas for its primary 3D content across
  the whole visit, not separate canvases per section — an
  architectural choice with real performance and continuity
  implications (a persistent WebGL context can carry state/objects
  across scroll and navigation without re-initializing).
- **A second, unlabeled `<canvas>`** sits in the DOM near
  `#header-right-sound-btn` (a sound mute/unmute toggle) — its
  purpose is genuinely `Unknown` from static markup alone; it may be a
  small waveform/visualizer, a hover-distortion effect scoped to that
  button, or something structurally unrelated that merely happens to
  sit nearby in the DOM. **This is the closest evidence this session
  found toward the requested "WebGL buttons" investigation, and it is
  reported as a flagged possibility, not a confirmed pattern** — there
  is not enough evidence to assert this button has a WebGL-driven
  effect, only that a canvas element exists in its vicinity.
- **A third canvas, `id="transition-overlay"`**, sits near a custom
  cursor SVG used during video-hover states (`#video-overlay-cursor`,
  an SVG close-icon styled as a cursor replacement) — STRONG INFERENCE
  this canvas drives a page-transition wipe/reveal effect, consistent
  with its ID naming, not confirmed in behavior.

**Not confirmable this session, and not guessed at:**
- What the primary WebGL scene actually depicts (abstract geometry,
  particles, a 3D object, a full environment — `Unknown`).
- How camera position, geometry, or shader uniforms change on scroll
  (the site's own copy strongly implies scroll drives *something* —
  "scroll to explore," "Keep Scrolling to Learn More" — but the actual
  choreography is entirely runtime/JS-driven and unobservable from
  static source).
- Whether the second canvas near the sound button is genuinely
  WebGL-button-driven, and if so what effect it produces.
- Frame rate, load strategy, or any performance characteristic of the
  WebGL layer.
- Whether a persistent custom cursor exists site-wide (only the
  video-hover-specific cursor SVG was confirmed) or whether the
  default OS cursor is used elsewhere.

## Components
Header (context-sensitive, §10.1); footer (§10.7, §26); a project-grid
  card component (name + discipline-tag line, per-project); the
  confirmed sound-toggle button; the confirmed video-hover custom
  cursor.
```

## 14. Components

Covered inline within §13 above, and §10's Section-by-Section Design
Anatomy, consistent with this library's approach for deep single-
element investigations.

## 15. Responsive & Mobile Intelligence

```text
Desktop: base structure confirmed via source.
Tablet/Mobile: a small number of `@media (max-width: ...)` rules
  confirmed present in the compiled CSS (e.g. adjusting a margin on an
  awards-related element at 560px) — structural evidence that
  *some* responsive handling exists for DOM-based content. Whether
  and how the WebGL scene itself adapts to smaller viewports (a
  materially harder problem than CSS reflow, and one many WebGL sites
  handle by simplifying or disabling 3D content on mobile) is
  `Unknown` — not verified either way.
```

## 16. Motion Intelligence

```text
IMPLEMENTED MOTION, CSS-confirmed: `arrow-animation` and
  `text-animation` keyframes (§13) — simple, minor, decoration-level
  motion. Confidence: HIGH that these exist and are CSS-driven; LOW
  on their exact visual role beyond "text/underline reveal, likely
  scroll-indicator-adjacent."
IMPLEMENTED MOTION, WebGL/shader-confirmed but content-unknown: the
  entire primary 3D scene, and any scroll-driven choreography implied
  by the site's own copy. Confidence: HIGH that real, custom WebGL/
  shader motion exists (technology confirmed); `Unknown` on every
  aspect of what it actually does.
OBSERVED MOTION: none — no live rendering available this session.
UNKNOWN MOTION: essentially everything the request's "animations" and
  "scroll animations" categories were asking about. This is stated
  plainly, once, here — not hedged repeatedly through invented
  plausible-sounding detail.
```
This is the sharpest illustration in this library so far of the
difference between confirming a technique's *existence and technology*
and confirming its *behavior* — a distinction this skill's whole
Evidence & Confidence model exists to preserve, and one that matters
more here than in any prior study, precisely because the site's actual
substance lives almost entirely in the unobservable layer.

## 17. Product UI as Marketing

Not directly applicable in the SaaS sense (there's no "product" being
demoed) — the studio's *work itself* is the marketing, delivered via
the Featured Work grid (§10.4) and an implied "Play Reel" showreel
(not fetched this session). This is the purest form of "show, don't
tell" this library has encountered: rather than a mock widget or a
screenshot standing in for a product, the site's own execution quality
*is* the entire pitch.

## 18. Accessibility

`Unknown` across nearly all axes — no rendering available. One
specific, notable gap: **no `prefers-reduced-motion` handling was
found** in either the compiled CSS or the compiled JS bundle (searched
directly, not found). For a WebGL-heavy site with a persistent 3D
scene and (per the site's own copy) scroll-driven content, this is a
real, concrete accessibility consideration worth flagging explicitly
— absence of evidence isn't proof of absence (a reduced-motion check
could exist somewhere this session's search didn't reach), but this is
exactly the category of site where that check matters most, and this
session found no confirmation it exists. No WCAG compliance claim is
made.

## 19. Performance & Engineering Inference

```text
Framework: Astro (confirmed via `/_astro/` asset paths and "Astro"
  string references in the JS bundle) — HIGH CONFIDENCE, OBSERVED.
3D/graphics: Three.js, real WebGL/WebGL2 contexts, real compiled GLSL
  shaders — HIGH CONFIDENCE, OBSERVED (§13).
Animation libraries: no GSAP or Lenis (a common smooth-scroll library)
  string fingerprint was found in the compiled JS — this doesn't prove
  their absence (renamed/tree-shaken code, or a different smooth-
  scroll approach, could explain a negative result), but is reported
  as a genuine negative search result, not silently omitted.
Typography: Aeonik (licensed premium typeface) + a custom-branded
  monospace (LusionMono) — HIGH CONFIDENCE, OBSERVED, a real licensing/
  branding investment beyond default system or free-tier fonts.
Asset loading: `Unknown` — no measurement of how/when the 3D assets or
  shaders load relative to page paint.
```

## 20. Psychology

The almost-total absence of conventional trust signals (§5, §22) is
itself a psychological choice worth naming: for a portfolio-as-proof
category, over-explaining or over-asserting trustworthiness (stats,
logos, testimonials) can read as compensating for weak work — a
studio confident in its own visual craft can let the work carry the
argument instead. This only works, of course, if the work (the part
this session cannot verify) actually delivers.

## 21. Conversion Strategy

```text
Single consistent CTA concept ("Let's talk" / "Let's work together"),
  triaged post-click by a general-vs-business-inquiry email split
  rather than by differentiated CTA copy — a simpler, lower-
  complexity conversion structure than any SaaS reference in this
  library, appropriate to a high-consideration, relationship-driven
  agency sale where the actual qualification happens in a
  conversation, not in the CTA itself.
```

## 22. Distinctive vs. Generic, and Category-Convention Classification

- **Persistent full-page WebGL canvas** — category convention for
  this specific genre (award-winning creative-studio sites), not a
  differentiator on its own; the differentiation (per this site's own
  claims) is in what that canvas actually renders, which this session
  cannot assess.
- **Black/white section-alternation** — a specific, well-executed
  instance of a broader "clear chapter signal" convention, worth
  promoting as a pattern (§26) precisely because it's evidenced and
  transferable independent of the WebGL layer.
- **Absence of conventional trust signals** — a deliberate, category-
  appropriate choice for portfolio-as-proof sites (§20), not a gap the
  way it would be flagged on a SaaS reference.
- **Custom-branded monospace font** — brand-specific, a genuine
  differentiation investment beyond a default system/free font.
- **Dual general/business-inquiry contact emails** — category
  convention for agencies at this scale, executed cleanly.

## 23. Design DNA

```text
Emotional Register: bold, confident, spectacle-forward, technically
  substantiated
Visual Grammar: `Unknown` in rendered detail; confirmed custom color-
  token system and a two-typeface (editorial sans + branded mono)
  pairing
Information Architecture: conventional single-path portfolio structure
Hierarchy Strategy: `Unknown` (not rendered)
Typography Strategy: Aeonik (primary) + LusionMono/IBMPlexMono
  (technical/label use)
Color Strategy: a real, named token system — black/white base, a
  saturated blue, a vivid lime-green accent, purple, red
Layout Strategy: `Unknown` beyond section-level background alternation
Motion Strategy: confirmed Three.js/WebGL/shader foundation; behavior
  `Unknown`
Interaction Strategy: at least one confirmed custom cursor (video-
  hover context); a suggestively-but-not-confirmedly WebGL-adjacent
  sound-toggle button
Narrative Strategy: conventional structural arc, with a genuine
  section-level chapter-signal device (background alternation)
Conversion Strategy: single CTA concept, triaged by contact-email split
Craft Allocation: real, substantiated technical investment (custom
  shaders, a licensed/branded font pairing, a persistent-canvas
  architecture) — the strongest confirmed engineering-craft signal of
  any reference in this library, even though its *visual* payoff
  can't be independently assessed this session
Product-Specific Signature: substantiated spectacle — confident claims
  backed by real, checkable technical evidence, not just adjectives
```

---

## 24. Design Problems & Decisions

```text
## Design Problem
Problem: a creative-studio portfolio site needs its own execution to
  function as its primary trust/sales argument, since prospective
  clients are evaluating craft quality directly, not comparing feature
  lists.
Who experiences it: brand/marketing teams evaluating whether this
  studio's aesthetic and technical sensibility fits a premium
  campaign or brand-experience project.
Why it matters: conventional trust signals (logos, testimonials,
  stats) can't substitute for seeing the actual craft, and may even
  undercut a spectacle-forward pitch by diluting attention.
Constraint: the site itself has to be good enough to prove the claim
  it's making — there's no fallback proof mechanism if the execution
  falls short.
Evidence: STRONG INFERENCE (the absence of conventional trust signals
  is directly observed; the reasoning behind it is inferred).
Confidence: MEDIUM-HIGH.

## Design Decision
Decision: build the entire homepage around a persistent, full-page
  WebGL canvas with real custom shader work, and skip conventional
  trust-signal sections (logos/testimonials/stats) entirely.
Alternative considered: `Unknown` — never fabricated.
Why this decision fits: lets the work speak directly, without a layer
  of conventional-SaaS trust scaffolding that would be redundant (or
  even undermining) for a portfolio-as-proof category.
Constraint: requires the WebGL execution to actually be excellent —
  this decision has no fallback if it isn't.
Tradeoff: a visitor without a rendering-capable browser/device, or
  with reduced-motion needs and no accommodation for them (§18),
  potentially gets a substantially degraded or absent core experience
  — a real, evidenced accessibility risk this study can name (the
  missing `prefers-reduced-motion` handling) without being able to
  confirm its actual severity.
Observed outcome: `Unknown` (no conversion/business data available;
  the site's "Award Winning" self-description is the only outcome-
  adjacent signal, and it's self-reported, not independently
  verified).
Evidence: STRONG INFERENCE. Confidence: MEDIUM-HIGH.
```

## 25. Principles (Level 3)

1. **A portfolio-as-proof site can appropriately skip conventional
   trust signals (logos, testimonials, stats) when the work itself is
   the evaluation criterion** — this only holds for categories where a
   prospective buyer is directly assessing craft/taste, not for
   categories where trust depends on unverifiable claims (reliability,
   security, business continuity) that visual quality alone can't
   substantiate.
2. **A single, persistent full-page canvas (rather than per-section
   canvases) is an architectural choice with real continuity/
   performance implications** — worth naming as a deliberate decision,
   not a default, for any product considering a WebGL-heavy approach.
3. **A section-level background-color alternation (black/white) is a
   robust "chapter" signal that survives independently of whatever
   richer content sits on top of it** — even a WebGL scene failing to
   load or render would leave this specific storytelling device
   intact, which is a meaningfully resilient design choice.
4. **Confirming a technology's existence (Three.js, WebGL, real
   shaders) is not the same as confirming its execution quality or
   behavior** — the single most important discipline this study had to
   hold onto throughout, given how much of this site's actual
   substance is unobservable from static source.
5. **A missing `prefers-reduced-motion` check is a real, specific risk
   precisely in the category of site most likely to need one** —
   heavy-motion, WebGL-forward, scroll-driven sites are exactly where
   this accommodation matters most, not an edge case to deprioritize.

---

## 26. Pattern Library

Given this study's evidence constraints, patterns are promoted only
where the underlying mechanism is genuinely confirmed and reusable
independent of the unobservable WebGL layer — not for "graphics,"
"animations," or "WebGL buttons" in the abstract, which this session
cannot respons­ibly generalize from unconfirmed evidence, per this
skill's non-fabrication rule.

**1. Persistent Full-Page Canvas Architecture** (`patterns/
backgrounds/`) — a single, full-page WebGL/canvas layer spanning the
entire site (not re-initialized per section), for sites where 3D/
graphics content needs continuity across scroll and navigation.

**2. Background-Color Section Alternation as Chapter Signal**
(`patterns/storytelling/` — new category, justified by this genuine
finding and pre-approved in `patterns/README.md`'s allowed list) —
alternating entire sections between two strongly contrasting
background colors (e.g. black/white) as an unambiguous "new chapter"
signal, independent of any richer content layered on top.

**3. Custom Cursor Swap on Contextual Hover** (`patterns/motion/`) —
replacing the default cursor with a purpose-specific icon (here, a
close-icon-styled SVG) during a specific interactive context (video-
hover), rather than a persistent site-wide custom cursor.

No pattern is promoted for "WebGL buttons," "graphics," or "scroll
animations" specifically — this session's evidence for those is
either absent or too thin (one ambiguous canvas-near-a-button
observation) to respons­ibly generalize into a reusable recipe; see
§13 for exactly what was and wasn't found.

## 27. False Friends

```text
## False Friend
Pattern: Skipping conventional trust signals (logos/testimonials/
  stats) entirely, because a well-known creative studio does it.
Why it looks reusable: it reads as confident and uncluttered, and this
  study confirms at least one genuinely premium studio does exactly
  this.
Hidden dependency: it depends entirely on the work/product being
  directly, immediately evaluable by the visitor, and on the category
  not requiring unverifiable-through-inspection trust (reliability,
  security, business continuity, social consensus).
Why blindly copying it fails: a SaaS product, a healthcare service, or
  any business whose trustworthiness can't be assessed by looking at
  the page itself loses real persuasive ground by skipping trust
  signals — this technique is specific to portfolio-as-proof
  categories, not a general "confidence" move.
Avoid when: the product's trustworthiness depends on claims a visitor
  can't verify just by looking (this covers most SaaS, all regulated
  categories, and anything transactional).
```

## 28. Design Anti-Patterns

No site-specific anti-pattern with sufficient evidence was found this
session — the honest constraint here is that most of what would
reveal an anti-pattern (interaction quality, performance, actual
visual execution) is exactly what this session couldn't observe. The
one genuine, evidenced gap is recorded in §18 (missing
`prefers-reduced-motion` handling) and in the Weaknesses section (§38)
rather than invented here to fill the section.

## 29. Failure Modes

- **Persistent Full-Page Canvas Architecture**, without a
  `prefers-reduced-motion`/reduced-3D fallback and without a confirmed
  mobile-adapted strategy, risks excluding motion-sensitive users and
  degrading badly on lower-powered devices — a real risk this study
  can name but not confirm is actually mishandled here.
- **Background-Color Section Alternation**, overused (alternating too
  frequently, or with insufficient content difference to justify a new
  "chapter"), would read as visual noise rather than meaningful
  pacing — the technique depends on each alternation corresponding to
  a genuine shift in the page's argument, not being applied
  mechanically.

## 30. Contradictions Found / Pattern Comparison-Synthesis

No contradiction against existing `patterns/` entries. One genuine
comparison worth recording: this reference's near-total absence of
trust signals stands in direct, informative contrast to every SaaS
reference in this library (Huly, the Aceternity templates), all of
which invest meaningfully in logos/testimonials/stats. This isn't a
contradiction to resolve — it's confirmation that trust-signal
strategy is category-dependent (§25.1), exactly the kind of context
boundary this skill's methodology is built to surface rather than
average away.

## 31. Decision Rules

- IF building a portfolio-as-proof site where the work itself is
  directly evaluable, THEN conventional trust signals (logos/
  testimonials/stats) can be safely minimized or omitted — this does
  NOT hold for categories requiring unverifiable trust claims.
- IF a site uses WebGL/3D content that needs continuity across scroll
  and navigation, THEN a single persistent canvas (not per-section
  canvases) is the architecturally simpler choice.
- IF a page needs an unambiguous "new chapter" signal independent of
  richer visual content, THEN a strongly contrasting section-level
  background-color alternation is a robust, low-risk device.
- IF shipping any heavy-motion or WebGL-driven experience, THEN
  implement and verify a `prefers-reduced-motion` fallback — this
  study's one confirmed gap is exactly the category of site where
  skipping this check carries the most real risk.

## 32. Design Decision Graph

```text
PRODUCT NEED: prove world-class 3D/interactive craft directly, as the
  primary sales argument for a creative studio
     ↓
USER NEED: assess aesthetic and technical fit for a premium campaign/
  brand-experience project
     ↓
DESIGN CONSTRAINT: conventional trust scaffolding (logos/testimonials)
  would dilute, not strengthen, a spectacle-forward pitch
     ↓
DESIGN DECISION: build the site around a persistent, full-page WebGL
  canvas with real custom shader work; skip conventional trust
  sections; use a clear black/white chapter-signal device between
  sections
     ↓
VISUAL/INTERACTION IMPLEMENTATION: Three.js + WebGL2 + compiled GLSL
  shaders, one persistent `<canvas>`, `is-white-bg`/`is-black-bg`
  section classes, a confirmed custom cursor for video-hover context
     ↓
EXPECTED USER EFFECT: the visitor's own experience of the site *is*
  the trust-building mechanism
     ↓
OBSERVED RESULT: `Unknown` — this session has no independent
  verification beyond the site's own "Award Winning" self-description
     ↓
TRANSFERABILITY: ★★☆☆☆ — mostly product-specific; the *category
  precondition* (portfolio-as-proof, directly evaluable work) is
  narrow, and the technology investment required (real WebGL/shader
  engineering) is substantial — the individually promoted patterns
  (§26) transfer more readily than the whole-site approach does
```

---

## 33. Reuse Matrix

```text
| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
| Persistent Full-Page Canvas Architecture | Creative/3D-forward studios, portfolios | Spectacle-forward | Medium (requires real WebGL investment) | Content-heavy, low-motion-tolerance products | HIGH |
| Background-Color Section Alternation | Any narrative/portfolio/storytelling site | Any | High | Content-dense, low-narrative sections | HIGH |
| Custom Cursor Swap on Contextual Hover | Any site with a specific interactive context (video, drag) | Any | Medium-High | Generic hover states with no special context | MEDIUM |
```

## 34. Context-Suitability Matrix

```text
                              Best | Good | Neutral | Avoid
Persistent Canvas Architecture: creative/3D studios, spectacle-
  forward portfolios — Best
                              premium consumer/brand experiences with
  real 3D investment — Good
                              content-dense SaaS, dashboards — Avoid
Background-Color Alternation: storytelling/narrative sites, portfolios
  — Best
                              general marketing sites wanting section
  distinction — Good
                              dense, utility-focused sections (pricing
  tables, dashboards) — Avoid
Custom Cursor Swap:           any site with a specific, bounded
  interactive context (video preview, drag handle) — Best
                              general link/button hover states — Avoid
  (a native cursor is usually sufficient there)
```

## 35. Similar Product Retrieval Tags

```text
creative-agency, webgl, three-js, 3d-web-experience, portfolio-site,
awards-circuit, shader-graphics, persistent-canvas,
section-color-alternation, custom-cursor
```

---

## 36. Category Transfer Rules

```text
### Creative/Design Agencies, Portfolios, Awards-Circuit Sites
Useful: all three promoted patterns transfer natively; the trust-
  signal-minimization principle (§25.1) applies directly, given a
  directly-evaluable body of work.

### B2B SaaS (general), Project Management SaaS, Collaboration SaaS
Useful: the background-color section-alternation device transfers
  directly to any narrative marketing page; the missing-reduced-motion
  lesson applies to any motion-heavy product.
Should not transfer: trust-signal minimization — SaaS categories
  generally need conventional trust signals (Huly's own study in this
  library found their *absence* to be a weakness, the opposite
  conclusion from this reference); the persistent-canvas architecture,
  unless the product genuinely needs continuous 3D content.

### Developer SaaS, Dev Tooling
The custom-cursor and section-alternation patterns transfer; the
  full WebGL investment is disproportionate for most dev-tooling
  marketing needs unless 3D content is core to the product itself.

### Consumer SaaS
The trust-signal-minimization principle is least applicable here —
  consumer buyers typically rely more, not less, on social proof.
```

---

## 37. What Should NOT Be Learned, and What Must Not Be Copied

**Superficial/wrong lessons someone might draw, corrected:**

- Wrong: "Skipping trust signals makes any site feel more confident."
  → Corrected: only appropriate for portfolio-as-proof categories
  where the work is directly evaluable — actively wrong for SaaS,
  regulated, or transactional categories (§27).
- Wrong: "This confirms exactly what Lusion's 3D scenes look like or
  how they animate." → Corrected: this study confirms the *technology*
  (Three.js, WebGL, real shaders) with high confidence and explicitly
  does not know the *content or behavior* of that technology's output.
- Wrong: "A persistent canvas is always better than per-section
  canvases." → Corrected: it's an architectural tradeoff (continuity
  vs. simplicity/isolation) appropriate specifically when 3D content
  needs to persist across scroll/navigation — not a universal default.

**The Non-Copying Rule, applied to this study:** nothing here should
be read as license to copy Lusion's exact copy, its exact color
values, its exact typeface choices, or — most importantly, since this
session never observed them — any assumed visual/animation behavior.
What's reusable is the *reasoning*: when trust signals can be skipped,
how a persistent-canvas architecture works structurally, and how a
background-color alternation can carry narrative weight independent of
richer content.

## 38. Weaknesses & Critique

The most honest critique this study can offer is about its own
evidentiary limits, not the site's execution, which this session
cannot assess. What can be named as a real, specific, evidenced
concern: the absence of any confirmed `prefers-reduced-motion` handling
(§18) on a site this motion/WebGL-forward is a genuine accessibility
gap candidate, worth verifying directly (with rendering access) before
treating this site as an unqualified reference for motion-heavy
design. Separately, the complete absence of conventional trust
signals — while argued above as category-appropriate — is still a
real bet the site is making, and this study has no way to confirm it
pays off.

## 39. Final Design Intelligence Summary

```text
P0 — foundational
1. A portfolio-as-proof category can appropriately minimize
   conventional trust signals when the work itself is directly
   evaluable — this does not generalize to SaaS or regulated
   categories.
2. Confirming a technology's existence is not the same as confirming
   its execution quality — hold this distinction explicitly, always.
3. Any heavy-motion or WebGL-driven site needs a verified
   `prefers-reduced-motion` fallback — this study's one concrete,
   evidenced gap.

P1 — highly reusable
4. A single persistent canvas (not per-section) is the right choice
   when 3D/graphics content needs continuity across scroll/navigation.
5. Background-color section alternation is a robust, low-risk
   narrative "chapter" device, independent of richer content layered
   on top.
6. A custom cursor swap, scoped to a specific interactive context
   (not site-wide), is a targeted, purposeful micro-interaction.

P2 — situational
7. A custom-branded monospace font paired with a premium display sans,
   for a technical-editorial register.
8. Dual general/business-inquiry contact emails, for agency-scale
   audience triage.

P3 — this-instance-specific, do not generalize
9. The specific color-token values, the specific copy, and any
   assumed (not observed) visual/animation behavior of the WebGL
   scenes themselves.
```

**The 5 patterns worth remembering:** persistent full-page canvas
architecture; background-color section alternation; contextual custom-
cursor swaps; category-appropriate trust-signal minimization; dual
contact-email audience triage.

**The 5 patterns that should never become defaults:** trust-signal
minimization on a SaaS or regulated product; assuming a technology
confirmation implies a behavior confirmation; a persistent WebGL
canvas with no reduced-motion fallback; alternating background colors
without a genuine content-shift to justify each alternation; a
site-wide custom cursor applied without a specific interactive
context to justify it.

**The 5 strongest UX lessons:** let the work carry the argument when
the category allows direct evaluation, rather than defaulting to
trust-signal scaffolding; a technology-stack confirmation and a
visual-execution confirmation are different claims and must be labeled
as such; a narrative "chapter" device that survives even if richer
content fails to load is more robust design than one that depends
entirely on that richer content; accessibility accommodation
(reduced-motion) is a concrete, checkable requirement for motion-heavy
sites, not an afterthought; audience triage can be handled through
simple mechanisms (two contact emails) rather than complex CTA
differentiation.

**The 5 strongest visual lessons:** pairing an editorial display
typeface with a custom-branded monospace signals both taste and
technical credibility simultaneously; a real, named color-token system
(not default framework colors) is itself a design-system maturity
signal, independent of layout; a vivid, unexpected accent color (this
site's lime-green) can function as a distinctive brand signature even
within an otherwise restrained palette; background-color alternation
at full-section scale is a stronger "chapter" signal than any
smaller-scale visual device; a placeholder/fallback color (`#f0f`
magenta) is a legitimate, intentional development convention worth
recognizing rather than treating as an error.

**The 5 strongest motion lessons (with this study's central caveat
restated):** this session confirmed real Three.js/WebGL/shader
technology with high confidence and explicitly does not know what that
technology animates or how; a persistent, single canvas is a distinct
architectural choice from per-section canvases, with real continuity
implications; two small CSS keyframes (simple, decorative) coexist
alongside a much larger, unobservable WebGL animation layer — motion
budget isn't uniformly distributed across a site's technology layers;
a canvas element's mere proximity to a button in the DOM is
suggestive, not confirming, evidence of a WebGL-driven interaction —
this distinction matters and should not be collapsed; the absence of
a confirmed reduced-motion fallback is this study's most concrete,
actionable motion-related finding.

**The 5 strongest storytelling lessons:** a portfolio grid with
concept/discipline tags can function as the primary proof mechanism
for a creative-studio category; a "Play Reel" CTA is a category-
appropriate way to offer deeper proof without requiring it up front;
short, confident, declarative copy (rather than detailed feature
prose) fits a category where the visual work is expected to do most of
the persuasive labor; a background-color alternation device can carry
narrative "chapter" weight on its own; the near-absence of textual
content (under 70 short strings for an entire homepage) is itself a
storytelling choice, trusting the visual layer to do work text
normally would.

**The 5 biggest implementation risks (for a team borrowing these
patterns):** shipping a persistent WebGL canvas with no reduced-motion
or mobile-degradation strategy; minimizing trust signals on a product
category where they're actually load-bearing; assuming a canvas near
a button implies a specific WebGL button-hover technique without
verifying it; alternating background colors mechanically rather than
at genuine content-shift points; underestimating the engineering
investment (real custom shaders, not a library default) this
reference's core technique actually requires.

**Categories where this reference is most useful:** creative/design
agencies, 3D/WebGL-forward portfolios, awards-circuit sites; any team
needing a validated example of category-appropriate trust-signal
minimization, or a persistent-canvas architecture reference.

**Categories where this reference should NOT influence the design:**
SaaS products needing conventional trust signals (this reference's own
absence-of-trust-signals finding should not be copied there); any
context where the specific unobserved visual/animation behavior might
be assumed or fabricated from this study — it was not observed and
must not be treated as known.

## 40. Scores

```text
Originality: `Unknown` — cannot be assessed without seeing the actual
  3D/visual execution; the confirmed technology investment (real
  shaders, a persistent canvas) is a positive signal but not a
  substitute for seeing the result.
Storytelling: `Unknown` for the same reason — the site's real
  storytelling claim lives in the unobservable WebGL layer.
Hierarchy: `Unknown` — not assessable without rendering.
Typography: `Unknown` — not assessable without rendering, though the
  confirmed font pairing (Aeonik + LusionMono) is a positive craft
  signal.
Motion: `Unknown` — technology confirmed, behavior entirely unobserved.
Responsive Craft: `Unknown` — minimal structural evidence only.
Accessibility: `Unknown`, with one specific negative finding (no
  confirmed `prefers-reduced-motion` handling) noted rather than left
  fully unscored.
Performance: `Unknown` — no measurement taken, though a persistent-
  canvas architecture with real custom shaders is exactly the kind of
  approach that warrants real performance verification.
Conversion: `Unknown` — no behavioral data available.
Overall: `Unknown` — this is the first reference in this library where
  the honest, disciplined answer across almost every visual/experience
  score is `Unknown` rather than a number, because the category this
  site belongs to concentrates nearly all of its actual value in
  exactly the layer this session's tools cannot access. This is not a
  failure of the study — fabricating scores here would be a much
  worse outcome than reporting the constraint plainly.
```

---

## 41. Design Intelligence Record

```text
## Design Intelligence Record

Source: Lusion, https://lusion.co/, studied 2026-08-08

Category: Primary — creative/digital agency, 3D & WebGL specialization.
  Secondary — portfolio/showcase site, awards-circuit (Awwwards/FWA-
  adjacent) site.

Product DNA summary: A real creative studio whose site is built around
  a persistent, full-page Three.js/WebGL canvas with genuine compiled
  shader code, paired with a confident, minimal-copy voice and a
  near-total absence of conventional trust signals — a deliberate,
  category-appropriate bet that the work itself is the argument. This
  study confirms the technology with high confidence and explicitly
  cannot confirm the visual/behavioral execution — the defining
  characteristic of this specific case study.

Category conventions followed: a persistent WebGL canvas as primary
  medium; a portfolio/work grid as the core proof mechanism; a
  showreel CTA.

Category deviations: none identified — this reference reads as a
  strong, conventional (for its genre) execution, not a deviation from
  it.

Differentiation opportunities: apply the trust-signal-minimization
  principle only to genuinely portfolio-as-proof categories; apply the
  persistent-canvas architecture and background-color-alternation
  patterns to any product needing continuity-focused 3D content or a
  robust narrative chapter device, respectively — independent of
  whether WebGL is involved at all for the latter.

Reuse Matrix: see §33 above (3 rows).

Retrieval tags: creative-agency, webgl, three-js, 3d-web-experience,
  portfolio-site, awards-circuit, shader-graphics, persistent-canvas,
  section-color-alternation, custom-cursor

Patterns promoted to patterns/:
  patterns/backgrounds/persistent-full-page-canvas.md (HIGH)
  patterns/storytelling/background-color-section-alternation.md (HIGH)
  patterns/motion/custom-cursor-contextual-swap.md (MEDIUM)

False friends: skipping conventional trust signals, applied outside a
  directly-evaluable, portfolio-as-proof category.

Anti-patterns to avoid: none promoted this study with sufficient
  evidence — see §28 for why.

What NOT to copy: any assumed visual/animation behavior of the WebGL
  layer (never observed, never confirmed); the specific color values,
  copy, or typeface choices.

Future Reference guidance: when a future request involves a creative/
  3D-forward agency, a portfolio site, or a product needing a robust
  narrative chapter device — consider these three patterns, adapted to
  the target product's own register and technical capacity, per the
  Future Reference / Future Recommendation Protocol in
  `39-website-case-study` §7. If a future session gains rendering or
  browser-automation capability, re-studying this same reference is
  explicitly worthwhile — this study's central limitation (the
  unobservable WebGL layer) is a tooling constraint, not evidence that
  nothing more is there to learn.
```
