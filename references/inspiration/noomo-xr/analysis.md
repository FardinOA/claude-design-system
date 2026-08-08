# Design Reference Study — Noomo "The Future of Extended Reality"

## Reference

A standalone scroll-storytelling microsite by Noomo, a real digital
design agency, imagining a near-future shaped by extended reality
(MR/VR/AR). See `reference.md` for full Observation Capability detail
— this study benefited from an unusually strong evidence source:
Webflow's native Interactions system exposes every animated element's
exact pre-animation state as fallback CSS, plus several bespoke,
human-written (non-minified) inline scripts were readable directly.
Site copy is paraphrased throughout, not quoted at length.

---

## 1. Executive Summary

This site's central structural device, confirmed directly from
source, is a **numbered "seconds" narrative sequence** — CSS/DOM
evidence confirms distinct sections literally named `2sec` through
`10sec` (nine stages), each a self-contained speculative vignette
about a moment in an XR-augmented future (a person waking up, social
interactions augmented by an XR overlay, dodging immersive
advertisements, reconnecting with strangers via shared-interest
displays). This is scroll-driven storytelling built around a literal
narrative clock, not a generic "Hero → Features → CTA" structure. Two
specific implementation techniques stand out, both fully
reconstructible from source: a hand-rolled JavaScript system that
continuously syncs a CSS `mask-size`/`mask-position` to a *different*
element's live bounding box (used, per one confirmed
`IntersectionObserver`-triggered sequence, to reveal AR "glasses"
transforming a cityscape) — a bespoke masking technique, not a library
default — and a card-hover interaction family (`._10sec-heart`/
`._10sec-heart-hover`) mimicking a social-media "like" heart crossfade,
consistent with several sections' social-app-simulation content. This
study also confirms the site deliberately **locks scroll for three
seconds** at load (an inline script explicitly removes a `no-scroll`
class after a 3-second timeout) — a real, notable, double-edged UX
choice worth naming directly rather than treating as an unqualified
positive.

---

## 2. Observation Capability

Summarized from `reference.md`: raw `curl`+`grep`/`python` extraction
of HTML, compiled CSS, and — unusually valuable for this study —
Webflow's IX2 graceful-degradation fallback CSS (exact pre-animation
states for all 434 interaction-linked elements) plus several readable,
non-minified inline JavaScript blocks. No screenshots, no rendering,
no interaction, no scrolling. Every finding below is OBSERVED /
SOURCE-DERIVED / INFERRED / `Unknown`.

---

## 3. Product & Business Context

```text
Product: "The Future of Extended Reality," a self-initiated
  scroll-storytelling showcase microsite by Noomo (a design agency),
  not a client product or commerce site.
Category: creative-agency showcase / editorial scroll-narrative piece
  — the same broad category as this library's Lusion study (portfolio-
  as-proof), though executed as a single standalone conceptual piece
  rather than a portfolio/services homepage.
Primary audience: prospective clients and the design/creative-
  technology community evaluating Noomo's storytelling and interaction
  craft.
Business model: agency services (inferred — the footer credits "Noomo
  agency" and links to a contact form/social profiles; no direct
  commerce or SaaS signals were found).
Primary conversion: a "get in touch" contact form, framed playfully
  (paraphrase: visitors are told they're "lucky" to have found the
  right team and invited to reach out).
Product maturity: a polished, fully custom-built (non-template)
  Webflow site with bespoke JavaScript beyond Webflow's native
  capabilities (the mask-sync scripts, §13) — a genuine, non-trivial
  engineering investment for what is fundamentally a marketing/
  portfolio piece.
Competitive category: creative/interactive-agency showcase, adjacent
  to (but distinct in medium from) Lusion's WebGL-based approach —
  this is the second reference in this library demonstrating that
  "craft-as-proof" portfolio strategy, via a different technical
  route (Webflow + custom JS vs. Three.js/WebGL).
Register: speculative, editorial, slightly wry — the copy poses
  direct questions to the reader (paraphrase: asking whether reality
  is still "real") and walks through specific, relatable future
  scenarios (forgetting a birthday, escaping ads, meeting strangers)
  rather than making abstract claims about XR technology.
Evidence: OBSERVED (page copy, footer credit, JS/CSS structure).
Confidence: HIGH on structure and register; MEDIUM on business-model
  specifics (inferred from context, not stated explicitly as a service
  offering on this specific microsite).
```

---

## 4. Product DNA

```text
Product category: creative-agency showcase / editorial scroll-
  narrative.
Audience: prospective agency clients, creative-technology peers.
Business model: agency services (inferred).
Primary conversion goal: contact-form submission.
User intent: be entertained/provoked by a speculative narrative while
  implicitly evaluating the agency's storytelling and technical craft.
Emotional register: speculative, playful-but-thoughtful, slightly wry
  — confirmed by section headings posing direct, sometimes irreverent
  questions and framing devices (a "cocktail composition"-style
  breakdown of MR, playful async-social vignettes) rather than a
  formal technology-explainer tone.
Brand personality: confident, conceptually driven, technically
  substantiated (real custom JS beyond template defaults).
Trust strategy: craft itself — no client logos, testimonials, or
  stats were found; consistent with this library's Lusion finding that
  portfolio-as-proof categories can appropriately minimize
  conventional trust signals (§22).
Differentiation strategy: a genuinely structured narrative device (the
  numbered-seconds sequence) rather than a generic "explore our
  services" scroll — the site argues its craft by demonstrating a
  specific storytelling structure, not by listing service categories.
Information density: moderate-to-high text (explanatory MR/VR/AR
  sections plus nine narrative vignettes), high implied interactive
  density (masked reveals, card interactions, a preloader counter).
Content strategy: alternates between short explanatory sections
  (defining MR, VR, AR distinctly) and speculative narrative vignettes
  — a deliberate two-mode structure (teach, then imagine).
Visual personality: pairs a retro "VCR OSD"-style monospace display
  font (`Vcr Osd Mono 1`, confirmed via `@font-face`/font-family
  declarations — literally mimicking an on-screen timestamp/counter
  aesthetic) with Raleway for body text — a specific, on-theme
  typographic choice given the site's numbered-seconds narrative
  device (§13).
Motion personality: a confirmed, wide animation vocabulary — opacity
  fades (111 elements start at `opacity:0`), horizontal slide-ins
  (elements starting at translateX offsets from roughly -75vw to
  +20vw), width-reveals (36 elements start at 0 width), and
  show/hide toggles (78 elements start at `display:none`) — with
  scale and rotation confirmed *not* used as animation dimensions
  anywhere (`scale3d` and `rotateZ` values are inert/unchanged across
  every one of 184 and 168 checked instances respectively) — a
  deliberate, consistent restriction to fade/slide/width/visibility as
  the site's motion vocabulary, not an oversight.
Interaction personality: a bespoke mask-sync system (§13); a heart-
  icon hover crossfade; a "claps" reaction overlay; a scroll-lock at
  page load (§13); a percentage-counting preloader.
Conversion strategy: a single, playfully-framed contact CTA.
Evidence: mixed OBSERVED/SOURCE-DERIVED. Confidence: HIGH on
  structure, copy themes, and confirmed animation vocabulary; MEDIUM
  on exact interactive purpose where inline scripts didn't fully
  disambiguate intent.
```

