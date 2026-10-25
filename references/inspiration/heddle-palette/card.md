---
schema: 1
id: heddle-palette
source_type: local
source: ~/Desktop/creation/saas/heddle
captured: 2026-10-25
tier: bundled
product: Heddle
product_category: [b2b-saas, enterprise-software]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, layered, saturated]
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

# Heddle (palette)

A paper palette for a long-range strategy platform. One amber ramp is the thread, and thread 500 means "on the line": active, selected, the primary action. A night field exists for the first viewport only, then closes into the thread.

## Strengths
- The accent has one meaning, borrowed from the product's model: work that ties to the vision is "on the line" and gets thread 500. Confidence bars, the spine through the app and the vision chip all read as the same thread.
- The dark tokens are scoped by position, not mood. The DNA makes night hero-only, so the page cannot drift into a dark product UI.
- In the source, the off-line state has its own hue. `fray` (a red) fills the bar of a team drifting off the thread, so the opposite of "on the line" is never just a paler amber.

## Limitations
- The ramp was not derived from this product. The DNA takes it "from the portfolio's accent", so the strategy story was bound to an existing amber.
- Shared ramp: `thread` 200–950 is value-for-value identical to `scrim-palette`'s `silk` ramp (500 `#f09f30`). Only 50 and 100 differ. Retrieving both cards gives one accent, not two.
- The DNA's colour section names only thread, paper, ink and night. The render also shows `fray` red on the "Fraying" bar and `sage` green on the "▲ 12% QoQ" chip, two hues the DNA never assigns.
- The hero is near-black `#0f0f0f` with a single glowing amber line, close to Cluster 6 (near-black + one accent) for that viewport. The DNA counts the dark as a requested asset.
- The paper ground is one of the ten warm-paper grounds in the source folder. It avoids Cluster 5 only by having no serif and no terracotta.

## Best used for
- A product with one through-line (a goal, a thread, a spine), where a single accent can mean "connected to it" and a second hue means "breaking from it".
- Scoping a dark field to one position on the page, so the page has a dark moment without carrying a dark mode.

## Unsuitable for
- Taking the hex values for another product, or this ramp for any third template. It already serves two.
- An amber accent picked for warmth. Without a "connected" state in the product, one warm accent on paper is a default.

## Dimension notes
**color** — Paper `#f8f6f2` page, linen `#efe9df`, mist `#f3f0eb`, white `#ffffff` for product UI. Ink runs `#16110c`, `#4a443e`, `#847c74`. Thread ramp 50 `#fdf6ea`, 100 `#f9ead0`, 200 `#f6d9a8`, 300 `#fec574`, 400 `#fbb44e`, 500 `#f09f30`, 600 `#e18b1d`, 700 `#b8681c`, 800 `#924f1b`, 900 `#693715`, 950 `#3b1d07`. Night `#0f0f0f` and `#060a0d` with glow `#f2f4f7`, hero only. Fray `#c8442a` (soft `#fbe7e1`) and sage `#3f7a55` (soft `#e3f0e6`) are in the tokens but not the DNA. On the rendered cover: a night hero split by one glowing amber thread with an amber "Start free" pill; past it, paper with white app panels, the nav CTA turned ink, amber confidence bars, an amber vertical spine with year nodes, one red "Fraying" bar and one sage chip.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `heddle/docs/design-dna.md` §Colour; tokens in `heddle/src/app/globals.css`
- Render seen: `saas/contra/heddle/heddle-01-cover.jpg`
