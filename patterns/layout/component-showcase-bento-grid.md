# Component-Showcase Bento Grid

**Category:** layout
**Source:** Aceternity "Schedule Marketing Template", case study dated
2026-08-08
**Page/section studied:** live template
(`schedule-template-aceternity.vercel.app`) — the "Features so good
you'll Love us" bento-grid section, a 5-column, fixed-row-height
(`auto-rows-[25rem]`) CSS grid containing a world-map/analytics card,
a "Superb Analytics" dashboard-style card, a wallet/payment card, a
chat/DM-style card, and a team-task/kanban-style card.
**Evidence type:** DOM-source evidence (raw HTML/CSS classes and text
read directly via `curl`).

## Purpose
Demonstrates a UI component library or template's visual/interaction
range within one page section, by showing genuinely varied widget
types rather than a uniform icon-title-description feature list.

## Why it works
A buyer evaluating a component library or template needs evidence of
*breadth* — can it build a payment UI, a chat UI, a dashboard, a task
board — more than they need to believe any single fictional feature
claim. A fixed-row-height bento grid lets each card be a genuinely
different, self-contained widget type instead of a repeated template,
which is exactly the axis a template/library buyer is actually
evaluating.

## When to use
Template, component-library, design-system, or portfolio marketing
specifically — anywhere the audience is evaluating visual/component
*range* rather than deciding whether to trust a specific product's
feature claims.

## When NOT to use
A real product's actual features section. On a real product, this
technique's incoherence (cards unrelated to what the product does)
actively confuses a buyer instead of informing them — see the source
case study's Design Anti-Patterns and Failure Modes sections for the
specific reasoning. If reused for a real product, every card's content
must stay coherent with an actual product capability — the *grid
structure* transfers, the *unrelated widget content* does not.

## Failure modes
Used for a real product, this pattern collapses into the same failure
a generic features-list would have, plus an added incoherence penalty:
a visitor who notices the cards don't relate to the actual product
loses trust in the page's craftsmanship, not just its persuasiveness.

## Transferability
★★★☆☆ Context dependent — Works especially well for: template/
component-library marketing, portfolio sites, design-tool showcases.
Requires: an audience genuinely evaluating visual/component range, not
a specific product's value proposition. Does not work well for: real,
single-product SaaS marketing where feature coherence matters more
than visual variety. Why: the pattern's entire value proposition is
demonstrating breadth — remove the "buyer is evaluating breadth"
precondition and the incoherence becomes a liability instead of an
asset.

## Confidence
OBSERVED (raw HTML/CSS/copy read directly). Confidence: HIGH on
implementation and content; the live rendered visual/interaction feel
could not be verified this session.

## Retrieval metadata
Product category: dev tooling, UI component libraries, design
templates, portfolio/agency sites. Audience: developers/designers
evaluating a library or template for reuse. Business model: template/
license sales, portfolio lead-generation. Register: any. Primary UX
problem: demonstrating component/visual range within one page section.
Surface: features section of a marketing/demo page. Pattern category:
layout / component-showcase. Interaction type: static grid (no
interaction confirmed). Complexity: Medium (requires several distinct,
polished widget-card designs, not one repeated template). Density:
High. Motion intensity: `Unknown`. Keywords: bento-grid,
component-showcase, template-marketing, widget-variety,
portfolio-features-section.

## Implementation notes
Use a CSS grid with a fixed row height (`auto-rows-[Nrem]`) and varied
column/row spans per card so each widget can have its own internal
layout without breaking the grid's overall rhythm. Keep each card
genuinely self-contained (its own mock data, its own visual treatment)
rather than sharing a single card template with swapped icons/text —
the variety itself is the point.

## Accessibility considerations
A visually dense, highly varied grid needs a clear heading structure
and consistent focus order despite the visual irregularity — ensure
DOM order matches the intended reading order even where CSS grid
placement (`col-span`, `row-span`) visually reorders cards, so keyboard
and screen-reader navigation isn't scrambled relative to the visual
layout. Not confirmed present or absent on this reference (`Unknown`);
flagged as a requirement for anyone implementing this pattern.
