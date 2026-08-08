# Design Reference Study — MANA Yerba Maté

## Reference

MANA Yerba Maté — a real, Quebec-based, bilingual energizing-beverage
brand, studied at `https://en.manayerbamate.com/`, a live Shopify
storefront. See `reference.md` for full Observation Capability detail
and the site's native-French/English-via-Weglot finding. Site copy
below is paraphrased or quoted only in short phrases.

---

## 1. Executive Summary

Unlike the Lusion study, this site's animation and interaction layer
is substantially reconstructible from static source: it runs a
confirmed GSAP + ScrollTrigger + Lenis stack (all three found directly
as string fingerprints in the compiled JS, not inferred), with a
genuinely well-crafted set of CSS-driven micro-interactions layered on
top. The two things specifically requested — scroll animation and card
hover — both have real, precise evidence behind them. **Scroll
animation:** a horizontal-scroll "steps" sequence on the homepage
(`.scrollHoriHome .etape`, French for "step/stage") turns vertical
scroll into horizontal movement through a sequence of stages, a
classic ScrollTrigger horizontal-pin technique, plus at least one
star-shaped parallax layer (`.parallaxEtoile`). **Card hover:** each
product thumbnail has its own individually-numbered SVG clip-path mask
(`#svgMaskThumb1` through at least `14`, one unique shape per card),
revealing an alternate hover image in a bespoke, non-rectangular
silhouette, while two separate call-to-action elements (a "Discover"
pill and a round button) slide and fade in with a deliberately bouncy,
overshoot easing curve (`cubic-bezier(.65,0,.09,1.38)`). Beyond the
requested scope, this study also turned up a genuinely delightful,
well-evidenced detail: a hidden mini-game Easter egg in the footer
("Press Space to jump" / "Jump key"), and a real, credited production
team (design, front-end, back-end, illustration, and 3D-model
credits), confirming this is a deliberately crafted, awards-register
production, not a template.

---

## 2. Observation Capability

Summarized from `reference.md`: raw `curl`+`grep`/`python` extraction
of HTML, compiled CSS, and the main JS bundle. No screenshots, no
rendering, no interaction, no scrolling. GSAP/ScrollTrigger/Lenis
confirmed directly via string fingerprints — a positive library
confirmation, not an absence-based inference. Every finding below is
OBSERVED / SOURCE-DERIVED / INFERRED / `Unknown`.

---

## 3. Product & Business Context

```text
Product: MANA Yerba Maté, an energizing, organic, plant-based yerba
  maté beverage brand (flavoured sparkling infusions).
Category: D2C beverage / functional-energy drink, e-commerce
  (Shopify).
Primary audience: creatives/thinkers seeking a natural energy
  alternative (the meta description explicitly frames the product
  around fueling "creativity" and "flow" for "thinkers and creatives").
Business model: direct e-commerce (Shopify), with a subscription
  option (10% discount for recurring delivery).
Primary conversion: product purchase / "Discover this product" →
  add-to-cart; secondary: subscription sign-up.
Product maturity: an established, multi-flavour product line
  (Melon & Mint, Grapefruit, Blackberry & Hibiscus, Tropical, plus a
  Discovery box) with a physical retail presence (a "Points of sale" /
  store-locator page, using Mapbox).
Competitive category: functional/energy beverages, positioned against
  crash-heavy caffeine sources (coffee, energy drinks) via a "without
  the crash" value proposition.
Register: warm, playful, French-Canadian-casual, craft-forward —
  confirmed by both copy tone (colloquial phrasing translated from
  Québécois French) and a real, credited creative/production team.
Evidence: OBSERVED (meta description, page copy, Shopify config data).
Confidence: HIGH.
```

---

## 4. Product DNA

```text
Product category: D2C functional beverage, e-commerce.
Audience: creatives/thinkers wanting natural energy without a crash.
Business model: direct e-commerce + subscription.
Primary conversion goal: product purchase, subscription upsell.
User intent: understand the product's natural/functional positioning,
  browse flavours, purchase.
Emotional register: warm, playful, direct, craft-conscious — a
  four-point value-prop grid (Without the crash / Natural caffeine /
  Antioxidant / Vegan) delivered in short, casual, confident phrasing
  rather than clinical nutrition-label language.
Brand personality: French-Canadian, colloquial, a little cheeky (a
  subscription footnote joking about not yet delivering to space) —
  confirmed directly from copy.
Trust strategy: ingredient/process claims (certified organic, plant-
  derived caffeine), a physical store-locator presence, and — more
  unusually for this library's studies — a visible, credited
  production team (a real Credits page/link), which functions as a
  craft-trust signal distinct from any customer-testimonial mechanism.
Differentiation strategy: "gentle energy without the crash" as the
  core functional claim, delivered through a distinctly playful,
  illustrated, story-driven site rather than a clinical supplement-
  brand aesthetic.
Information density: low-to-moderate text, high implied visual/
  illustrative density (confirmed 3D-model and illustration credits).
Content strategy: short, warm, conversational copy blocks — the
  "What are we talking about?" section framing itself as a direct,
  honest conversation with the visitor (a colloquial Québécois
  expression, translated) rather than a formal brand statement.
Visual personality: a warm, multi-hue color-token system confirmed
  directly in source — pink (`#f6b1cf`), cream (`#fef7e6`), gold
  (`#ffd372`), sky blue (`#88c1f8`), near-black (`#0e0e0e`), coral-
  orange (`#f15b40`), red (`#e72f63`) — French-named tokens (beige,
  bleu, jaune, noir, orange, rose, rouge) rather than generic utility
  names, itself a small, telling craft signal.
Motion personality: confirmed GSAP + ScrollTrigger + Lenis stack
  (§13, §16) — the strongest, most direct motion-technology
  confirmation of any study in this library to date.
Interaction personality: a bespoke, per-card SVG-masked hover reveal
  on every product thumbnail (§13); a hidden, playable Easter-egg
  mini-game in the footer (§10, §26).
Conversion strategy: a single core action (discover/purchase a
  product), reinforced by a subscription discount and a free-shipping
  threshold banner.
Evidence: mixed OBSERVED/SOURCE-DERIVED. Confidence: HIGH on
  structure, copy, and confirmed technology; MEDIUM-HIGH on inferred
  purpose of specific effects (e.g. the exact narrative role of the
  horizontal-scroll steps sequence, whose content wasn't fully
  extracted this session).
```

**What makes this feel like *this* brand rather than a generic D2C
beverage site?** The specific combination of a French-Canadian,
conversational brand voice with a genuinely high production-value
technical execution (GSAP/ScrollTrigger/Lenis, bespoke per-card SVG
masks, custom 3D/illustration assets, a credited production team, and
a hidden mini-game) — playfulness backed by real craft investment,
not just adjectives.

---

## 5. Category Context

```text
Primary category: D2C functional/energy beverage, e-commerce.
Secondary categories: storytelling-driven brand site, Shopify-based
  premium D2C build.
```

**Category conventions followed:** a flavour/product grid, a value-
proposition section (crash-free energy, natural caffeine, antioxidant,
vegan), a subscription upsell, a store-locator page, a footer
newsletter/social tie-in — all standard, well-earned D2C beverage
conventions.

**Category deviations:** the depth of scroll-driven storytelling
craft (a dedicated horizontal-scroll "steps" sequence, per-product
bespoke hover masks, a hidden mini-game) goes meaningfully beyond what
most D2C beverage brands invest in — this reads as an awards-register
production layered onto a fundamentally conventional D2C commerce
structure, similar in spirit to how Lusion layered WebGL spectacle
onto a conventional portfolio-site structure.

**Differentiation opportunities for another product in this category:**
the horizontal-scroll "steps" narrative device and the per-card
bespoke-mask hover reveal are both directly transferable techniques
for any D2C or storytelling-driven brand wanting to signal craft
without needing the specific yerba-maté positioning — the mechanisms
are register-appropriate for "warm, playful, illustrated" brands
generally, not maté-specific.

---

## 6. Experience Map

```text
Entry → header: brand wordmark ("Yerba"/"Mate" styled separately), a
  free-shipping threshold banner, primary nav (Shop/Learn), flavour
  links, Points of sale, FAQ, Contact, a subscription link, and a
  Fr/En language toggle.
