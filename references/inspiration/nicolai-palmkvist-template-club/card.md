---
schema: 1
id: nicolai-palmkvist-template-club
source_type: url
source: https://nicolaipalmkvist.com/
captured: 2026-08-08
tier: bundled
product_category: [marketplace, design-tool, creative-software]
screen_type: [landing-page, catalog]
platform: [desktop, responsive]
characteristics: [light, restrained, grid-driven, dense]
components: [navbar, card-grid, filter, newsletter]
dim_layout: neutral
dim_typography: neutral
dim_color: neutral
dim_geometry: neutral
dim_surface: neutral
dim_imagery: neutral
dim_motion: neutral
dim_hierarchy: neutral
confidence: source-derived
---

# Nicolai's Template Club

An Elementor template marketplace whose design-system signature is disciplined, systematic color and typography reuse at 50+-item catalog scale — a small blue/green palette and a DM-Sans-dominant medium-weight system applied consistently across a visually-varied product grid on a light canvas.

## Strengths
- A small, systematic palette (a blue family + a green family) reused consistently across text, border and — less often — background roles, rather than one-off colors per item; border colors are nearly the same value set as text colors.
- A precise answer to "background vs. foreground color ratio": text-color CSS rules outnumber background-color rules ~4:1, and white text is the single most common text color despite a light dominant canvas — because many small saturated micro-surfaces (buttons, badges, card overlays) each pair a colored background with white text.
- A restrained, DM-Sans-dominant, medium/semibold type system topping out at 44px — a deliberately non-maximalist scale.

## Limitations
- Elementor's four "official" global Kit colors and two Kit fonts are left at factory defaults and effectively unused — a real design-token-hygiene anti-pattern (an unreconciled fork between declared and actually-applied tokens).
- Specific hex values, typeface choices and catalog content are not for reuse.

## Best used for
- Any large, visually-varied product catalog needing color-system coherence at scale.
- Any page-builder-based site being audited for design-token hygiene.

## Unsuitable for
- A maximalist / attention-grabbing display-type reference.
- Reading "leave default tokens unused" as a harmless shortcut.

## Dimension notes
**color** — Real working palette: blues (`#2F7FFE`, `#0071E3` — Apple's exact brand blue, `#0740F9`, `#063AE3`, `#467FF7`) + teal-greens (`#33D18D`, `#2FC484`, `#2BB67A`) on a near-white canvas. `#33D18D` is the single most-used explicit background (7 rules — CTA/badge emphasis). Declared Kit defaults (`#6EC1E4`/`#54595F`/`#7A7A7A`/`#61CE70`) do not render anywhere.
**typography** — DM Sans dominant (48 rules) vs vestigial Kit fonts Roboto/Roboto Slab; weights 500 (32) + 600 (21) dominant, 700 used exactly once; 16px base, graduated headings to a 44px max.
**layout** — Filterable 50+-item product grid; per-item purchase + live-demo; bundle/subscription upsell; newsletter capture.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/layout/small-systematic-catalog-palette.md`
