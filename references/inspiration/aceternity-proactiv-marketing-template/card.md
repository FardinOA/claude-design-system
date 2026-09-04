---
schema: 1
id: aceternity-proactiv-marketing-template
source_type: url
source: https://proactiv-aceternity.vercel.app/
captured: 2026-08-08
tier: bundled
product_category: [developer-tools, b2b-saas]
screen_type: [landing-page, marketing, pricing]
platform: [desktop, responsive]
characteristics: [dark, layered, decorative]
components: [hero, testimonial, pricing-table, plan-toggle, faq-accordion, stat-card]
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

# Aceternity "Proactiv Marketing Template"

A purchasable UI template with a competent dark charcoal-and-cyan visual system — most valuable to this library as a content-QA cautionary reference, because it looks properly reskinned at a skim yet ships several concrete, checkable content errors.

## Strengths
- A glassy inset-highlight dark-card shadow recipe: layered `inset` box-shadows with light-colored rgba values against dark surfaces (`shadow-[0px_0px_8px_0px_rgba(248,248,248,0.25)_inset, 0px_32px_24px_-16px_rgba(0,0,0,0.40)]`) — a reusable "premium" dark-surface treatment.
- A concrete content-QA checklist derived from its own gaps: cross-page stat consistency, product-name accuracy in bulk content, alt-text accuracy after an asset swap, compliance-claim vertical-applicability.

## Limitations
- Repeated product-name typo ("Proactic") across all nine FAQ questions; two inconsistent user-count stats on one page ("27,000+" vs "127,000+"); `alt="aceternity logo"` on a dashboard screenshot; an off-vertical "HIPAA and SOC2" claim; 15 alphabetically-named synthetic testimonials.
- It is a template, not a real product — the proof content is not validated or reusable.

## Best used for
- A dark-themed, premium-register product needing a dark-card shadow treatment.
- Running the content-QA checklist against any launch reskinned from a third-party template.

## Unsuitable for
- A real-product positioning, trust-strategy, or proof-content reference.
- A large-volume testimonial wall reference (volume without per-entry verification is a liability).

## Dimension notes
**color** — Fixed single theme (`theme-color: #06b6d4` cyan-500 for both light and dark media queries); a named `bg-charcoal` custom Tailwind base; 39 `dark:` classes, likely inherited from shared component code rather than a real toggle.
**geometry** — `rounded-full` (54), `rounded-xl`/`rounded-md` (48), `rounded-lg` (40), `rounded-2xl` (16). Signature: multiple inset light-rgba box-shadows for a top-lit glassy edge on dark cards.
**surface** — Glassy, top-lit dark cards — distinct from Huly's flatter dark surfaces and the Schedule template's soft floating drop shadows.
**typography** — Strong inference Inter (`next/font` class), shared with other Aceternity templates.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Full case study: `analysis.md`
- Source & Observation Capability: `reference.md`
- Extracted patterns: `patterns/layout/glassy-inset-highlight-dark-card.md`
