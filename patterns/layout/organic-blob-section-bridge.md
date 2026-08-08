# Organic Blob Section Bridge

**Category:** layout
**Register fit:** playful / warm / organic (food, kids, wellness,
lifestyle, consumer brands) — see When NOT to Use for the registers
this actively works against.
**Source:** `impeccify.com` "Frosty Delight" ice-cream landing page,
case study dated 2026-08-08 (`references/inspiration/
frosty-delight-icecream-landing/analysis.md`)

## Purpose

Solves the "sections feel like independently stacked blocks" problem
without adding a real narrative sequence (`22-scroll-storytelling`) —
a lighter-weight continuity device for pages that are a conventional
section stack, not a scroll-driven story, but still want adjacent
sections to read as one composition instead of two boxes with a line
between them.

## Why it works

A single organic ("blob") background shape originates behind a hero's
foreground content (in the source, a product photograph) and its own
silhouette continues, uninterrupted, into the top edge of the very
next section — that section's background color picks up exactly where
the blob's edge left off, so the boundary between "hero" and "next
section" is a continuous curved line belonging to one shape, not two
independently-bordered rectangles stacked on top of each other. The
eye reads it as one background field with two different foreground
contents sitting on it, which is a meaningfully cheaper way to
manufacture compositional continuity than the shape ever needing to
animate or scroll-link (`19-motion-principles`'s "why does this move"
gate doesn't even apply — the technique works as a static asset).

## When to use

- A conventional, non-narrative section stack (hero → features →
  catalog → …) where the register can tolerate organic, non-rectilinear
  shapes and the team wants one or two section boundaries to feel
  composed rather than a plain color change.
- Best deployed at the *highest-value* boundary on the page (typically
  hero → first content section, where the first scroll interaction
  happens) rather than spread thin across every section — see When NOT
  to Use for what happens if it's abandoned after one use versus
  applied everywhere.

## When NOT to use

- Quiet/premium/clinical/enterprise registers (`design-philosophy` §3)
  — organic blob shapes read as playful/consumer, not restrained; a
  fintech or B2B SaaS page reaching for this would undercut its own
  register.
- Dense, content-heavy, or data-heavy sections (pricing tables,
  dashboards, docs) — per `45-art-director`'s Background Decision
  Stack, atmosphere/texture layers should recede as content density
  increases; a blob shape behind a pricing table competes with what
  the user is trying to compare.
- Used at exactly one section boundary and nowhere else on an
  otherwise hard-edged page, with no stated reason — this reads as an
  abandoned idea, not a restrained one (this is the actual gap
  observed in the source reference itself: the technique appears once,
  at the hero, and every other section boundary on the page reverts to
  a plain edge with no acknowledgment of the inconsistency). Either
  commit the technique to the page's key transitions or don't start it.

## Implementation notes

- The shape is a single background SVG/vector asset (or an inline
  clip-path/mask), not two separately-colored section backgrounds that
  merely happen to align — the two sections' background elements need
  to reference the *same* shape/path data (or one continuous SVG
  spanning both sections) so the boundary can't drift out of alignment
  if either section's height changes independently (e.g. due to
  responsive reflow or content length changes).
- At the responsive breakpoint where the layout reflows (e.g. hero
  content stacks vertically on mobile), the blob shape's proportions
  need their own deliberate mobile composition — a shape tuned for a
  wide desktop hero will not automatically look correct compressed
  into a narrow mobile viewport; treat the shape itself as a
  responsive asset with its own breakpoint behavior, not something
  that just scales.
- Keep the shape itself decorative-only (no text or critical UI sits
  directly on the blob's own color without a checked contrast pass) —
  its job is compositional continuity, not to carry content.

## Accessibility considerations

- Purely decorative background shape: mark it `aria-hidden="true"` (or
  implement as a CSS background, not an `<img>`) so it isn't announced
  to assistive technology as content.
- If any text sits on the shape's fill color rather than the section's
  base surface color, that text's contrast needs an explicit check
  against WCAG AA independent of the base-surface contrast pass — a
  blob shape frequently has a different lightness than the section
  background it sits within.