**What makes this feel like *this* piece rather than a generic
"future tech" explainer?** The numbered-seconds structural device
(§13) — literally counting through a narrative in real-time units — is
a specific, unusual, well-executed storytelling mechanic that directly
reinforces the piece's own subject matter (time, presence, and
augmented perception), reinforced by a VCR-timestamp-styled display
font. Form and content are directly aligned, not just thematically
adjacent.

---

## 5. Category Context

```text
Primary category: creative-agency showcase, editorial scroll-narrative
  microsite.
Secondary categories: XR/immersive-technology thought-leadership
  content, interactive storytelling.
```

**Category conventions followed:** a scroll-driven narrative sequence,
short explanatory sections building toward speculative content, a
closing contact CTA — all reasonably conventional for an agency
showcase piece.

**Category deviations:** the literal numbered-seconds structural
device (§13) is a genuine, specific deviation from a generic scroll-
reveal approach — most scroll-storytelling sites in this library
(Lusion, MANA Yerba Maté) use section-based or stage-based sequencing
without an explicit, visible time-counting frame; this one makes the
passage of time itself part of the narrative UI.

**Differentiation opportunities for another product in this category:**
the numbered/labeled-sequence device (here, seconds; transferable as
any meaningful counting frame — steps, distances, dates) is directly
applicable to any scroll-narrative wanting to reinforce a temporal or
sequential theme through its own structural framing, not just its
content.

---

## 6. Experience Map

```text
Entry → a percentage-counting preloader (0→100, confirmed via a
  PureCounter config targeting a `.preloader-num` element) before the
  page becomes interactive; scroll is locked for the first 3 seconds
  (§13).
First impression → hero: "The Future of Extended Reality," framed with
  a bracketed tagline device (paraphrase: "where innovations meet the
  future") and a "discover" scroll prompt.
Orientation → a direct, provocative framing question about the nature
  of reality, leading into distinct explanatory sections for Mixed
  Reality, Virtual Reality, and Augmented Reality — each given its own
  short definition plus a couple of real-world application examples
  (gaming, education, healthcare, advertising).
Narrative core → the numbered "seconds" sequence (§13): nine vignettes
  imagining specific future-day moments (personal digital environments,
  social-context awareness, ad-avoidance, cross-introvert/extravert
  connection, never forgetting a birthday), each its own scroll stage
  with dedicated interactive/visual treatment.
Conversion → a closing, playfully-framed contact section ("test your
  luck and drop us a message") + a contact form with an interest-
  category selector (immersive experiences, 3D websites, AR
  experiences, branding, other).
Post-click experience → a confirmation message (paraphrase:
  acknowledging receipt, promising a reply) — the form also reloads
  the page 3 seconds after submission (§13, §19).
```
Evidence: OBSERVED (page-copy and structure extraction). Confidence:
HIGH on structure/order; live preloader/scroll-lock/reveal behavior
not witnessed, structurally confirmed only.

## 7. Experience Arc

This is the first reference in this library whose structural arc is
**explicitly literalized as a countdown/count-up device** rather than
an implicit narrative shape — the "seconds" labeling (2sec through
10sec) *is* the Experience Arc, made visible as part of the site's own
interface rather than left as an underlying, unstated structure. This
is worth naming as a distinct pattern from every other study's arc
analysis: most references required inferring stages from content and
section boundaries; this one states its own stages directly in its
markup and (very likely, per the VCR-styled monospace font) its visual
design.

---

## 8. Emotional Register

```text
serious ↔ playful: balanced — serious, direct explanatory content
  (MR/VR/AR definitions) alongside a playful, sometimes wry narrative
  voice (the "test your luck" contact framing, an emoji-inclusive
  confirmation message).
quiet ↔ loud: `Unknown` visually; textually direct and confident
  rather than either quiet or loud.
premium ↔ accessible: premium-leaning — a fully custom (non-template)
  build with bespoke JS, positioned as agency thought-leadership/
  showcase content rather than a mass-market product page.
warm ↔ clinical: warm in its speculative-future vignettes (birthdays,
  social connection), more clinical/explanatory in its MR/VR/AR
  definition sections — a deliberate two-register split matching the
  site's two-mode content strategy (§4).
editorial ↔ functional: editorial — this is closer to a designed essay
  than a conventional marketing page.
traditional ↔ experimental: experimental, on the strength of the
  numbered-seconds structural device and the confirmed bespoke mask-
  sync JavaScript.
minimal ↔ expressive: expressive in structure and interaction variety
  (masks, card reveals, a preloader counter), `Unknown` in rendered
  visual density.
trustworthy ↔ energetic: energetic/speculative, consistent with its
  subject matter (imagining a transformed future).
crafted ↔ technical: both — hand-rolled JavaScript (not library
  defaults) for a specific visual technique (§13) is real, confirmed
  technical craft in service of a conceptual, editorial idea.
```
Evidence: OBSERVED (copy, fonts, confirmed JS). Confidence: MEDIUM-HIGH
on copy-driven axes; LOW on anything requiring rendered visual
confirmation.

---

## 9. Information Architecture

```text
Entry → Preloader (0-100% counter, 3-second scroll lock)
   ↓
Hero → provocative framing question
   ↓
Explanatory section → MR / VR / AR, each defined + application examples
   ↓
Numbered narrative sequence → 2sec through 10sec (9 vignettes)
   ↓
Closing CTA → playful contact framing + form (with interest-category
  selector) + confirmation state
```
A conventional single-page scroll structure at the macro level, made
distinctive by the labeled, time-counting narrative core (§7) rather
than by IA novelty.

## 10. Section-by-Section Design Anatomy

