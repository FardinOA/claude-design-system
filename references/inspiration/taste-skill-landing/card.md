---
schema: 1
id: taste-skill-landing
source_type: url
source: https://www.tasteskill.dev/
captured: 2026-09-08
tier: bundled
product_category: [developer-tools, ai-product]
screen_type: [landing-page, marketing, docs, changelog]
platform: [desktop, responsive]
characteristics: [dark, editorial, typography-led, restrained, high-contrast, minimal]
components: [hero, navbar, footer, logo-wall, code-block, list, cta, badge, banner]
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

# Taste Skill

The closest direct peer to this plugin — an open-source "anti-slop" skill set for AI coding agents — kept in the library for two reasons: a genuinely well-shaped distribution-first IA for a developer tool, and a documented case of a product whose stated purpose is escaping generic AI aesthetics landing on two of `CLAUDE.md` §4's named escape-clusters at once.

## Strengths
- Distribution-shaped IA: sponsors → "Works with every agent" → current skills → what's new in v2 → projects built with it → contributor wall. Compatibility *is* the value proposition; no benefits ladder.
- The whole hand-authored token set is one `:root` line — `--bg:#0e1011`, `--text:#c8c8cd`, `--heading:#e0e0e4`, `--muted:#ffffff0a`, `--border:#ffffff14`, `--radius:12px`, `--hero-bg:#f4efe6`, `--accent:#ff6b00`. Six colours, one radius, visible to every contributor at a glance.
- The hero gets its own ground token (`--hero-bg`) rather than a section modifier, making the page's single inversion a one-place decision.
- Version honesty at the artefact: each distributed skill states its install name, its status and when you'd still choose the legacy one ("Use only if v2 breaks something specific").
- Sponsors listed as readable one-line descriptions rather than a logo grid; a 16-handle contributor wall doubles as its own "Join the wall" CTA.

## Limitations
- **Documented-cluster convergence** — the entry's most useful finding. The token set matches `CLAUDE.md` §4 Cluster 5 (warm cream canvas `#f4efe6` + high-contrast serif display, Playfair Display) in the hero *and* Cluster 6 (near-black `#0e1011` + a single vermilion accent `#ff6b00` at 61 uses doing every job) in the body, with Cluster 8 chrome in the `01`/`02`/`03` agent markers. Recorded as evidence for §8.2, not as a judgement of the product, which was not evaluated.
- Playfair Display + IBM Plex Mono + Manrope is the most-reproduced "escaped the default" pairing there is (`04-typography` §8).
- No product screenshots, illustration or photography found in the fetched HTML — for a product claiming visual quality, no output is shown. MEDIUM confidence: Next.js may render images client-side.
- Tailwind's default `neutral`/`emerald`/`amber` ramps ship alongside the six hand-authored tokens, so the "closed set" is closed only in the hand-authored layer.
- Nothing observed rendered.

## Best used for
- Open-source developer-tool landing pages: compatibility-first IA, version status at the artefact, sponsor and contributor treatment.
- An argument for a deliberately tiny token set.
- **Category Default Analysis** (`63-design-territories` §5.3) for AI-tooling and developer-tool products — this is the category's current stock answer, named and evidenced.

## Unsuitable for
- A visual-direction reference: adopting this palette and pairing would fail `64-ai-aesthetic-detector` on Clusters 5, 6 and 8 simultaneously.
- A reference for how to show a visual product's output.

## Dimension notes
**layout** — Distribution-first section order; contributor wall of 16 named GitHub handles with a "Join the wall" CTA.
**typography** — Manrope (sans) + Playfair Display (display serif) + IBM Plex Mono, all declared in one `:root` line. Agent list numbered `01`–`08`.
**color** — Six hand-authored values plus Tailwind's `neutral`/`emerald`/`amber` ramps (each duplicated in `lab()` under `@supports (color: lab(0% 0 0))`). One accent `#ff6b00` (61 uses) with `#cc5400` as its darker companion; two golds (`#8a651f`, `#d8bd7a`) matching the "Gold Sponsors" tier.
**geometry** — One radius for the entire system: `--radius: 12px`.
**surface** — Thin layering: `backdrop-filter` ×6, `mix-blend-mode` ×1. Surfaces carried by two low-alpha whites (`#ffffff0a`, `#ffffff14`) over the dark ground.
**imagery** — None found.
**motion** — `prefers-reduced-motion` ×4, `will-change` ×32, no animation-library fingerprint in the fetched files.
**hierarchy** — `<h1>` is the product name alone; positioning lives in `<title>`/meta. Primary CTA is "Install in one command" beside "GitHub". A "v2 (experimental) just shipped" banner links to the changelog.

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
