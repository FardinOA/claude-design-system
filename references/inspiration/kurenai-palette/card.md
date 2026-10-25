---
schema: 1
id: kurenai-palette
source_type: local
source: ~/Desktop/creation/saas/kurenai
captured: 2026-10-25
tier: bundled
product: Kurenai
product_category: [media, publication]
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

# Kurenai (palette)

A woodblock print run in three inks for a comics publisher. Crimson is the house color and a section ground, bone and paper are the page, and ink is held to line, type and comic shadow, never a whole section.

## Strengths
- The palette is a print medium, so each token maps to a plate: crimson field, bone paper, ink line, deep red for the halftone dots. The colors explain how the product is made.
- Ink is demoted from ground to line. The build follows it: `bg-ink` appears only on buttons, hover bars, small labels and toggles, never on a section.
- Crimson stays loud by rationing. It grounds the hero and the membership section only, and bone and paper carry everything between.
- A dark ground was banned by the brief, and the palette answers it with structure, since ink is never a surface. It does not answer with a dark mode.

## Limitations
- The palette was fixed by the client's reference (an Oda Nobunaga poster: crimson field, cream masthead, black-and-white figure). It was not derived from the product. The DNA's selected territory is "taken straight from the user's reference".
- Kaki (persimmon) is meant to be "one per view", but it is also the 3px scroll-progress bar on every view, the marquee tape and the featured membership tier. In the hero, the bar and the "VOL. 3" starburst share the screen.
- Crimson is used to accent the second half of headlines ("one red thread.", "TO RED INK.", "One pull.", "It's on us."). That is the `CLAUDE.md` §4 Cluster 8 accented-phrase tell, even where the phrase names the color.
- A warm bone/paper ground with a red accent carries two of the three Cluster 5 markers. The condensed sans display keeps it from a full match, but the color half of this card is the cluster's.

## Best used for
- A product whose output is printed, where the palette can be assigned as plates and each ink gets one physical job.
- Demoting the darkest neutral to line and shadow only, so a light page keeps hard contrast without a dark section.

## Unsuitable for
- Taking the hex values for another product. They are bound to this reference poster.
- A "Japanese = red and cream" shortcut. Without a print process in the product, this is a costume.

## Dimension notes
**color** — Red `#c41d33` (house crimson, hero and membership grounds), deep `#8f1226` (shadow red, halftone dots), bone `#f4eadb` and paper `#faf4ea` (page grounds), ink `#1d1517` (type, line, hard comic shadow), kaki `#ee7a3a` (stickers and highlights). Covers carry their own series colors, drawn in SVG. On the rendered cover: the hero is a full crimson field with a bone masthead and a flat split-lit figure in ink, bone and skin tones, with a kaki starburst at the bottom right. The manifesto sits on paper with ink type, and its unfilled words fade toward red. The pink-orange halftone backdrop around the frames is the Contra composite, not the page.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `kurenai/docs/design-dna.md` §Color Philosophy and §Evidence Binding; tokens in `kurenai/src/app/globals.css`
- Render seen: `saas/contra/kurenai-01-cover.jpg`