```text
1. Preloader — Purpose: bridge the load-to-interactive gap with a
   visible progress signal, and (per the confirmed 3-second scroll
   lock) enforce a minimum "watch this" moment before the visitor can
   skip ahead. Content: a 0→100 percentage counter (PureCounter,
   1-second animation). Role: orientation, pacing control. Evidence:
   OBSERVED (JS config + copy string "loading").

2. Hero — Purpose: state the piece's premise directly. Content: "The
   Future of Extended Reality" + a bracketed tagline + a "discover"
   scroll prompt. Role: orientation. Evidence: OBSERVED.

3. Explanatory MR/VR/AR sections — Purpose: establish shared
   vocabulary before the speculative narrative begins, so the later
   vignettes land with technical grounding. Content: three short
   definitions (Mixed/Virtual/Augmented Reality), each with 2-3
   real-world application examples. Role: education. Evidence:
   OBSERVED.

4. Numbered "seconds" narrative sequence (2sec-10sec) — Purpose: walk
   the visitor through specific, relatable future-day moments shaped
   by XR, each with its own interactive/visual treatment. Content
   (paraphrased, not quoted at length): a personal-digital-environment
   vignette (glasses transforming a cityscape, §13's mask-sync
   technique); a social-context-awareness vignette (profile/interest-
   card content, `_6sec-card-*` classes); an ad-avoidance vignette; a
   cross-personality-type social-connection vignette; a never-forget-
   a-birthday vignette. Role: demonstration, differentiation,
   emotional engagement. Full technical reconstruction: §13, §16.
   Evidence: OBSERVED (structure); exact visual execution `Unknown`.

5. Closing CTA + contact form — Purpose: convert. Content: a playful
   "test your luck" framing, a form with name/contact/interest-
   category fields (immersive experiences, 3D websites, AR
   experiences, branding, other), a confirmation message on submit.
   Role: conversion. Evidence: OBSERVED.
```

## 11. Transition Intelligence

Section-to-section transitions could not be observed live. The
numbered-seconds device itself functions as a transition signal at
each stage boundary — each section's label (2sec, 3sec, etc.) is
itself an explicit "we've moved to a new moment" cue, independent of
whatever visual transition accompanies it. This is structurally
similar in spirit to the Lusion study's black/white background-
alternation chapter signal, but implemented through explicit numeric
labeling rather than a color-contrast device.

---

## 12. Storytelling & Narrative Arc

The numbered-seconds structure is this site's central storytelling
achievement, and it maps cleanly onto `22-scroll-storytelling`'s
narrative-sequencing vocabulary: each stage is a bounded, self-
contained vignette (not a continuous single scene), sequenced to build
a cumulative picture of an XR-augmented day/life rather than a single
continuous demonstration. The explanatory MR/VR/AR sections that
precede it function as a deliberate grounding device — establishing
shared vocabulary so the subsequent speculative vignettes don't have
to re-explain the underlying technology each time, a legitimate,
well-evidenced structural choice (teach, then imagine) distinct from
either straight explanation or straight speculation alone.

## 13. Visual Design & Design System Extraction — including Scroll Storytelling, Masking, and Card-Interaction Deep-Dives

```text
## Typography
**Vcr Osd Mono 1** — a retro, VCR-on-screen-display-styled monospace
  typeface (confirmed via direct `font-family` declarations) — a
  specific, on-theme choice given the site's numbered-seconds/
  timestamp-driven narrative device, almost certainly used for the
  "2sec"-"10sec" stage labels themselves, evoking an old camcorder's
  running time display. Paired with **Raleway** for body text
  (confirmed via the `WebFont.load` Google Fonts call) — a clean,
  contemporary geometric sans, providing legibility contrast against
  the display font's deliberately retro character.

## Texture — confirmed film-grain background technique
A confirmed, precisely-configured call to the `grained` library
  (OBSERVED, read directly from an inline script):
```

```js
grained("#grain", {
  animate: true, patternWidth: 317, patternHeight: 340,
  grainOpacity: 0.08, grainDensity: 1, grainWidth: 1, grainHeight: 1
});
```

```text
Applied to an element with `id="grain"`, `animate:true` (the grain
  pattern shifts/regenerates over time, not a static overlay), with a
  low, subtle opacity (0.08) — a deliberate, tuned atmospheric texture
  layer, not a heavy stylistic effect. This is directly comparable to
  `45-art-director` §3's Background Decision Stack "Texture" layer
  (fine noise/grain option), here with exact, sourced parameter
  values.

## THE MASK-SYNC SYSTEM — bespoke JavaScript technique (a genuinely
## distinctive finding)

Three near-identical, hand-written (non-minified, with Ukrainian-
  language developer comments) inline scripts were found directly in
  source, each performing the same core operation: continuously
  reading a *reference* element's `getBoundingClientRect()` (width,
  height, and position), then applying those exact values as
  `mask-size` and `mask-position` on a *separate, different* element.
  Each script re-runs the sync on page load, on any `style`-attribute
  mutation to the reference element (via `MutationObserver`), and on a
  1-second interval as a fallback. Reconstructed purpose (STRONG
  INFERENCE, not fully confirmed without rendering): this technique
  keeps a CSS mask perfectly aligned to a moving or resizing reference
  element — most plausibly used to create a "window" or "lens" effect,
  where one visual layer is only revealed through a shape/position
  defined by a completely different, independently-animated element
  (for example, a pair of AR glasses whose lenses act as a live-synced
  "reveal window" onto an alternate version of the scene behind them —
  consistent with the separately-confirmed `mob-buildings`/
  `mob-5sec-glasses` mobile animation, below).

One additional, separately confirmed mobile-specific sequence
  (OBSERVED, read directly from an inline script): an
  `IntersectionObserver` watches a `.mob-buildings` element; once 50%
  visible, after a 0.5-second delay, it adds `mask-animate` and
  `glasses-animate` classes to a mask element and a
  `.mob-5sec-glasses` element respectively — direct, textual
  confirmation that a "glasses revealing a transformed building/
  cityscape" moment is a real, deliberately-built scroll-triggered
  sequence (matching the "5sec" stage in the numbered narrative,
  §10.4), not a guess about the site's likely content.

**What this session cannot confirm:** the exact visual shape/content
  of the mask reveal, its timing/easing once triggered, or how it
  looks assembled together on desktop (only the mobile-specific
  trigger script was found explicitly; a desktop equivalent likely
  exists in the compiled JS but wasn't traced through it this
  session).

## THE CARD / SOCIAL-INTERACTION LAYER

A family of classes (`._6sec-card-bg`, `._6sec-card-cities`,
  `._6sec-card-gender`, `._6sec-card-headphones`, `._6sec-card-name`,
  `._6sec-card-year`, `._6sec-card-pic1`, `._6sec-card-pic2`,
  `._6sec-card-fb`/`-inst`/`-tw`) confirms a **profile/persona card
  component** — displaying a name, year, two profile images, apparent
  interest/demographic fields (cities, gender, headphones — likely
  representing shared-interest data an XR device might surface about
  a nearby stranger, consistent with the "6sec" vignette's likely
  social-connection theme, §10.4) and social-platform icon links.

A separate, confirmed hover interaction (OBSERVED, direct CSS):
```

```css
._10sec-heart:hover{opacity:0}
._10sec-heart-hover:hover{opacity:1}
```

