# Custom-Property-Driven Sort Order

**Category:** layout
**Source:** Blake Cyze (cyze.dev), inspiration study dated 2026-09-08
**Page/section studied:** homepage — the single "Index" grid of ~60
projects and CSS snippets, under three tab labels (Featured / Projects /
Snippets).
**Evidence type:** DOM-source evidence — 13 distinct `--order-newest:`
values (0–12) and 13 matching `--order-oldest:` values were read
directly from the inlined stylesheet, one per index position.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle. The
mechanism is a general technique for collections with a small fixed set
of orderings; nothing about it is specific to portfolios.
**Why this works, in one sentence:** Precomputing every ordering as a
custom property on the item turns "sort" into a single class change that
CSS resolves through `order`, so no list is re-rendered, re-measured or
re-mounted.
**Reuse this when:** the collection has two or three known orderings that
don't depend on runtime data.

## Purpose
Sorting and filtering a rendered collection without a client-side layout
runtime — no array reorder, no re-render, no key churn, no measurement
pass.

## Why it works
Each grid item carries its position in *every* supported ordering as its
own custom property. A single ancestor state (a class, a `data-` value)
decides which property feeds the item's `order`. The browser's own layout
engine performs the reorder in the same pass it was going to do anyway,
so the cost is one style recalculation rather than a JavaScript sort plus
a React reconciliation plus a layout thrash. Because the values are
authored into the markup, the correct order also survives server
rendering, view transitions and a JS failure — the collection is
*already* sorted before any script runs.

The technique also composes with filtering: hiding a subset does not
disturb the remaining items' relative order, because each item's order
value is absolute rather than index-derived.

## When to use
Collections with a small, closed set of orderings known at build time —
newest/oldest, alphabetical, a curated "featured" sequence — where the
data is static or rebuilt on deploy. Archives, changelogs, catalogues,
project indexes, documentation listings.

## When NOT to use
Orderings that depend on runtime state: search relevance, user-specific
ranking, live-updating data, or anything the server computes per request.
Also unsuitable for collections large enough to need windowing or
virtualisation — the technique assumes every item is in the DOM.

## Failure modes
The cost is `O(items × orderings)` authored values, so a third and fourth
ordering multiply the markup quickly; two is comfortable, five is a smell.
Because `order` moves items visually without moving them in the DOM,
**tab and screen-reader order stop matching visual order** — the single
most important failure mode, and the reason this pattern needs the
accessibility handling below. Nested grids inherit the ancestor's state
unless scoped, which produces silent mis-sorting one level down.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** static or
build-time collections in any framework, and especially in
static-site-generator output where shipping less JavaScript is the point.
**Requires:** a closed set of orderings, all items present in the DOM, and
a deliberate answer to the DOM-order/visual-order divergence.
**Does not work well for:** runtime-ranked or paginated data, virtualised
lists. **Why:** the mechanism's whole advantage is that the ordering is
known before the browser paints; anything computed after that gets none of
the benefit and all of the accessibility cost.

## Confidence
SOURCE-SUPPORTED. The per-item `--order-newest`/`--order-oldest`
properties and the three tab labels were read directly from the shipped
stylesheet and markup. The site was not rendered or interacted with this
session, so the toggle's actual behaviour — and whether it also applies a
filter — is a strong inference from the property names and the tab set,
not an observation.

## Retrieval metadata
Product category: portfolios, archives, documentation, catalogues,
changelogs. Audience: any. Business model: any. Register: any. Primary UX
problem: reordering a rendered collection without a client-side layout
runtime. Surface: any collection view. Interaction type: toggle / tab
selection. Complexity: Low (CSS + one state attribute). Density: medium
to high. Motion intensity: none inherently; pairs with a stagger.
Keywords: css-order, custom-properties, sort-without-js,
static-site-sorting, flexbox-order, grid-order.

## Implementation notes
Author both orderings onto each item at build time:

```html
<article class="index-item" style="--order-newest: 4; --order-oldest: 8">
```

```css
.index-item { order: var(--order-newest); }
[data-sort="oldest"] .index-item { order: var(--order-oldest); }
```

Keep the values contiguous integers per ordering so `order` never
produces gaps that interact badly with a wrapping flex container. If a
filter is applied alongside, drive it with a separate attribute so the
two states compose rather than multiply. Pair with a per-item
`--entrance-delay` (see `patterns/motion/custom-property-entrance-
stagger.md`) so the reorder can animate without recomputing indices.

## Accessibility considerations
`order` changes painted position only — the accessibility tree, the tab
sequence and screen-reader reading order all follow **DOM order**. WCAG
1.3.2 (Meaningful Sequence) and 2.4.3 (Focus Order) are both live here.
Either (a) author the DOM in the ordering that is correct when JavaScript
is unavailable and accept that one of the two sort states diverges, and
announce the sort change via a live region so the divergence is
disclosed, or (b) reorder the DOM as well once JavaScript is available,
keeping the CSS ordering as the no-JS baseline. Never leave a
keyboard user tabbing through a visually shuffled grid with no
indication that this has happened.
