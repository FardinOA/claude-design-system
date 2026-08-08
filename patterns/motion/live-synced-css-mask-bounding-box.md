# Live-Synced CSS Mask via Bounding-Box Tracking

**Category:** motion
**Source:** Noomo "The Future of Extended Reality" (xr.noomoagency.com),
case study dated 2026-08-08
**Page/section studied:** homepage — three near-identical, hand-
written inline JavaScript functions found directly in source, each
reading a reference element's `getBoundingClientRect()` and applying
the resulting width/height/position as `mask-size`/`mask-position` on
a separate element, re-run on load, on `MutationObserver`-detected
style changes, and on a 1-second interval fallback. A related, separately
confirmed mobile sequence uses an `IntersectionObserver` to trigger
`mask-animate`/`glasses-animate` classes on a buildings/glasses reveal
pairing.
**Evidence type:** DOM-source evidence (inline `<script>` content read
directly via `curl`).

## Purpose
Keeps a CSS mask (a "reveal window") perfectly aligned to a different,
independently-moving or resizing reference element — enabling a
reveal effect (e.g. one visual layer only visible through the shape/
position of another element) without hardcoding coordinates that would
break the moment either element's size or position changes.

## Why it works
A CSS mask's `mask-size`/`mask-position` are normally static or tied
to the masked element's own box — they don't automatically track a
*different* element's live geometry. A small utility that reads the
reference element's bounding box and writes it onto the mask
properties bridges that gap, letting the reveal window follow
whatever the reference element is doing (moving, resizing, appearing/
disappearing) without needing a heavier animation or WebGL solution.
Layering three trigger mechanisms — an initial call on load, a
`MutationObserver` for style-attribute changes, and a 1-second
interval as a fallback — makes the sync robust even if the primary
observation mechanism misses an update for some reason.

## When to use
Any interface needing a reveal/window/lens effect where the reveal's
shape or position must track a separate, independently-animated or
user-manipulated element — for example, a pair of "glasses" or a
frame that reveals an alternate version of the content behind it as
the frame moves.

## When NOT to use
Simple, static reveal effects where the mask's position and size don't
need to track anything else — a standard CSS mask or clip-path applied
directly to the revealed element is simpler and doesn't need this
additional synchronization layer. Also reconsider for very
performance-sensitive contexts where the 1-second polling interval
(even as just a fallback) adds unnecessary overhead if the primary
`MutationObserver` trigger can be made fully reliable instead.

## Failure modes
Relying too heavily on the interval-based fallback (rather than
ensuring the `MutationObserver` trigger fires reliably for every
relevant change) adds continuous, low-level JavaScript execution that
can be a real performance/battery consideration on lower-powered
devices, especially if used in more than one place on a page
simultaneously.

## Transferability
★★★☆☆ Context dependent — Works especially well for: any product
needing a reveal effect that must track a moving or resizing reference
element (an interactive lens/window metaphor, a demo comparing "before
and after" states, an AR-style reveal). Requires: a genuine use case
where the mask's position/size can't simply be tied to its own
element's box. Does not work well for: static reveal needs, where a
standard mask/clip-path is simpler and sufficient. Why: the technique
adds real implementation complexity specifically to solve the
"tracking a different element" problem — applied where that problem
doesn't exist, it's unnecessary overhead.

## Confidence
OBSERVED (the exact JavaScript implementation, read directly from
inline `<script>` tags in the page source — not inferred from a
library fingerprint). Confidence: HIGH that this mechanism exists and
runs as described; `Unknown` on its exact visual output (no renderer
was available this session to confirm what the resulting reveal
actually looks like).

## Retrieval metadata
Product category: any product needing an interactive reveal/lens
effect (AR/XR-themed content, before/after comparisons, spatial
metaphors). Audience: any. Business model: any. Register: any.
Primary UX problem: keeping a CSS mask synced to a separate, moving
reference element's live geometry. Surface: any component needing a
tracked reveal effect. Pattern category: motion / interaction /
graphics. Interaction type: continuous (load + mutation + interval-
driven), not directly user-triggered by itself (though the reference
element it tracks may be interactive). Complexity: Medium (vanilla
JavaScript, no library dependency, but requires careful handling of
unit conversion — vw/vh to pixels — and multiple trigger mechanisms).
Keywords: css-mask-sync, bounding-box-tracking, mutation-observer,
reveal-window, lens-effect.

## Implementation notes
Read the reference element's geometry via `getBoundingClientRect()`
and apply it to the target element's `mask-size`/`mask-position`
inline styles. Trigger the sync function on `window.onload`, via a
`MutationObserver` watching the reference element's `style` attribute
(`attributeFilter: ['style']`), and as a fallback via
`setInterval(syncFn, 1000)` — the layered approach in the source
implementation is a pragmatic, defensive pattern worth replicating
rather than relying on any single trigger alone. Convert `vw`/`vh`-
based position values to pixels explicitly if the reference element's
positioning uses viewport units, since `mask-position` needs
consistent units to compute correctly.

## Accessibility considerations
Purely visual/decorative — ensure the content being revealed through
the mask has a non-visual equivalent available in the DOM (for screen-
reader users) if it communicates information essential to
understanding the page, not solely through the masked visual reveal.