```text
Two stacked heart-icon elements crossfade on hover — the base heart
  fades out, a "hover" variant heart fades in — the same visual
  pattern as a social-media "like" button's tap/press feedback
  (comparable to Instagram's double-tap heart animation). A
  `.claps-wrapper` element (full-viewport, high z-index, `display:none`
  by default) further suggests a "claps" reaction overlay similar to
  Medium's clap feature — together, strong, specific evidence that (at
  minimum) the "10sec" vignette simulates a social-media/content-
  reaction interaction as part of its narrative point.

## Components
The mask-sync reveal system (above); the profile/persona card (above);
  the heart/claps reaction interaction (above); the percentage
  preloader; the contact form with an interest-category selector.
```

## 14. Components

Covered inline within §13 above for the three requested/discovered
deep-dive areas, consistent with this library's approach for focused
technical investigations.

## 15. Responsive & Mobile Intelligence

```text
Desktop: base structure and IX2 fallback states confirmed via source.
Tablet/Mobile: extensive `mob-`-prefixed classes confirmed present
  throughout (`.mob-6sec-card-bg`, `.mob-buildings`,
  `.mob-5sec-glasses`, `.mob-mask`) — genuine, deliberate parallel
  mobile-specific markup, not just responsive CSS resizing of the same
  elements. A dedicated, separately-triggered mobile animation
  sequence (the `IntersectionObserver`-driven glasses/buildings reveal,
  §13) confirms real mobile-specific interaction design, not a
  scaled-down desktop experience. This is among the strongest
  responsive-adaptation confirmations in this library to date.
```

## 16. Motion Intelligence

```text
IMPLEMENTED MOTION, CSS-fallback-confirmed (structure/starting-state
  only): opacity fades (111 elements), horizontal slide-ins (elements
  starting at translateX offsets from roughly -75vw to +20vw and
  several pixel-based offsets), width-reveals (36 elements starting at
  0 width), and show/hide toggles (78 elements starting at
  `display:none`) — all read directly from Webflow's IX2 graceful-
  degradation CSS. Confirmed NOT used: scale animation (`scale3d`
  values inert across 184 checked instances) and rotation
  (`rotateZ` inert across 168 checked instances) — a genuine, source-
  confirmed negative finding, not an absence of search. Confidence:
  HIGH on vocabulary; `Unknown` on live timing/easing/trigger sequence
  (stored in Webflow's compiled interaction JS, not decoded this
  session).
IMPLEMENTED MOTION, JS-confirmed: the mask-sync system (§13) — real,
  continuously-running JavaScript (on load, on mutation, and on a
  1-second interval), confirmed via direct code inspection, not
  inferred from a library fingerprint. Confidence: HIGH that this
  mechanism exists and runs continuously; `Unknown` on its exact
  visual effect.
IMPLEMENTED MOTION, JS-confirmed: an `IntersectionObserver`-triggered
  mobile sequence (§13) — 50% visibility threshold, 0.5s delay, class-
  toggle-driven. Confidence: HIGH.
IMPLEMENTED MOTION, CSS-confirmed: the heart-icon hover crossfade
  (§13). Confidence: HIGH on structure; `Unknown` on transition timing
  (no explicit `transition` duration was captured for this specific
  rule in this session's extraction).
IMPLEMENTED MOTION/interaction, JS-confirmed: a 3-second scroll lock at
  page load (`document.body.classList.remove('no-scroll')` inside a
  3000ms `setTimeout`) — a real, deliberate pacing-control mechanism,
  not an animation per se, but a directly relevant motion/interaction-
  pacing finding. Confidence: HIGH.
OBSERVED MOTION: none — no live rendering available this session.
UNKNOWN MOTION: exact timing/easing for any of the above; the mask
  reveal's actual visual content/shape; whether a desktop equivalent
  of the mobile-specific glasses/buildings sequence exists and how it
  differs.
```
This study's Motion Intelligence section is unusually well-evidenced
for a site with no confirmed third-party scroll-animation library
(no GSAP/ScrollTrigger/Lenis fingerprint was searched for or found
this session; Webflow's own native IX2 system plus hand-rolled
JavaScript appear to carry the full motion implementation) —
demonstrating that a well-instrumented site (Webflow's graceful-
degradation CSS, non-minified inline scripts) can be highly
reconstructible even without a recognizable named animation-library
fingerprint to search for.

## 17. Product UI as Marketing

Not directly applicable in the SaaS sense — this is an agency showcase
piece, not a product demo. Its closest analogue is the numbered-
seconds narrative device itself: the site's own storytelling
*structure* is the demonstration of craft, in the same way Lusion's
work-grid or MANA Yerba Maté's scroll-steps sequence each function as
their site's central proof mechanism, each through a different
technique.

## 18. Accessibility

```text
Notable, specific concern: a confirmed 3-second forced scroll lock at
  page load (§13, §16) — while framed as a pacing/reveal device, this
  is a real, deliberate friction point for any visitor wanting to skip
  ahead, including users relying on assistive technology who may find
  an enforced wait before interaction particularly frustrating. This
  is reported as a factual, evidenced design decision with a real
  accessibility tradeoff, not an unqualified positive or negative.
Unconfirmed: `prefers-reduced-motion` handling was not found in this
  session's search of the compiled CSS — the same specific gap this
  library has now checked for across most motion-heavy references;
  absence of evidence isn't proof of absence, reported as a genuine
  negative search result.
No WCAG compliance claim is made.
```

## 19. Performance & Engineering Inference

```text
Platform: Webflow (confirmed via `cdn.prod.website-files.com` asset
  paths, `webflow.a5476fcd...js`, and `Webflow.push(...)` API calls) —
  HIGH CONFIDENCE, OBSERVED.
JS libraries confirmed: jQuery 3.5.1, WebFont Loader (Google Fonts),
  PureCounterJS (animated number counter), `grained` (film-grain
  texture) — all OBSERVED via direct script-src references.
Custom engineering beyond Webflow defaults: three hand-written mask-
  sync scripts and an `IntersectionObserver`-driven mobile animation
  sequence (§13) — HIGH CONFIDENCE, OBSERVED, confirming this is not a
  template-only build.
Form-handling note: the contact form reloads the entire page 3 seconds
  after submission (`setTimeout(() => location.reload(true), 3000)`,
  found directly in an inline `Webflow.push` callback) — a functional
  but somewhat unusual success-state pattern (a full page reload
  rather than an in-place confirmation swap), worth naming as an
  engineering choice with real tradeoffs (loses any in-progress state,
  briefly interrupts the visitor) rather than the smoothest available
  approach.
Localization note: developer comments in the inline scripts are
  written in Ukrainian — a minor but genuine production-team signal,
  OBSERVED directly, not a stylistic inference.
```

## 20. Psychology

