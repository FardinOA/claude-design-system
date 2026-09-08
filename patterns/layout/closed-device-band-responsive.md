# Closed Device-Band Responsive Model

**Category:** layout
**Source:** Two references, both inspiration studies dated 2026-09-08 —
Gabe Abadilla (gabadilla.com), hand-authored; and Framer Lab
(framerlab.dev), platform-emitted.
**Page/section studied:** the compiled stylesheets of both sites.
**Evidence type:** DOM-source evidence — read directly. Gabadilla:
`(max-width:767px) and (min-width:320px)`,
`(max-width:1023px) and (min-width:768px)`,
`(max-width:1279px) and (min-width:1024px)`,
`(max-width:1799px) and (min-width:1280px)`, `(min-width:1800px)`, plus
`@media print`. Framer Lab: `(max-width:719.98px)`,
`(min-width:720px) and (max-width:1099.98px)`,
`(min-width:1100px) and (max-width:1439.98px)`,
`(min-width:1440px) and (max-width:1919.98px)`, `(min-width:1920px)`.

## At a glance
**Classification (A–E):** D — Category evolution. Two independent sources,
one hand-authored and one tool-generated, arrive at the same structure,
which is what makes it a model rather than an idiosyncrasy.
**Why this works, in one sentence:** Non-overlapping min/max bands make
each viewport range a discrete, reviewable design — exactly one rule set
applies at any width — instead of a cascade of overrides.
**Reuse this when:** each width genuinely needs its own composition and
the team reviews layouts per breakpoint.

## Purpose
Making a responsive layout auditable: knowing, for any given viewport,
which single set of rules is in effect.

## Why it works
The mobile-first cascade is a stack: a base layout plus a series of
`min-width` overrides, each inheriting whatever the previous ones left
behind. It is efficient to write and hard to reason about — a bug at
1100px could originate in the base rules or in any of three override
layers, and finding out means reading all of them in order.

A closed band is a single answer. `(min-width:1100px) and
(max-width:1439.98px)` matches exactly one viewport range and nothing
else; the rules inside it are the complete description of that width.
A regression at 1200px can only come from one place. That is the entire
benefit, and for design teams that review each breakpoint as its own
composition, it maps directly onto how the work was actually designed.

The two sources reach it differently, which is informative. Gabadilla
authors device bands by hand with round boundaries (320/768/1024/1280/1800),
reflecting the device classes a designer thinks in. Framer emits them
mechanically with `.98px` upper bounds — the fractional boundary exists to
avoid the one-pixel gap that `max-width: 1099px` + `min-width: 1100px`
leaves on fractional-pixel displays, which is the detail a hand-authored
version usually gets wrong.

## When to use
Marketing and editorial pages where each width is designed separately and
reviewed separately; sites with a small, stable page inventory; and
anywhere a designer hands over per-breakpoint compositions rather than
fluid intent.

## When NOT to use
Fluid and intrinsic layouts, where the point is continuous behaviour
between widths and discrete bands discard it. Component-driven design
systems, where a component must adapt to its container rather than to the
viewport — `@container` queries are the correct tool and bands actively
fight them. And large page inventories, where every new component
multiplies by the number of bands.

## Failure modes
The one-pixel gap is the classic bug: `max-width: 1099px` and
`min-width: 1100px` leave 1099.5px unstyled, which appears on
fractional-DPR displays and browser zoom levels; Framer's `.98px` bounds
exist precisely to close it. Rule duplication is the ongoing cost — every
shared property is repeated in every band, so a colour change touches
five blocks. Browser zoom is the under-tested case: zooming makes the
viewport effectively narrower, so a desktop user at 200% zoom lands in
the tablet band, which must therefore be a genuinely usable layout and
not a phone-shaped compromise. And bands defined by device classes go
stale as device sizes change.

## Transferability
★★★☆☆ Context dependent. **Works especially well for:** marketing and
editorial sites with a small page inventory and per-breakpoint design
review. **Requires:** fractional upper bounds to avoid gaps, a plan for
the duplication, and testing at browser zoom levels rather than only at
device widths. **Does not work well for:** fluid/intrinsic layouts,
container-query component systems, large inventories.
**Why:** the mechanism buys auditability with duplication, and the trade
only pays while the number of bands times the number of components stays
small.

## Confidence
SOURCE-SUPPORTED across both sources — every media query was read
directly from a shipped stylesheet. Neither site was rendered, so what
each band actually produces, and whether the bands are genuinely distinct
compositions rather than minor adjustments, is `Unknown`.

## Retrieval metadata
Product category: marketing sites, portfolios, editorial, publications.
Audience: any, desktop-weighted. Register: any. Primary UX problem:
making a responsive layout auditable per viewport range. Surface: whole
site. Complexity: Medium — simple to write, costly to maintain.
Keywords: responsive, breakpoints, device-bands, media-queries,
min-max-queries, mobile-first-alternative, container-queries.

## Implementation notes
Write closed bands with fractional upper bounds so no width is unstyled:

```css
@media (max-width: 719.98px) { /* … */ }
@media (min-width: 720px)  and (max-width: 1099.98px) { /* … */ }
@media (min-width: 1100px) and (max-width: 1439.98px) { /* … */ }
@media (min-width: 1440px) and (max-width: 1919.98px) { /* … */ }
@media (min-width: 1920px) { /* … */ }
```

Keep genuinely universal properties (colour, type family, radii) outside
the bands entirely, and put only *composition* inside them — otherwise the
duplication becomes unmanageable. Gabadilla also ships an `@media print`
band, which is worth copying: print is a viewport nobody reviews and the
closed-band model makes it a first-class one.

Before adopting this, check whether the layout is actually
band-shaped. If the design intent is "this grid goes from one to two to
three columns as space allows", `grid-template-columns: repeat(auto-fit,
minmax(…, 1fr))` expresses it in one rule and bands express it in five.
For component-level adaptation, use `@container`.

## Accessibility considerations
Browser zoom and OS text scaling both reduce the effective viewport, so a
user at 200% zoom on a desktop will be served the tablet or phone band —
WCAG 1.4.4 (Resize Text) and 1.4.10 (Reflow) are both live here. Test
every band at 200% and 400% zoom, not just at device widths, and ensure
the narrow bands are complete layouts rather than degraded ones, since
zoomed desktop users depend on them. Because bands are viewport-based, a
zoomed user may get a layout tuned for touch: keep hit targets and hover
dependencies gated on `(pointer: coarse)`/`(hover: hover)` separately from
width, or a zoomed mouse user loses hover affordances they still have.
