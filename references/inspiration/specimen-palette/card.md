---
schema: 1
id: specimen-palette
source_type: local
source: ~/Desktop/creation/saas/specimen
captured: 2026-10-25
tier: bundled
product: Specimen
product_category: [developer-tools, b2b-saas]
screen_type: [landing-page, marketing]
platform: [desktop]
characteristics: [dark, high-contrast, saturated]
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

# Specimen (palette)

An X-ray-film palette for an error monitor. One bone color does all text and structure at three opacity tiers, one acid green means "in focus / act here", and the other hues are confined to one instrument.

## Strengths
- Hierarchy comes from opacity (bone at 100 / 68 / 50), not a grey ramp, so the text tiers can never drift in hue.
- Secondary hues are quarantined: teal and heat red appear only inside the thermal lens, so they read as the instrument's false color, not as brand colors.
- No gradients except light falloff, so the film metaphor stays physical.

## Limitations
- The rendered page is looser than the DNA. The DNA makes acid the only CTA color, but the cover also uses it for mono section labels ("TOMOGRAPHY", "SLICE IN FOCUS"), the active lens tab and the focus box. Acid is doing more than one job.
- Near-black plus a single acid green is `64-ai-aesthetic-detector` Cluster 6 by name. It stands only with this product's film/lightbox evidence behind it.

## Best used for
- A product whose output is examined like a plate or scan, where "in focus" is the action.
- Opacity-tier text on a single neutral, and confining secondary hues to one instrument.

## Unsuitable for
- A default "developer tool = black + neon green". That is the cluster, not this palette's reasoning.
- Taking the hex values for another product.

## Dimension notes
**color** — Void `#050605` is the field, with film `#0b0d0c` and `#121513` for raised plates. Bone `#e6ebe4` is all text and structure, at opacity tiers. Acid `#b8ff3c` (deep `#6fb800`) means "act here". Teal `#3fe3d2` and heat `#ff3049` appear only in the thermal lens. Skin `#dfe2dc` with skin-ink `#191c1a` is the light inversion. On the rendered cover: the field is film-black, the type and moth wireframe are bone, and the CTAs, active "Focus" tab, focus box and section labels are acid.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `specimen/docs/design-dna.md` §Color Philosophy; tokens in `specimen/src/app/globals.css`
- Render seen: `saas/contra/specimen-01-cover.jpg`