The numbered-seconds device does real psychological work beyond
narrative structure: framing each vignette as a specific, small
number of elapsed seconds makes the imagined future feel imminent and
granular (this is happening *soon*, in *specific* moments) rather than
abstractly distant — a concrete, well-evidenced mechanism (not just an
adjective) for why a "future speculation" piece would choose a time-
counting frame instead of a generic "imagine a world where..." device.

## 21. Conversion Strategy

```text
A single core action (contact-form submission), reinforced by a
  playful, low-pressure framing ("test your luck") rather than an
  urgency- or scarcity-based push — appropriate for a portfolio/
  thought-leadership piece where the actual sale (an agency
  engagement) happens in a subsequent conversation, not on this page.
  The interest-category selector (immersive experiences, 3D websites,
  AR experiences, branding, other) doubles as a lightweight lead-
  qualification mechanism.
```

## 22. Distinctive vs. Generic, and Category-Convention Classification

- **Numbered-seconds narrative structure** — brand/piece-specific,
  experimental/novel per this library's classification model — a
  genuine structural invention, not a category convention.
- **Bespoke mask-sync JavaScript** — brand-specific engineering
  investment, beyond what Webflow's native capabilities provide by
  default.
- **Near-total absence of conventional trust signals** (no logos/
  testimonials/stats found) — consistent with this library's now-
  twice-confirmed finding (alongside Lusion) that portfolio-as-proof
  agency showcase pieces can appropriately minimize this convention.
- **A VCR-timestamp-styled display font** — brand/piece-specific,
  directly reinforcing the numbered-seconds device rather than a
  generic typographic choice.
- **A film-grain texture layer** (`grained` library) — a category
  convention within premium/editorial creative sites generally
  (`45-art-director` §3 already documents fine-grain/noise as a
  Texture-layer option), executed here with specific, tuned parameters.

## 23. Design DNA

```text
Emotional Register: speculative, editorial, playful-but-thoughtful
Visual Grammar: a VCR-styled monospace display font paired with
  Raleway; a subtle, animated film-grain texture layer
Information Architecture: single-page scroll, structured around an
  explicit numbered-seconds narrative device
Hierarchy Strategy: `Unknown` (not rendered)
Typography Strategy: Vcr Osd Mono 1 (display/labels) + Raleway (body)
Color Strategy: `Unknown` — no custom-property color tokens were found
  in this session's CSS search
Layout Strategy: `Unknown` beyond the confirmed section/stage structure
Motion Strategy: a deliberately restricted vocabulary (fade/slide/
  width-reveal/show-hide; scale and rotation confirmed unused), plus
  bespoke mask-sync JavaScript for at least one signature reveal effect
Interaction Strategy: a profile/persona card component; a social-
  media-style heart/claps reaction interaction; a 3-second forced
  scroll lock at load
Narrative Strategy: an explicit, self-labeling numbered-seconds
  sequence — the arc is literalized in the interface itself
Conversion Strategy: single low-pressure CTA with a lead-qualification
  selector
Craft Allocation: real engineering investment (bespoke JS beyond
  template defaults) directly in service of the site's central
  narrative device, not spread as generic decoration
Product-Specific Signature: time made literal — the numbered-seconds
  device is simultaneously this site's structural, typographic, and
  thematic signature, an unusually tight alignment between form and
  content
```

---

## 24. Design Problems & Decisions

```text
## Design Problem
Problem: a speculative-future narrative about abstract technology (XR)
  risks feeling vague or ungrounded if presented only as generic claims
  or a conventional feature-benefit structure.
Who experiences it: a visitor trying to understand not just what
  MR/VR/AR are, but what an XR-augmented life would actually, concretely
  feel like.
Why it matters: without concrete grounding, "the future of XR" is an
  empty phrase any technology company could use interchangeably.
Constraint: needs to stay speculative/imaginative (this isn't a real
  product with real screenshots to show) while still feeling specific
  and grounded rather than abstract.
Evidence: STRONG INFERENCE (structure directly observed; underlying
  motive inferred). Confidence: MEDIUM-HIGH.

## Design Decision
Decision: structure the speculative content as a literal, numbered
  sequence of specific seconds/moments, each a concrete, relatable
  vignette (forgetting a birthday, meeting a stranger, dodging an ad)
  rather than an abstract capability list.
Alternative considered: `Unknown` — never fabricated.
Why this decision fits: concrete, specific, small-scale moments are
  more vivid and memorable than abstract claims, and the numbered-
  seconds framing makes the speculation feel imminent and granular
  rather than distant.
Constraint: requires real narrative-writing craft to make each
  vignette land individually, not just fill a template slot.
Tradeoff: a purely speculative, non-product-demonstrating piece can't
  offer the same kind of "proof" a real product screenshot or case
  study would — it's making an imaginative argument, not a functional
  one, and asks the visitor to buy into that speculative framing to
  get value from the piece.
Observed outcome: `Unknown` (no engagement/conversion data available).
Evidence: STRONG INFERENCE. Confidence: MEDIUM-HIGH.
```

## 25. Principles (Level 3)

1. **A literal, explicit structural device (a numbered sequence, a
   visible counter) can reinforce a narrative's theme more directly
   than an implicit section structure** — when the device itself (here,
   counting seconds) mirrors the content's subject matter (time,
   immediacy, presence), form and content reinforce each other rather
   than merely coexisting.
2. **Concrete, small-scale, relatable vignettes make abstract
   technology claims feel more real than capability lists** — the
   specificity (a forgotten birthday, a stranger at a cafe) is what
   does the persuasive work, not the underlying technology claim
   itself.
3. **A CSS mask can be kept in sync with an independently-moving/
   resizing reference element via a small, targeted script** (bounding-
   box read + `mask-size`/`mask-position` write, re-run on load, on
   mutation, and on an interval fallback) — a genuinely reusable
   technique for any "window/lens" reveal effect where the reveal
   shape needs to track a separate, live element rather than staying
   static.
4. **A forced scroll lock at load is a real, deliberate pacing
   decision with a genuine cost (friction for visitors wanting to skip
   ahead) as well as a genuine benefit (ensuring an intro moment is
   actually seen)** — worth naming both sides explicitly rather than
   treating either the technique or its omission as automatically
   correct.
5. **A restricted, deliberate motion vocabulary (here: fade, slide,
   width-reveal, show-hide — explicitly not scale or rotation) can be
   a coherence signal** — every animated element on the page draws
   from the same small set of techniques, which likely reads as more
   considered and consistent than an unrestricted mix would, even
   though this session can't confirm the rendered feel directly.

---

## 26. Pattern Library

Three patterns cleared the promotion gate:

**1. Numbered-Sequence Narrative Device** (`patterns/storytelling/`) —
labeling scroll-driven narrative stages with an explicit, meaningful
counting frame (seconds, steps, dates) that reinforces the content's
own theme, rather than using unlabeled or generically-titled sections.

