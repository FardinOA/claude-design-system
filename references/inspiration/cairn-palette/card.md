---
schema: 1
id: cairn-palette
source_type: local
source: ~/Desktop/creation/saas/cairn
captured: 2026-10-25
tier: bundled
product: Cairn
product_category: [b2b-saas, developer-tools]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, restrained, layered]
components: []
dim_layout: ignore
dim_typography: ignore
dim_color: use-only
dim_geometry: ignore
dim_surface: ignore
dim_imagery: ignore
dim_motion: ignore
dim_hierarchy: ignore
confidence: observed
---

# Cairn (palette)

A cool grey and white palette for an issue tracker. One cobalt is reserved for action and "now", and a set of small status hues borrows the category's own labelling convention.

## Strengths
- Cobalt's scope is two things: the primary action, and whatever is current (the active state, the current sprint). Nothing decorative takes it.
- The second ink is a fixed grey, `#8A8A92`, for every headline's second line. Hierarchy comes from a color step, not a size step.
- The multi-hue status set (amber, green, red, violet, teal) is fenced by size and role: labels, epics and priorities only, always small. It comes from a convention users of the category already read, so the hues carry information without a legend.
- Grounds are assigned to sections: a soft grey canvas for the framed hero, customers and closing sections, white for the rest, and one ink frame for security.

## Limitations
- The palette was fixed by the client from a task-manager reference ("take the layout, spacing and colour"), not derived from the product.
- White plus one saturated blue accent is the stock SaaS structure (the white + blue/violet cluster). The status set and grey second ink are what keep it from being only that.
- On the cover, cobalt also fills the "New" badge on the announcement pill above the headline. That is decoration, and the DNA says cobalt is never decoration.
- The red status hue is used at display size, striking through the headline. The DNA's Motion section describes that strike, but its own Evidence Binding keeps status hues small.
- `globals.css` adds a pink status hue and a sticky-note yellow that the DNA's status set doesn't list, and its comment still describes a dotted canvas the DNA says was dropped.

## Best used for
- Work tools whose category already has a status-color convention, where the palette can adopt it at small sizes and keep one hue for action.
- A grey second ink that builds headline hierarchy without a second size.

## Unsuitable for
- Taking the hex values for another product.
- Treating "one blue for action" as a decided palette. Without the status set and the current-state rule, this is the category default.

## Dimension notes
**color** — Page `#ffffff`, canvas `#f4f4f5`, mist `#efeff1`, lines `#e8e8eb` and `#d9d9de`. Ink runs `#121214`, `#4b4b53`, `#6e6e77`, with `#8a8a92` as the headline second-line grey. The cobalt ramp runs 50–900 with primary `#3355ee` at 600. Status: amber `#f2a024`, green `#2aa866`, red `#ec4c47`, violet `#8a6cf4`, teal `#17ad9f`, pink `#e9579b`; note yellow `#ffe57a`. On the rendered cover: a cobalt "Start for free" button against white secondary buttons, a cobalt sprint dial, cobalt checks on Done and the inbox count, the red strike through "status meeting", the yellow sticky, and small status dots on every issue card.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `cairn/docs/design-dna.md` §Evidence binding; tokens in `cairn/src/app/globals.css`
- Render seen: `saas/contra/cairn/cairn-01-cover.jpg`
