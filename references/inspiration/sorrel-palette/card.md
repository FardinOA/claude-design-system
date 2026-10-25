---
schema: 1
id: sorrel-palette
source_type: local
source: ~/Desktop/creation/saas/sorrel
captured: 2026-10-25
tier: bundled
product: Sorrel
product_category: [b2b-saas, developer-tools]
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

# Sorrel (palette)

A warm-paper palette for a carbon-aware job scheduler. Sage means both "act here" and "low-carbon hours", so the CTA color and the good outcome in the data are one meaning. Clay is the high-carbon hours, and mauve is kept for wayfinding only.

## Strengths
- The action color is a data color. Sage marks the low-carbon hours on the forecast and fills the primary pill, so pressing the button and the outcome it produces share a hue.
- The data pair avoids alarm. Clay against sage reads as high-carbon against low-carbon inside the warm palette. Red and green would read as an error state.
- Wayfinding and data are kept apart. Mauve is the section chip and never data, so no marker can be misread as a series.
- Olive draws lines and numbers on sage, which keeps text legible on the light green fills without a new hue.

## Limitations
- The palette was fixed by the client's reference (sage pills, mauve chip, warm grey-white page). The low-carbon-hours meaning was assigned afterwards.
- A warm paper ground with an italic serif word in every headline is half of Cluster 5. It escapes on accent (sage, not terracotta), but clay `#c07a52` is in the palette as a data color. The render also underlines the italic word in olive, which is the Cluster 8 single-accented-word tell.
- In the render and source, clay exceeds "only for high-carbon hours". It also marks the "latest safe" deadline line and the spot-price series.

## Best used for
- A product where the desired action and the desired outcome in its data are the same thing, so one hue can carry both.
- A two-hue data pair that encodes good against bad without the red/green alarm.

## Unsuitable for
- Green for "eco" or "sustainable" by default. The sage here comes from a reference and earns its meaning from low-carbon grid hours.
- Taking the hex values for another product.

## Dimension notes
**color** — Paper `#f3f2ee`, paper-2 `#eae8e1`, card `#fbfaf7`, lines `#e1ded5` and `#cfcbbf`. Ink `#2d2c28`, ink-2 `#57554d`, ink-3 `#6f6c62` (AA on paper, per the DNA). Sage 50–400 `#f2f6e8`, `#e6efd0`, `#d5e3b1`, `#bdd18e`, `#98b263`, then olive `#6b8636`, olive-deep `#485c20`, moss `#2e3a16` for the closing panel. Clay `#c07a52` with clay-100 `#f3e3d8`. Mauve `#ebe1e8`, `#dccdd7`, ink `#634859`, section chips only. Sand `#ece6da` is the secondary pill. On the rendered cover: warm paper page, sage gradient pills with a dark arrow chip, a sand "Try the scheduler" pill, a mauve "BUILT FOR PRODUCTION" chip, sage job windows and bars, and clay on the high-carbon bars and the "latest safe" marker.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `sorrel/docs/design-dna.md` §Evidence Binding and §Tokens (binding); tokens in `sorrel/src/app/globals.css`
- Render seen: `saas/contra/sorrel/sorrel-01-cover.jpg`
