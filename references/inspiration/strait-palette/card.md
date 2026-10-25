---
schema: 1
id: strait-palette
source_type: local
source: ~/Desktop/creation/saas/strait
captured: 2026-10-25
tier: bundled
product: Strait
product_category: [fintech, b2c-saas]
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

# Strait (palette)

A light palette for a money-transfer product. Lime means one event: money arriving. Ink carries the weight that a primary color would usually carry, so the accent is never the button. Vireo (`~/Desktop/creation/saas/vireo`) uses this palette with byte-identical color tokens.

## Strengths
- The accent is bound to a single product event. Received amounts, the success state and the beam the money travels along are lime. The sender's side is ink. Two parties of one transfer get two colors.
- Primary action is carried by ink, not the accent, so a lime figure on the page always reads as an outcome rather than an invitation to click.
- A secondary green (sage) is fenced to icon discs and secondary success, and barred from large fills. A second hue with a narrower scope stops the first from being diluted.
- Gradient text is rationed to one figure per view, and always the amount that arrives.

## Limitations
- The palette was fixed by the client from a neobank reference ("keep that theme"), not derived from the product. The DNA binds every color to that reference, and the money-arriving role was assigned afterward.
- On the cover the hero sits in a lime-to-green wash. The reference had it, but the DNA's Evidence Binding never binds a wash, so the accent is doing atmosphere beyond its stated job.
- The lime gradient on the payout figure in the headline is one headline segment accented (Cluster 8's tell). The DNA's reason (it is the arriving amount) is product-specific, but the form is the stock one.
- Vireo inherits the tokens with a different role ("the agent did this"). On Vireo's cover lime fills the primary buttons ("Start building", "Build agent", "Deploy"), which its DNA assigns to ink, and accents the headline word "forever" with no binding at all. The role did not survive the transfer. The palette did.
- Shares its neutrals with `apsis-palette`.

## Best used for
- A product whose core event has a receiving side, where one hue can mean "this arrived" and the giving side stays neutral.
- An ink primary button with the accent kept for outcomes.

## Unsuitable for
- Taking the hex values for another product. Vireo shows what happens: the palette transfers and its meaning doesn't.
- Fintech by default. Lime is meaningful here only because it is tied to the received amount.

## Dimension notes
**color** — Page `#f6f7f2` and paper `#ffffff` alternate by section, with mist `#eef0e9`, lines `#e6e8e1` and `#d3d6cc`. Ink runs `#0a0b09`, `#45483f`, `#6b6e64`. Coal `#16181a` backs the glossy black surfaces. The lime ramp runs 50–900 with primary `#b8e43c` at 400. Sage runs `#e3eedd`, `#7fa874`, `#5e8f52`, `#4a7541`. On the rendered cover: ink pill buttons, a black send card, a lime beam with lime check chips, the payout figure in a lime gradient, a lime-framed bento tile and the lime hero wash. Vireo's cover shows the same tokens, with lime buttons and lime highlights on the composer's parsed phrases.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `strait/docs/design-dna.md` §Evidence Binding; tokens in `strait/src/app/globals.css`
- Identical tokens: `vireo/docs/design-dna.md` §Evidence binding; `vireo/src/app/globals.css`
- Renders seen: `saas/contra/strait-01-cover.jpg`, `saas/contra/vireo/vireo-01-cover.jpg`
