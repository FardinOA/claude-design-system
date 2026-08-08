# Forced Intro Scroll Lock

**Category:** motion
**Source:** Noomo "The Future of Extended Reality" (xr.noomoagency.com),
case study dated 2026-08-08
**Page/section studied:** homepage load sequence — an inline script
confirmed directly in source: `setTimeout(() => document.body.
classList.remove('no-scroll'), 3000)`, paired with a percentage-
counting preloader (`PureCounter`, 0→100, targeting `.preloader-num`).
**Evidence type:** DOM-source evidence (inline `<script>` content read
directly via `curl`).

## Purpose
Deliberately disables scrolling for a short, fixed duration at page
load, ensuring an introductory moment (here, a loading/preloader
sequence) is seen by every visitor before they can scroll past it.

## Why it works
Without a scroll lock, an impatient visitor can scroll immediately on
load, potentially skipping past a preloader or intro animation before
it's had a chance to register at all — undermining the reason it was
built. A short, fixed lock guarantees a minimum, predictable exposure
to the intro moment for every visitor, trading a small amount of
visitor control for consistent delivery of a first impression the team
has deliberately designed.

## When to use
Single-visit or occasional-visit showcase, portfolio, or campaign
pages, where a specific, deliberately-crafted intro moment (a
preloader animation, a brand reveal) is central to the experience and
the page isn't something visitors return to repeatedly.

## When NOT to use
Any frequently-revisited product — a SaaS dashboard, a tool, an app a
visitor opens daily — where a repeated forced wait on every visit
becomes a real, cumulative usability cost rather than a one-time
delight. Also avoid if the locked duration is long, or if the content
shown during the lock isn't genuinely worth the wait — the technique's
acceptability depends entirely on both factors staying favorable.

## Failure modes
Held too long, or applied indiscriminately across every visit
(including repeat visits within the same session or a short time
window), the same mechanism that reads as a polished, deliberate pacing
choice on first encounter quickly becomes a genuine, cumulative
usability complaint — see this pattern's companion False Friend entry
in the source case study for the full reasoning.

## Transferability
★★☆☆☆ Mostly product-specific — Works especially well for: single-
visit showcase/portfolio/campaign pages with a genuinely crafted intro
sequence. Requires: a short, fixed duration and content during the
lock that justifies the wait; ideally scoped to first-time visitors
only (e.g. via a session flag), not confirmed present in the source
implementation. Does not work well for: any frequently-revisited
product or tool. Why: the technique's cost (visitor-control friction)
is fixed and repeats on every application, while its benefit
(guaranteed intro exposure) only matters the first time a given
visitor sees the page — applied to repeat visits, cost accumulates
with no corresponding new benefit.

## Confidence
OBSERVED (the exact JavaScript, read directly from an inline `<script>`
tag). Confidence: HIGH that this mechanism exists and locks scroll for
exactly 3 seconds after page load; `Unknown` whether it's scoped to
first-time visitors only (e.g. via a cookie/session check) or applies
identically on every visit — no such scoping logic was found in this
session's extraction, though it may exist elsewhere in the site's
JavaScript.

## Retrieval metadata
Product category: creative agencies, portfolios, campaign/showcase
microsites. Audience: any (specifically appropriate for first-time/
occasional visitors). Business model: any. Register: any. Primary UX
problem: guaranteeing a deliberately-crafted intro moment is actually
seen, at the cost of a brief, fixed period of reduced visitor control.
Surface: page load, typically paired with a preloader. Pattern
category: motion / interaction / pacing. Interaction type: passive
(scroll-blocking, not itself a triggered animation). Complexity: Low
(a CSS class toggle plus a `setTimeout`). Keywords: scroll-lock,
forced-intro, preloader-pacing, first-visit-experience,
visitor-control-tradeoff.

## Implementation notes
Keep the locked duration short (the source implementation uses 3
seconds) and tie it to a class toggle (`no-scroll` on `<body>`,
removed after the timeout) rather than a more invasive scroll-
prevention technique. Strongly consider scoping the lock to first-time
visitors only (via a session or local-storage flag) so repeat visitors
within the same session aren't subjected to the same wait
unnecessarily — this refinement was not confirmed present in the
source implementation and is recommended as an improvement, not
described as already solved there.

## Accessibility considerations
A forced wait before interaction is a genuine friction point,
potentially more noticeable or frustrating for users relying on
assistive technology or those with motor/cognitive considerations who
may already need more time to orient on a new page — keep the duration
as short as possible, ensure the locked period doesn't also block
keyboard focus or screen-reader announcement of the page's content, and
strongly consider whether the lock is truly necessary versus simply
showing the preloader content without preventing scroll at all.
