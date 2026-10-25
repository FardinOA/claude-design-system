---
schema: 1
id: gnomon-palette
source_type: local
source: ~/Desktop/creation/saas/gnomon
captured: 2026-10-25
tier: bundled
product: Gnomon
product_category: [ai-product, b2b-saas]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, saturated, flat]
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

# Gnomon (palette)

A paper palette for a decision-simulation engine. The two accents are bound to the product's own output: orange is the median future and the action, lime is the favourable p10 to p90 band. Colour arrives as whole committed fields, never as tinted bands.

## Strengths
- The accents map onto the chart's statistics. In the fan of futures, orange is the median line and lime is the range, so the same two hues carry the action and the answer.
- Colour comes in whole fields with a job: the orange statement section and the lime close. There are no glows or alternating tinted bands for it to leak into.
- The button rule is set by legibility, not taste: ink text on orange, because white on this orange fails AA at body sizes per the DNA.
- Butter and sky are confined to chart and avatar accents, so a third and fourth hue never compete with the two that mean something.

## Limitations
- The palette was not derived from this product. The brief fixed Juno's palette (paper, ink, orange and lime from an earlier template by the same author), so the DNA's territories diverge on structure and material, not hue. The binding to median and range was made afterward.
- Warm paper with an orange accent carries two of Cluster 5's three markers (cream ground, terracotta-leaning orange, especially `orange-deep`). It escapes the third only because the type is a grotesk, not a serif. It is also one of the ten warm-paper grounds in the source folder.
- On the rendered cover lime also marks live and ready states (the pulsing "futures run this week" dot and "78% of futures beat plan"), a job beyond the DNA's band and closing field.
- The DNA says buttons are ink on orange, but the nav's "Start free" is an ink pill with an orange arrow chip. The orange primary appears only on the in-hero "Simulate".
- The headline's final period is set in orange, close to the one-accented-word tell (Cluster 8).

## Best used for
- A product whose output is a distribution, where the action hue can be the central estimate and a second hue the range around it.
- Binding each accent to a quantity the product computes, so a chart legend and the page's accents are one key.

## Unsuitable for
- Taking the hex values for another product. They came from Juno's brief and are bound to this chart.
- A warm-paper-plus-orange default chosen for "friendliness". Without a statistical object to bind the hues to, this is Cluster 5 minus the serif.

## Dimension notes
**color** — Paper `#f3efe7` is the page, paper-deep `#e9e3d6` the inset wells, card `#fcfbf8` the product surfaces. Ink runs `#16120f`, `#2a231d`, `#4d463e`, `#8a8176`, with lines at ink 10%. Ink is also the one dark tile. Orange `#e8743b` (deep `#c9562a` for long shadows and hover) is action, median and the statement field. Lime `#aee24a` (deep `#86b82a`) is the favourable band and the closing field. Butter `#f6c945` and sky `#6c9bf2` are chart and avatar accents only. On the rendered cover: paper ground, an ink nav pill with an orange arrow chip, an orange "Simulate" pill with ink text, a lime band with an orange median line, lime status dots, and a dark engine tile of lime and orange run dots.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `gnomon/docs/design-dna.md` §Palette (from Juno) and §Evidence Binding; brief in `gnomon/docs/business-context.md` §1; tokens in `gnomon/src/app/globals.css`
- Render seen: `saas/contra/gnomon/gnomon-01-cover.jpg`
