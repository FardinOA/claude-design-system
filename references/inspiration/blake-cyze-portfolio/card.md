---
schema: 1
id: blake-cyze-portfolio
source_type: url
source: https://www.cyze.dev/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, developer-tools]
screen_type: [landing-page, catalog, blog]
platform: [desktop, responsive]
characteristics: [light, dense, restrained, structured, grid-driven, typography-led]
components: [card-grid, tabs, sort, filter, navbar, footer, tag]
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

# Blake Cyze — Product Engineer portfolio

A one-page sortable index of ~60 pieces of work where sort order, card aspect ratio and entrance stagger are all per-item CSS custom properties, and the light/dark themes are named after a sky (`--c-horizon` / `--c-night-ground`) rather than after their lightness.

## Strengths
- Sort order precomputed per item as `--order-newest` / `--order-oldest` and consumed by CSS `order` — filtering and sorting with no re-render.
- `--card-aspect` takes eight different values in one grid, so the index reads as a collection of different things rather than a card wall.
- Entrance stagger shipped as `--entrance-delay` in 20–40ms steps, surviving sort/filter/SSR.
- Reduced motion handled as *substitution*: dedicated `reduced-fade-in` / `reduced-fade-out` keyframes, not removal.
- Hover motion gated on `(hover:hover)` / `(pointer:fine)` / `(pointer:coarse)` — input capability, not breakpoint.
- 13 distinct easing curves including three overshoots; three self-hosted font files total; one `<h1>` and one `<h2>` on the page.
- Per-project `thumb-lqip.webp` + `thumb.webp` pairs — a designed loading state rather than a grey skeleton.

## Limitations
- Nothing was observed rendered: 18 keyframes, four direction-aware view-transition wipes and a `--grain` token were read from source only.
- The one-page-index structure needs ~60 items of real work behind it; it collapses on a thin portfolio.
- Tailwind's `--tw-*` layer coexists with the hand-authored `--c-*` tokens, so the token set is not one closed system.
- No CTA anatomy anywhere — useless as a conversion reference.

## Best used for
- Catalogue / archive / changelog surfaces needing sort + filter without a client-side layout runtime.
- Naming theme roles by metaphor instead of by lightness.
- Writing a reduced-motion policy that substitutes rather than deletes.
- OKLCH ramp construction shipped as literal values.

## Unsuitable for
- Conversion-driven marketing pages.
- Any claim about how this site's motion or page transitions actually look.
- Borrowing colour values — the ramp is tuned to this site's sky metaphor and transfers as method only.

## Dimension notes
**layout** — One `<h2>Index</h2>` over three tabs (Featured/Projects/Snippets) and one ~60-item grid. Sorting is `--order-newest: 0…12` / `--order-oldest: 0…12` per item; sizing is `--card-aspect` with eight values (`1/1`, `2/3`, `3/2`, `3/4`, `4/3`, `4/5`, `5/4`, `6/5`). Intro capped at `max-w-[420px]` — no full-viewport hero.
**typography** — Two self-hosted families in three files (`DisplaySans` regular/semibold, `BodySans`) plus a system mono. Exactly one h1, one h2, zero h3. Classification carried by one-word tags from a closed set (`Astro`, `Hover`, `Blend`, `Scroll`, `Typography`, `Layout`, `Forms`…).
**color** — Authored end-to-end in OKLCH. Day/night as a named pair: `--c-horizon: oklch(95% .018 250)` / `--c-night-ground: oklch(23% .062 262)`, both feeding `--c-page-bg`. A hand-built ~20-step ramp from `oklch(.581 .086 240)` to `oklch(.947 .018 250)` ships as literal values.
**geometry** — Two radii only (`1.25rem`, `2rem`) via `--card-radius`, inner elements derived as `calc(var(--card-radius) - var(--btn-inset))`.
**surface** — `mask-image` (18) and `clip-path` (12) do the work; `backdrop-filter` only 5 uses. A `--grain: url(…)` token exists; its rendering is `Unknown`.
**imagery** — Every project thumbnail ships as an LQIP/full pair.
**motion** — `--entrance-delay` stagger, `entrance-cascade`, four direction-aware wipe keyframes over Astro's View Transitions router, `reduced-fade-in`/`reduced-fade-out` as the reduced-motion path, 13 easing curves. All read from source; none observed running.
**hierarchy** — No CTA. Three social links written out as full URLs. Shipped products and 30-line CSS experiments share one index, separated by tag rather than by page.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Observations: `observations.md`
- Implications: `implications.md`
- Full case study: not run
- Screenshots: none obtainable this session
- Extracted patterns: `patterns/layout/custom-property-sort-order.md`, `patterns/layout/per-item-aspect-ratio-index.md`, `patterns/motion/custom-property-entrance-stagger.md`, `patterns/motion/reduced-motion-decision-model.md`
