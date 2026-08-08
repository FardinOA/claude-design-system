# Design Reference Study — Pioneer "Corn Revolution" (by Resn)

## Reference

A WebGL brand-campaign experience for Pioneer (a Corteva corn-seed
brand), built by Resn, studied at
`https://cornrevolution.resn.global/`. See `reference.md` for full
Observation Capability detail — this is the most capability-
constrained study in this library to date: the site has **no**
non-WebGL fallback content at all, and its real content exists only
inside a webpack-bundled JavaScript application. This session
recovered real evidence anyway by reading the compiled bundle's
embedded CSS strings and un-obfuscated UI-copy literals directly.

---

## 1. Executive Summary

Answering the three things this study was asked to check, in the
order the request implied their difficulty: **storytelling** is the
strongest, best-evidenced finding — short UI strings recovered
directly from the JS bundle reveal a genuine, deliberate narrative
sequence: a seed-selection funnel (paraphrased: from billions of
genetic possibilities, computer screening narrows the field, breeders
refine further, then field-testing decides), followed by an
interactive growing-condition explorer (Wind/Drought/Disease, each
with real, specific claimed performance statistics), then a product
reveal built around a draggable, spinnable 3D corn-kernel object.
**Color** has genuine, if partial, evidence — real hex values were
found embedded directly in the bundle: an earthy, naturalistic palette
(dark greens, browns, a warm gold) paired with a vivid mint/aqua
accent hue distinct enough to suggest a deliberate "nature meets data
science" contrast, matching the site's own science-plus-farming
narrative. **Text hover effects** could *not* be confirmed as
requested — this session found only two generic, color-unrelated CSS
`:hover` rules in the entire bundle (both in a conventional nav menu),
but did find strong, direct code evidence (`Raycast` + `setColor`
calls) that interactive color changes on this site are very likely
handled through WebGL raycasting rather than CSS at all — an honest,
specific technical answer, not a confirmed visual recipe.

---

## 2. Observation Capability

Summarized from `reference.md`: raw `curl`+`grep`/`python` extraction
of the initial HTML (essentially empty) and the compiled JS bundles,
whose embedded CSS strings and UI-copy literals were the actual
evidence source for this study. No screenshots, no rendering, no
interaction, no scrolling. Every finding below is OBSERVED (raw
bundle strings/code read directly) / SOURCE-DERIVED / INFERRED /
`Unknown`.

---

## 3. Product & Business Context

```text
Product: "Corn Revolution," a WebGL brand-campaign microsite for
  Pioneer brand corn seed (a Corteva Agriscience brand).
Category: agricultural biotechnology / seed science, B2B-and-farmer-
  facing brand marketing.
Built by: Resn, a real, established creative/WebGL production studio
  — this is a client campaign, not Resn's own self-promotional site.
Primary audience: farmers and agricultural decision-makers evaluating
  Pioneer's seed-development science and specific product lines.
Business model: B2B/B2C agricultural product marketing, driving to a
  product page (a "Qrome" product line, per confirmed UI strings), a
  news-signup, and a territory-manager contact path.
Primary conversion: "Sign Up for News" / "Contact a Territory
  Manager" (confirmed UI strings).
Product maturity: a real, specific, data-backed product marketing
  effort — the bundle contains specific claimed performance statistics
  tied to named testing conditions (see §13), not generic claims.
Competitive category: premium WebGL brand-campaign work, the same
  broad "spectacle as proof of craft" category as this library's
  Lusion study, but commissioned client work rather than an agency's
  own portfolio piece — a useful category contrast.
Register: scientific, confident, process-driven — the confirmed
  narrative structure (§13) walks through an actual R&D/testing
  process rather than making abstract quality claims.
Evidence: OBSERVED (UI-copy strings, meta tags, confirmed technology).
Confidence: HIGH on category/positioning; MEDIUM on some interaction
  specifics inferred from string context rather than directly labeled.
```

---

## 4. Product DNA

```text
Product category: agricultural biotech / seed science brand campaign.
Audience: farmers, agricultural decision-makers.
Business model: B2B/B2C ag-product marketing.
Primary conversion goal: news signup, territory-manager contact,
  product-page visit.
User intent: understand Pioneer's seed-development process and
  specific product performance claims, in a genuinely engaging,
  premium-feeling format.
Emotional register: scientific-confident, process-transparent — the
  narrative doesn't just assert quality, it walks through a specific
  multi-stage selection process (§13), a "show the work" register
  distinct from more purely aspirational brand campaigns.
Brand personality: precise, data-grounded, still willing to invest in
  spectacle (a full custom WebGL build) to make that precision feel
  premium rather than dry.
Trust strategy: specific, sourced performance statistics tied to named
  test conditions (Wind/Drought/Disease, §13) — a stronger, more
  concrete trust mechanism than most references in this library have
  found, closer to Huly's specific-proof-per-claim approach than to
  Lusion's or Noomo's craft-as-proof approach.
Differentiation strategy: making an actual R&D/testing process
  interactive and explorable, rather than presenting it as a static
  claim or a video.
Information density: `Unknown` overall (most content is behind
  interaction/scroll this session couldn't trigger), but the recovered
  condition-selector content alone confirms real technical depth per
  interactive node.
Content strategy: a staged narrative (funnel → interactive testing →
  product reveal) paired with genuinely specific, sourced claims at
  the testing stage.
Visual personality: `Unknown` in rendered detail; confirmed, from
  source, to draw on a real, non-default color palette (§13) distinct
  from generic Tailwind/Bootstrap defaults.
Motion personality: confirmed Three.js/WebGL/shader-driven (same
  confirmation method as the Lusion study); a bespoke, non-library
  scroll-snap section system; STRONG INFERENCE of raycast-driven
  interactive color changes rather than CSS-driven ones.
Interaction personality: a draggable/spinnable 3D object ("Drag kernel
  to discover," "Spin to discover" — confirmed UI strings); an
  interactive condition/scenario selector.
Conversion strategy: staged, ending in both a low-commitment (news
  signup) and higher-commitment (territory-manager contact) path.
Evidence: mixed OBSERVED/SOURCE-DERIVED/STRONG INFERENCE. Confidence:
  MEDIUM-HIGH on narrative structure (recovered from real UI strings,
  not guessed); LOW on anything requiring rendered visual confirmation.
```

