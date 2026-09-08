---
schema: 1
id: ayushi-sharma-portfolio
source_type: url
source: https://www.helloayushi.com/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, fintech, ai-product]
screen_type: [landing-page, about, detail-view]
platform: [desktop, responsive]
characteristics: [dark, editorial, illustration-led, layered, dense]
components: [hero, navbar, footer, card-grid, stat-card, list, cta, tag]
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

# Ayushi Sharma — product, brand & visual designer

A case-study template worth stealing — problem sentence, action sentence, labelled result rows whose **labels change per project** — with a handwriting face (Nanum Pen Script) as the most-used family on the site, layered as an annotation voice over a neutral interface type system.

## Strengths
- Five case studies on one template: a problem sentence ("Bonds in India had high barrier to entry."), an action sentence ("Created a visual language and design system that made bonds as intuitive as stocks."), then labelled result rows.
- Result-row **labels vary per project**: `Timeline / Conversions / User Satisfaction`; `Timeline / CTR / Creatives tested` (`CTR: 2.4x (5% → 12%)`, `Creatives tested: 500+ on 20+ properties`); `Grade / User responses / Token variables` on academic work. Each project declares its own measure of success.
- The same labelled-row component renders a *system's output* on ancestra AI — `Name: Miara`, `Ancestry: South Asian`, `Insight: Bone Health Risk`, `Linked to: Vitamin D genes`, `Action: DEXA scan`.
- Motion queried in **both** directions: `prefers-reduced-motion: reduce` *and* `no-preference`, so animation is opt-in at the platform level.
- Handwriting face used as an annotation layer over an Inter/Work Sans interface, not as interface text.
- Restrained layering for this batch: `backdrop-filter` ×11, `will-change` ×7 in 176KB of CSS.
- The wordmark carries the location ("Ayushi Sharma / San Francisco, US"); the `Art` nav expands into six `+`-prefixed sub-items (Explorations, AI, Fun, Paint, Pottery).

## Limitations
- **A non-metric sits in the metrics row**: `User Satisfaction: Strong!` and `Grade: 4.3 GPA` occupy the same slot as `Conversions: +12%`. One unfalsifiable value invites the reader to discount the measured ones. Omit the row or relabel it — don't fill the slot.
- Seven type families (Nanum Pen Script ×93, Inter ×28, Rubik ×24, Work Sans ×18, Mulish ×15, Kanit ×12, Lato ×4, Darker Grotesque ×3) with no legible role assignment beyond the handwriting layer.
- 25 distinct radii including exported measurements (`14.451px`, `28.4px`) — design-tool output shipped as CSS.
- The `<h1>` ships twice as a mobile/desktop variant pair.
- Nothing observed rendered; Rive content and the `showFrame`/`frameSwap` device are `Unknown`.

## Best used for
- Portfolio case-study structure and per-project result labels.
- Reusing a results component to render a system's output.
- Motion gated on `prefers-reduced-motion: no-preference`.
- A handwriting annotation layer confined to one role.

## Unsuitable for
- A type-system reference; a radius or spacing scale.
- The metrics row as shipped.

## Dimension notes
**layout** — Problem/action/results case-study template ×5; `Art` nav with six `+`-prefixed sub-items.
**typography** — Seven families, dominated by a handwriting face. `<h1>` is a two-clause claim with an authored line break.
**color** — Near-black `#100f11` with a 15-step grey ladder; project-scoped accents (`#B787FF` violet, `#e2c98a` gold, `#88AE54` green) plus LinkedIn's own blue on the social link.
**geometry** — 25 radii including `14.451px` and `28.4px`.
**surface** — `backdrop-filter` ×11, `mask-image` ×2, `will-change` ×7.
**imagery** — Rive (6 refs) plus `draw`, `showFrame` and `frameSwap` keyframes.
**motion** — 11 keyframes, several named for the element they animate (`navTipScroll`, `resumePop`, `resumeShine`, `toniqFloat`); six easing curves; both reduced-motion branches queried.
**hierarchy** — The metrics row (with its defect); location in the wordmark.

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
- Extracted patterns: `patterns/layout/problem-action-result-case-study.md`, `patterns/motion/reduced-motion-decision-model.md`
