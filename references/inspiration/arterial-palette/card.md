---
schema: 1
id: arterial-palette
source_type: local
source: ~/Desktop/creation/saas/arterial
captured: 2026-10-25
tier: bundled
product: Arterial
product_category: [b2b-saas, data-platform]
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

# Arterial (palette)

A long-exposure palette for fleet telematics, read off the Night Road shader's uniforms. Each trail hue is a vehicle state, the hero legend teaches the mapping once, and every later chapter reuses it.

## Strengths
- Color is a legend, not a mood: crimson = outbound and loaded, amber = returning, steel = off route, dashed line = the plan. The meaning is taught on screen before it is relied on.
- Provenance is checkable. The tokens are the shader's `u_black`, `u_ember`, `u_crimson`, `u_amber`, `u_flare`, `u_steel` and `u_line`, so page color cannot drift from the hero render.
- Brightness encodes time spent (a dwell is a bright knot), so the near-white core does analytic work instead of being a highlight.
- Text eligibility is stated per hue. Per the token comments, crimson sits below 4.5:1 and is graphics only, while amber (7.9:1) is the one trail hue allowed to be text.

## Limitations
- Amber does two jobs. The DNA binds it to "returning", but the build also makes it the filled "Request access" button, numeral units, links, focus rings and the glow behind large numerals. In the hero, the "Returning" legend swatch and the primary CTA are the same color.
- In the UI chrome, amber is effectively the one accent on near-black, which sits next to `64-ai-aesthetic-detector` Cluster 6. The crimson-to-amber trail range and the steel outlier keep the hero out of it, but the chrome alone would not.
- Warm glow (amber `text-shadow` and `box-shadow` on numerals, buttons and markers) is not named in the DNA's palette row.
- `--ember` ships as a token and shader uniform but is missing from the DNA's Evidence Binding list of uniforms.

## Best used for
- A product whose data has a small set of states that can be taught as a legend, then reused as the only color meanings on the page.
- Deriving the palette from a rendered visualization the page actually shows, with per-hue rules for which colors may carry text.

## Unsuitable for
- Taking the hex values for another product. They are bound to this shader's lanes.
- A palette where the action color is also a data state. Split those first, or the legend stops being reliable.

## Dimension notes
**color** — Void `#050404` is the ground, with `#0c0908` and `#151110` for raised surfaces. Flare `#ffe6c2` is primary text and the trail core, cream `#f4e6d0` is body text, cream-dim `#bfb19d` secondary, cream-faint `#8d8171` meta only. Lines are flare at 14% and 28% alpha. Trails: crimson `#e23a24`, ember `#7a1a0d`, amber `#ff7a2a`, steel `#9fb0c4`. Per the token comments: cream 14.9:1, cream-dim 9.4:1, cream-faint 5.3:1, amber 7.9:1 on void. On the rendered cover: the ground is true black with no tint, the road fans crimson to amber with one grey steel lane, the legend sits top right, and amber fills the primary button and marks the "h" unit after "24". The red-brown backdrop around the frames is the Contra composite, not the page.

## Preference constraints
- LIKES: none recorded
- DISLIKES: none
- USE-ONLY: color
- IGNORE: layout, typography, geometry, surface, imagery, motion, hierarchy

## Provenance
- Source and capability: `source.md`
- Binding palette: `arterial/docs/design-dna.md` §Evidence Binding; tokens in `arterial/src/app/globals.css`, usage in `arterial/src/components/*.css`, uniforms in `arterial/src/components/shader/night-road.tsx`
- Render seen: `saas/contra/arterial-01-cover.jpg`
