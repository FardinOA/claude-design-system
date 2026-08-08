# Color-Coded Product Card Row

**Category:** commerce
**Register fit:** playful / consumer / variety-forward (food, beverage,
cosmetics, anything sold in genuine color/flavor/scent variants) — see
When NOT to Use for catalogs this actively misleads.
**Source:** `impeccify.com` "Frosty Delight" ice-cream landing page,
case study dated 2026-08-08 (`references/inspiration/
frosty-delight-icecream-landing/analysis.md`)

## Purpose

Solves low scannability in a catalog row where every item is the same
shape and roughly the same category (here: five ice-cream flavors,
each a scoop-on-a-cone product photo) by giving each card its own
distinct saturated background color — the row communicates "these are
different, pick one" before the visitor reads a single product name.

## Why it works

Two parallel color systems run on the same page without conflicting:
a small, disciplined brand palette (2–3 hues) governs structural chrome
— nav, buttons, section bands — while a separate, deliberately *wider*
palette is scoped only to this one product row, where it functions as
a de facto category key rather than a brand-identity choice. Because
the wide palette never leaks outside the card row, it doesn't dilute
the brand palette's consistency elsewhere on the page — the page reads
as disciplined everywhere except the one place variety is the actual
point. Each card also separates the saturated color field from the
legible content: the color lives in a solid block behind the product
photo, while the name/price/add-button sit on a small white sub-card
at the bottom, so the saturated hue never has to carry small text
directly.

## When to use

- The product line has a genuine, pre-existing color/flavor/shade
  identity that a saturated card color can honestly represent (ice
  cream flavors, lipstick shades, tea blends, paint swatches) — the
  color is *informative*, not decorative.
- A catalog small enough (roughly menu-scale — a handful to a few
  dozen items visible at once) that hand-picking a harmonious,
  distinguishable color per item is actually feasible. This does not
  scale to hundreds of SKUs.
- The page's structural/brand palette is disciplined enough elsewhere
  (per Why It Works) that a wide, saturated card row reads as
  "intentional variety," not "the whole page has no palette
  discipline."

## When NOT to use

- Catalogs where the product has no inherent color identity
  (electronics, SaaS pricing tiers, apparel differentiated by size)
  — assigning arbitrary colors here doesn't encode real information,
  it just decorates, and risks visitors *inferring* a meaning
  (category, availability, price tier) that isn't actually there.
- Large catalogs (tens to hundreds of items) — hand-curated per-item
  color stops being maintainable, and an automatically/randomly
  assigned color per new SKU will eventually collide or clash with
  neighbors with no design intent behind it.
- Any register where the brand's disciplined palette is the point
  (quiet/premium/clinical — `design-philosophy` §3) — a five-plus-hue
  product row would compete with, not support, a restrained brand
  system built elsewhere on the same page.

## Implementation notes

- Each card's saturated field is a solid background block, not a
  gradient or photo-derived color — keeps the "category key" reading
  legible and avoids each card competing on its own visual complexity.
- Content that must stay legible (product name, price, add-to-cart
  control) sits in a separate white/neutral sub-region of the card, not
  directly on the saturated field — this is what lets the palette stay
  wide without a per-card contrast fight.
- If the row is a carousel/scroller (confirmed via pagination dots in
  the source's mobile frame — see the case study's Motion & Interaction
  section), the color coding also functions as a scroll-position aid:
  a visitor can recall "the yellow one" without re-reading text,
  independent of whichever card the viewport currently centers.
- Keep the add-to-cart control's own color (in the source, a pink
  circular "+") constant across every card regardless of that card's
  background hue — the action affordance should read as one consistent
  system layered on top of the varying product colors, not vary card
  to card itself.

## Accessibility considerations

- Color is reinforcing product identity here, not the *only* signal —
  each card still carries the product's name as text, so this pattern
  does not by itself violate the "no information by color alone" rule
  (`30-accessibility-specialist`) as long as that text is never
  dropped for a "cleaner" color-only treatment.
- Check the add-to-cart control's contrast against every one of the
  wide palette's background hues individually, not just one — a
  control tuned for contrast against a light-yellow card may fail
  against a deeper purple/lavender card in the same row; either use a
  control treatment (e.g. a white circle with colored icon) that holds
  contrast across the full palette, or verify each pairing explicitly.
- If implemented as a scroll/swipe carousel, ensure it's keyboard-
  operable (arrow keys or visible next/prev controls with real focus
  states) and not swipe-gesture-only, per `30-accessibility-
  specialist`'s parity requirement between touch and keyboard
  interaction.
