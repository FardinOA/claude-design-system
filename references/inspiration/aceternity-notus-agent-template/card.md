---
schema: 1
id: aceternity-notus-agent-template
source_type: url
source: https://notus-agent-marketing-template.vercel.app/
captured: 2026-08-08
tier: bundled
product_category: [developer-tools, ai-product]
screen_type: [landing-page, marketing, pricing]
platform: [desktop, responsive]
characteristics: [dark, motion-led, structured, layered]
components: [hero, navbar, tabs, pricing-table, card]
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

# Aceternity "Nodus / Notus Agent Template"

A purchasable Next.js/Tailwind UI template whose motion budget is spent on three purpose-matched mechanisms rather than one hero background — the clearest demonstration in this library that different animated effects on one page should use different underlying mechanisms.

## Strengths
- A low-opacity canvas-rendered pixelated texture (`image-rendering: pixelated`) behind an auto-advancing "How it works" tab set, with a per-tab countdown progress bar — a Reveal-layer background used to demonstrate *process*.
- Three distinct motion mechanisms, each matched to its job: canvas render (pixelated texture), JS/Framer Motion (hero text shimmer, via a component literally named `MotionComponent`), CSS keyframes (`@keyframes orbit` on integration icons).
- The heaviest dark-mode implementation of any Aceternity template studied (413 `dark:` classes); a named `shadow-aceternity` brand-shadow token; the most evenly distributed rounding scale of the set.

## Limitations
- This library's most consequential content-QA failure: an implied Gartner endorsement with no basis, and a testimonial attributed to "Aceternity" (the vendor) rather than the product.
- Placeholder content reused across the vendor's template family ("69,420", a running "Fight Club" in-joke).
- It is a template, not a real product — no real positioning or trust strategy to learn.

## Best used for
- Any product needing a multi-step process explainer (feeds `45-art-director`'s Background Decision Stack Reveal-layer option).
- Confirmation that Background Decision Stack layers are separately choosable, not a package deal.

## Unsuitable for
- A trust-signal reference (the implied endorsement and misattributed testimonial are anti-patterns).
- A section whose job is proving product legitimacy — use a real screenshot instead.

## Dimension notes
**color** — Genuine white / true-black dual theme (`bg-white dark:bg-black`); a `--pattern-fg` custom property drives systemic background-pattern opacity (`/10` light, `/30` dark).
**geometry** — `rounded-lg` (72), `rounded-full` (70), `rounded-md` (67), `rounded-2xl` (38), `rounded-xl` (21) — the most balanced radius distribution of the Aceternity set. One named `shadow-aceternity` utility.
**motion** — `PixelatedCanvas` (canvas), `TextShimmerCore`/`MotionComponent` (Framer Motion — no shimmer `@keyframes` in the compiled CSS), `animate-orbit`/`animate-counter-orbit` (confirmed CSS keyframes). `HeroImage` is cursor-reactive; effect `Unknown`.
**surface** — Pixelated texture faded into the section ground via `mask-t-from-50%`.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/backgrounds/pixelated-canvas-reveal.md`
