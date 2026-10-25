---
schema: 1
id: kerr-palette
source_type: local
source: ~/Desktop/creation/saas/kerr
captured: 2026-10-25
tier: bundled
product: Kerr
product_category: [ai-product, developer-tools]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [dark, saturated, layered]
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

# Kerr (palette)

A dark palette taken from the hero shader's own constants. Every UI hue is one that the light field already emits, and one warm hue is held back for a single job.

## Strengths
- Provenance is checkable. The tokens are the shader's `GROUND`, `PANEL`, `T_BEAM`, `T_BELL`, `T_CYAN`, `T_LILAC` and `T_HOT`, so a panel color cannot drift away from the hero.
- One hue, one job: `hot` is "the panel edge catching the light", used on the primary button's flank, live dots and the die heaters, and nowhere else.
- Each of the three fringe hues (cyan, violet, pink) is assigned to a workload, so in charts the color identifies a series. It is not decoration.

## Limitations
- The territory was fixed by the client (the Nadir portfolio background), not chosen from scored alternatives.
- A near-black ground, a blue-white glow and a white-to-lavender headline gradient sit close to the atmospheric cluster (`64-ai-aesthetic-detector` Cluster 1). The palette only holds up because the product is literally computing with light.
- Sibling of `virga-palette`: both use the same family of light on near-black.

## Best used for
- A product whose physical mechanism produces light or emission, where the palette can come from a rendered field the page actually shows.
- A one-reserved-hue rule: a single warm or contrary hue with exactly one job.

## Unsuitable for
- Taking the hex values for another product. They are bound to this shader.
- Generic "AI = dark + blue glow". Without a light mechanism in the product, this is the category default.

## Dimension notes
**color** — Ground `#0a0a0c`, panel `#101113`, then `#15161a` and `#1b1c21` for raised surfaces. Lines `#1f2026` and `#2b2c33`. Ink runs `#f3f4f8`, `#a9abb8`, `#71737f`, `#4a4c56`. Beam `#4a5cff` and `#7d8bff` are the glow and primary data, lav `#cbc9ff` marks values that matter, and the fringe hues are cyan `#4cb6ff`, violet `#8c72ff` and pink `#ff8fd2`. Hot `#ff8a4c` has a single job, and ok `#3fd48a` marks positive deltas. On the rendered cover: the panels are opaque and hairline-bordered, the only glass is the header, the primary pills are silver with a faint warm right edge, and the metric sparklines are blue, violet and pink per series.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `kerr/docs/design-dna.md` §Palette; tokens in `kerr/src/app/globals.css`
- Render seen: `saas/contra/kerr/kerr-01-cover.jpg`