First impression → hero: "Mana - Drinking tea" / "Mana ? Yerba Maté ?"
  — a direct, conversational framing question, paired with (per
  credited 3D/illustration assets) presumably illustrated or 3D hero
  visuals not independently confirmed this session.
Primary argument → a "What are we talking about?" section, framed as
  an honest, direct conversation with the visitor (§4).
Value proposition → a 4-item grid: Without the crash / Natural
  caffeine / Antioxidant / Vegan, each a short claim + one-line
  explanation.
Product exploration → a horizontal-scroll "steps" sequence
  (`.scrollHoriHome`, §13) — content not fully captured this session,
  structurally confirmed as a distinct narrative device — followed by
  a flavour/product grid with the bespoke per-card hover reveal (§13).
Reinforcement → "Recommended products" / "See all our products," a
  subscription CTA ("save 10%").
Conversion → "We have what you need" + product CTAs.
Social → an Instagram teaser ("@manayerbamate ... a dose of energy in
  your feed").
Close → footer: the hidden mini-game Easter egg (§10, §26), legal
  links (bilingual), a Credits link, copyright.
```
Evidence: OBSERVED (page-copy extraction). Confidence: HIGH on
structure/order; the horizontal-scroll section's specific narrative
content was not fully captured in this session's text extraction and
is flagged as a gap, not filled in with invented detail.

## 7. Experience Arc

Broadly follows Arrival → Orientation → Curiosity → Understanding →
Proof → Desire → Confidence → Action, with two genuine embellishments
distinct from a generic D2C template: an explicit "let's have an
honest conversation" framing device early in the arc (§4), and a
playful, unexpected coda *after* the conventional "Action" close — the
footer mini-game functions as a small reward/delight beat for a
visitor who scrolls all the way down, rather than ending purely on a
transactional note.

---

## 8. Emotional Register

```text
serious ↔ playful: playful, confirmed directly — colloquial phrasing,
  a joke footnote about space delivery, a hidden jump-game.
quiet ↔ loud: warm-loud rather than clinical-loud — a multi-hue,
  named color-token palette (pink/cream/gold/sky-blue/coral/red) used
  across the brand, not a restrained neutral system.
premium ↔ accessible: accessible/approachable, with premium craft
  underneath (confirmed GSAP/ScrollTrigger/Lenis, bespoke SVG masks,
  a credited 3D/illustration team) — approachable surface, serious
  technical investment, an interesting contrast worth naming
  explicitly (parallel to this library's other studies' "confident
  surface, X underneath" pattern, here in a positive rather than
  cautionary direction).
warm ↔ clinical: warm — confirmed by both copy voice and color
  palette.
editorial ↔ functional: conversational rather than strictly editorial
  or functional — short, direct address to the visitor ("we're going
  to tell each other the real things").
traditional ↔ experimental: experimental in its scroll-storytelling
  mechanics (horizontal-scroll steps, bespoke hover masks), executed
  within an otherwise conventional D2C commerce structure.
minimal ↔ expressive: expressive — illustration and 3D-model credits,
  a multi-hue palette, a hidden game.
trustworthy ↔ energetic: energetic, consistent with the product's own
  "energizing infusion" positioning.
crafted ↔ technical: both — a confirmed real animation-library stack
  paired with a distinctly warm, illustrated, non-technical-feeling
  visual voice; the technical craft supports the warmth rather than
  competing with it (contrast with Lusion, where technical craft *was*
  the register).
```
Evidence: OBSERVED (copy, color tokens, JS library fingerprints).
Confidence: HIGH on copy/palette-driven axes; MEDIUM on anything
requiring rendered visual confirmation.

---

## 9. Information Architecture

```text
Header → brand mark / free-shipping banner / Shop / Learn / flavour
  links / Points of sale / FAQ / Contact / Subscription / Fr-En toggle
   ↓
Homepage → Hero → "What are we talking about?" → Value-prop grid (4
  items) → Horizontal-scroll steps sequence → Product/flavour grid
  (bespoke hover reveal) → Recommended products → Subscription CTA →
  "We have what you need" → Instagram teaser
   ↓
Footer → hidden mini-game Easter egg → legal links (bilingual) →
  Credits → copyright
```
A conventional D2C homepage skeleton, made distinctive by the
horizontal-scroll narrative device, the bespoke card-hover system, and
the footer Easter egg — three specific, well-evidenced craft
investments layered onto an otherwise standard structure.

## 10. Section-by-Section Design Anatomy

```text
1. Header — Purpose: wayfinding + urgency (free-shipping threshold) +
   localization control. Content: brand mark, shipping-threshold
   banner, Shop/Learn nav, flavour quick-links, Points of sale, FAQ,
   Contact, Subscription, Fr/En toggle. Role: navigation, conversion,
   localization. Evidence: OBSERVED.

2. Hero — Purpose: introduce the brand with a direct, conversational
   framing question rather than a declarative claim. Content: "Mana -
   Drinking tea" / "Mana ? Yerba Maté ? What are we talking about?"
   Role: orientation, differentiation (voice-led, not claim-led).
   Evidence: OBSERVED (copy); visual execution `Unknown`.

3. "What are we talking about?" — Purpose: establish the brand's
   direct, honest conversational tone explicitly, as a stated
   intention ("we're going to tell each other the real things," a
   translated colloquial French phrase). Role: differentiation, trust
   (via tone, not claims). Evidence: OBSERVED.

4. Value-proposition grid — Purpose: state the 4 core functional
   claims concisely. Content: Without the crash / Natural caffeine /
   Antioxidant / Vegan, each with a one-line elaboration. Role: proof,
   education. Evidence: OBSERVED.

5. Horizontal-scroll steps sequence (`.scrollHoriHome`) — Purpose:
   `Unknown` specifically (the section's actual narrative content
   wasn't captured in this session's text extraction — flagged as a
   gap, not invented), but structurally confirmed as a scroll-driven,
   multi-stage sequence (`.etape` = "step/stage" in French), rendered
   on a warm cream background (`#fef7e6`), with one "special" full-
   width stage (`.etapeSpe`) distinct from the standard 60vw-width
   steps — suggesting a deliberate pacing/emphasis structure (most
   steps at a consistent width, one stage given full-viewport
   emphasis). Role: storytelling, demonstration (likely explaining the
   product/process — INFERRED from the section's position and
   surrounding content, not confirmed). Full technical reconstruction:
   §13, §16. Evidence: OBSERVED (structure); content `Unknown`.

6. Product/flavour grid — Purpose: showcase the product line with a
   bespoke hover-reveal interaction. Content: Melon & Mint, Grapefruit,
   Blackberry & Hibiscus, Tropical, Discovery box, each with a
   "Discover this product" hover CTA. Role: proof, conversion. Full
   technical reconstruction: §13. Evidence: OBSERVED.

7. Recommended products + subscription CTA — Purpose: cross-sell +
   convert to recurring revenue. Content: "Sign up for automatic
   delivery* and save 10%" + a playful footnote. Role: conversion.
   Evidence: OBSERVED.

8. "We have what you need" — Purpose: closing reinforcement before the
   page ends. Role: conversion, reinforcement. Evidence: OBSERVED
   (heading only; surrounding content `Unknown`).

9. Instagram teaser — Purpose: social/retention. Content:
   "@manayerbamate ... a dose of energy in your feed." Role: retention,
   social proof. Evidence: OBSERVED.

10. Footer — Purpose: utility close + an unexpected delight beat.
    Content: a hidden mini-game Easter egg (two `startGame` buttons,
    "Press Space to jump" desktop / "Jump key" mobile, preceded by
    large per-letter-animated decorative headings marked
    `aria-hidden="true"`), bilingual legal links (Terms of use/Refund
    policy in both English and French), a "Credits" link, and the
    copyright line. Role: delight/retention, trust (via visible
    production credits), navigation. Evidence: OBSERVED — see §26 for
    why this is promoted as a pattern.
```

## 11. Transition Intelligence

Section-to-section transitions could not be observed live. The
horizontal-scroll steps section (§10.5) is itself a transition
mechanism at a larger scale — rather than a boundary *between* two
sections, it's a sustained scroll-driven sequence that likely reads as
its own extended "chapter," bookended by conventional vertical
sections before and after it (a warm cream background, `#fef7e6`,
distinct from the surrounding sections' likely different backgrounds —
`Unknown` what those are, since this session's extraction didn't
capture every section's background token). This structural bracketing
(a horizontally-scrolling interlude between vertically-stacked
sections) is itself a notable, if partially-evidenced, storytelling
device.

---

## 12. Storytelling & Narrative Arc

The site's clearest storytelling claim is the horizontal-scroll steps
sequence (§10.5) — a deliberate departure from standard vertical
scroll specifically for this one section, which (per
`22-scroll-storytelling`'s classification vocabulary) reads as
**spatial storytelling** (using horizontal space as a narrative
dimension, distinct from mere navigation or a simple reveal). This
session cannot confirm what story the steps actually tell (a
process explanation? a product-origin narrative? a brand-values
sequence?) — that specific content gap is stated plainly rather than
filled with a plausible-sounding guess. What can be said: the
technique itself (vertical scroll driving horizontal movement through
a bounded number of "stages," one of which is deliberately emphasized
at full viewport width) is a real, well-evidenced, transferable
mechanism independent of its specific content here.

## 13. Visual Design & Design System Extraction — including Scroll Animation and Card Hover Deep-Dives

```text
## Typography
**Neue Montreal 2020** — a real, licensed premium geometric sans
  (confirmed via `@font-face` declarations with three weights: Book/
  300, Regular/400, Medium/500) — a well-known typeface in the same
  premium-creative-site circles as Aeonik (Lusion's confirmed
  typeface) and other awards-register brands, OBSERVED directly.

## Color
A real, French-named color-token system confirmed directly in the
  compiled CSS: `.c-beige`/`.c-jaune`/`.c-rose` each map to more than
  one hex value contextually (`#f6b1cf` pink, `#fef7e6` cream,
  `#ffd372` gold) — suggesting these are semantic/role-based tokens
  reused across warm-family colors rather than one-hex-per-name
  literal tokens; `.c-bleu` (`#88c1f8`, sky blue), `.c-noir`
  (`#0e0e0e`, near-black, with a `-webkit-text-stroke` outline variant
  for use on light-on-light contexts), `.c-orange` (`#f15b40`, coral),
  `.c-rouge` (`#e72f63`, red-pink). A warm, multi-hue, candy-adjacent
  palette distinct from every other reference in this library so far.

## THE SCROLL-ANIMATION LAYER — full reconstruction (requested focus)

**Confirmed technology (OBSERVED, direct string fingerprints in the
compiled JS bundle):**
- **GSAP** — 322 occurrences of `gsap`.
- **ScrollTrigger** — 58 occurrences of `ScrollTrigger`/`scrollTrigger`.
- **Lenis** — 31 occurrences of `lenis`/`Lenis` (a smooth-scroll
  library that intercepts native scroll and applies eased,
  momentum-based scrolling — its presence here means the entire
  site's scroll *feel*, not just specific triggered animations, is
  almost certainly modified from native browser scroll, though the
  exact easing/feel cannot be confirmed without rendering).

**Confirmed structural technique — the horizontal-scroll "steps"
sequence:**

```css
.scrollHoriHome{width:max-content;padding:0 0 0 20vw;background:#fef7e6}
.scrollHoriHome .etape{width:60vw;border:1px solid red}
.scrollHoriHome .etapeSpe{width:100vw;margin:0 0 0 10vw}
.scrollHoriHome .etapeText{text-align:center}
```

Read directly (OBSERVED): a wide (`width:max-content`) horizontal
strip container, padded 20vw on the left (likely so the first step
doesn't start flush against the viewport edge), containing individual
`.etape` ("step"/"stage") elements at 60vw width each, plus one
`.etapeSpe` ("special step") at full 100vw width with extra left
margin — a deliberate width variation giving one stage more visual
weight than the others. Given GSAP ScrollTrigger's well-documented
horizontal-pin technique (pinning a section while translating its
content horizontally in response to vertical scroll progress), and
the confirmed presence of both GSAP and ScrollTrigger in the bundle,
this is a **STRONG INFERENCE** (not fully OBSERVED, since the specific
JS wiring connecting ScrollTrigger to this exact container wasn't
traced through the 1.16MB minified bundle) that vertical scroll input
drives horizontal translation through this sequence — the single most
common way to implement exactly this CSS structure with this specific
library combination. The `.etape { border:1px solid red }` rule is
almost certainly a developer debug outline (unlikely to be a shipped
visual choice — red 1px borders on layout elements are a very common
temporary CSS-debugging convention), flagged as such rather than
treated as an intentional design decision.

**Confirmed decorative/secondary motion:**
- `.parallax` — `position:absolute; height:calc(100% + 100px);
  transform:translateY(-100px)` — a background layer deliberately
  oversized and offset, consistent with a parallax element that shifts
  at a different rate than foreground content during scroll (the
  static offset is the "before scroll" state; live parallax movement
  itself would be JS-driven, `Unknown` in behavior).
- `.parallaxEtoile` ("star parallax") — a full-size absolutely
  positioned layer, name suggesting a star-shaped illustrated/
  decorative element with its own parallax behavior, consistent with
  the site's confirmed illustration/3D asset investment (§4 credits).

## THE CARD HOVER LAYER — full reconstruction (requested focus)

**Structure**, confirmed directly from the compiled CSS:

```css
.productThumb{width:33.33%;aspect-ratio:505/690;text-align:center;
  border-top:1px solid #0E0E0E;border-right:1px solid #0E0E0E}
.productThumb:nth-child(3n){border-right:0}
.productThumb:nth-child(1) .hover{clip-path:url(#svgMaskThumb1)}
.productThumb:nth-child(2) .hover{clip-path:url(#svgMaskThumb2)}
/* ...continues per-index through at least svgMaskThumb14... */
.productThumb .decouvrez{
  z-index:3;left:calc(var(--gutter)/2);bottom:calc(var(--gutter)/2);
  border-radius:2em;padding:0 2em;background:#fff;color:#0e0e0e;
  visibility:hidden;transform:translateY(50%);opacity:0;
  transition:.3s cubic-bezier(.65,0,.09,1.38)
}
.productThumb .btnRond{
  z-index:3;position:absolute;right:calc(var(--gutter)/2);
  bottom:calc(var(--gutter)/2);background:#fff;color:#0e0e0e;
  visibility:hidden; /* ...same transform/opacity/transition pattern */
}
a:hover .decouvrez, .productThumb a:hover .btnRond{
  opacity:1;visibility:visible;transform:translate(0)
}
```

Reconstructed mechanism (OBSERVED, every value above read directly
from source):

- **A 3-column product grid** (`width:33.33%`), each card a portrait
  rectangle (aspect-ratio 505:690) with thin black top/right borders
  forming a table-like grid line pattern, the rightmost column in each
  row dropping its right border (`nth-child(3n)`) so the grid doesn't
  double up a border against the container edge.
- **A per-card, individually-numbered SVG clip-path mask** applied to
  a `.hover` image layer — `#svgMaskThumb1` through at least
  `#svgMaskThumb14`, one unique mask per card index, not one shape
  reused across all cards. This means each product thumbnail's hover-
  revealed image is cropped into its *own* distinct silhouette, not a
  uniform rectangle or a single repeated shape — a genuinely bespoke,
  higher-effort technique than a standard "fade to alternate image"
  card hover.
- **Two coordinated call-to-action reveals**: a "Discover" pill
  (`.decouvrez`, bottom-left) and a round button (`.btnRond`, bottom-
  right) — both start hidden (`visibility:hidden; opacity:0;
  transform:translateY(50%)`, i.e. shifted down and invisible) and, on
  hover, become visible, fade in, and slide up to their resting
  position (`transform:translate(0)`).
- **A deliberately bouncy easing curve** —
  `cubic-bezier(.65,0,.09,1.38)` — the `1.38` value (exceeding 1.0)
  is what produces an overshoot: the element's transform animates
  slightly *past* its final resting position before settling back,
  reading as a small spring/bounce rather than a linear or standard
  ease-out slide. This is a specific, deliberate, non-default timing
  choice (a default `ease` or `ease-out` curve never exceeds 1.0),
  confirming real motion-craft attention at the micro-interaction
  level.

**What this session cannot confirm:** the exact shapes of the 14
SVG masks (organic blobs, geometric cutouts, illustrated silhouettes —
`Unknown` without rendering or fetching the SVG asset itself, which
wasn't retrieved this session); the specific hover-image content per
product; the live feel/speed of the bounce; and whether the entire
card (not just the two buttons) has any accompanying scale/zoom
treatment on hover (no such rule was found in this session's CSS
search, but a JS-driven equivalent can't be ruled out).

## Components
The product-card hover system (above); the horizontal-scroll steps
  sequence (above); a shadow/depth button style (`.btnOmbre`, §16); a
  bounce-squash button style (`.bounce2`, §16); a store-locator
  address card (`.addressCard`, paired with Mapbox popup styling — a
  standard utility component, not a distinctive pattern); the footer
  mini-game trigger buttons (§10.10, §26).
```

## 14. Components

Covered inline within §13 above for the two requested deep-dive areas,
consistent with this library's approach for focused technical
investigations.

## 15. Responsive & Mobile Intelligence

```text
Desktop: base structure confirmed via source, including the
  horizontal-scroll steps sequence's desktop-width values (60vw/100vw
  steps).
Tablet/Mobile: a `@media (max-width:767px)` override confirmed
  present for `.scrollHoriHome` specifically (padding values change),
  confirming the horizontal-scroll technique is at least partially
  reconsidered for mobile, not left at desktop viewport-unit values
  unchanged — genuine evidence of responsive attention on exactly the
  component most likely to need it (a horizontal-scroll interaction
  is notoriously harder to get right on touch devices than on
  desktop). Whether it becomes a standard vertical stack on mobile, or
  remains horizontal with touch-scroll support, is `Unknown`. A
  separate `startGameMobile`/`btnEspaceMobile` button variant was also
  confirmed for the footer Easter egg, distinct from the desktop
  "Press Space" version — direct evidence the site's team specifically
  designed a touch-appropriate alternative for a keyboard-dependent
  interaction, rather than leaving it broken on mobile.
```

## 16. Motion Intelligence

```text
IMPLEMENTED MOTION, library-confirmed (JS-driven): the horizontal-
  scroll steps sequence — STRONG INFERENCE (GSAP + ScrollTrigger
  confirmed present; the specific horizontal-pin wiring not traced
  through the minified bundle). Confidence: MEDIUM-HIGH.
IMPLEMENTED MOTION, CSS-confirmed: the product-card hover reveal
  (bouncy `cubic-bezier(.65,0,.09,1.38)` transform/opacity transition,
  §13) — Confidence: HIGH that this exact easing curve and transform
  sequence is what's implemented; `Unknown` on live feel/speed beyond
  the stated `.3s` duration.
IMPLEMENTED MOTION, CSS-confirmed: `.bounce2:hover span` — a squash/
  overshoot scale animation via `bounceSpe2` keyframes (0% scale 1 →
  40% scale 1.03 → 80% scale 0.97 → settle), a subtle "press" bounce,
  almost certainly applied to a button or icon element. A related,
  slightly more pronounced variant (`bounceSpe`: 40% scale 1.05, 80%
  scale 0.96) exists as a separate keyframe set, suggesting at least
  two calibrated bounce intensities are used for different elements.
  Confidence: HIGH (both keyframes and their trigger classes read
  directly from source).
IMPLEMENTED MOTION, CSS-confirmed: `.btnOmbre` — a "shadow button"
  where an orange-red pill (`#f15b40`) sits above a navy (`#2b3d73`)
  `:after`-pseudo-element shadow layer; on hover, the inner span
  translates (`translateY(.15em)`) toward the shadow layer, producing
  a "press down into the shadow" tactile effect. Confidence: HIGH.
IMPLEMENTED MOTION, likely JS-driven, purpose partially confirmed: two
  `<p class="titre" aria-hidden="true">` footer headings, each built
  from individually-classed per-letter `<span>` elements (classes like
  `lb`/`lo`/`lk`/`ls`/`lt` per letter) — strongly suggestive of a
  staggered, per-letter text-reveal or cycling animation (a common
  GSAP SplitText-style technique), marked `aria-hidden="true"` so it's
  correctly excluded from assistive-technology reading order.
  Confidence: MEDIUM-HIGH that a per-letter animation exists; `Unknown`
  on its exact trigger/timing.
OBSERVED MOTION: none — no live rendering available this session.
UNKNOWN MOTION: exact scroll-triggered choreography of the horizontal
  steps sequence; the 14 SVG mask shapes' actual silhouettes; parallax
  layer speed/offset in motion; the footer mini-game's actual
  mechanics once "started."
```

## 17. Product UI as Marketing

Not directly applicable in the SaaS-product sense — this is a
storytelling-driven D2C commerce site, where the "product" being
marketed is a physical beverage. The closest analogue is the bespoke
per-card hover-reveal system (§13), which functions similarly to a
product-preview device: it rewards exploration (hovering) with
additional, individually-crafted visual content per product, a
higher-craft version of the "reveal on hover" mechanism
`45-art-director` §3 documents generally.

## 18. Accessibility

```text
Positive, confirmed signal: the footer's decorative per-letter
  animated headings carry `aria-hidden="true"` (§16) — correctly
  excluding purely decorative animated text from screen-reader
  reading order. This is worth naming explicitly as a good practice,
  not just cataloguing gaps.
Positive, confirmed signal: a dedicated mobile variant of the footer
  Easter-egg trigger (`startGameMobile`) exists alongside the
  keyboard-dependent desktop version (§15) — the team clearly
  considered that "press Space" doesn't work on touch devices, rather
  than leaving the interaction desktop-only.
Unconfirmed: `prefers-reduced-motion` handling was not found in this
  session's CSS search (searched directly, not found) — the same
  specific gap this library has now checked for across several
  motion-heavy references; absence of evidence isn't proof of absence
  (it could exist in a part of the bundle this session's search didn't
  reach), but it's reported as a genuine negative search result.
No WCAG compliance claim is made.
```

## 19. Performance & Engineering Inference

```text
Platform: Shopify (confirmed via `cdn.shopify.com`, theme asset paths,
  and embedded Shopify storefront JSON config) — HIGH CONFIDENCE,
  OBSERVED.
Animation stack: GSAP + ScrollTrigger + Lenis — HIGH CONFIDENCE,
  OBSERVED (direct string fingerprints, not a vendor claim).
Localization: the storefront's own config JSON declares `"locale":
  "fr"` even on the `en.` subdomain, and Weglot (a third-party
  translation-proxy widget) is loaded — HIGH CONFIDENCE, OBSERVED —
  confirming the English version is a translation layer over a native
  French build, not a fully separate localized Shopify build.
Typography: Neue Montreal 2020, a licensed premium typeface (3 weights
  confirmed via `@font-face`) — HIGH CONFIDENCE, OBSERVED.
Third-party integrations confirmed: Mapbox (store locator), Google Tag
  Manager/Analytics, Shopify Pay/portable wallets.
Content hygiene note: a French-language developer comment ("copier
  loop block plus haut si jamais, en enlevant cercle" — roughly "copy
  the loop block above if needed, removing the circle") was found
  present in the page's visible-text extraction — a minor, genuine
  leftover-artifact finding (a code comment that ended up in a
  location this session's text-extraction picked up), consistent in
  kind (though far lower stakes) with this library's recurring
  "unaudited leftover content" finding across other studies.
```

## 20. Psychology

The horizontal-scroll steps sequence and the bespoke per-card hover
masks both function as **discovery rewards** — mechanisms that give a
visitor who explores (scrolls further, hovers a product) something
extra and specifically crafted, rather than uniformly presenting all
content at once. The footer mini-game extends this same logic to its
furthest point: a visitor who scrolls all the way to the bottom of the
page is rewarded with an unexpected, playable delight, not just a
copyright line — a deliberate pacing device that turns "reaching the
end" into its own small payoff rather than simply the page running out
of content.

## 21. Conversion Strategy

```text
A single core action (discover/purchase a product) reinforced by: a
  free-shipping threshold banner (urgency/incentive, header-level), a
  subscription discount (10% off, recurring-revenue incentive), and a
  "Recommended products"/"See all our products" cross-sell mechanism.
  No named-competitor or Us-vs-Them framing was found — the site's
  differentiation argument is carried by tone and craft (§4, §20)
  rather than direct comparison.
```

## 22. Distinctive vs. Generic, and Category-Convention Classification

- **Horizontal-scroll "steps" sequence** — brand/product-specific
  execution of a known scroll-storytelling technique (spatial
  storytelling, per `22-scroll-storytelling`'s vocabulary) — a
  deliberate, higher-effort choice, not a category default for D2C
  beverage sites.
- **Per-card bespoke SVG-mask hover reveal** — brand-specific,
  genuinely uncommon even within the "hover reveals alternate image"
  category convention (most sites reuse one mask/crop shape across all
  cards; this one uses 14+ distinct shapes).
- **Footer mini-game Easter egg** — brand/register-specific,
  experimental/novel per this library's Category Convention
  classification model — not an established convention for D2C
  beverage sites, a genuine differentiator.
- **Free-shipping threshold banner, subscription discount** — category
  conventions, executed conventionally.
- **French-native build with English via translation proxy** —
  a real, specific engineering/localization decision, worth
  classifying as product-specific (driven by the brand's actual
  Quebec/French-Canadian market) rather than a general convention.

## 23. Design DNA

```text
Emotional Register: warm, playful, French-Canadian-casual, craft-
  conscious
Visual Grammar: a warm, multi-hue, French-named color-token system;
  Neue Montreal 2020 typography
Information Architecture: conventional D2C commerce structure with
  three notable craft investments layered on top (scroll steps, card
  hover, footer game)
Hierarchy Strategy: `Unknown` (not rendered)
Typography Strategy: Neue Montreal 2020, 3 weights confirmed
Color Strategy: pink/cream/gold/sky-blue/near-black/coral/red, a
  candy-adjacent warm palette
Layout Strategy: a 3-column product grid with table-style border
  treatment; a horizontal-scroll interlude between vertical sections
Motion Strategy: GSAP + ScrollTrigger + Lenis confirmed; deliberate,
  calibrated bounce/overshoot easing at the micro-interaction level
Interaction Strategy: bespoke per-card hover reveal; a hidden,
  keyboard-and-touch-aware mini-game
Narrative Strategy: a direct, conversational "let's be honest" framing
  device, reinforced by a spatial (horizontal-scroll) storytelling
  interlude
Conversion Strategy: single core action, reinforced by urgency
  (shipping threshold) and recurring-revenue incentive (subscription)
Craft Allocation: real, confirmed investment in both narrative
  mechanics (horizontal scroll) and micro-interaction polish (bounce
  easing, per-card masks) — consistent, not concentrated in only one
  layer
Product-Specific Signature: warmth backed by craft — a playful, French-
  Canadian voice supported by genuinely sophisticated, confirmed
  technical execution, not decoration layered over a generic template
```

---

## 24. Design Problems & Decisions

```text
## Design Problem
Problem: a D2C beverage brand needs to communicate a functional health
  claim (energy without a crash) without adopting the clinical,
  supplement-brand register that claim could easily default to.
Who experiences it: a visitor deciding whether this feels like a
  credible, appealing lifestyle product or a sterile nutraceutical.
Why it matters: register mismatch (clinical tone on a product meant to
  feel fun/energizing) would undercut the actual emotional appeal of
  "energy without the crash."
Constraint: still needs to state real, specific functional claims
  (certified organic, antioxidant content) credibly.
Evidence: STRONG INFERENCE (register and claims both directly
  observed; the underlying tension is inferred). Confidence: MEDIUM-
  HIGH.

## Design Decision
Decision: deliver functional claims in short, warm, conversational
  copy, paired with a playful, illustrated, high-craft interactive
  experience (scroll storytelling, bespoke hover reveals, a hidden
  game) rather than a clinical, stats-forward layout.
Alternative considered: `Unknown` — never fabricated.
Why this decision fits: keeps the functional claims credible (they're
  still stated directly, just not clinically) while letting the warm,
  playful register carry the actual emotional appeal.
Constraint: requires real craft investment (confirmed animation
  library stack, bespoke per-product assets, a credited production
  team) to execute convincingly — a lighter-touch version risks
  reading as merely "cute" without the underlying polish to back it.
Tradeoff: a content-dense, comparison-shopping-focused visitor (one
  who wants a quick nutrition-facts comparison) may find the narrative-
  first structure slower to get through than a more clinical layout
  would be.
Observed outcome: `Unknown` (no conversion/business data available).
Evidence: STRONG INFERENCE. Confidence: MEDIUM-HIGH.
```

## 25. Principles (Level 3)

1. **A functional/health claim can be delivered in a warm,
   conversational register without losing credibility, provided the
   underlying claims stay specific and direct** — the register and the
   claim's substance are separable decisions; softening tone doesn't
   require softening (or hiding) the actual claim.
2. **A per-card bespoke reveal (unique masks/content per item, not one
   repeated treatment) signals meaningfully more craft investment than
   a uniform hover effect** — the marginal cost (14+ individual SVG
   masks vs. one reused shape) is real, and so is the perceptual
   difference.
3. **An overshoot easing curve (a cubic-bezier value exceeding 1.0) is
   a deliberate, calibrated choice, not a default** — worth naming
   explicitly as a specific technique (not just "add some bounce")
   when documenting or reusing this kind of micro-interaction.
4. **A delight beat placed after the conventional narrative arc's
   "Action" close (here, a footer Easter egg) can function as its own
   reward for scroll depth**, distinct from and additional to the
   page's primary conversion goal.
5. **A horizontal-scroll interlude, bounded and reserved for one
   specific narrative purpose, is a more restrained, targeted use of
   spatial storytelling than converting an entire page to horizontal
   scroll** — the technique's value is in its selective, purposeful
   application, not in being the page's dominant navigation model.

---

## 26. Pattern Library

Given the strength of evidence this study was able to gather, four
patterns cleared the promotion gate — the most of any single reference
in this library so far, reflecting how much more of this site's
technique (versus Lusion's) was reconstructible from static source.

**1. Horizontal-Scroll Steps Sequence** (`patterns/storytelling/`) — a
bounded, vertical-scroll-driven horizontal sequence of "stages," with
one stage given deliberate extra visual weight, for a specific
narrative interlude within an otherwise vertically-scrolling page.

**2. Bespoke Per-Card SVG-Mask Hover Reveal** (`patterns/hero/` — filed
under the closest existing category for product/showcase-card
patterns, cross-referencing `09-component-design`) — individually-
shaped SVG clip-path masks (one per card, not one shape reused) for
revealing an alternate hover image, paired with a bouncy-eased,
staggered dual-CTA reveal.

**3. Overshoot-Bounce Button Micro-Interaction** (`patterns/buttons/`)
— a calibrated squash/overshoot scale animation
(`cubic-bezier`-or-keyframe-driven, briefly exceeding and returning
from 100% scale) for hover/press feedback on buttons or small
interactive elements.

**4. Footer Delight Easter Egg** (`patterns/footer/`) — a hidden,
optional interactive reward (here, a mini-game) placed at the very end
of the page's scroll depth, functioning as a payoff for visitors who
reach the footer rather than purely a utility close.

## 27. False Friends

```text
## False Friend
Pattern: Bespoke per-card SVG-mask hover reveals, applied to every
  product/content card on a site regardless of catalog size.
Why it looks reusable: the technique is genuinely well-crafted and
  produces a distinctive, non-generic hover effect.
Hidden dependency: requires authoring (or generating) a unique mask
  shape per item — this scales linearly with catalog size and becomes
  a real production burden for a large catalog (hundreds or thousands
  of products), unlike a single reused mask/crop shape.
Why blindly copying it fails: a large e-commerce catalog adopting this
  technique either faces a large, ongoing asset-production cost, or
  ends up reusing a small number of masks across many products anyway
  — at which point the "bespoke per-item" value proposition is lost
  and a simpler, uniform hover effect would have been equally
  effective for less effort.
Avoid when: the catalog is large enough that per-item bespoke assets
  aren't sustainable to produce and maintain — reserve for small,
  curated product lines (as here: 5 flavour/product entries) where the
  per-item craft investment is proportionate.
```

## 28. Design Anti-Patterns

```text
## Design Anti-Pattern
What happens: a French-language developer comment ("copy the loop
  block above if needed, removing the circle," paraphrased) appears in
  the page's extracted visible-text content.
Why it hurts: a code comment reaching a location visible to page-text
  extraction suggests either a templating artifact leaking into
  rendered output in some condition, or at minimum a housekeeping gap
  in an otherwise polished build — low-severity on its own, but the
  same underlying discipline (auditing what actually ships) this
  library has flagged repeatedly across other studies.
Where appropriate/not: no appropriate context — a genuine, if minor,
  hygiene gap.
Evidence: OBSERVED (comment text found in this session's raw text
  extraction). Confidence: MEDIUM — the exact rendering condition
  under which this becomes visible to an actual site visitor (versus
  only appearing in a raw HTML/template-source fetch) was not
  determined this session.
Better alternative: a build/lint step that strips template comments
  from any output path a visible-text extraction (or a real browser)
  could reach.
```

## 29. Failure Modes

- **Horizontal-Scroll Steps Sequence**, without a well-considered
  mobile/touch adaptation, is a common source of frustrating,
  disorienting scroll-hijacking on touch devices — this study found
  evidence of *some* mobile-specific handling (§15) but couldn't
  confirm it fully resolves this risk.
- **Overshoot-Bounce Button Micro-Interaction**, overused across too
  many elements or with too pronounced an overshoot value, reads as
  toy-like or distracting rather than polished — the technique depends
  on restraint (a small, ~3-5% scale overshoot, as calibrated here)
  and selective application.

## 30. Contradictions Found / Pattern Comparison-Synthesis

No contradiction against existing `patterns/` entries. One genuine
comparison worth recording against the Lusion study: both references
in this library's "storytelling website" research so far invest
heavily in craft-level motion detail, but through opposite technical
strategies — Lusion via WebGL/custom shaders (unobservable from static
source), this reference via a conventional, well-documented library
stack (GSAP/ScrollTrigger/Lenis) plus precise CSS (fully
reconstructible from static source). This is a useful category
distinction for future studies: **a storytelling-driven site's
technical approach materially determines how much of it this library's
tooling can actually verify** — worth checking a site's technology
stack early in any future study specifically to calibrate expectations
for how much of the Motion Intelligence section will be OBSERVED versus
`Unknown`.

## 31. Decision Rules

- IF a functional/health product wants to avoid a clinical register,
  THEN deliver claims in warm, direct, conversational copy while
  keeping the claims themselves specific — don't soften the claim
  itself, only its delivery.
- IF building a per-card hover-reveal system, THEN reserve bespoke,
  individually-authored masks/assets for small, curated catalogs — use
  a uniform, reusable treatment once catalog size makes per-item
  assets unsustainable.
- IF adding a bounce/overshoot micro-interaction, THEN calibrate the
  overshoot modestly (a `cubic-bezier` value only slightly above 1.0,
  or a keyframe scale delta in the low single-digit percentages) and
  apply it selectively, not as a default across every interactive
  element.
- IF a page's primary narrative arc has a clear conversion-focused
  close, THEN consider a small, optional delight beat placed after it
  (in the footer or similar low-stakes location) as a reward for
  visitors who scroll to full depth, distinct from the core conversion
  ask.

## 32. Design Decision Graph

```text
PRODUCT NEED: communicate a functional energy-drink claim (energy
  without the crash) in a way that feels appealing and lifestyle-
  driven, not clinical
     ↓
USER NEED: trust the functional claim while also finding the brand
  likeable/fun enough to want to buy from
     ↓
DESIGN CONSTRAINT: functional claims still need to be stated credibly
  and specifically
     ↓
DESIGN DECISION: pair direct, specific functional copy with a warm,
  conversational voice and a genuinely high-craft interactive
  experience (scroll storytelling, bespoke hover reveals, a hidden
  delight beat)
     ↓
VISUAL/INTERACTION IMPLEMENTATION: GSAP + ScrollTrigger + Lenis-driven
  horizontal-scroll steps sequence; per-card bespoke SVG-mask hover
  reveal with overshoot-eased dual-CTA reveal; calibrated bounce
  micro-interactions; a footer mini-game
     ↓
EXPECTED USER EFFECT: the brand feels credible on substance and
  likeable/memorable on execution simultaneously
     ↓
OBSERVED RESULT: `Unknown` — no conversion/business data available
     ↓
TRANSFERABILITY: ★★★★☆ — reusable with adaptation; the individual
  promoted patterns (§26) transfer well to other warm-register,
  craft-conscious D2C brands; the specific combination (and the
  underlying engineering investment it requires) is more product-
  specific
```

---

## 33. Reuse Matrix

```text
| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
| Horizontal-Scroll Steps Sequence | Storytelling-driven D2C, brand sites | Any, craft-conscious | High (as a bounded interlude) | Whole-page navigation model | HIGH |
| Bespoke Per-Card SVG-Mask Hover Reveal | Small/curated product catalogs | Warm, playful, craft-forward | High (small catalog) | Large catalogs (asset-production burden) | HIGH |
| Overshoot-Bounce Button Micro-Interaction | Any product wanting tactile button feedback | Playful, warm | Medium-High (used selectively) | Overused across many elements | HIGH |
| Footer Delight Easter Egg | Brand/storytelling sites with room for personality | Playful, craft-forward | Medium (register-dependent) | Clinical/enterprise/high-stakes transactional flows | MEDIUM |
```

## 34. Context-Suitability Matrix

```text
                              Best | Good | Neutral | Avoid
Horizontal-Scroll Steps:      D2C/brand storytelling, portfolios —
  Best; general marketing sites with a genuine multi-stage process to
  explain — Good; dense utility SaaS — Avoid
Bespoke Card Hover Masks:     small curated catalogs, D2C — Best;
  mid-size catalogs with a production budget — Neutral; large
  e-commerce catalogs — Avoid
Overshoot-Bounce Micro-interaction: playful/warm consumer products —
  Best; neutral B2B SaaS — Neutral (use restrained); clinical/
  enterprise/financial products — Avoid
Footer Easter Egg:            consumer brand/D2C, portfolios — Best;
  general B2B SaaS — Neutral; regulated/enterprise/transactional
  flows — Avoid
```

## 35. Similar Product Retrieval Tags

```text
d2c-beverage, scroll-storytelling, gsap, scrolltrigger, lenis,
horizontal-scroll, card-hover-reveal, svg-mask, bounce-microinteraction,
footer-easter-egg, bilingual-shopify
```

---

## 36. Category Transfer Rules

```text
### D2C / Consumer Product Brands (any vertical)
Useful: all four promoted patterns transfer natively — this is
  exactly their home category.
Should not transfer unchanged: the specific color palette, copy voice,
  and mask shapes (retune per brand).

### Creative Agencies, Portfolios, Storytelling Sites
Useful: the horizontal-scroll steps sequence and the footer delight
  beat transfer directly; both are register-neutral structural devices.

### B2B SaaS (general), Project Management SaaS, Collaboration SaaS
Useful: the overshoot-bounce micro-interaction, used sparingly and
  calibrated modestly, can add tactile polish to key interactive
  moments (e.g. a save confirmation, a completed-task checkmark)
  without requiring the full playful register.
Should not transfer: the footer Easter egg (register mismatch for most
  B2B contexts) and the bespoke per-card mask system (usually
  incompatible with SaaS catalog/dashboard scale).

### Enterprise / Regulated / Financial Products
None of the four patterns transfer well — the playful register and
  discretionary delight-beat investment are specifically inappropriate
  for these categories' trust requirements.
```

---

## 37. What Should NOT Be Learned, and What Must Not Be Copied

**Superficial/wrong lessons someone might draw, corrected:**

- Wrong: "Every product card should have a unique hover-mask shape." →
  Corrected: this only scales to small, curated catalogs — applied
  to a large catalog it becomes an unsustainable production burden
  (§27's False Friend).
- Wrong: "A footer mini-game is a good idea for any brand." →
  Corrected: it's specifically appropriate for a playful, craft-
  forward consumer register, not for enterprise, regulated, or
  high-stakes transactional contexts (§34).
- Wrong: "This confirms exactly what the horizontal-scroll sequence's
  content/narrative is." → Corrected: this study confirms the
  *structural technique* with high confidence and explicitly could not
  capture that section's specific narrative content this session.

**The Non-Copying Rule, applied to this study:** nothing here should
be read as license to copy this brand's exact copy voice, its color
values, its specific SVG mask shapes, or its footer mini-game's exact
mechanics. What's reusable is the *technique* — a bounded horizontal-
scroll interlude, a per-card bespoke mask system (sized to a small
catalog), a calibrated overshoot-bounce easing curve, and a scroll-
depth delight beat — adapted to a real product's own register, catalog
size, and brand voice.

## 38. Weaknesses & Critique

The most honest critique available from this session's evidence: this
study could not capture the horizontal-scroll sequence's actual
narrative content, which is very likely the site's single most
important storytelling moment given its structural prominence — a real
gap in this study's coverage, named explicitly rather than papered
over with an invented plausible-sounding description. Separately, the
same `prefers-reduced-motion` gap this library has now checked for
across several motion-heavy references was searched for and not found
here either — worth verifying directly before treating this site's
motion approach as a fully accessible reference to emulate wholesale.

## 39. Final Design Intelligence Summary

```text
P0 — foundational
1. Deliver functional/credibility claims in a warm, specific,
   conversational register rather than defaulting to clinical tone —
   soften delivery, not substance.
2. Reserve bespoke, per-item craft investment (unique hover masks, in
   this case) for catalog sizes where the production cost stays
   sustainable.
3. Calibrate any overshoot/bounce easing modestly and apply it
   selectively, not as a blanket default.

P1 — highly reusable
4. A bounded horizontal-scroll interlude is a targeted, register-
   appropriate spatial-storytelling device, distinct from converting
   an entire page to horizontal navigation.
5. A scroll-depth delight beat (placed after the primary conversion
   close) rewards visitors who fully engage, without competing with
   the main conversion goal.
6. Design a touch/mobile-appropriate alternative for any keyboard-
   dependent interaction (this reference's dual desktop/mobile Easter-
   egg triggers).

P2 — situational
7. Individually-shaped SVG clip-path masks per card, for small,
   curated product catalogs specifically.
8. `aria-hidden="true"` on purely decorative animated text, so it's
   correctly excluded from assistive-technology reading order.

P3 — this-instance-specific, do not generalize
9. The specific color-token values, copy voice, mask shapes, and
   footer mini-game mechanics.
```

**The 5 patterns worth remembering:** the horizontal-scroll steps
sequence; the bespoke per-card SVG-mask hover reveal; the overshoot-
bounce micro-interaction; the footer delight Easter egg; softened-
delivery-not-substance for functional health claims.

**The 5 patterns that should never become defaults:** bespoke per-card
masks on a large catalog; an unrestrained/overused bounce effect;
a footer Easter egg on a regulated/enterprise product; a keyboard-only
interaction with no touch equivalent; assuming reduced-motion support
exists without verifying it directly.

**The 5 strongest UX lessons:** register (tone) and substance (claim
specificity) are separable design decisions; per-item bespoke craft
investment has a real production-cost ceiling tied to catalog size;
a scroll-depth delight beat is a distinct narrative tool from the
primary conversion close; touch-appropriate alternatives for keyboard-
dependent interactions are a concrete, checkable requirement, not an
afterthought; a code-hygiene gap (a leaked developer comment) can
surface even in an otherwise highly-polished, professionally-credited
production.

**The 5 strongest visual lessons:** a French-named, warm, multi-hue
color-token system (rather than generic utility names) is a small but
real craft/brand-consistency signal; individually-authored SVG masks
per card produce a genuinely bespoke feel a single reused shape can't
match; a licensed premium typeface (Neue Montreal 2020, confirmed via
`@font-face`) is a real investment signal, the same pattern this
library found with Lusion's Aeonik; a "special," differently-sized
stage within an otherwise uniform sequence (the `.etapeSpe` full-width
step) is a simple, effective way to create emphasis within repetition;
a thin-border, table-style card grid is a clean, minimal-decoration
way to organize a small product catalog.

**The 5 strongest motion lessons:** GSAP + ScrollTrigger + Lenis is a
confirmed, standard, well-documented stack for premium scroll
storytelling — worth recognizing by its fingerprint in future studies
as a strong signal of intentional scroll-craft investment; an
overshoot cubic-bezier value (exceeding 1.0) is the specific technical
detail that produces a bounce/spring feel from a pure CSS transition,
without needing a physics-based animation library; two calibrated
bounce-intensity keyframe sets (subtle vs. more pronounced) suggest
matching bounce intensity to element importance/size, a worthwhile
principle; a per-letter animated text element correctly marked
`aria-hidden="true"` demonstrates that decorative motion and
accessibility aren't in tension when handled deliberately; checking a
site's confirmed technology stack early (library fingerprints) is a
reliable way to calibrate how much of a future study's Motion
Intelligence section will be OBSERVED versus `Unknown`, per this
study's direct contrast with the Lusion study's WebGL-based approach.

**The 5 strongest storytelling lessons:** a direct, "let's be honest"
conversational framing device can substitute for a more conventional
hook-problem-solution structure; a bounded horizontal-scroll interlude
is more restrained and purposeful than converting a whole page to
horizontal navigation; a small, curated product catalog can support a
level of per-item craft investment a larger catalog can't sustain — a
real constraint worth factoring into any narrative-device decision; a
delight beat placed after the primary conversion close extends the
narrative arc past "Action" without diluting it; this reference's
technology stack being fully reconstructible from static source (vs.
Lusion's WebGL opacity) is itself a lesson about how much a site's
technical approach determines its own future study-ability.

**The 5 biggest implementation risks (for a team borrowing these
patterns):** committing to bespoke per-card masks before confirming
catalog size will stay small enough to sustain them; an overshoot
bounce effect calibrated too strongly, reading as toy-like; a
horizontal-scroll interaction with an inadequate touch/mobile fallback;
missing a `prefers-reduced-motion` fallback on a motion-heavy build,
the same gap this study found no evidence was addressed; a leaked
developer comment or template artifact reaching production output
undetected.

**Categories where this reference is most useful:** D2C/consumer
product brands wanting a warm, craft-conscious storytelling site;
any team needing a validated example of a GSAP/ScrollTrigger/Lenis-
based scroll-storytelling stack with reconstructible technique detail
(a meaningfully more study-able reference than a WebGL-based site for
this specific purpose).

**Categories where this reference should NOT influence the design:**
enterprise/regulated/financial products (the playful register and
Easter-egg investment are specifically inappropriate there); large-
catalog e-commerce (the bespoke per-card mask technique doesn't scale).

## 40. Scores

```text
Originality: 7/10 — the horizontal-scroll steps sequence and bespoke
  per-card mask system are both genuinely distinctive, well-evidenced
  techniques; the overall D2C page structure is otherwise conventional.
Storytelling: 6/10 — a real, deliberate narrative device (the scroll
  steps sequence) whose specific content this study could not fully
  capture, capping confidence in a higher score.
Hierarchy: `Unknown` — not assessable without rendering.
Typography: `Unknown` — not assessable without rendering, though the
  confirmed licensed typeface is a positive craft signal.
Motion: 7/10 — the most confidently reconstructed Motion Intelligence
  section in this library to date, on the strength of confirmed
  library fingerprints (GSAP/ScrollTrigger/Lenis) plus precisely
  readable CSS transition/keyframe values; not scored higher since
  live scroll-triggered choreography remains unconfirmed.
Responsive Craft: 6/10 — genuine evidence of mobile-specific
  reconsideration on exactly the components most likely to need it
  (the horizontal-scroll section, the footer Easter-egg trigger), the
  strongest responsive signal found in this library so far, still
  short of a full picture without rendering.
Accessibility: `Unknown`, with two positive confirmed details (correct
  `aria-hidden` usage, a mobile-specific interaction alternative)
  weighed against one confirmed negative-search-result gap
  (`prefers-reduced-motion`).
Performance: `Unknown` — no measurement taken.
Conversion: `Unknown` — a conventional, well-reinforced conversion
  structure per available evidence, no behavioral data to score
  against.
Overall: 7/10 on the evidence actually available — the richest,
  most confidently reconstructed technical/motion picture in this
  library to date, specifically because this site's technique lives
  in a layer (CSS + a standard, fingerprint-able JS library stack)
  this session's tools could actually read, unlike the WebGL-based
  Lusion study.
```

---

## 41. Design Intelligence Record

```text
## Design Intelligence Record

Source: MANA Yerba Maté, https://en.manayerbamate.com/, studied
  2026-08-08

Category: Primary — D2C functional/energy beverage, e-commerce
  (Shopify). Secondary — storytelling-driven brand site.

Product DNA summary: A warm, French-Canadian, craft-conscious D2C
  beverage brand whose scroll-storytelling and micro-interaction layer
  is confirmed built on a standard, well-documented GSAP + ScrollTrigger
  + Lenis stack — meaningfully more reconstructible from static source
  than this library's WebGL-based creative-studio study (Lusion).
  Central confirmed techniques: a bounded horizontal-scroll "steps"
  narrative interlude, a bespoke per-card SVG-mask hover-reveal system
  (individually-shaped, not a single reused mask), calibrated
  overshoot-bounce button micro-interactions, and a footer mini-game
  delight beat.

Category conventions followed: a flavour/product grid, value-
  proposition section, subscription upsell, free-shipping threshold
  banner, store locator — all standard, well-executed D2C conventions.

Category deviations: the depth of scroll-storytelling and micro-
  interaction craft (scroll steps, bespoke masks, a hidden game)
  exceeds typical D2C-beverage investment — an awards-register
  production layered onto a conventional commerce structure.

Differentiation opportunities: apply the horizontal-scroll steps
  device to any product with a genuine multi-stage story to tell;
  apply the bespoke-mask card-hover system to any small, curated
  catalog wanting distinctive, non-generic hover treatment; apply the
  overshoot-bounce and footer-delight-beat principles to any warm-
  register consumer product.

Reuse Matrix: see §33 above (4 rows).

Retrieval tags: d2c-beverage, scroll-storytelling, gsap, scrolltrigger,
  lenis, horizontal-scroll, card-hover-reveal, svg-mask,
  bounce-microinteraction, footer-easter-egg, bilingual-shopify

Patterns promoted to patterns/:
  patterns/storytelling/horizontal-scroll-steps-sequence.md (HIGH)
  patterns/hero/bespoke-card-svg-mask-hover-reveal.md (HIGH)
  patterns/buttons/overshoot-bounce-microinteraction.md (HIGH)
  patterns/footer/footer-delight-easter-egg.md (MEDIUM)

False friends: bespoke per-card SVG masks applied to a large product
  catalog (unsustainable production cost — use a uniform hover
  treatment instead once catalog size grows).

Anti-patterns to avoid: leaked developer/template comments reaching
  visible or extractable page output.

What NOT to copy: the specific copy voice, color values, SVG mask
  shapes, or footer mini-game mechanics.

Future Reference guidance: when a future request involves a D2C/
  consumer product brand wanting warm, craft-conscious scroll
  storytelling, a small curated catalog needing distinctive card
  hover treatment, or a product wanting a calibrated tactile micro-
  interaction — consider these four patterns, adapted to the target
  product's own register and constraints, per the Future Reference /
  Future Recommendation Protocol in `39-website-case-study` §7. Given
  this reference's technology stack is fully fingerprint-confirmed
  (GSAP/ScrollTrigger/Lenis), a future session with rendering access
  could meaningfully deepen this study's Motion Intelligence section
  further — unlike Lusion, the gap here is a tooling limitation on an
  otherwise well-documented technique, not fundamental opacity.
```
