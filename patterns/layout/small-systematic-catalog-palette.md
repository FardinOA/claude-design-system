# Small Systematic Color Palette at Catalog Scale

**Category:** layout
**Source:** Nicolai's Template Club (nicolaipalmkvist.com), case study
dated 2026-08-08
**Page/section studied:** homepage — a 50+-item, category-filterable
template catalog, reconstructed from Elementor's own generated,
page-accurate CSS files. A quantitative count of every `background-
color`, `color`, and `border-color` rule across all six of the site's
Elementor stylesheets found the same small set of hex values (a blue
family: `#2F7FFE`/`#0071E3`/`#0740F9`/`#063AE3`/`#467FF7`/`#25409E`/
`#1C244B`; a green family: `#33D18D`/`#2FC484`/`#2BB67A`) reused
consistently across text, border, and background roles, against a
light/near-white canvas.
**Evidence type:** CSS-source evidence (raw hex-value counts, read
directly via `curl`+`python` across all page-accurate stylesheets).

## Purpose
Produces visual coherence across a large, categorically varied product
or content catalog by reusing a small, disciplined set of colors
across multiple CSS roles (text, border, occasional background),
rather than expanding the palette per new item or category.

## Why it works
A large catalog (this source reference has 50+ items across several
distinct categories) naturally risks feeling fragmented if each new
item or section reaches for its own color choices. Constraining the
system to a small, deliberately reused value set — confirmed here by
finding nearly the same hex values appearing across text-color,
border-color, and background-color rules rather than a different color
per property — means the catalog reads as the output of one considered
design system even as its individual content varies widely. The
discipline is in the *value set being small and reused*, not in any
specific hue chosen.

## When to use
Any product with a large, visually-varied catalog, grid, or repeated-
component surface (a template marketplace, a product catalog, a
component library, a multi-category content site) where consistency
across many individually-styled items matters more than per-item
customization.

## When NOT to use
Very small, low-content-volume sites with few repeated components,
where the coherence problem this pattern solves doesn't really exist
— a single-page portfolio or a landing page with a handful of sections
has less need for this specific discipline (though it remains
harmless there too).

## Failure modes
The pattern degrades gradually, not suddenly: each time a new catalog
item or category is added with a new one-off color instead of reusing
the existing set, the system's coherence erodes a little — the
discipline has to be maintained ongoing, not just established once at
launch.

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for: template/
design-asset marketplaces, product catalogs, component libraries, any
multi-category commerce or content site. Requires: an actual, ongoing
discipline of checking the existing palette before adding a new color,
not just an initial good choice. Does not work well for: very small,
low-component-volume sites with little need for cross-item consistency
(though it's not actively harmful there, just less necessary). Why:
the pattern's value is proportional to how much repeated, varied
content a product actually has to hold together visually — the
technique's ROI grows with catalog scale.

## Confidence
OBSERVED (raw hex-value counts across all six Elementor-generated,
page-accurate stylesheets, read directly via `curl`+`python`).
Confidence: HIGH on the palette's composition and its reuse across CSS
roles; this is a rule-frequency count, not a measured pixel-coverage
percentage — see the source case study's `reference.md` for that
methodology distinction.

## Retrieval metadata
Product category: template/design-asset marketplaces, product
catalogs, component libraries, multi-category commerce/content sites.
Audience: any. Business model: any (particularly relevant for
commerce/catalog products). Register: any (register-neutral mechanism;
the specific colors chosen carry the register, not the reuse
discipline itself). Primary UX problem: maintaining visual coherence
across a large, individually-varied catalog without a rigid or
repetitive component design. Surface: full catalog/grid, cross-page.
Pattern category: layout / color-system. Interaction type: none (a
design-system discipline, not an interaction). Complexity: Low
(a content-strategy/design-governance discipline more than an
engineering one). Keywords: systematic-palette, catalog-scale-color,
color-reuse-across-roles, design-system-discipline, small-palette.

## Implementation notes
Before adding a new color anywhere in a growing catalog (a new badge
color, a new category's accent), check the existing palette first and
reuse a value already in the system unless there's a specific,
stated reason a new one is needed. Track the palette as a small,
explicit, named set (not just "whatever's been used so far") so it's
easy for any contributor to check against — this pattern's biggest
risk is silent, gradual erosion from good-faith one-off additions, not
a single bad decision.

## Accessibility considerations
A small, reused palette makes a contrast audit meaningfully easier
(only a handful of foreground/background combinations to check, not
one per item) — verify each actual pairing used (e.g. white text on
the palette's saturated colors) against WCAG AA contrast requirements
once, since a small palette's contrast correctness, once verified,
holds across every place that pairing is reused.