**2. Live-Synced CSS Mask via Bounding-Box Tracking** (`patterns/
motion/`) — a small JavaScript utility that continuously reads a
reference element's bounding box and applies it as `mask-size`/
`mask-position` on a separate element, keeping a reveal effect
perfectly aligned to a moving or resizing target.

**3. Forced Intro Scroll Lock** (`patterns/motion/`) — deliberately
disabling scroll for a short, fixed duration at page load to ensure an
introductory moment (a preloader, a hero reveal) is seen before the
visitor can skip past it, with the explicit tradeoff (visitor-control
friction) named alongside the technique.

## 27. False Friends

```text
## False Friend
Pattern: A forced scroll lock at page load, applied because it creates
  a polished-feeling "intro moment" on a reference site.
Why it looks reusable: it guarantees every visitor sees the
  introductory content/animation, and reads as intentional, premium
  pacing rather than an accident.
Hidden dependency: it depends on the locked duration being short
  enough (this reference uses 3 seconds) and the content shown during
  the lock being genuinely worth the forced wait — it also assumes the
  audience is primarily first-time, patient visitors rather than
  repeat visitors who've already seen the intro and just want to reach
  content.
Why blindly copying it fails: applied to a product a visitor returns
  to frequently (a SaaS dashboard, a tool), a repeated forced wait on
  every visit becomes a real, cumulative usability cost rather than a
  one-time delight — this technique fits a single-visit showcase piece
  far better than a repeat-use product.
Avoid when: the page is something visitors return to regularly, or
  when the locked duration risks feeling long rather than brief.
```

## 28. Design Anti-Patterns

```text
## Design Anti-Pattern
What happens: the contact form's success behavior reloads the entire
  page 3 seconds after submission, rather than showing an in-place
  confirmation state.
Why it hurts: a full reload discards the visitor's scroll position and
  any other in-progress page state, and introduces a jarring full-page
  flash rather than a smooth, localized confirmation — a real,
  avoidable friction point on an otherwise carefully-crafted
  interaction layer.
Where appropriate/not: no appropriate context — an in-place
  confirmation (swapping the form for a success message without a
  reload, which the site's copy suggests it may also partially do
  before the reload fires) is a strictly better pattern with no
  real downside.
Evidence: OBSERVED (the exact `Webflow.push`/`setTimeout`/
  `location.reload` code, read directly from an inline script).
Confidence: HIGH.
Better alternative: swap the form for a confirmation message in place,
  without reloading the page — preserving scroll position and any
  other page state.
```

## 29. Failure Modes

- **Numbered-Sequence Narrative Device**, used with a counting frame
  that doesn't actually relate to the content's theme (an arbitrary
  numbering with no thematic tie), loses the alignment-of-form-and-
  content that makes this reference's version effective — it becomes
  decorative labeling rather than a meaningful device.
- **Forced Intro Scroll Lock**, held for too long or applied on every
  repeat visit rather than once per session/first-visit, quickly turns
  from a polished pacing device into a genuine usability complaint —
  see §27's False Friend for the full reasoning.

## 30. Contradictions Found / Pattern Comparison-Synthesis

No direct contradiction against existing `patterns/` entries. One
useful comparison: this reference's near-absence of conventional trust
signals is now the **second** independent confirmation in this library
(alongside Lusion) of the same category-appropriate pattern — both are
agency/portfolio-as-proof pieces where the work itself carries the
persuasive weight. This strengthens (per Decision Tree 6.4's second
branch) rather than duplicates the existing finding from the Lusion
study; a third independent instance would clear the bar for a full
synthesis entry. Separately, this reference's confirmed forced-scroll-
lock technique is a new, distinct finding not previously recorded in
this library — no existing pattern to compare it against.

## 31. Decision Rules

- IF a scroll-driven narrative benefits from an explicit structural
  device, THEN choose a labeling/counting frame that directly reflects
  the content's own theme (as this reference's "seconds" device
  reflects its time/immediacy subject matter), not an arbitrary or
  generic numbering scheme.
- IF a reveal effect's mask needs to track a separate, independently-
  moving or resizing element, THEN a small bounding-box-read/mask-
  write utility (re-run on load, on mutation, and on an interval
  fallback) is a lightweight, effective technique — no animation
  library required.
- IF considering a forced intro scroll lock, THEN keep the duration
  short, apply it only for first-time/single-visit contexts (not a
  frequently-revisited product), and ensure the content shown during
  the lock genuinely justifies the wait.
- IF handling a form's success state, THEN prefer an in-place
  confirmation swap over a full page reload, to preserve scroll
  position and page state.

## 32. Design Decision Graph

```text
PRODUCT NEED: make an abstract "future of XR" claim feel concrete,
  imminent, and memorable, as proof of the agency's storytelling craft
     ↓
USER NEED: understand not just what XR technology is, but what living
  with it would actually feel like, moment to moment
     ↓
DESIGN CONSTRAINT: this is speculative content, not a real product
  demo — it has to persuade imaginatively, not functionally
     ↓
DESIGN DECISION: structure the narrative as an explicit, numbered
  sequence of specific seconds, each a small, concrete, relatable
  vignette, reinforced by a matching VCR-timestamp-styled display font
     ↓
VISUAL/INTERACTION IMPLEMENTATION: Webflow IX2 fade/slide/width-reveal
  animations per stage; a bespoke mask-sync JS system for at least one
  signature reveal (glasses/buildings); a social-interaction card
  component; a 3-second forced intro scroll lock
     ↓
EXPECTED USER EFFECT: the speculative future feels vivid, specific,
  and imminent rather than abstract
     ↓
OBSERVED RESULT: `Unknown` — no engagement/conversion data available
     ↓
TRANSFERABILITY: ★★★☆☆ — context dependent; the numbered-sequence
  device and the mask-sync technique both transfer well independently;
  the specific "seconds" framing is tied to this piece's specific
  subject matter (time/immediacy) and would need its own thematically-
  appropriate counting frame for a different narrative
```

---

## 33. Reuse Matrix

```text
| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
| Numbered-Sequence Narrative Device | Storytelling/editorial sites, agency showcases | Any, thematically-matched | High | Content with no genuine sequential/temporal theme | HIGH |
| Live-Synced CSS Mask via Bounding-Box Tracking | Any site needing a moving/resizing reveal window | Any | Medium-High | Static, non-moving reveal needs (simpler techniques suffice) | HIGH |
| Forced Intro Scroll Lock | Single-visit showcase/portfolio pieces | Any | Medium (first-visit only) | Frequently-revisited products/tools | MEDIUM |
```

## 34. Context-Suitability Matrix

