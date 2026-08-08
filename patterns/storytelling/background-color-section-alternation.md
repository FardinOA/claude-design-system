# Background-Color Section Alternation as Chapter Signal

**Category:** storytelling
**Source:** Lusion (lusion.co), case study dated 2026-08-08
**Page/section studied:** homepage — `is-white-bg` and `is-black-bg`
classes confirmed directly in the compiled stylesheet, applied at the
section level (a section's background color is set per-section, not
fixed for the whole document).
**Evidence type:** CSS-source evidence (class names and associated
background-color rules, read directly via `curl`).

## Purpose
Signals a new "chapter" or shift in the page's argument or mood by
alternating entire sections between two strongly contrasting
background colors, independent of whatever richer content (imagery,
3D, copy) sits on top of each section.

## Why it works
A full-section background-color swap is one of the most legible,
low-ambiguity transition signals available — a visitor doesn't need to
parse a subtle layout or spacing change to register that something
new has started; the entire viewport's dominant color changes. Because
this device operates at the background-color layer, it's also robust
independent of richer content: even if a heavier layer (a WebGL scene,
an image, a video) fails to load or render, the black/white
alternation alone still carries the pacing signal — a structurally
resilient piece of narrative design, not dependent on its most complex
layer to function.

## When to use
Any narrative-driven, portfolio, or storytelling page that benefits
from clear, unambiguous section-to-section pacing signals — especially
where content within each section is otherwise similar enough in
layout that a subtler transition device wouldn't register clearly.

## When NOT to use
Content-dense, utility-focused sections (pricing tables, dashboards,
FAQs, forms) where the goal is scannability and comparison, not
narrative pacing — a jarring background-color shift there competes
with the content rather than supporting it, the same "richness
decreases with content density" principle `45-art-director` §3 already
documents for other background layers.

## Failure modes
Alternating too frequently, or at boundaries with no genuine shift in
the page's argument or mood, turns the device from a meaningful
chapter signal into visual noise — the technique depends on each
alternation corresponding to something real changing, not being
applied mechanically at fixed intervals.

## Transferability
★★★★★ Highly reusable — Works especially well for: narrative marketing
pages, portfolios, storytelling-driven brand sites, scroll-driven
sequences (`22-scroll-storytelling`). Requires: genuine content/mood
shifts at each alternation point, and sufficient contrast between the
two background states to read clearly. Does not work well for:
content-dense, comparison/scanning-focused sections. Why: the
technique's entire value is signal clarity — it degrades gracefully
(still readable, just less meaningful) when overused, but only
delivers real narrative value when each swap tracks an actual shift in
the page's content.

## Confidence
OBSERVED (CSS class names and structure read directly via `curl`).
Confidence: HIGH that the mechanism exists and is applied at the
section level; `Unknown` on the live visual transition (fade speed,
whether it's instant or animated, whether any accompanying motion
occurs) — no renderer was available this session.

## Retrieval metadata
Product category: any narrative/portfolio/storytelling site;
creative agencies; scroll-driven brand experiences. Audience: any.
Business model: any. Register: any (the technique is register-neutral
— the specific color pair chosen carries the register, not the
alternation mechanism itself). Primary UX problem: signaling narrative
pacing/chapter shifts clearly and robustly. Surface: full-section,
throughout a page. Pattern category: storytelling / transitions.
Interaction type: none (a structural/visual state, not an
interaction). Complexity: Low (a per-section background-color class
or token swap). Keywords: chapter-signal, section-alternation,
narrative-pacing, background-color-transition, scroll-storytelling.

## Implementation notes
Apply the background state at the section (not page) level, via a
class or data attribute (e.g. `is-white-bg`/`is-black-bg`, mirroring
the source implementation), so each section explicitly declares its
own state rather than inheriting a global theme. Reserve the
alternation for genuine narrative beats — cross-reference against
`22-scroll-storytelling`'s Scroll Storyboard so each swap corresponds
to an actual planned story beat, not an arbitrary visual choice.

## Accessibility considerations
Verify text/foreground contrast independently within each background
state (both the white and black variants need their own contrast
check, not just one default assumed to carry over) — a common miss
when a component is built once and reused across theme states without
re-verifying contrast in each.
