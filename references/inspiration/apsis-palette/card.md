---
schema: 1
id: apsis-palette
source_type: local
source: ~/Desktop/creation/saas/apsis
captured: 2026-10-25
tier: bundled
product: Apsis
product_category: [developer-tools]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, saturated, layered]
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

# Apsis (palette)

A light palette for a platform that deploys code to satellites. The accent is International Orange, the aerospace safety color, and it means "in orbit": live state, the deployed path and the one key figure per view. Ink carries every primary button.

## Strengths
- The accent hue has a referent in the product's own domain (flight suits, launch towers), and its scope is a state, "in orbit", rather than a component type.
- The accent is split by legibility. Orange text appears only at 24px and up or as `orange-700`; per the DNA, `#FF4F00` on white is about 3.1:1 and ink on orange about 6.5:1, so any orange button carries an ink label.
- Primary action stays ink, so orange on the ground track, the live dot or the uplink bar reads as telemetry, not as a call to click.

## Limitations
- The neutrals are not its own. Page `#f6f7f2`, paper, mist, lines, ink `#0a0b09`, coal and the whole sage ramp are Strait's tokens unchanged; the client asked for Strait's theme with only the primary swapped. Only the orange ramp was decided for this product. See `strait-palette`.
- The client fixed the hue family ("orange or blue") before any product reasoning. The aerospace reading justifies the pick within that brief.
- On the cover an orange glow runs along the Earth's limb with a warm wash above it. The DNA's standing preferences say no decorative glows or tinted bands, and its Category Default Analysis promises only a "pale limb".
- The headline phrase "550 km up." is set in an orange gradient: one headline segment accented (Cluster 8's tell), though the DNA binds it as the view's key figure.
- White plus one saturated accent is the stock SaaS structure. The hue is not the violet or blue of that cluster, but the structure is the same.

## Best used for
- A product with a domain safety or signal color, where the accent can mean one live state.
- Splitting an accent into a large-text value and a small-text value when the base hue fails on white.

## Unsuitable for
- Taking the hex values for another product. The orange is bound to aerospace and the neutrals belong to Strait.
- Swapping one accent into a borrowed theme and calling it a new palette. That is how this one was made.

## Dimension notes
**color** — Page `#f6f7f2`, paper `#ffffff`, mist `#eef0e9`, lines `#e6e8e1` and `#d3d6cc`. Ink runs `#0a0b09`, `#45483f`, `#6b6e64`; coal `#16181a`. The orange ramp runs 50–900 with primary `#ff4f00` at 500 and the text value `#bf3500` at 700. Sage runs `#e3eedd`, `#7fa874`, `#5e8f52`, `#4a7541`. On the rendered cover: ink pill buttons, an orange live dot in the telemetry line, the gradient headline figure, orange ground tracks and pass marker on the dot map, an orange uplink progress bar on a black terminal card and the orange limb glow.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `apsis/docs/design-dna.md` §Evidence Binding; tokens in `apsis/src/app/globals.css`
- Render seen: `saas/contra/apsis/apsis-01-cover.jpg`
