---
schema: 1
id: cusp-palette
source_type: local
source: ~/Desktop/creation/saas/cusp
captured: 2026-10-25
tier: bundled
product: Cusp
product_category: [healthtech, personal-site]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, low-contrast, muted]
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

# Cusp (palette)

A porcelain palette for a prosthodontist. The accent is reserved for what is lit, active or alive (gum is the one living tissue in the work). It is never a large fill and never the primary button. The primary is ink.

## Strengths
- The accent's scope is defined by meaning: lit teeth on the chart, the active shade tab, selected options, the stamp and focus. A coral that could have been the CTA color is deliberately not.
- The two neutrals are material states: glazed porcelain `#f8f6f3` for the page and fired-but-unglazed bisque `#f0ebe6` for frames.
- The only other hues are a data ramp: the sixteen classical porcelain shade tabs in value order.
- It was corrected from evidence. The client reference's blush ground covered three sections and read as loud, so it was dropped on 2026-10-22.

## Limitations
- A warm off-white ground. It escapes Cluster 5 (no serif, no terracotta), but it is one of the ten warm-paper grounds in the source folder.
- Low contrast between page and bisque relies on a fine grain and shadows to separate frames.

## Best used for
- Clinical or craft services where one living or active element can own the accent.
- An ink primary button with the accent kept for state.

## Unsuitable for
- Healthcare by default. The reasoning comes from porcelain and gum specifically.
- Taking the hex values for another product.

## Dimension notes
**color** — Page `#f8f6f3`, bisque `#f0ebe6` and `#e6dfd9`, fog `#f3f0ec`, lines `#e8e2dc` and `#d8d0c9`. Oxblood-black ink runs `#221a1b`, `#4f4547`, `#6e6264`, `#988d8e`. The ink is all type and every primary button, with porcelain text on ink at 15:1 per the DNA. The gum ramp runs 50–950 with the reference coral at 500 (`#e58a84`). Night `#241a1d` is used on one panel only. Mint `#3a9a73` is minor. On the rendered cover: ink pill buttons, coral on the lips, the active A3 tab and the dashed select underlines, with the shade tabs ivory to umber.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `cusp/docs/design-dna.md` §Evidence binding; tokens in `cusp/src/app/globals.css`
- Render seen: `saas/contra/cusp/cusp-01-cover.jpg`
