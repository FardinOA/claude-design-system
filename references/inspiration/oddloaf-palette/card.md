---
schema: 1
id: oddloaf-palette
source_type: local
source: ~/Desktop/creation/saas/oddloaf
captured: 2026-10-25
tier: bundled
product: Oddloaf
product_category: [d2c]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, saturated]
components: []
dim_layout: ignore
dim_typography: ignore
dim_color: use-only
dim_geometry: ignore
dim_surface: ignore
dim_imagery: ignore
dim_motion: ignore
dim_hierarchy: ignore
confidence: source-derived
---

# Oddloaf (palette)

A bakehouse-counter palette for a schedule-driven artisan bakery. Kraft is the paper bag the page sits in, the creams are tickets, tags and shelf. The accents are split by temperature: oven hues for action and "live", one cold blue for the proofing fridge.

## Strengths
- The accents are split by physical temperature, not by brand preference. Crust `#c94f1b` is the action color and ember `#e8743d` means "warm or live right now", so the oven owns everything a visitor can act on or should notice.
- Cold is a real state in the product. Frost blue marks the cold stage of the proof timeline, and in code the three proof tones are work (kraft-deep), cold (frost) and heat (crust). The colors encode a process.
- Bands alternate cream and kraft, so the two neutrals carry section rhythm without a third ground.

## Limitations
- The palette was fixed by the client's reference ("keep its colour theme"), not derived from the product. The oven-temperature meaning was assigned afterwards.
- A warm cream surface with a burnt-orange action color sits beside Cluster 5 (warm cream + serif + terracotta). It escapes on type (condensed grotesk, no serif) and on the kraft mid-tone ground, which the DNA's own Category Default Analysis names.
- Source drift, no render seen: cherry also colors form error text (the DNA gives it the round badge), frost is also the focus ring, and `globals.css` carries seven raw box and shelf shades outside the token list. Its header comment still describes the night tokens that the 2026-10-21 amendment removed.

## Best used for
- A product with a physical process that has real temperature or state stages, where hues can name those stages.
- Splitting one warm family into an action value and a "live now" value.

## Unsuitable for
- "Warm and friendly" by default. Without a heat-and-cold process in the product, kraft and orange are the craft-food category default.
- Taking the hex values for another product.

## Dimension notes
**color** — Ground kraft `#d3bb90`, kraft-deep `#bb9d6e`, kraft-ink `#8f7048`. Surfaces cream `#fcf7ee`, paper `#f4ebdb`, paper-white `#fffdf8`, line `#e6d8c1`. Ink `#271c13`, ink-2 `#6a5644`, ink-3 `#7e6a55` (darkened for AA on paper, per the DNA). Muted copy on kraft uses ink at 80%, because ink-2 is too faint there for small text. Crust `#c94f1b` is the primary button, AA with on-accent `#fff9f1` per the DNA. Ember `#e8743d` is live dots and the current proof stage, frost `#2f73b8` is cold, and cherry `#c9342b` is the round oven-clock badge. Ink also fills small state pills (pressed toggles, the "Today" tag, toasts), but no primary button. Single light theme by choice.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `oddloaf/design-dna.md` §Tokens (binding) and §Evidence Binding; tokens in `oddloaf/src/app/globals.css`
- Render seen: none. No Contra cover exists for this template.
