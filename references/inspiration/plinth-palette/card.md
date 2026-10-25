---
schema: 1
id: plinth-palette
source_type: local
source: ~/Desktop/creation/saas/plinth
captured: 2026-10-25
tier: bundled
product: Plinth
product_category: [ai-product, b2c-saas]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, muted]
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

# Plinth (palette)

A studio-set palette for an AI product-staging tool. Every hue names an object in the set: clay wall, ochre sun, sage arch, caramel bottle. After a 2026-10-19 amendment the page itself is a warm white sweep, and the set colors live only in what is staged.

## Strengths
- Every color is an object, sampled from the reference set, so a hue on the page always points at something the product would render.
- The ground and the color are separated by role. The 2026-10-19 amendment moved the page from peach to warm white `#fffdfa`, and the reference colors moved into the set, the shapes and the type. Color now marks "inside the studio", and the page is the space around it.
- No black anywhere. Ink is a fired-earth brown, and hierarchy comes from opacity tiers of that one ink rather than extra grey tokens.
- Ochre is the light source: the sun disc and the sun-position marker in the light study. Sage is the only cool note and marks what is alive or active.

## Limitations
- The palette was fixed by the client's reference ("will be like the screenshot"), not derived from scored alternatives. Territory C was rejected partly for ignoring that requested color world.
- The DNA's Color Philosophy section still says "the dominant field is peach". The amendment supersedes it, and the render follows the amendment. Peach still fills the arch window, the pushed-in hero state and the recommended pricing arch, so it moved into the set rather than off the page.
- A warm white ground, a clay `#d3866b` close to terracotta and an earth-brown ink sit near Cluster 5. It escapes on type (wide grotesk, no serif) and because clay is a set object, never the action color.
- Ochre also colors the custom cursor head, a use the DNA does not name.

## Best used for
- A product whose output is a physical or rendered scene, where the palette can be sampled from that scene and confined to it.
- Separating a neutral ground from a colored "stage" so color means "the product's output".

## Unsuitable for
- Warm earth tones as a default for "craft" or "handmade". Without a set or scene to sample from, this is the warm-paper category default.
- Taking the hex values for another product.

## Dimension notes
**color** — Page paper `#fffdfa`, bone `#fbf4ee` and sand `#f6dccb` for raised panels. Set colors: peach `#efc2a5` and peach-deep `#e8b393` (the set wall), clay `#d3866b` and clay-deep `#b9694f`, ochre `#dfa54c`, sage `#8c9e77` and sage-deep `#6e8159`, caramel `#a9643a`. Ink `#3a2316`. The DNA states opacity tiers of 100 / 66 / 44, and `globals.css` ships 66% and 54%. Selection is clay on paper, and focus is an ink outline. On the rendered cover: warm white page, ink pill buttons ("Start free", "Stage your first product"), peach and clay inside the arch frames, ochre sun discs and plinth tops, sage arches, and a peach arch behind the recommended plan.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `plinth/docs/design-dna.md` §Evidence Binding, §Color Philosophy and §Amendment Log (2026-10-19); tokens in `plinth/src/app/globals.css`
- Render seen: `saas/contra/plinth-01-cover.jpg`
