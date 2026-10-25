---
schema: 1
id: virga-palette
source_type: local
source: ~/Desktop/creation/saas/virga
captured: 2026-10-25
tier: bundled
product: Virga
product_category: [ai-product, data-platform]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [dark, light, saturated]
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

# Virga (palette)

A two-ground palette with a narrative reason for the switch. The page is one orbit: night side, then sunrise, then the product in daylight, then night again. The day ground is derived from the hero field's own core color, and data uses exactly two meaningful hues.

## Strengths
- The dark-to-light switch is a story beat, not a theme toggle. Night carries the hero, the close and the footer, and daylight carries every product surface.
- The day ground is not an invented off-white. It is the rim's core color (`#edf5ff`) cooled one step, so every hue on the page is one the field emits.
- Data has two semantic hues: blue is forecast and action, violet is uncertainty, probability and risk. There are no rainbow ramps.

## Limitations
- It is a sibling of `kerr-palette`, and its own DNA records that its rejected territory A "reads as Kerr".
- It keeps two grounds consistent at the cost of a doubled token set: night, night-2 and night-3 beside day and day-2.

## Best used for
- Forecasting, probabilistic or risk products, where uncertainty needs its own hue, separate from the value.
- Any page where a change of ground has a real-world reason (a time of day, an exposure, a state change).

## Unsuitable for
- A dark hero bolted onto a light product with no narrative reason. That is just the split default.
- Taking the hex values for another product.

## Dimension notes
**color** — Night runs `#03050f`, `#070c22`, `#0d1430`. Atmos `#0b1c61` is the one dark tone inside the product UI. Day is `#eef3fc` and `#e4ebf8`, card `#ffffff`, well `#f3f6fc`, lines `#dbe3f1` and `#c8d3e8`. Ink runs `#070b24`, `#39415f`, `#69718f`, `#9ba3bd`. Core `#edf5ff` is type and the primary action on night. Blue `#2a6bff` (deep `#1a4fd6`, soft `#dfe8ff`) is the forecast and action color. Violet `#a352f7` (deep `#7a2fd3`, soft `#f0e6ff`) is uncertainty. There are no gradients on buttons or surfaces, no glass, no grain, and no glow outside the hero. On the rendered cover: a navy hero with a blue-white rim arc, a white pill CTA on night and a blue pill CTA on day, violet on the uncertainty bar and the map markers.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `virga/docs/design-dna.md` §Palette and §Territories (day-ground derivation)
- Render seen: `saas/contra/virga/virga-01-cover.jpg`
