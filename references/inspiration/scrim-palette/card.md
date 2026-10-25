---
schema: 1
id: scrim-palette
source_type: local
source: ~/Desktop/creation/saas/scrim
captured: 2026-10-25
tier: bundled
product: Scrim
product_category: [developer-tools, b2b-saas]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [light, high-contrast, saturated]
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

# Scrim (palette)

A pure-white palette for a feature-flag tool. The silk drape's own amber ramp supplies the one accent, and silk 500 means "on": the main action, lit audience dots, reached cue steps and chart lines. One red is held back for a guardrail tripping.

## Strengths
- "On" is a product state, so the accent is too. A flag that is live, a user bucketed in, a rollout step reached: all one hue, all the same meaning.
- The ramp splits fill and text by step. Silk 500 fills; silk 800 carries small accent text on white at 5.6:1 per the DNA.
- The button treatment follows the ground. Orange carries the main action on white, ink carries it on the pale foot of the drape, so the action never sits on its own colour.
- Safety red `#cf3d25` has one job, the guardrail breach and automatic rollback, and appears nowhere else.

## Limitations
- The ramp was fixed by the brief, not derived from the product. It is the amber ramp of the author's Silk Drape background, with the theatre story bound to it afterward.
- Shared ramp: `silk` 200–950 is value-for-value identical to `heddle-palette`'s `thread` ramp (500 `#f09f30`). Only 50 and 100 differ. Retrieving both cards gives one accent, not two.
- Past the drape this is white plus one saturated accent doing every "on" job. That is the white-plus-one-SaaS-accent structure with amber in place of violet or blue, and the hue change alone does not make it specific.
- The DNA bans cream grounds, and none ships. A `cream` token (`#f6e8cf`, the same value as silk 100) is still used as headline and nav text on the cloth.

## Best used for
- A product with a binary or staged "on" state, where one accent can mean on and a held-back hue can mean failed.
- Splitting one ramp into a fill step and a text step, so the accent stays legible at small sizes on white.

## Unsuitable for
- Taking the hex values for another product, or this ramp for any third template. It already serves two.
- A white SaaS page that needs a brand colour. Without an "on" state to bind it to, this is the white-plus-one-accent default.

## Dimension notes
**color** — White `#ffffff` page and cards, mist `#f7f6f5` wells, mist-2 `#eeedeb` quiet fills. Ink runs `#18120e`, `#4b4541`, `#827b76`, with a trace of umber. Silk ramp 50 `#fbf3e4`, 100 `#f6e8cf`, 200 `#f6d9a8`, 300 `#fec574`, 400 `#fbb44e`, 500 `#f09f30`, 600 `#e18b1d`, 700 `#b8681c`, 800 `#924f1b`, 900 `#693715`, 950 `#3b1d07`. Cream `#f6e8cf` is text on the cloth. Safety `#cf3d25` (soft `#fbe6df`) is the guardrail only. Shadows are warmed toward umber. On the rendered cover: the amber silk drape as the hero, with a cream and ink headline, an ink "Start free" on the drape and an orange one in the nav; past it, pure white with an orange nav CTA, orange "50%" and rollout dots, and amber steps distinguishing the audience legend.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color. Nothing else from this template is retrievable.
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `scrim/docs/design-dna.md` §Material and colour, §Evidence binding and §Brief direction call 1; tokens in `scrim/src/app/globals.css`
- Render seen: `saas/contra/scrim/scrim-01-cover.jpg`
