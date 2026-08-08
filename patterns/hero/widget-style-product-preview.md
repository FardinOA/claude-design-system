# Widget-Style Product Preview in Hero

**Category:** hero
**Source:** Aceternity "Schedule Marketing Template", case study dated
2026-08-08
**Page/section studied:** live template
(`schedule-template-aceternity.vercel.app`) — hero section's schedule/
calendar widget card (two mock meetings, avatar stacks, a platform tag
"on Gmeet," a category tag "Marketing," a status-bar-style "9:41"
header).
**Evidence type:** DOM-source evidence (raw HTML/CSS classes and text
read directly via `curl`).

## Purpose
Gives a hero section a believable, product-in-use visual without
requiring a full, real app screenshot — useful when no presentable
real UI exists yet.

## Why it works
A full app screenshot requires the actual product to be visually
mature and legible at a glance; a mocked, purpose-built widget card
(a small, self-contained UI fragment showing plausible mock data) can
communicate "here's roughly what using this looks like" at a fraction
of the design/build cost, and without exposing an unfinished or
unpolished real interface.

## When to use
Pre-launch, early-stage, or template/demo contexts where a real,
presentable product UI doesn't exist yet, isn't ready to show, or
would need to be built specifically for marketing purposes anyway.

## When NOT to use
Once a real, presentable product UI exists — at that point, showing
the actual product (per this library's Huly study,
`patterns/conversion/live-product-cta.md`) is the stronger choice: a
permanently-mocked widget that never matches the real app risks a
credibility gap once a visitor notices the marketing preview isn't
what they actually get after signing up.

## Failure modes
Left in place indefinitely after a real UI becomes available, this
pattern quietly degrades from "reasonable interim technique" into
"marketing that doesn't match the product," which is a more damaging
trust failure than never having shown a preview at all.

## Transferability
★★★☆☆ Context dependent — Works especially well for: pre-launch
landing pages, templates/demos, and early-access products with no
finished UI yet. Requires: an explicit internal plan to replace the
mock widget with the real product once one exists — this pattern
should never be treated as a permanent choice. Does not work well for:
any product with a real, presentable UI already built — use it
instead. Why: the pattern's value is entirely about bridging a gap
before a real asset exists; once that asset exists, the mock version
actively works against the trust it was originally building.

## Confidence
OBSERVED (raw HTML/CSS/copy read directly). Confidence: HIGH on
implementation and content; the live rendered visual/interaction feel
could not be verified this session.

## Retrieval metadata
Product category: any SaaS, especially pre-launch/early-stage
products, and templates/demos. Audience: any. Business model: any.
Register: any. Primary UX problem: giving an abstract product claim a
concrete, believable visual anchor before a real UI is ready. Surface:
hero section. Pattern category: hero / product-preview. Interaction
type: static (no interaction confirmed). Complexity: Low-Medium.
Motion intensity: `Unknown`. Keywords: hero-widget, mock-data-preview,
pre-launch-hero, product-in-use-visual, interim-technique.

## Implementation notes
Keep mock data plausible and specific (named mock participants, real-
seeming timestamps, a real integration name like "Gmeet") rather than
generic placeholder text — specificity is what makes a mocked widget
read as believable rather than obviously fake. Track this as a
deliberately temporary asset (e.g. a linked ticket or a launch-
checklist item) so it doesn't silently become permanent past the point
a real UI exists to replace it.

## Accessibility considerations
Ensure any status/platform/category tags inside the widget (e.g. "on
Gmeet," "Marketing") are conveyed through actual text, not solely
through icon or color, so the mock preview doesn't set a lower
accessibility bar than the real product it's previewing will need to
meet.
