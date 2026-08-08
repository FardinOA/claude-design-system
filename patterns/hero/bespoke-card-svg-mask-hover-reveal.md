# Bespoke Per-Card SVG-Mask Hover Reveal

**Category:** hero
**Source:** MANA Yerba Maté (en.manayerbamate.com), case study dated
2026-08-08
**Page/section studied:** homepage product/flavour grid —
`.productThumb` cards, reconstructed directly from the compiled
stylesheet: individually-numbered SVG clip-path masks
(`#svgMaskThumb1` through at least `#svgMaskThumb14`, one unique mask
per card index) applied to a `.hover` image layer, paired with a
`.decouvrez` ("Discover") pill and a `.btnRond` round button, both
hidden by default and revealed via a `cubic-bezier(.65,0,.09,1.38)`
transition.
**Evidence type:** DOM-source evidence + CSS-source evidence (class
structure, clip-path references, and transition values read directly
via `curl`).

## Purpose
Gives each product/content card its own distinctively-shaped hover
reveal — rather than a uniform rectangular fade or crop shared across
every card — while surfacing a clear call-to-action (a "Discover"
label and a round button) with deliberate, tactile motion.

## Why it works
Reusing one hover-reveal shape across every card is a common, cheap
technique; authoring a unique SVG clip-path mask per card is a
noticeably higher-effort choice that reads as bespoke craft rather
than a templated default — the marginal production cost (one mask per
item, not one mask total) is exactly what makes it feel individually
considered. Layering a deliberately bouncy, overshoot-eased dual-CTA
reveal (a cubic-bezier value exceeding 1.0, producing a small spring/
overshoot before settling) on top adds tactile, premium-feeling polish
to the interaction itself, not just the visual crop.

## When to use
A small, curated product or content catalog (a handful to a few dozen
items) where per-item craft investment is sustainable and where the
brand's register calls for a distinctive, non-generic hover treatment
— particularly effective for D2C/consumer product grids wanting to
signal quality and attention to detail.

## When NOT to use
Large e-commerce catalogs (hundreds or thousands of items) — see the
source case study's False Friend entry: authoring a unique mask per
item doesn't scale, and reusing a small number of masks across a large
catalog loses the technique's actual value proposition while still
carrying its complexity cost. Use a uniform, reusable hover treatment
instead once catalog size makes per-item bespoke assets unsustainable.

## Failure modes
If the individual mask shapes are too subtle or similar to register as
genuinely distinct from each other, the added production cost doesn't
pay off in perceived craft. If the dual-CTA reveal's overshoot easing
is too pronounced, it can read as excessive or toy-like rather than
polished — the technique depends on restraint in the overshoot amount
(a modest cubic-bezier overshoot, not an extreme one).

## Transferability
★★★☆☆ Context dependent — Works especially well for: small, curated
D2C/consumer product catalogs wanting distinctive, non-generic hover
treatment. Requires: catalog size small enough to sustain per-item
bespoke assets, and design/production capacity to author individually-
shaped masks. Does not work well for: large e-commerce catalogs, or
any context where a simpler, uniform hover effect would deliver
comparable value for meaningfully less production cost. Why: the
technique's entire value proposition is per-item bespoke craft — remove
the "small, curated catalog" precondition and the cost/benefit balance
inverts.

## Confidence
OBSERVED (CSS structure, clip-path references by index, and transition
values all read directly via `curl`). Confidence: HIGH on the
mechanism's structure and easing values; `Unknown` on the actual mask
shapes' visual silhouettes (the SVG asset itself was not fetched this
session) and on live hover feel/timing beyond the stated `.3s`
duration.

## Retrieval metadata
Product category: D2C/consumer product grids, small curated
catalogs, portfolio/showcase grids. Audience: any. Business model:
e-commerce, portfolio/showcase. Register: craft-forward, premium-
consumer. Primary UX problem: making a product-hover reveal feel
individually considered rather than templated, while surfacing a clear
CTA. Surface: product/content card grid. Pattern category: hero /
component-hover (filed under `hero/` as the closest existing category
for showcase-card patterns; cross-references `09-component-design`).
Interaction type: hover-triggered reveal. Complexity: Medium-High
(requires per-item SVG mask authoring, not just a shared CSS
treatment). Keywords: svg-clip-path, bespoke-hover-reveal,
per-card-mask, overshoot-easing, product-card-cta-reveal.

## Implementation notes
Author each card's mask as a distinct SVG `clipPath` definition,
referenced by index or item ID (`clip-path: url(#maskId)`), rather
than sharing one mask definition across all cards. Keep both CTA
elements (a label/pill and an icon/round button) hidden by default
(`visibility:hidden; opacity:0`, offset via `transform`) and reveal
them on hover with a shared, deliberately overshoot-eased transition —
a `cubic-bezier` value with its third or fourth control point exceeding
1.0 (e.g. `cubic-bezier(.65,0,.09,1.38)`, as in the source
implementation) is the specific technique that produces the spring/
overshoot feel from a standard CSS transition, no animation library
required.

## Accessibility considerations
Ensure the hover-revealed CTAs (the "Discover" label and round button)
have keyboard-accessible equivalents — a hover-only reveal excludes
keyboard-only users unless the same elements also appear on focus
(`:focus-within` or equivalent), not confirmed present in the source
implementation and flagged as a requirement to verify/add. Also ensure
the underlying product information (name, category) isn't communicated
solely through the hover-revealed state, so it remains accessible to
users who never trigger the hover/focus state.
