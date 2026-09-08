# Per-Item Aspect Ratio in a Single Index Grid

**Category:** layout
**Source:** Blake Cyze (cyze.dev), inspiration study dated 2026-09-08
**Page/section studied:** homepage — the "Index" grid mixing shipped
products, client work and small CSS experiments in one list.
**Evidence type:** DOM-source evidence — eight distinct `--card-aspect`
values (`1/1`, `2/3`, `3/2`, `3/4`, `4/3`, `4/5`, `5/4`, `6/5`) were read
directly from the inlined stylesheet.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** When each item declares its own
aspect ratio, the grid stops asserting that its contents are comparable
and starts reading as an index of genuinely different things.
**Reuse this when:** the collection deliberately mixes registers or media
types and you want that difference visible before anything is read.

## Purpose
Making a heterogeneous collection read as heterogeneous, without
resorting to separate sections, separate pages, or category headings.

## Why it works
A uniform card grid makes an implicit claim: these items are the same
kind of thing, at the same scale, and can be compared. That claim is
correct for products and pricing tiers and wrong for a body of work that
contains a shipped app, a client redesign and a thirty-line CSS snippet.
Giving each item its own ratio removes the false equivalence at the
cheapest possible level — before the reader has processed a single word.
The variation is not decoration; it is the information that the items are
not commensurable.

It also solves a practical problem: content that is natively portrait (a
mobile screen), landscape (a dashboard) or square (an icon study) no
longer has to be cropped or letterboxed into a shared frame, so each
thumbnail shows what it actually is.

## When to use
Portfolios, archives and indexes whose contents genuinely differ in kind,
scale or native format. Especially strong when combined with a tag per
item, so the variation is legible rather than merely irregular.

## When NOT to use
Anywhere comparability is the point: pricing tiers, product SKUs, plan
comparisons, dashboard tiles, search results, anything the user is meant
to scan for a decision. There, uneven ratios read as inconsistency and
actively impede the comparison the grid exists to support.

## Failure modes
With too many ratios and no other structure, the grid stops reading as
"deliberately varied" and starts reading as "broken layout" — the source
uses eight ratios across ~60 items, which is roughly one ratio per seven
items and is at the upper end. Ratios that differ only slightly (`5/4`
versus `6/5`) read as a rendering bug rather than as a choice. In a
masonry or wrapping flex context, mixed ratios produce ragged bottom
edges and orphaned rows that need explicit handling.

## Transferability
★★★☆☆ Context dependent. **Works especially well for:** portfolios,
personal archives, editorial indexes, changelogs mixing feature sizes.
**Requires:** a collection that is genuinely heterogeneous, and enough
items that the variation reads as systematic rather than accidental.
**Does not work well for:** comparison surfaces, commerce catalogues,
dashboards. **Why:** the mechanism works by *removing* an equivalence
claim, which is only an improvement when the equivalence was false.

## Confidence
SOURCE-SUPPORTED. The eight ratio values and the mixed content of the
index were read from source; the rendered grid was not observed, so how
the ratios distribute across rows and how the composition resolves at
each breakpoint are inferences.

## Retrieval metadata
Product category: portfolios, archives, personal sites, publications,
changelogs. Audience: any. Register: editorial, restrained. Primary UX
problem: representing a heterogeneous collection without segregating it.
Surface: index / catalogue view. Interaction type: browse. Complexity:
Low. Density: medium-high. Motion intensity: none. Keywords:
aspect-ratio, mixed-grid, heterogeneous-collection, index-page,
portfolio-grid.

## Implementation notes
Declare the ratio per item and consume it once:

```html
<article class="index-item" style="--card-aspect: 3 / 2">
```

```css
.index-item > .thumb { aspect-ratio: var(--card-aspect, 4 / 3); }
```

Always supply a fallback in the `var()` so an item with no declared ratio
still lays out. Keep the ratio set small and visibly distinct — four to
six values across a large collection — and derive each from the content's
native format rather than assigning them for variety. At narrow widths,
consider collapsing to two ratios or one: the variation reads as
intentional across three columns and as chaotic in a single column.

## Accessibility considerations
Aspect ratio alone carries no meaning to a screen reader, so the
information the variation conveys must also exist in text — the source
pairs each item with a one-word tag, which is what makes the visual
variation redundant rather than load-bearing. Ensure `aspect-ratio` does
not clip text content at large font sizes or under browser zoom; apply it
to the media element, not to the card, so a 200%-zoomed title can grow
without being cropped.