**What makes this feel like *this* campaign rather than a generic
"innovative agriculture" pitch?** The specificity of its proof
mechanism — named, real test conditions (wind machines, drought-stress
environments, disease-resistance trials) with actual comparative
statistics — delivered through a spectacle-grade interactive medium
(a spinnable 3D kernel, an explorable condition selector) rather than
either a dry technical datasheet or a purely emotional brand film. The
combination of *scientific specificity* and *interactive spectacle* is
the signature, not either ingredient alone.

---

## 5. Category Context

```text
Primary category: agricultural biotechnology / seed science brand
  marketing.
Secondary categories: premium WebGL brand-campaign production
  (Resn's craft category), interactive product-testing showcase.
```

**Category conventions followed:** a staged narrative building toward
a specific product reveal; a news-signup and sales-contact conversion
path — conventional for B2B agricultural marketing.

**Category deviations:** the depth of interactive, spectacle-grade
production (a full custom WebGL build, a draggable 3D product object,
an explorable multi-condition testing simulator) is a significant
departure from typical agricultural-industry marketing, which more
commonly uses print-style datasheets, video testimonials from farmers,
or conventional web pages — this campaign borrows the "premium
interactive spectacle" register more associated with consumer tech or
creative-agency portfolios (this library's Lusion study) and applies
it to a B2B agricultural science claim.

**Differentiation opportunities for another product in this category:**
the "make an actual testing/R&D process explorable and interactive,
with real named conditions and real statistics" mechanism is directly
transferable to any technical/scientific product wanting to prove a
claim through demonstrated process rather than an assertion — the
specific WebGL/3D execution is one implementation choice among many
that could carry the same underlying mechanism.

---

## 6. Experience Map

```text
Entry → a WebGL support check; if unsupported, a static fallback
  message; if supported, the real application loads.
First impression → hero: "Scroll to Discover" (confirmed UI string).
Orientation → "First, a solid foundation" / "Explore the Library" —
  likely introducing a seed-genetics library/database as the starting
  point of the selection process.
Narrative core (selection funnel) → a four-step, staged process
  (paraphrased): starting from a vast pool of genetic possibilities,
  computational screening narrows the field, human breeders refine
  further, and field trials make the final determination.
Interactive proof → "Experience the Tests" / "SELECT YOUR CONDITION"
  — an explorable module letting a visitor choose a growing condition
  (Wind, Drought, or Disease) and see specific, real testing-method
  descriptions and comparative performance statistics for each.
Product reveal → "Testing, testing and more testing" → "See the New
  Class" → a named product line ("Qrome" products) presented via a
  draggable, spinnable 3D kernel object ("Drag kernel to discover" /
  "Spin to discover").
Reinforcement → "Real World Testing" / "Explore the Story" (confirmed
  UI strings, exact placement `Unknown`).
Conversion → "Sign Up for News" (with a confirmed supporting line
  about staying current on industry news, paraphrased) and "Contact a
  Territory Manager," alongside secondary links (a Corn Revolution
  podcast, social sharing, legal/trademark, privacy).
```
Evidence: OBSERVED (UI-copy strings recovered from the JS bundle, not
DOM markup — see `reference.md`). Confidence: MEDIUM-HIGH on the
sequence and content of each stage; the *exact* order/adjacency of
some sections is inferred from string proximity in the bundle, not
directly confirmed structural markup, and is flagged as such.

## 7. Experience Arc

The recovered narrative maps unusually cleanly onto a **process-
demonstration arc**: Arrival → Orientation (the seed library) →
Process (the selection funnel) → Proof (the interactive condition
tester, with real statistics) → Reveal (the product, delivered via
tactile 3D interaction) → Reinforcement → Action. This is closer in
shape to Huly's proof-per-claim structure than to this library's other
scroll-storytelling studies (MANA Yerba Maté's steps sequence, Noomo's
numbered-seconds device) — the arc's organizing principle here is
*demonstrated process*, not narrative vignettes or a labeled time
sequence.

---

## 8. Emotional Register

```text
serious ↔ playful: serious/scientific in its testing content, with a
  genuine element of tactile playfulness in the confirmed "drag/spin
  the kernel" interaction — a deliberate balance, not purely clinical.
quiet ↔ loud: `Unknown` visually; textually direct and specific
  (real statistics, named test conditions) rather than either quiet
  or loud in tone.
premium ↔ accessible: premium — a full custom WebGL production for a
  B2B agricultural campaign is a significant, deliberate investment
  signal.
warm ↔ clinical: balanced — clinical in its testing/statistics content,
  warmed by the tactile 3D-object interaction and (per recovered
  strings) a "your region, your conditions" personalization framing
  for the condition selector.
editorial ↔ functional: functional-with-craft — short, specific UI
  prompts ("Scroll to Discover," "Spin to discover") rather than
  long-form editorial copy.
traditional ↔ experimental: experimental for its category (agricultural
  marketing), on the strength of the confirmed WebGL/interactive
  build — a genuine category deviation (§5).
minimal ↔ expressive: `Unknown` visually; structurally expressive
  (multiple distinct interactive modules, not a single static page).
trustworthy ↔ energetic: trustworthy-leaning, anchored by specific,
  sourced statistics rather than general enthusiasm.
crafted ↔ technical: both, deliberately — real WebGL/shader
  engineering (technical) in service of a scientific, process-driven
  narrative (also technical in subject) — an unusually tight register
  alignment between medium and message.
```
Evidence: OBSERVED (recovered UI strings, confirmed technology).
Confidence: MEDIUM-HIGH on copy-driven axes; LOW on anything requiring
rendered visual confirmation.

---

## 9. Information Architecture

```text
WebGL support gate → static fallback OR full application load
   ↓
Hero (scroll prompt)
   ↓
Seed library / foundation section
   ↓
Selection-funnel narrative (4 stages)
   ↓
Interactive condition tester (Wind / Drought / Disease)
   ↓
Product reveal (draggable/spinnable 3D kernel, "Qrome" product line)
   ↓
Reinforcement content ("Real World Testing," "Explore the Story")
   ↓
Conversion (news signup, territory-manager contact) + secondary links
  (podcast, social, legal)
```
A genuinely deep, multi-module single-page experience — the recovered
evidence confirms structural richness even though this session
couldn't observe the actual page-to-page or scroll-to-scroll transitions
connecting these modules.

## 10. Section-by-Section Design Anatomy

```text
1. WebGL gate — Purpose: ensure only capable browsers load the full
   experience; provide a clear, dignified fallback otherwise (a styled
   message with browser-upgrade links, not a broken page). Role:
   technical gating, graceful degradation for unsupported browsers
   specifically (not a progressive-enhancement DOM-first approach —
   see §22 for how this contrasts with Lusion). Evidence: OBSERVED
   (the exact `detectGL()`/fallback code).

2. Hero — Purpose: invite scroll engagement immediately. Content:
   "Scroll to Discover." Role: orientation. Evidence: OBSERVED (UI
   string); visual execution `Unknown`.

3. Seed library / foundation — Purpose: establish the starting point
   (genetic diversity) before narrowing the narrative. Content:
   "First, a solid foundation" / "Explore the Library." Role:
   education, orientation. Evidence: OBSERVED (UI strings); exact
   content/interaction `Unknown`.

4. Selection-funnel narrative — Purpose: demonstrate the actual
   multi-stage seed-selection process concretely. Content
   (paraphrased): starting from a vast genetic pool, computational
   screening narrows candidates, breeders refine further, and field
   testing makes the final call. Role: education, proof (process-as-
   evidence). Evidence: OBSERVED (UI strings, paraphrased here per
   this library's standing copy-quoting practice).

5. Interactive condition tester — Purpose: let a visitor explore
   specific, real testing scenarios and their results directly.
   Content: a "SELECT YOUR CONDITION" selector across Wind, Drought,
   and Disease, each with a named testing method (paraphrased: a
   mobile wind-machine simulation for stalk/root strength; managed
   water-stress environments with specific comparative yield
   statistics against legacy products; measured improvement in leaf-
   blight disease resistance) and real, specific supporting data.
   Role: proof — the single most evidence-dense, credible section
   recovered this session. Evidence: OBSERVED (UI strings, technical
   claims paraphrased).

6. Product reveal — Purpose: introduce the specific product line via
   tactile interaction. Content: "Testing, testing and more testing"
   → "See the New Class" → a "Qrome" product line, presented through
   a draggable and spinnable 3D kernel object. Role: demonstration,
   conversion-adjacent. Evidence: OBSERVED (UI strings).

7. Reinforcement — Purpose: `Unknown` specific placement; likely
   closing/testimonial-adjacent content given the confirmed strings
   "Real World Testing" and "Explore the Story." Role: proof,
   reinforcement. Evidence: OBSERVED (UI strings); placement inferred.

8. Conversion + footer — Purpose: convert and provide secondary
   engagement paths. Content: news signup (with a supporting line
   about staying current on industry news, paraphrased), territory-
   manager contact, a Corn Revolution podcast link, social sharing,
   legal/trademark and privacy links. Role: conversion, navigation,
   trust (legal transparency). Evidence: OBSERVED (UI strings).
```

## 11. Transition Intelligence

Could not be assessed — with no DOM/CSS structure available for
section-boundary inspection (unlike every other study in this
library), this session has no basis for describing how these modules
visually or spatially connect to each other. This gap is stated
plainly rather than filled with plausible-sounding invented detail.

---

## 12. Storytelling & Narrative Arc

This is the study's strongest section, and the answer to the
"storytelling" part of the request. The recovered structure —
foundation → selection funnel → interactive proof → product reveal —
is a genuine **process-demonstration narrative**, distinct from every
other scroll-storytelling reference in this library: it doesn't use
labeled vignettes (Noomo's numbered seconds) or a bounded spatial
interlude (MANA Yerba Maté's horizontal steps); instead, it walks the
visitor through an actual, real-world multi-stage process (genetic
screening → breeding → field testing) and lets them personally
interact with a simplified version of that process (the condition
selector) before revealing the resulting product. The mechanism is
"let the visitor experience a compressed version of the real R&D
process," which is a distinctive, well-evidenced storytelling
strategy specific to a science/process-driven product category.

## 13. Visual Design & Design System Extraction — including Color and the Text-Hover-Effect Investigation

```text
## Typography
`Unknown` — no font-family declarations were located in this
  session's string extraction from the bundle (they may exist but
  weren't isolated from the surrounding minified code this session's
  search reached).

## Color — the strongest available evidence for the requested "color"
## scope

Real hex values were found directly embedded in the JS bundle
  (OBSERVED, read directly, not inferred):

```text
Earthy/naturalistic tones:
  #5f661e — olive/husk green
  #be8b42 — warm tan/kernel gold
  #4e2e10 — dark brown (soil-adjacent)
  #224528 — dark forest green
  #17120f — near-black brown
  #10421a — deep green
  #af864c — muted gold/tan
  #0a3a4f — dark blue-teal

Vivid accent tones (distinct family):
  #d9fff5, #d6ffda, #b5fff6 — bright mint/pale aqua-green
  #41be91 — saturated teal-green

Neutral/UI tones:
  #333333, #cecece, #ffffff
```

A **two-family palette** is clearly legible from this evidence: dark,
  desaturated, earthy naturalistic tones (soil, husk, foliage — likely
  the base/environmental palette for the 3D scene) paired with a
  distinctly brighter, more saturated mint/aqua family (likely a UI/
  data-visualization accent, used for highlighting statistics, active
  states, or the interactive condition-selector's feedback) — a
  legible, well-reasoned "nature meets data" contrast that matches the
  campaign's own science-plus-farming narrative (§4). This session
  cannot confirm which specific elements use which colors, or the
  exact contrast/legibility of any pairing, but the *existence* and
  *character* of this two-family palette is real, sourced evidence,
  not a guess.

## THE TEXT-HOVER-EFFECT INVESTIGATION (requested scope) — an honest
## negative-plus-inference finding

This session searched the bundle's entire embedded CSS text directly
  for `:hover` rules. **Only two were found, in the entire ~870KB main
  bundle:**

```css
.menu__navListItem:active .menu__navSubtitle,
.menu__navListItem:focus .menu__navSubtitle,
.menu__navListItem:hover .menu__navSubtitle { opacity: 1; }

.menu__footerLink:active, .menu__footerLink:focus,
.menu__footerLink:hover { opacity: 1; }
```

Both are simple opacity toggles on a conventional DOM navigation
  menu/footer-link component — **neither involves a color change, and
  neither applies to body or headline text.** This means whatever
  text-hover-color effect prompted this study's request is very
  unlikely to be a CSS `:hover` rule at all. Separately, this session
  confirmed real, direct code evidence of **Three.js raycasting**
  (`Raycast`/`raycast`, 13 occurrences across the bundles) paired with
  **`setColor` calls** (10 occurrences) — the standard technique for
  detecting which 3D/canvas object a cursor is currently over and
  changing that specific object's material color in response. **This
  session's honest conclusion:** any text hover-color effect on this
  site is a STRONG INFERENCE to be WebGL/raycast-driven — meaning the
  "text" in question is very likely rendered as 3D geometry or a
  canvas texture, not a DOM `<span>`, and its hover color change is
  computed and applied via JavaScript touching a Three.js material,
  not a CSS pseudo-class. This is a real, evidence-backed answer to
  the *mechanism* question, and an explicit non-answer to the *exact
  colors/timing/feel* question, which this session's tools cannot
  resolve.

## Components
The WebGL-gate/fallback system; a conventional DOM nav menu (the only
  confirmed CSS-`:hover`-driven component found); the interactive
  condition selector; the draggable/spinnable 3D kernel object; a
  bespoke scroll-snap section system (confirmed via error-handling
  strings such as references to section-snapping and wheel-disabled
  states, not reproduced verbatim here).
```

## 14. Components

Covered inline within §13 above, consistent with this library's
approach for a study concentrated on a small number of deep technical
findings rather than broad section-by-section component cataloguing —
appropriate given how little conventional component structure this
session could actually recover.

## 15. Responsive & Mobile Intelligence

```text
Desktop: `Unknown` beyond confirmed class-name evidence of a
  responsive system existing (`mobile`/`tablet` class prefixes found
  in the extracted CSS strings).
Tablet/Mobile: two confirmed UI strings — "Please rotate your device
  to portrait" and "Please rotate your device to landscape" — indicate
  the experience enforces a specific device orientation at certain
  points, a real, deliberate mobile-specific interaction constraint
  (common for WebGL/3D experiences needing a predictable viewport
  aspect ratio), not just responsive resizing. Beyond this, mobile
  layout/interaction specifics are `Unknown`.
```

## 16. Motion Intelligence

```text
IMPLEMENTED, technology-confirmed (OBSERVED): Three.js (46+534
  combined `THREE.` references across the two main bundles), real
  WebGL context creation, and real compiled GLSL shader code
  (`fragmentShader`/`vertexShader` strings, 92+80 and 40+40
  occurrences respectively across the two bundles) — the same
  confirmation method successfully used in this library's Lusion
  study. Confidence: HIGH that real, custom WebGL/shader-driven motion
  exists; `Unknown` on any specific visual behavior.
IMPLEMENTED, STRONG INFERENCE: raycast-driven, JS-computed color
  changes on hover/interaction (§13) — Confidence: MEDIUM-HIGH on the
  mechanism; `Unknown` on exact colors/timing.
IMPLEMENTED, structure-confirmed: a bespoke scroll-snap section system
  (confirmed via its own error-handling strings referencing section-
  snapping and a disabled-wheel state, not a third-party library
  fingerprint) — Confidence: MEDIUM-HIGH that this is custom-built
  rather than library-based, since no GSAP/ScrollTrigger/Lenis
  fingerprint was found in either bundle (searched directly, not
  found).
OBSERVED MOTION: none — no live rendering available this session.
UNKNOWN MOTION: essentially all specific timing, easing, and visual
  choreography — the largest gap in this study, consistent with this
  being the most capability-constrained reference in this library.
```

## 17. Product UI as Marketing

The confirmed draggable/spinnable 3D kernel object (§10.6) is this
site's clearest "product as marketing" device — letting a visitor
physically manipulate a representation of the actual product (a corn
kernel/seed) rather than viewing a static image or video, directly
analogous in spirit to Huly's live-product-CTA principle (show the
real thing, interactively) even though the specific medium (a 3D
object vs. a live app) differs.

## 18. Accessibility

```text
`Unknown` across nearly all axes — no rendering available, and this
  site's own architecture (a hard WebGL requirement with zero content
  fallback) is itself the most significant, concrete accessibility
  finding this study can offer: a visitor without WebGL support (an
  older device, certain assistive-technology browser configurations,
  a locked-down enterprise browser) sees only a static "not supported"
  message and cannot access ANY of the underlying content or claims
  at all — the most severe form of the "unobservable-layer" risk this
  library has flagged in softer form for Lusion (which at least
  degrades to a full DOM-rendered site). This is reported as a direct,
  structural fact (confirmed via the site's own `detectGL()`/fallback
  code), not a subjective critique.
No WCAG compliance claim is made.
```

## 19. Performance & Engineering Inference

```text
Bundling: webpack (`window.webpackJsonp` pattern, chunked loading via
  `main`/`vendors~main`/additional lazy chunks) — HIGH CONFIDENCE,
  OBSERVED.
3D/graphics: Three.js, real WebGL, real compiled GLSL shaders — HIGH
  CONFIDENCE, OBSERVED (§16).
Conditional loading: the entire application bundle is only requested
  if `detectGL()` passes — a deliberate architecture choice that saves
  bandwidth for unsupported browsers at the direct cost of showing
  them zero content — HIGH CONFIDENCE, OBSERVED.
Interaction: Three.js raycasting confirmed (§13, §16) as the
  interaction-detection mechanism, consistent with a fully 3D/canvas-
  rendered interface rather than a DOM-based one for the core
  experience.
Styling architecture: CSS is compiled and injected via JavaScript
  (webpack `style-loader`-style inlining) rather than served as a
  separate stylesheet — confirmed directly by finding full CSS rule
  text as string literals inside the JS bundle.
```

## 20. Psychology

Letting a visitor personally select a growing condition (Wind,
Drought, Disease) and see specific results is a **personalized proof**
mechanism — rather than presenting one generic statistic, the site
lets each visitor discover the specific data most relevant to their
own likely concern, which is a more persuasive structure than a single
aggregate claim because it feels individually relevant rather than
generically asserted.

## 21. Conversion Strategy

```text
A dual-path close: a low-commitment path (news signup) and a higher-
  commitment path (contact a territory manager) offered together
  rather than forcing a single choice — appropriate for a B2B
  agricultural sale where the actual purchase decision involves a
  longer relationship (a territory manager conversation) that a single
  web visit isn't expected to close on its own.
```

## 22. Distinctive vs. Generic, and Category-Convention Classification

- **Hard WebGL gate with zero content fallback** — brand/production-
  specific decision, a genuine deviation from this library's Lusion
  study (which degrades to a full DOM site) — worth flagging as a
  meaningfully riskier choice, not a neutral implementation detail.
- **Process-demonstration narrative structure** (selection funnel →
  interactive testing → product reveal) — category-specific
  (agricultural/scientific), a genuine differentiator from the more
  purely emotional or spectacle-first narratives in this library's
  other creative-studio studies.
- **A draggable/spinnable 3D product object** — brand-specific
  execution of a "product as marketing" convention, matching this
  library's cross-study finding that the strongest proof devices
  let visitors interact with something real (or a faithful
  representation of it) rather than view it passively.
- **Personalized condition-selector proof** — category/campaign-
  specific, a genuinely distinctive proof mechanism among this
  library's studies.

## 23. Design DNA

```text
Emotional Register: scientific-confident, process-transparent, with
  tactile playfulness in its 3D interactions
Visual Grammar: `Unknown` in rendered detail; confirmed two-family
  color palette (earthy naturalistic base + vivid mint/aqua accent)
Information Architecture: a deep, multi-module single-page process-
  demonstration structure
Hierarchy Strategy: `Unknown` (not rendered)
Typography Strategy: `Unknown`
Color Strategy: earthy/naturalistic base tones + a vivid mint/aqua
  accent family (§13)
Layout Strategy: `Unknown` beyond confirmed section/module structure
Motion Strategy: confirmed Three.js/WebGL/shader foundation; STRONG
  INFERENCE of raycast-driven interactive color changes; a bespoke
  scroll-snap system
Interaction Strategy: a draggable/spinnable 3D product object; an
  interactive, personalized condition-selector
Narrative Strategy: a process-demonstration arc (foundation → funnel
  → interactive proof → reveal), distinct from vignette- or stage-
  labeled scroll narratives elsewhere in this library
Conversion Strategy: a dual-path close (low + higher commitment)
Craft Allocation: real, confirmed technical investment (custom WebGL/
  shaders, a bespoke scroll system) directly serving the narrative's
  core proof mechanism (the interactive condition tester and 3D
  product object), not spread as generic decoration
Product-Specific Signature: process made tangible — the campaign's
  entire premise (rigorous, multi-stage seed science) is embodied in
  its own interaction design (a multi-stage narrative, an explorable
  testing simulator, a physically-manipulable product object), an
  unusually direct alignment between subject and medium
```

---

## 24. Design Problems & Decisions

```text
## Design Problem
Problem: an agricultural science claim (rigorous, multi-stage seed
  testing) risks feeling abstract or unverifiable to a farmer audience
  used to skepticism toward marketing claims.
Who experiences it: a farmer or agricultural buyer deciding whether a
  specific seed product's performance claims are credible enough to
  act on.
Why it matters: agricultural purchase decisions carry real financial
  stakes tied to an entire growing season — vague claims don't survive
  that level of scrutiny.
Constraint: needs to convey genuine scientific rigor without becoming
  a dry technical datasheet no one engages with.
Evidence: STRONG INFERENCE (structure and content directly observed;
  underlying motive inferred). Confidence: MEDIUM-HIGH.

## Design Decision
Decision: build an interactive, personalized testing simulator (choose
  your own growing condition, see real comparative statistics) plus a
  tactile 3D product-object interaction, rather than a static claims
  page or a testimonial video.
Alternative considered: `Unknown` — never fabricated.
Why this decision fits: personalized, explorable proof is more
  credible and more engaging than an aggregate claim, and the tactile
  3D interaction gives the product itself (not just its marketing) a
  moment of genuine, hands-on attention.
Constraint: requires substantial custom WebGL engineering investment,
  and (per §18, §22) a hard technology requirement that excludes any
  visitor without WebGL support entirely.
Tradeoff: the same spectacle that makes this campaign distinctive
  within its category also makes it entirely inaccessible to a
  meaningful subset of visitors, with no fallback content at all — a
  real, structural cost this study can name specifically (§18), not
  speculate about.
Observed outcome: `Unknown` (no engagement/conversion data available).
Evidence: STRONG INFERENCE. Confidence: MEDIUM-HIGH.
```

## 25. Principles (Level 3)

1. **A personalized, explorable proof mechanism (choose your own
   scenario, see specific results) is more persuasive than a single
   aggregate claim**, because it lets each visitor find the specific
   evidence most relevant to their own concern rather than accepting a
   generic statistic on faith.
2. **A tactile, manipulable 3D representation of the actual product
   gives marketing a "show, don't tell" moment even when the real
   product can't be handed to the visitor directly** — a specific,
   transferable technique distinct from (but in the same family as)
   Huly's live-product-CTA principle.
3. **A hard technology gate with zero content fallback is a
   fundamentally different, riskier choice than progressive
   enhancement** — worth naming explicitly as a deliberate tradeoff
   (spectacle and engineering simplicity vs. total exclusion of
   unsupported visitors), not treated as an equivalent alternative to
   a graceful-degradation approach.
4. **Confirming a hover/interaction effect's likely mechanism (WebGL
   raycasting vs. CSS) is possible and valuable even when the DOM/CSS
   itself contains almost no relevant evidence** — searching for what
   ISN'T there (only 2 unrelated `:hover` rules in an 870KB bundle) is
   itself informative when paired with positive evidence for an
   alternative mechanism (raycast + setColor calls).
5. **A narrative structure that mirrors the product's own real-world
   process (here: actual seed-selection stages) is a distinctive
   storytelling strategy specific to process- or science-driven
   products** — not applicable to products with no comparable
   multi-stage real-world process to draw on.

---

## 26. Pattern Library

Given the severity of this study's evidence constraints, patterns are
promoted narrowly — only where the underlying mechanism is genuinely
confirmed, not for "text hover effects" or "graphics" in the abstract,
consistent with this skill's non-fabrication rule.

**1. Process-Demonstration Narrative Arc** (`patterns/storytelling/`)
— structuring a scroll/interactive narrative around an actual,
real-world multi-stage process the product went through (screening,
refinement, testing), rather than vignettes or a generic feature list,
for science- or process-driven products specifically.

**2. Personalized Condition/Scenario Proof Selector** (`patterns/
conversion/`) — an interactive selector letting a visitor choose a
scenario relevant to their own situation and see specific, sourced
results for it, as a stronger alternative to a single aggregate
performance claim.

No pattern is promoted for "text hover effects" specifically — this
study's evidence for that scope is a well-reasoned mechanism inference
(raycast + setColor), not a confirmed, reusable visual recipe; forcing
a pattern file here would overstate what was actually established.

## 27. False Friends

```text
## False Friend
Pattern: A hard WebGL-only gate with a static "unsupported browser"
  fallback, applied because a premium creative-studio reference does
  it.
Why it looks reusable: it simplifies engineering (no need to build and
  maintain a full non-WebGL fallback experience) and reads as
  confident, premium positioning.
Hidden dependency: it depends on the target audience being
  overwhelmingly likely to have WebGL-capable browsers/devices, and on
  the business being willing to accept total exclusion (not degraded
  access, total inaccessibility) for whoever doesn't.
Why blindly copying it fails: for a broader-reach, higher-stakes, or
  accessibility-obligated product/audience, showing zero content to
  any unsupported visitor is a much more severe failure mode than a
  degraded experience would be — the same pattern that's a reasonable
  engineering tradeoff for a premium campaign microsite can be a real
  business and compliance risk elsewhere.
Avoid when: the audience's device/browser capability can't be
  reasonably assumed, or when any accessibility/compliance obligation
  requires content to remain available regardless of technical
  capability.
```

## 28. Design Anti-Patterns

No site-specific anti-pattern with sufficient evidence was found this
session beyond the architectural risk already recorded as a False
Friend (§27) and discussed directly in §18/§22 — the honest constraint
is that this study's evidence simply doesn't extend far enough into
the site's actual execution to responsibly identify additional,
specific anti-patterns without guessing.

## 29. Failure Modes

- **Process-Demonstration Narrative Arc**, applied to a product with
  no genuine, real multi-stage process behind it, would read as a
  manufactured or padded structure rather than authentic transparency
  — the technique depends entirely on the process being real.
- **Personalized Condition/Scenario Proof Selector**, populated with
  thin or unsourced data per scenario, loses its entire credibility
  advantage over a simple aggregate claim — the technique's value is
  proportional to how specific and well-sourced each scenario's data
  actually is.

## 30. Contradictions Found / Pattern Comparison-Synthesis

No direct contradiction against existing `patterns/` entries. One
useful comparison worth recording: this reference's hard WebGL gate
with zero fallback stands in direct contrast to the Lusion study's
full-DOM-with-WebGL-enhancement approach — both are real, live
premium WebGL productions, but they made opposite choices on the
same underlying question (what happens when WebGL isn't available).
This is a genuinely informative contrast for `45-art-director`'s
Background Decision Stack and this library's broader WebGL-related
findings: even among comparable, high-craft productions, the
progressive-enhancement-vs-hard-gate decision is a real, consequential
fork, not a settled convention either way.

## 31. Decision Rules

- IF a product/claim has a genuine, real-world multi-stage process
  behind it (screening, testing, refinement), THEN structuring a
  narrative around that actual process is more credible than an
  invented or generic staged structure.
- IF a persuasive claim can be broken into scenario-specific variants
  a visitor can personally select, THEN a personalized selector with
  real, sourced data per scenario is more persuasive than one
  aggregate statistic.
- IF considering a hard technology gate (WebGL-only, no fallback),
  THEN weigh it specifically against the audience's assumed device/
  browser capability and any accessibility obligation — this is not a
  neutral engineering simplification, it's a real inclusion/exclusion
  tradeoff.
- IF an interactive color-change effect needs to apply to 3D/canvas-
  rendered content, THEN a raycasting-plus-material-color-change
  approach (not CSS) is the standard, appropriate technique.

## 32. Design Decision Graph

```text
PRODUCT NEED: make a rigorous, multi-stage agricultural science claim
  feel credible and engaging to a skeptical, high-stakes-purchase
  audience
     ↓
USER NEED: verify the product's performance claims against conditions
  relevant to the visitor's own situation, without wading through a
  dry technical datasheet
     ↓
DESIGN CONSTRAINT: needs to convey genuine rigor without becoming
  either dry or unbelievably vague
     ↓
DESIGN DECISION: build an interactive, personalized condition-testing
  simulator with real sourced statistics, plus a tactile 3D product-
  object interaction, delivered via a full custom WebGL production
     ↓
VISUAL/INTERACTION IMPLEMENTATION: Three.js + WebGL + custom shaders;
  a bespoke scroll-snap narrative sequence; a raycast-driven
  interactive layer; a hard WebGL gate with a static fallback for
  unsupported browsers
     ↓
EXPECTED USER EFFECT: the visitor personally explores evidence
  relevant to their own situation and handles a tactile representation
  of the actual product
     ↓
OBSERVED RESULT: `Unknown` — no engagement/conversion data available
     ↓
TRANSFERABILITY: ★★★☆☆ — context dependent; the process-demonstration
  narrative and personalized-scenario-proof patterns transfer well to
  any product with a genuine real-world process and scenario-specific
  claims; the hard-WebGL-gate architectural choice is a much narrower,
  higher-risk decision that needs its own explicit justification per
  product/audience (§27)
```

---

## 33. Reuse Matrix

```text
| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
| Process-Demonstration Narrative Arc | Science/process-driven products, B2B technical marketing | Confident, credible | High (when the process is real) | Products with no genuine multi-stage process | HIGH |
| Personalized Condition/Scenario Proof Selector | Any product with scenario-specific performance claims | Confident, data-grounded | High | Thin/unsourced per-scenario data | HIGH |
```

## 34. Context-Suitability Matrix

```text
                              Best | Good | Neutral | Avoid
Process-Demonstration Arc:    science/agtech/biotech, technical B2B
  products with a real R&D story — Best
                              general B2B SaaS with a genuine multi-
  step build/QA process — Good
                              consumer products with no real process
  story — Avoid
Personalized Scenario Selector: any product with real, scenario-
  specific data (performance-by-condition, ROI-by-use-case) — Best
                              products with only one generic claim to
  make — Avoid (no scenario variation to select from)
```

## 35. Similar Product Retrieval Tags

```text
agtech-marketing, webgl-campaign, three-js, process-demonstration,
personalized-proof, raycast-interaction, hard-webgl-gate,
scientific-storytelling, resn-production, b2b-agricultural
```

---

## 36. Category Transfer Rules

```text
### Science/Process-Driven Products (agtech, biotech, industrial,
    manufacturing)
Useful: both promoted patterns transfer natively — this is exactly
  their home category.

### Developer SaaS, Dev Tooling, B2B SaaS (general)
Useful: the personalized-scenario-proof selector transfers directly
  (e.g. "select your use case, see relevant performance data"); the
  hard-gate-vs-progressive-enhancement decision framework (§27, §30)
  applies to any product considering a similarly demanding technical
  requirement.
Should not transfer unchanged: the process-demonstration arc, unless
  the product has a genuinely comparable real-world multi-stage
  process to narrate.

### Consumer SaaS, D2C
Less directly applicable — the scientific, statistics-forward register
  is a poor fit for most consumer registers; the personalized-selector
  mechanism could still transfer if genuine scenario-specific value
  exists (e.g. "select your skin type," "select your room size").

### Creative Agencies, Portfolios
The hard-WebGL-gate architectural question (§27, §30) is directly
  relevant when deciding how to build any WebGL-forward showcase piece
  — compare directly against this library's Lusion study's opposite
  choice.
```

---

## 37. What Should NOT Be Learned, and What Must Not Be Copied

**Superficial/wrong lessons someone might draw, corrected:**

- Wrong: "A hard WebGL gate with no fallback is just how premium WebGL
  sites work." → Corrected: it's one of (at least) two real
  architectural choices — Lusion's own study in this library shows a
  full-DOM-fallback alternative from a comparably premium production;
  the choice needs its own justification per product/audience (§27).
- Wrong: "This confirms exactly what the text hover-color effect looks
  like." → Corrected: this study confirms a likely *mechanism*
  (raycast + setColor) with real evidence and explicitly does not know
  the effect's colors, timing, or visual feel.
- Wrong: "A personalized scenario selector works for any product." →
  Corrected: it requires genuine, real, scenario-specific data behind
  each option — without that, it's an empty interactive shell (§29).

**The Non-Copying Rule, applied to this study:** nothing here should
be read as license to copy this campaign's exact statistics, its
specific condition-selector content, its color values, or any assumed
(not observed) visual/animation behavior. What's reusable is the
*mechanism* — narrating a real multi-stage process, offering
personalized scenario-specific proof, and weighing a hard-technology-
gate decision deliberately — adapted to a different product's own
real process, data, and audience capability assumptions.

## 38. Weaknesses & Critique

The most honest, evidence-backed critique available: the hard WebGL
gate with zero content fallback (§18, §22, §27) is a real, structural
risk this study can name with confidence, even without seeing the
rendered experience — any visitor without WebGL support is shown
literally nothing about the product's actual claims, a materially more
severe failure mode than this library's other WebGL-forward study
(Lusion) presents. Whether this tradeoff was a deliberate, accepted
business decision (a premium campaign targeting a modern-browser
audience) or an oversight cannot be determined from available
evidence, and this study does not assume either.

## 39. Final Design Intelligence Summary

```text
P0 — foundational
1. Structure a process/science-driven product's narrative around its
   actual real-world multi-stage process, not an invented structure.
2. Offer personalized, scenario-specific proof (with real, sourced
   data per scenario) rather than a single aggregate claim, wherever
   the underlying data supports it.
3. Treat a hard technology gate (WebGL-only, no fallback) as a
   deliberate, weighed tradeoff against audience capability and any
   accessibility obligation — never a default.

P1 — highly reusable
4. A tactile, manipulable 3D representation of the actual product
   gives marketing a genuine "show, don't tell" moment.
5. For interactive color-change effects on 3D/canvas content, use
   raycasting plus material-color changes, not CSS `:hover`.
6. When almost no conventional DOM/CSS evidence is available, a
   compiled JS bundle's embedded CSS strings and un-obfuscated UI-copy
   literals can still yield real, citable narrative and design-system
   evidence — a methodology worth applying to any future similarly
   opaque site.

P2 — situational
7. Enforcing a specific device orientation for a 3D/WebGL experience,
   when the experience genuinely requires a predictable viewport
   aspect ratio.
8. A two-family color palette (naturalistic base + vivid accent) for
   any product needing to contrast "natural/organic" and "scientific/
   data" registers simultaneously.

P3 — this-instance-specific, do not generalize
9. The specific statistics, condition-selector content, and color
   values; any assumed visual/animation behavior never actually
   observed.
```

**The 5 patterns worth remembering:** the process-demonstration
narrative arc; the personalized condition/scenario proof selector; a
tactile 3D product-object interaction; raycast-driven color changes
for 3D/canvas hover effects; weighing a hard technology gate
deliberately rather than defaulting to it.

**The 5 patterns that should never become defaults:** a hard WebGL
gate with zero fallback, applied without weighing audience capability;
a personalized selector populated with thin or unsourced data; a
manufactured "process narrative" for a product with no real process
behind it; assuming a confirmed technology/mechanism implies confirmed
visual behavior; treating a premium creative-studio's architectural
choice as a settled convention rather than one of several real options.

**The 5 strongest UX lessons:** personalized, scenario-specific proof
outperforms a single aggregate claim when real data supports it; a
tactile product interaction can substitute for handling the real
product; a hard technology gate is a real inclusion/exclusion decision
that deserves explicit justification, not silent default; enforcing
device orientation is a legitimate, real UX constraint for viewport-
sensitive 3D experiences, not an oversight by default; even a
severely evidence-constrained study can responsibly answer a "does
this exist" question (the text-hover-color mechanism) with real
confidence while explicitly declining to answer an "what does it look
like" question it has no evidence for.

**The 5 strongest visual lessons:** a two-family color palette
(naturalistic + vivid accent) can carry a "nature meets science"
brand duality on its own, independent of layout; real hex values
embedded directly in a JS bundle are just as citable as values from a
conventional CSS file, once located; the near-total absence of CSS
`:hover` rules in a large bundle is itself informative when paired
with confirmed alternative-mechanism evidence (raycasting); a
compiled JS bundle can contain an entire application's CSS as inlined
string literals, a genuinely useful evidence source this library
hadn't previously needed to rely on; searching systematically for what
ISN'T present (GSAP, Lenis, color-based hover rules) is as valuable a
research step as confirming what is.

**The 5 strongest motion lessons:** Three.js + WebGL + real compiled
shaders is confirmable via the same string-fingerprint method
validated in this library's Lusion study, now successfully applied a
second time; raycasting combined with `setColor` calls is strong,
specific, checkable evidence for a JS/WebGL-driven (not CSS-driven)
interactive color-change mechanism; a bespoke, non-library scroll-snap
system is identifiable via its own error-handling strings even without
a recognizable library fingerprint to search for; this study's
central, disciplined finding is the clean separation between
"mechanism confirmed" (raycast/setColor exist) and "behavior confirmed"
(exact colors/timing), never conflated; enforced device-orientation
requirements are a real, checkable mobile-motion/interaction
consideration for viewport-sensitive 3D work.

**The 5 strongest storytelling lessons:** narrating an actual real-
world multi-stage process is a distinctive, credible storytelling
strategy specific to science/process-driven products; letting a
visitor personally select a relevant scenario and see sourced results
is more persuasive than a single generic claim; a tactile 3D product
interaction can serve as a narrative's climax/reveal moment; this
reference's process-demonstration arc is a genuinely different
narrative shape from every other scroll-storytelling study in this
library (vignette-based, stage-labeled, or spatial-interlude-based) —
worth recognizing process-demonstration as its own distinct narrative
category going forward; even severely limited textual evidence (short
UI-copy strings alone) can reconstruct a coherent, well-evidenced
narrative arc when read carefully and systematically.

**The 5 biggest implementation risks (for a team borrowing these
patterns):** adopting a hard WebGL gate without weighing audience
capability or accessibility obligations; building a personalized
scenario selector without real, sourced data behind every option;
manufacturing a "process narrative" for a product with no genuine
process to tell; assuming a raycast-based interactive color system
without ensuring an equivalent, accessible interaction path exists for
non-pointer input; treating this study's mechanism-only findings (for
color/hover effects) as if they were confirmed visual specifications.

**Categories where this reference is most useful:** science/process-
driven B2B products (agtech, biotech, industrial) wanting a credible,
interactive proof strategy; any team weighing a hard-technology-gate
architectural decision, with this library's Lusion study as a direct
comparison point; teams needing a validated example of reconstructing
design intelligence from a JS bundle when no conventional DOM/CSS is
available at all.

**Categories where this reference should NOT influence the design:**
any product needing broad accessibility/device-capability guarantees
(the hard-gate architecture is a poor default there); products with no
genuine real-world multi-stage process to narrate; any context where
this study's unconfirmed visual/color/timing details might be mistaken
for established fact.

## 40. Scores

```text
Originality: 7/10 — the process-demonstration narrative and the
  personalized condition-selector are both genuinely distinctive
  within this library's research, on the strength of confirmed
  structural/content evidence.
Storytelling: 7/10 — the strongest-evidenced section of this study; a
  genuine, coherent, well-reasoned narrative arc distinct from every
  other reference in this library.
Hierarchy: `Unknown` — not assessable without rendering.
Typography: `Unknown` — no evidence recovered this session.
Motion: `Unknown` — technology confirmed with high confidence
  (Three.js/WebGL/shaders), but zero live behavior evidence; scoring
  would fabricate confidence this study doesn't have.
Responsive Craft: `Unknown` — only a device-orientation-lock signal
  confirmed, not enough for a full picture.
Accessibility: 2/10 — scored deliberately low, not left `Unknown`,
  because this is the one axis where this study has strong, direct,
  structural evidence of a real, severe limitation (a hard WebGL gate
  with zero content fallback, §18) rather than simply missing
  evidence.
Performance: `Unknown` — no measurement taken.
Conversion: `Unknown` — a reasonable, dual-path conversion structure
  per available evidence, no behavioral data to score against.
Overall: `Unknown` — the combination of genuinely strong,
  well-evidenced storytelling/proof-mechanism findings and a
  confirmed, severe accessibility gap makes a single overall number
  misleading; this study's honest output is two separable
  conclusions (strong narrative craft; real structural accessibility
  risk) rather than one averaged score.
```

---

## 41. Design Intelligence Record

```text
## Design Intelligence Record

Source: Pioneer "Corn Revolution" (built by Resn),
  https://cornrevolution.resn.global/, studied 2026-08-08

Category: Primary — agricultural biotechnology / seed science brand
  campaign. Secondary — premium WebGL brand-campaign production.

Product DNA summary: A B2B agricultural science campaign whose
  narrative directly mirrors its own product's real-world multi-stage
  process (genetic screening → breeding refinement → field testing),
  reinforced by a personalized, sourced-statistics condition selector
  (Wind/Drought/Disease) and a tactile, draggable/spinnable 3D product
  object — all delivered through a confirmed Three.js/WebGL/custom-
  shader production gated by a hard WebGL requirement with zero
  content fallback for unsupported browsers, a real, structural
  accessibility risk this study can name with confidence even without
  rendering access.

Category conventions followed: a staged narrative building to a
  product reveal; a dual-path (low + high commitment) conversion
  close.

Category deviations: the depth of interactive/WebGL production
  investment is a significant departure from typical agricultural-
  industry marketing norms.

Differentiation opportunities: apply the process-demonstration
  narrative arc to any product with a genuine real-world multi-stage
  process; apply the personalized condition/scenario proof selector to
  any product with real, scenario-specific data; weigh the hard-
  WebGL-gate decision explicitly against this library's Lusion study's
  opposite (progressive-enhancement) choice before adopting either as
  a default.

Reuse Matrix: see §33 above (2 rows).

Retrieval tags: agtech-marketing, webgl-campaign, three-js,
  process-demonstration, personalized-proof, raycast-interaction,
  hard-webgl-gate, scientific-storytelling, resn-production,
  b2b-agricultural

Patterns promoted to patterns/:
  patterns/storytelling/process-demonstration-narrative-arc.md (HIGH)
  patterns/conversion/personalized-scenario-proof-selector.md (HIGH)

False friends: a hard WebGL gate with zero content fallback, adopted
  without weighing audience device/browser capability or accessibility
  obligations.

Anti-patterns to avoid: none promoted with sufficient evidence this
  study — see §28.

What NOT to copy: the specific statistics, condition-selector content,
  color values, or any assumed (never observed) visual/animation
  behavior — including the specific text-hover-color effect, whose
  mechanism (not appearance) is the only thing this study could
  confirm.

Future Reference guidance: when a future request involves a science/
  process-driven B2B product needing a credible, interactive proof
  strategy, or a team weighing a hard-technology-gate architectural
  decision — consider these two patterns and the direct Lusion-study
  comparison, adapted to the target product's own real process, data,
  and audience capability assumptions, per the Future Reference /
  Future Recommendation Protocol in `39-website-case-study` §7.
```