```text
                              Best | Good | Neutral | Avoid
Numbered-Sequence Device:     editorial/speculative storytelling,
  agency showcases — Best; product-explainer sequences with a genuine
  step count — Good; generic feature lists with no sequential theme —
  Avoid
Live-Synced CSS Mask:         any site with a moving/resizing reveal
  element — Best; static reveal needs — Avoid (unnecessary complexity)
Forced Intro Scroll Lock:     single-visit portfolio/showcase pieces
  — Best; occasional-use marketing pages — Neutral; daily-use SaaS
  tools/dashboards — Avoid
```

## 35. Similar Product Retrieval Tags

```text
agency-showcase, scroll-storytelling, webflow, numbered-sequence,
mask-sync-javascript, xr-immersive-tech, film-grain-texture,
forced-scroll-lock, social-card-interaction, editorial-microsite
```

---

## 36. Category Transfer Rules

```text
### Creative Agencies, Portfolios, Editorial/Storytelling Sites
Useful: all three promoted patterns transfer natively — this is
  exactly their home category.

### D2C / Consumer Brands
Useful: the numbered-sequence device (retuned to a relevant frame —
  steps in a process, stages of a journey) and the mask-sync technique
  both transfer directly; compare against MANA Yerba Maté's
  horizontal-scroll-steps device as an alternative sequencing
  mechanism for the same general narrative need.

### B2B SaaS, Developer Tooling
Useful: the mask-sync technique transfers for any product-demo reveal
  needing to track a moving element; the content-hygiene lesson
  (prefer in-place form confirmation over a full reload, §28) is fully
  category-agnostic.
Should not transfer: the forced intro scroll lock, for any frequently-
  revisited product (§27's False Friend).

### Enterprise / Regulated Products
None of the three patterns transfer well — the playful, speculative
  register and any forced-wait intro friction are both inappropriate
  for this category's trust and efficiency requirements.
```

---

## 37. What Should NOT Be Learned, and What Must Not Be Copied

**Superficial/wrong lessons someone might draw, corrected:**

- Wrong: "A forced scroll lock at load always feels premium." →
  Corrected: it depends on visit frequency and lock duration — a real,
  named tradeoff, not a costless polish technique (§27).
- Wrong: "This confirms exactly what the mask-reveal effect looks
  like." → Corrected: this study confirms the *mechanism* (a bounding-
  box-synced CSS mask) with high confidence and does not know its
  exact visual content or live timing.
- Wrong: "A numbered sequence works for any narrative." → Corrected:
  it works specifically when the counting frame relates to the
  content's own theme — an arbitrary numbering scheme doesn't carry
  the same reinforcing effect (§25.1, §29).

**The Non-Copying Rule, applied to this study:** nothing here should
be read as license to copy this piece's exact copy, its specific
vignette content, its exact typeface choices, or its specific mask/
reveal visual content (never observed, never confirmed). What's
reusable is the *mechanism* — a thematically-matched numbered sequence,
a bounding-box-synced mask technique, and a deliberately short, single-
visit-appropriate intro scroll lock — adapted to a different product's
own narrative and register.

## 38. Weaknesses & Critique

The clearest, most concrete critique this study can offer: the
contact-form full-page-reload success state (§28) is a real,
avoidable rough edge sitting inside an otherwise carefully, deliberately
engineered experience (bespoke mask-sync JS, a tuned film-grain
texture, a coherent, restricted motion vocabulary) — worth naming
specifically because it's the one place this study found where the
site's evident engineering care didn't extend to a genuinely simple
fix. Separately, the confirmed 3-second forced scroll lock, while
defensible for a single-visit showcase piece, is a real friction
point worth flagging rather than treating as an unqualified craft
signal.

## 39. Final Design Intelligence Summary

```text
P0 — foundational
1. Choose a narrative structural device (a counting frame, a labeling
   scheme) that directly reflects the content's own theme, not an
   arbitrary organizing device.
2. Prefer an in-place confirmation over a full page reload for form
   success states, to preserve visitor context.
3. If using a forced intro scroll lock, keep it short and reserve it
   for single-visit/showcase contexts, not frequently-revisited
   products.

P1 — highly reusable
4. A small, targeted JavaScript utility (bounding-box read + mask
   write, re-run on load/mutation/interval) is a lightweight way to
   keep a CSS mask synced to an independently-moving reference element.
5. Concrete, small-scale, relatable vignettes communicate a speculative
   or abstract claim more vividly than a capability/feature list.
6. A restricted, deliberate motion vocabulary (committing to a small
   set of techniques rather than using every available transform
   dimension) is a coherence signal worth choosing deliberately.

P2 — situational
7. A tuned, subtle, animated film-grain texture layer, for premium/
   editorial registers specifically.
8. A retro or theme-matched display typeface for narrative-device
   labels (here, a VCR-timestamp font for a seconds-counting device).

P3 — this-instance-specific, do not generalize
9. The specific "seconds" counting frame, the specific vignette
   content, the specific mask/reveal visual execution (never observed).
```

**The 5 patterns worth remembering:** the numbered-sequence narrative
device; the bounding-box-synced CSS mask technique; a short, single-
visit-appropriate forced intro scroll lock; concrete small-scale
vignettes over abstract capability claims; a deliberately restricted
motion vocabulary.

**The 5 patterns that should never become defaults:** a full-page
reload as a form success state; a forced scroll lock on a frequently-
revisited product; an arbitrary (thematically unrelated) counting/
labeling device; an unrestricted mix of every available animation
dimension with no coherence discipline; assuming a mask/reveal
technique's mechanism confirmation implies its visual content is known.

**The 5 strongest UX lessons:** aligning a narrative's structural
device with its own subject matter reinforces the theme more directly
than a generic section structure; a forced intro scroll lock is a
real, named tradeoff (guaranteed exposure vs. visitor friction), not a
costless polish move; concrete, specific, small-scale content
persuades more effectively than abstract claims for speculative/
conceptual pieces; a full-page reload on form success is an avoidable
usability cost even in an otherwise well-crafted experience; genuine
mobile-specific interaction design (a dedicated `IntersectionObserver`
sequence, not just responsive resizing) is a real, checkable
craft signal.

**The 5 strongest visual lessons:** a theme-matched display typeface
(here, a VCR-timestamp font for a seconds-counting narrative) can
reinforce a structural device typographically, not just functionally;
a subtle, tuned, animated film-grain texture is a lightweight way to
add tactile, non-flat atmosphere; committing to a restricted motion
vocabulary (fade/slide/width-reveal, explicitly not scale/rotation)
can read as more coherent than using every available transform
dimension; a profile/persona card component with demographic/interest
fields is a specific, concrete way to visualize "shared context" data
relevant to an XR/social-connection narrative; pairing an editorial
display font with a clean body sans is a recurring, effective premium-
site typographic strategy (echoing this library's Lusion and MANA
Yerba Maté findings).

