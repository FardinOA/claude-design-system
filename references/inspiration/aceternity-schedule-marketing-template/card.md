---
schema: 1
id: aceternity-schedule-marketing-template
source_type: url
source: https://schedule-template-aceternity.vercel.app/
captured: 2026-08-08
tier: bundled
product_category: [developer-tools, b2b-saas]
screen_type: [landing-page, marketing, pricing]
platform: [desktop, responsive]
characteristics: [light, layered, decorative, structured]
components: [hero, bento, pricing-table, testimonial, logo-wall, faq-accordion]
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

# Aceternity "Schedule Marketing Template"

A purchasable UI template most valuable as a component-and-layout showcase — a bento grid of genuinely varied widget cards rather than uniform icon-title tiles — whose self-satirising placeholder copy doubles as a self-naming index of SaaS-marketing anti-patterns.

## Strengths
- A component-showcase bento grid (5-col, `auto-rows-[25rem]`) of visually rich widget cards (wallet, chat, world-map/analytics, team-task) demonstrating component range.
- A lightweight mock-data hero widget (mini calendar/meeting-list card) as an interim product-preview technique — with an explicit sunset condition once a real UI exists.
- Its own joke copy names decoy pricing, fake testimonials, feature-bloat and AI-washing outright — useful as "what to avoid, in the vendor's own words".

## Limitations
- It is a template with fictional "Shape AI" branding — no real business, no real positioning to learn.
- Ships unaudited leftover template metadata (its `<title>` was later confirmed as the Startup template's).
- Light-mode-only, in a component-library brand that otherwise supports dark mode.

## Best used for
- A component library, design template, or portfolio/showcase site needing to demonstrate visual range.
- A reskin-hygiene checklist when adapting any third-party template for a real launch.

## Unsuitable for
- A real-product positioning, trust-strategy or copy-voice reference.
- Applying its specific (scheduling-irrelevant) bento card content to a real product.

## Dimension notes
**color** — Light-mode-only (zero `dark:` classes); `bg-white` dominant (29 uses); colors drawn from Tailwind's default gray/black/white, no custom brand ramp.
**geometry** — `rounded-full` extremely heavy (88 uses — avatars, pills, icon buttons), `rounded-xl` (22). Large soft bespoke shadows including a decorative `shadow-[0_0_200px_80px_rgba(...)]` glow and dramatic floating-card drop shadows — a "floating card" language, not a flat one.
**layout** — Textbook SaaS page sequence (hero → trust → features → pricing → testimonials → FAQ → footer) with the features section rebuilt as a varied bento grid.
**surface** — Soft floating cards over a light ground.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/layout/component-showcase-bento-grid.md`, `patterns/hero/widget-style-product-preview.md`
