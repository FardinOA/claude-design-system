---
schema: 1
id: serein-palette
source_type: local
source: ~/Desktop/creation/saas/serein
captured: 2026-10-25
tier: bundled
product: Serein
product_category: [ai-product, b2b-saas]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, saturated, monochrome]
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

# Serein (palette)

A single-hue sky palette for an AI focus layer. One azure ramp is read as altitude: cobalt overhead, haze at the horizon, bright mist at ground level. The cobalt is rationed to four full-bleed moments so the sky reads as an event.

## Strengths
- One hue, with lightness mapped to position. Azure 800–600 is the sky the hero opens in, 400–200 is the horizon haze, and 100–50 is the mist the working sections sit on. A surface's step in the ramp says where it is in the page's descent and return.
- Scarcity is stated as a rule. Per the DNA's Anti-Bias Check, cobalt appears in exactly four full-bleed moments (hero, how-it-works band, featured plan, closing). Everything between is mist with white cards.
- Material is bound to ground: glass only on UI that floats over sky, never on mist.
- The primary button swaps tone with its ground. On sky it is a white pill with an azure chip, and on mist it is an ink pill.

## Limitations
- The palette was fixed by the brief ("take the color theme"), so the territories diverge only on composition, density and imagery. The sky meaning was assigned afterwards.
- Mist plus one saturated blue is the white + single blue SaaS-accent cluster. The full-bleed cobalt bands are what separate it, and without them it is the cluster.
- The second headline line ("One calm team.") is set in azure against an ink first line. That is the Cluster 8 accented-emphasis tell, at line scale rather than one word.
- The token file's comment says ink is "never a fill", and the render shows ink pills on mist (nav "Start free", the billing toggle).

## Best used for
- A product whose promise is a state (calm, clarity, headroom) that one hue's lightness range can stage as a journey.
- Rationing a saturated ground to a counted number of moments so it carries meaning.

## Unsuitable for
- Blue as the default for "trust" or "productivity". Without the altitude mapping and the rationing, this is the white + blue SaaS default.
- Taking the hex values for another product.

## Dimension notes
**color** — Azure ramp 950–50: `#08124a`, `#0d1d73`, `#1630b0`, `#1f40d4`, `#2f55e4`, `#4c74ee`, `#7b9bf3`, `#a8bcf6`, `#cdd9fb`, `#e5ecfd`, `#f3f6fe`. Page ground is azure-50 mist. Ink `#0a1440` and ink-2 `#4a5683`, line ink at 9%. The sky is a vertical gradient from about `#1834c2` down to `#eef2fe`. Azure-700 is accent text, selection and the "Needs you" chips. Four pastel avatar fills (peach, blue, lilac, mint) are the only off-ramp hues. On the rendered cover: cobalt-to-mist hero with white display type, glass satellites over the sky, a white "Start free" pill with an azure arrow chip, mist sections with white cards, and azure timeline bars.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `serein/docs/design-dna.md` §Evidence Binding and §Anti-Bias Check; tokens in `serein/src/app/globals.css`
- Render seen: `saas/contra/serein-01-cover.jpg`