**The 5 strongest motion lessons:** a hand-rolled, targeted JavaScript
utility can achieve a specific, sophisticated visual effect (a live-
synced mask) without any animation library at all; Webflow's IX2
graceful-degradation CSS is a genuinely valuable, underused evidence
source for static-analysis-based motion reconstruction, comparable in
value to this library's other component-metadata findings; confirming
which animation dimensions are *not* used (here, scale and rotation)
is as informative as confirming which are; a 1-second interval-based
fallback alongside a `MutationObserver` is a pragmatic, defensive
engineering pattern for keeping a synced value correct even if the
primary observation mechanism misses an update; mobile-specific
animation sequences triggered via `IntersectionObserver` (rather than
just CSS media queries) confirm genuine interaction-level (not just
layout-level) mobile design attention.

**The 5 strongest storytelling lessons:** a literal, explicit counting
device can make an abstract or speculative narrative feel more
imminent and structured; alternating explanatory and speculative
content (teach, then imagine) grounds a conceptual piece before it
asks the reader to speculate; concrete, small, relatable vignettes
(a forgotten birthday, a stranger at a cafe) are more memorable than
abstract technology claims; a portfolio-as-proof piece can carry its
entire persuasive weight through structural/narrative craft alone,
without conventional trust signals — now confirmed twice in this
library; the passage of time itself can become a narrative device's
subject and its structure simultaneously.

**The 5 biggest implementation risks (for a team borrowing these
patterns):** shipping a full-page-reload form success state instead of
an in-place confirmation; applying a forced scroll lock to a
frequently-revisited product; choosing a numbered/counting narrative
device with no real thematic tie to the content; over-relying on the
1-second interval fallback in the mask-sync technique rather than
ensuring the primary `MutationObserver` trigger is reliable (a
performance/battery consideration on lower-powered devices); assuming
a technique confirmed via source inspection has also been verified for
`prefers-reduced-motion` support, which this study could not confirm
either way.

**Categories where this reference is most useful:** creative agencies,
portfolios, editorial/speculative storytelling microsites; any team
needing a validated example of a Webflow-native (not third-party-
library-dependent) scroll-storytelling implementation, or a concrete
bounding-box-synced mask technique.

**Categories where this reference should NOT influence the design:**
frequently-revisited SaaS tools/dashboards (the forced-intro-lock
pattern specifically); enterprise/regulated products needing a more
restrained, efficiency-first register than this piece's speculative,
playful voice provides.

## 40. Scores

```text
Originality: 7/10 — the numbered-seconds narrative device and the
  bespoke mask-sync technique are both genuinely distinctive,
  well-evidenced findings.
Storytelling: 7/10 — a deliberate, thematically-coherent structural
  device (form matching content) is a real, confirmed narrative
  achievement, even though this study couldn't observe the vignettes'
  full visual execution.
Hierarchy: `Unknown` — not assessable without rendering.
Typography: `Unknown` — not assessable without rendering, though the
  confirmed theme-matched font pairing is a positive craft signal.
Motion: 7/10 — an unusually well-reconstructed Motion Intelligence
  section (Webflow IX2 fallback states plus readable inline scripts),
  on par with this library's MANA Yerba Maté study; not scored higher
  since live timing/easing remains entirely unconfirmed.
Responsive Craft: 7/10 — genuine, confirmed mobile-specific
  interaction logic (a dedicated `IntersectionObserver` sequence), the
  strongest responsive-interaction (not just layout) evidence found in
  this library to date.
Accessibility: `Unknown`, with one specific, named tradeoff (the
  forced scroll lock) reported rather than left unscored.
Performance: `Unknown` — no measurement taken; a 1-second polling
  interval as a fallback mechanism is a mild performance consideration
  worth verifying, not a confirmed problem.
Conversion: `Unknown` — no behavioral data available.
Overall: 7/10 on the evidence actually available — a well-crafted,
  thematically coherent piece with real, confirmed technical
  sophistication, one clear avoidable rough edge (the form-reload
  success state), and a genuinely well-reconstructed technical picture
  overall.
```

---

## 41. Design Intelligence Record

```text
## Design Intelligence Record

Source: Noomo "The Future of Extended Reality", https://xr.
  noomoagency.com/, studied 2026-08-08

Category: Primary — creative-agency showcase, editorial scroll-
  narrative microsite. Secondary — XR/immersive-technology thought-
  leadership content.

Product DNA summary: An agency showcase piece whose central,
  well-evidenced achievement is a numbered-seconds narrative device
  (nine scroll-driven vignettes, labeled 2sec-10sec) that directly
  mirrors its own subject matter (time, immediacy, presence),
  reinforced by a VCR-timestamp-styled display font. Backed by real,
  confirmed engineering craft beyond Webflow's template defaults — a
  bespoke, bounding-box-synced CSS mask system and a dedicated mobile
  `IntersectionObserver` animation sequence — alongside one clear,
  avoidable rough edge (a full-page-reload form success state).

Category conventions followed: scroll-driven single-page narrative,
  explanatory grounding before speculative content, a closing contact
  CTA.

Category deviations: the literal, explicit numbered-seconds structural
  device — most scroll-narrative references in this library use
  implicit or section-based sequencing rather than a visible counting
  frame.

Differentiation opportunities: apply the thematically-matched
  numbered-sequence principle to any narrative wanting to reinforce
  its own subject through structure; apply the bounding-box-synced
  mask technique to any product needing a moving/resizing reveal
  window; apply the short, single-visit-appropriate scroll-lock
  principle (with its named tradeoff) to any showcase/portfolio piece
  considering the same device.

Reuse Matrix: see §33 above (3 rows).

Retrieval tags: agency-showcase, scroll-storytelling, webflow,
  numbered-sequence, mask-sync-javascript, xr-immersive-tech,
  film-grain-texture, forced-scroll-lock, social-card-interaction,
  editorial-microsite

Patterns promoted to patterns/:
  patterns/storytelling/numbered-sequence-narrative-device.md (HIGH)
  patterns/motion/live-synced-css-mask-bounding-box.md (HIGH)
  patterns/motion/forced-intro-scroll-lock.md (MEDIUM)

False friends: a forced intro scroll lock applied to a frequently-
  revisited product rather than a single-visit showcase piece.

Anti-patterns to avoid: a full-page reload as a form success state,
  instead of an in-place confirmation.

What NOT to copy: the specific vignette copy, the exact typeface
  choices, or the mask/reveal's exact visual content (never observed).

Future Reference guidance: when a future request involves a creative-
  agency showcase piece, an editorial scroll-narrative, or any product
  needing a reveal effect synced to a moving/resizing element —
  consider these three patterns, adapted to the target product's own
  narrative theme and register, per the Future Reference / Future
  Recommendation Protocol in `39-website-case-study` §7.
```
