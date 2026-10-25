---
schema: 1
id: sinopia-palette
source_type: local
source: ~/Desktop/creation/saas/sinopia
captured: 2026-10-25
tier: bundled
product: Sinopia
product_category: [studio]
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

# Sinopia (palette)

An underdrawing palette for a painting studio. Red is the construction line laid down first, and ink, bone and slate are the paint that covers it, so a color state says whether you are looking at the drawing or the finished work.

## Strengths
- Red has a process meaning, not a brand one: the sinopia underdrawing. Artwork exists twice, as red lines and as paint, and the interactions (lens, hover wipe, before/after slider) move between the two states.
- Every neutral is cool (ink, slate, ash, bone), so red is the only warm hue on the page and needs no saturation tricks to lead.
- Text pairings are stated per tone. Per the DNA: white on red 5.5:1, slate on bone 6.1:1, ash on ink 6.4:1, and the CSS comment limits ink-on-red to display sizes.

## Limitations
- The palette was fixed by the client's reference (a Dribbble shot for an art studio called Elysia). The DNA's hex values are sampled from it, and the sinopia meaning was assigned to the red afterward.
- Near-black plus one signal red is `64-ai-aesthetic-detector` Cluster 6 by name. The DNA itself gives red four jobs (the line, the marquee band, the process band, primary buttons), and the render adds more: the logo mark, label rules and the red second line of most headlines ("ON THE WALL", "A RED / LINE"). That last one is the `CLAUDE.md` §4 Cluster 8 accent tell.
- The render contradicts the DNA's ground. The DNA says the collection hangs on a "bone gallery wall", but the works and visit sections use `paper` `#e9ecf0`, a lighter token the DNA does not list.

## Best used for
- A product whose output has a visible construction stage, where one hue can mean "the first decision" and the neutrals can mean "what covers it".
- Keeping every neutral on the opposite temperature from the single accent.

## Unsuitable for
- Taking the hex values for another product. They are sampled from one client reference.
- A generic "studio = black and red" direction. Without a drawing-before-paint mechanism, this is Cluster 6.

## Dimension notes
**color** — Ink `#070808` is the page ground, with `#101113` and `#191b1e` raised and rules `#26292d` / `#383b40`. Bone `#d9dee5` is body text on ink and paint, paper `#e9ecf0` the light section ground, mist `#b9bec6`, ash `#8e939b` secondary text on ink, slate `#55585e` secondary paint and text on bone. Red `#cb222b` (deep `#a5161f`, hot `#e2343d`) is the line, the bands and primary buttons. On the rendered cover: the hero is ink with bone and ash headline words and red "A RED" / "LINE", the canvas is a pale grid with red perspective construction, the primary CTA and nav "Commission" are filled red, and the collection section is a pale cool wall with ink-and-red flat artworks. The dark-red backdrop around the frames is the Contra composite, not the page.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `sinopia/docs/design-dna.md` §Evidence binding; tokens in `sinopia/src/app/globals.css`
- Render seen: `saas/contra/sinopia/sinopia-01-cover.jpg`
