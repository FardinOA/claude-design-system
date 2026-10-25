---
schema: 1
id: cento-palette
source_type: local
source: ~/Desktop/creation/saas/cento
captured: 2026-10-25
tier: bundled
product: Cento
product_category: [ai-product, b2b-saas]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, dark, high-contrast, saturated]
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

# Cento (palette)

A client-fixed white, black and magenta palette. The accent is split into a fill value and a text value, so one hue passes contrast in both roles.

## Strengths
- Magenta has two values for two roles. `#ec008c` is for fills, highlights and live state, with ink text on it (4.6:1 per the DNA). `#c4006f` is magenta text on white. Most single-accent palettes fail one of these roles.
- Two tints, soft `#ffe2f2` and wash `#fff4fa`, carry magenta inside the product UI, while the saturated highlighter stays a hero-only device.
- The neutral ramp is cool and nearly hueless, which keeps a very saturated accent from going muddy.

## Limitations
- The rendered hero is near-black, although the DNA's binding tokens list white paper first and say nothing about a dark hero. The page is black in the hero and white for the product, a split the palette section does not record.
- The highlighter behind one headline phrase ("the answer") is the Cluster 8 "one headline word accented" tell. The DNA binds it to the product (answers assembled from highlighted lines), so it transfers only with an equivalent reason.

## Best used for
- Any single-saturated-accent system that needs separate fill and text values to pass AA in both roles.
- Products where "highlighted text" is literally the output (citation, retrieval, annotation).

## Unsuitable for
- Using magenta as a generic "bold SaaS" accent.
- Taking the hex values for another product.

## Dimension notes
**color** — Paper `#ffffff`, wells `#f6f6f7` and `#efeff1`, lines `#e7e7ea` and `#d6d6db`. Ink runs `#0b0b0c`, `#3b3b41`, `#696970`, `#a2a2a9`. Noise `#c3c3c9` is used only in the hero noise. Magenta `#ec008c` / ink `#c4006f` / soft `#ffe2f2` / wash `#fff4fa`. On the rendered cover: a black hero with white type, magenta highlighter blocks, a magenta ribbon "Start free", a white pill CTA with a magenta dot, then white product surfaces with magenta citation chips and a magenta active nav dot.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `cento/docs/design-dna.md` §Tokens (binding)
- Render seen: `saas/contra/cento/cento-01-cover.jpg`
