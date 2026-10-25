---
schema: 1
id: atomika-palette
source_type: local
source: ~/Desktop/creation/saas/atomika
captured: 2026-10-25
tier: bundled
product: Atomika
product_category: [media, d2c]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, high-contrast, saturated]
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

# Atomika (palette)

A palette built as print plates for a retro-futurist comics subscription. Newsprint, a black plate, one red plate used for whole fields and never for a single word, and a fluorescent fourth ink kept rare so it always means "look here".

## Strengths
- Every color is a plate with a print-shop rule. The derived oxblood is "red printed twice", used only on one spine and in deep shadows.
- Red is a field color, never a single-word accent, which rules out the Cluster 8 emphasis tell by construction.
- The page prints its own legend ("Key black / Warm red / Zap / Newsprint 45 gsm"), so the palette is content as well as styling.

## Limitations
- The palette and type voice were fixed by a client fashion reference, not derived from the comics territory. The territory was chosen afterwards to inhabit them.
- In the render, zap exceeds the DNA's "stickers, caption boxes, SFX only" rule: it also fills one series spine (Dr. Volta) and the cover sunburst. The sunburst is illustration, but the spine fill is UI.

## Best used for
- Print-native or physical-media products where the palette can be described as inks or plates.
- A "rare fourth ink" rule for any accent whose power depends on scarcity.

## Unsuitable for
- A generic "bold, playful" register with no print lineage.
- Taking the hex values for another product.

## Dimension notes
**color** — Paper `#efebe1` (hi `#f8f5ee`, lo `#e2dccd`), true black ink `#000000`, ink-2 `#514b43`. Red `#c8393b` is for whole fields, with on-red text `#fff6ea`. Oxblood `#8e2124`. Zap `#e3ff3b`. Hard 4px black offset shadows and 2px ink borders tie every printed object to the page. On the rendered cover: newsprint ground, a red CTA with black offset, the zap "KA-CHUNK!" SFX, the printed plate legend and a CMYK-style color bar at the foot of the hero.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `atomika/docs/design-dna.md` §Evidence Binding; tokens in `atomika/src/app/globals.css`
- Render seen: `saas/contra/atomika/atomika-01-cover.jpg`
