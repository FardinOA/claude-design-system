---
schema: 1
id: kiln-palette
source_type: local
source: ~/Desktop/creation/saas/kiln
captured: 2026-10-25
tier: bundled
product: Kiln
product_category: [studio, agency]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, saturated, dimensional]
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

# Kiln (palette)

A fired-clay palette for a design studio and venture partner. The neutrals are clay states and the two ramps are fire and glaze. Ember is heat: the primary action, the marker strokes, the kiln core and the glow on the ventures band.

## Strengths
- The neutrals are named for stages of the material, so their order has a reason: a near-white page, bisque for the unglazed frame, soot for the inside of the kiln.
- Ember encodes a quantity as well as an action. Each service has a firing temperature, and the hero's fire glow brightens with it, so the accent's intensity carries data.
- Glaze is a second marker colour with a separate job (the second stroke, yellow clay, selection), so the two warm hues never compete for "primary".
- Ink text on the ember primary, at 6.4:1 per the DNA.

## Limitations
- The palette was fixed by the client's reference, a Dribbble shot, not derived from the studio. The DNA keeps the reference's colour logic and binds the kiln story to it afterward.
- A warm off-white page, a bisque frame and an orange accent carry two of Cluster 5's three markers. The type is a condensed sans, not a serif, which is the only one it escapes. It is one of the ten warm-paper grounds in the source folder.
- On the rendered cover, the hero's last line "BACK IT." is set in ember. Ember text on a headline line is not a role in the Evidence binding, and it is the one-accented-word tell (Cluster 8).
- The Evidence binding gives soot to "the ventures band only", but the cover shows it on the hero's maker's plate, and the footer source uses it too.
- The project plates use per-client glaze colours defined in `src/lib/site.ts`, outside the token file and outside the DNA's table.

## Best used for
- A craft or making business whose process has named material states, so the neutral ladder can follow them.
- Letting the accent's intensity carry a quantity the page shows, instead of only marking the action.

## Unsuitable for
- Taking the hex values for another product. They came from the client reference.
- A studio wanting warmth. Without a material process behind the ramps, this is Cluster 5 minus the serif.

## Dimension notes
**color** — Page `#fbfaf6`, porcelain `#fffdf8`, bisque `#f2ede1`, `#e9e2d1`, `#ddd3bd`, lines `#e8e1d2` and `#d9cfbb`. Ink runs `#16130f`, `#433e37`, `#6b645a`, `#978f82`. Ember ramp 50–900 with 500 `#ea7a2f` as the primary. Glaze 100–500 and 700, with 300 `#f2dc64` as the second stroke. Soot `#1a1713`, `#25211b`, `#3a342b` with ash `#b9b0a1`. On the rendered cover: an ink nav CTA, an ember "BACK IT.", an ember dial in a pill and ember temperatures and underline on the active service row, a cream-and-yellow clay still life lit in ember, a soot result plate with an ember "+38%", and an ember marker stroke behind "PAY ITS WAY".

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `kiln/docs/design-dna.md` §Evidence binding and §Brief; tokens in `kiln/src/app/globals.css`
- Render seen: `saas/contra/kiln/kiln-01-cover.jpg`
