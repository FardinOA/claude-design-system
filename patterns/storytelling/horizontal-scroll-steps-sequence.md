# Horizontal-Scroll Steps Sequence

**Category:** storytelling
**Source:** MANA Yerba Maté (en.manayerbamate.com), case study dated
2026-08-08
**Page/section studied:** homepage — `.scrollHoriHome` section,
reconstructed directly from the compiled stylesheet
(`.scrollHoriHome .etape` / `.etapeSpe` structure), with GSAP and
ScrollTrigger confirmed as active libraries via direct string
fingerprints in the site's compiled JavaScript bundle.
**Evidence type:** CSS-source evidence + DOM-source evidence (class
structure and library fingerprints read directly via `curl`).

## Purpose
Creates a bounded, deliberate narrative interlude within an otherwise
vertically-scrolling page by translating vertical scroll input into
horizontal movement through a sequence of "stages" — a spatial
storytelling device (per `22-scroll-storytelling`'s vocabulary) for
content that benefits from being experienced as a sequence rather than
a stacked list.

## Why it works
Horizontal movement, used sparingly and only where a genuine sequence
exists, reads as a deliberate narrative choice precisely because it
departs from the page's default vertical flow — the departure itself
signals "pay attention, this is a sequence, not just more content."
Giving one stage in the sequence extra visual weight (a full-viewport-
width "special" step among otherwise uniform-width steps, confirmed in
the source implementation) creates emphasis within repetition, letting
the sequence build toward or highlight one particular moment rather
than presenting every stage with equal weight.

## When to use
A specific, bounded content sequence (a process explanation, an
origin story, a set of product-journey steps) within a page that is
otherwise vertically scrolling — where the content genuinely benefits
from sequential, one-at-a-time pacing rather than being scannable all
at once.

## When NOT to use
As the page's dominant or sole navigation model (converting an entire
site to horizontal scroll) — that removes the technique's core value
(a deliberate departure from the norm) and introduces real usability
and mobile-adaptation risk across the whole experience. Also avoid for
content that doesn't have a genuine sequential relationship — forcing
unrelated content into a horizontal sequence for visual novelty alone
manufactures a story that isn't there.

## Failure modes
Without a confirmed, well-tested mobile/touch adaptation, horizontal-
scroll sections are a common source of disorienting scroll-hijacking
on touch devices — visitors expecting a vertical swipe getting
unexpected horizontal movement, or vice versa. The technique also
fails if too many stages are included, turning a focused sequence into
an exhausting scroll distance with no clear end in sight.

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for:
storytelling-driven brand/D2C sites, portfolios, any product with a
genuine multi-stage process or narrative to walk through. Requires: a
real sequential relationship between the stages (not retrofitted for
novelty), a confirmed, deliberately-designed mobile/touch adaptation,
and restraint on stage count (this source implementation appears to
use a small, bounded number of stages, not an extended sequence).
Does not work well for: whole-page navigation, content with no genuine
sequence, or any context where scroll-hijacking risk on touch devices
hasn't been specifically addressed. Why: the technique's persuasive/
narrative power comes from being a deliberate, bounded departure from
default scroll behavior — overextended or applied without a real
sequence, it becomes disorienting rather than meaningful.

## Confidence
OBSERVED for the CSS structure (container, step widths, the "special"
full-width step) and the confirmed presence of GSAP/ScrollTrigger in
the compiled JS. STRONG INFERENCE (not fully OBSERVED) that
ScrollTrigger's horizontal-pin technique specifically drives this
section, based on the CSS structure being consistent with that
well-documented pattern and the relevant libraries being confirmed
present — the exact JS wiring was not traced through the minified
bundle. Live scroll-triggered behavior and the section's specific
narrative content are `Unknown` — no renderer was available this
session, and neither is asserted.

## Retrieval metadata
Product category: D2C/consumer brands, storytelling-driven marketing
sites, portfolios, any product with a genuine process/sequence to
explain. Audience: any. Business model: any. Register: any (the
technique is register-neutral; content and surrounding visual
treatment carry the specific register). Primary UX problem: giving a
bounded content sequence deliberate, one-at-a-time pacing distinct
from the page's default vertical scroll. Surface: a specific,
bounded section, not the whole page. Pattern category: storytelling /
scroll-driven. Interaction type: scroll-driven (passive, no click
required). Complexity: High (requires a scroll-linked animation
library — GSAP ScrollTrigger or equivalent — correctly configured for
horizontal-pin behavior, plus real mobile/touch adaptation work).
Keywords: horizontal-scroll, scrolltrigger-pin, spatial-storytelling,
scroll-driven-sequence, step-by-step-narrative.

## Implementation notes
Use a scroll-linked animation library's horizontal-pin capability
(GSAP ScrollTrigger's `pin` + horizontal `x` translation is the
best-documented approach, confirmed as the library in use in the
source reference) rather than building a custom scroll-listener
implementation from scratch. Size the sequence's total scroll distance
deliberately — long enough to give each stage room to be read/absorbed,
short enough that the sequence has a clearly perceivable end. Give at
minimum one stage differentiated visual weight (a different width, as
in the source implementation) if the sequence has a genuine point of
emphasis, rather than treating every stage as equally weighted by
default.

## Accessibility considerations
Provide a way for keyboard and assistive-technology users to access
the sequence's content without depending on horizontal-scroll-via-
vertical-scroll interaction — ensure the underlying content remains in
a logical DOM reading order regardless of the visual scroll mechanism,
and verify the section doesn't trap keyboard focus or scroll position
unexpectedly. Not confirmed present or absent in the source
implementation (`Unknown`); flagged as a requirement for anyone
implementing this pattern, along with a `prefers-reduced-motion`
fallback per `19-motion-principles` §5.
