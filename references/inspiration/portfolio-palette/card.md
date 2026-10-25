---
schema: 1
id: portfolio-palette
source_type: local
source: ~/Desktop/creation/saas/portfolio
captured: 2026-10-25
tier: bundled
product: Juno
product_category: [portfolio, personal-site]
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
confidence: observed
---

# Juno (palette)

A warm-paper palette for a developer portfolio (repo `juno-calloway`). Ink does all type and borders, orange is the action, and lime, butter and sky are sticker colors for small objects.

## Strengths
- The action color carries ink text, not white. Per the DNA, white on this orange fails WCAG AA at body sizes, so the rule is written down instead of left to each button.
- Two-step light neutrals (paper `#f3efe7` ground, card `#fcfbf8` raised) separate surfaces without shadow or a grey ramp.
- Butter and sky stay on small objects (stickers, the code-window chrome), so the hero has four hues without four competing surfaces.

## Limitations
- There is no Evidence Binding. The DNA states the palette as an idea ("a portfolio that feels like a person") and a token table, with nothing about the person or their work that predates it.
- Warm paper, a heavy display serif (Fraunces) and an orange accent is `CLAUDE.md` §4 Cluster 5 by name, the framework's own measured convergence.
- Accents are assigned by list position, not meaning. Project cards rotate lime, orange, ink and card, and the journey and testimonial tones rotate lime, butter, sky and orange (`lib/content.ts`). A color says which slot an item is in, not what it is.
- Orange does more than "primary action": it also fills the logo, the "J" monogram, the hand-drawn underline and a full project-card ground. Lime goes beyond "highlights, hero slab" to fill a full project card as well.

## Best used for
- An ink-on-accent text rule for any mid-light accent that fails with white text.
- Confining extra accent hues to small objects so they cannot become surfaces.

## Unsuitable for
- Taking the hex values for another product, or for another person's portfolio.
- Anyone escaping a dark default. This palette is where that escape usually lands (Cluster 5), so it is not an alternative to it.

## Dimension notes
**color** — Paper `#f3efe7` (deep `#e9e3d6`) is the ground, card `#fcfbf8` the raised surface. Ink `#16120f` is text, borders and dark panels, ink-soft `#4d463e` body copy. Orange `#e8743b` (deep `#c9562a` for orange text) is the primary action. Lime `#aee24a` is the hero slab, butter `#f6c945` and sky `#6c9bf2` are sticker and tile accents. On the rendered cover: the page is warm paper with ink type, "Let's talk" and "See selected work" are orange pills with ink text, the hero art is an ink arch on a lime slab with an orange "J" and butter and sky stickers, and the project cards below are full lime and full orange grounds. The orange-to-lime backdrop around the frames is the Contra composite, not the page.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `portfolio/docs/design-dna.md` §Palette; tokens in `portfolio/app/globals.css`, tone rotation in `portfolio/lib/content.ts`
- Render seen: `saas/contra/portfolio-01-cover.jpg`
