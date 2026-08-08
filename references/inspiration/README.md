# Design Reference Index

The accumulating output of `39-website-case-study`'s deep, single-
reference studies (as distinct from `patterns/`, which holds the
individual reusable patterns *extracted* from these studies — see
`patterns/README.md`). Each subdirectory here is one reference: a
`reference.md` (provenance + Observation Capability) and an
`analysis.md` (the full case study) — see `39-website-case-study` §7
for why these stay as one document per reference instead of being
fragmented across separate top-level directories.

Before starting a new study, check here first — a close match to an
already-studied reference gets cross-referenced rather than
re-researched from zero, per `39-website-case-study` Decision Tree 6.4.

---

## Huly

**Directory:** `huly/`
**Category:** B2B SaaS / productivity / project management /
collaboration / developer tooling / open-source software
**Studied:** 2026-08-08

**Best references for:**
- multi-capability consolidation-SaaS positioning (naming named
  competitors credibly)
- mapping a breadth claim to falsifiable, per-area proof sections
- honest roadmap/TBD labeling on a pricing page
- a claim-tied tactile interaction (spatial/drag), not decorative
  motion
- a live-product CTA in place of a gated demo

**Use when building:** project-management SaaS, productivity SaaS,
collaboration SaaS, developer-facing SaaS, all-in-one/consolidation
SaaS, open-source-first products deciding their pricing/positioning
register.

**Do NOT use as:** a generic landing-page template; a default dark-
theme reference (dark-theme-primary is a category convention here, not
a differentiator — see `huly/analysis.md` §22); a default pricing-
tier-naming reference (the gaming-loot-rarity names are a False
Friend — see `huly/analysis.md` §27, requires an already-informal
brand register); a default competitor-naming reference (requires
audience recognition + a credible claim, not a general positioning
technique); a validated "no social proof needed" reference (the
absence of customer logos/testimonials on Huly's own site is flagged
as an unresolved weakness, not a pattern to copy — see
`huly/analysis.md` §38).

Full study: `huly/analysis.md`. Extracted patterns: `patterns/hero/
named-competitor-substitution-framing.md`, `patterns/layout/
competitor-mapped-capability-sections.md`, `patterns/pricing/
honest-roadmap-labeling.md`, `patterns/motion/
claim-tied-tactile-interaction.md`, `patterns/conversion/
live-product-cta.md`.

---

## Frosty Delight (ice-cream D2C landing page)

**Directory:** `frosty-delight-icecream-landing/`
**Category:** D2C food / e-commerce landing page
**Studied:** 2026-08-08

**Best references for:** a consistent, disciplined playful-illustrated
visual system (organic blob fields, per-product saturated color
coding, a layered trust cluster bound spatially to the product photo
rather than a disconnected logo strip); an organic background shape
bridging two adjacent sections into one continuous field.

**Use when building:** D2C/consumer food or snackable-product landing
pages needing a warm, playful, indulgent register.

**Do NOT use as:** an information-architecture reference — the
underlying page structure (nav, section sequence, promo banner,
footer) is flagged in the study as a generic e-commerce template
underneath the illustrated skin, not something to learn IA from.

Full study: `frosty-delight-icecream-landing/analysis.md`.

---

## Aceternity "Schedule Marketing Template"

**Directory:** `aceternity-schedule-marketing-template/`
**Category:** dev tooling / UI component-and-template marketplace
(primary); simulated content layer — B2B SaaS / scheduling & booking
software
**Studied:** 2026-08-08

**Important:** this is a purchasable UI **template**, reskinned with
fictional placeholder branding ("Shape AI") — not a real company. Its
value to this library is component/layout-level and process-level
(reskin hygiene), not real-product positioning or trust strategy — see
`aceternity-schedule-marketing-template/reference.md`'s framing note
before treating anything in this study as evidence about a real
scheduling-SaaS product.

**Best references for:**
- a component-showcase bento grid (varied widget cards demonstrating
  visual/component range, for template/portfolio marketing)
- a lightweight, mock-data hero widget as an interim product-preview
  technique (with an explicit sunset condition — replace with
  `huly/`'s live-product-CTA pattern once a real UI exists)
- a concrete, real example of unaudited template-reskin metadata/copy
  leftovers (title, meta description, FAQ, footer nav) — a cautionary
  process reference
- the template's own placeholder copy functioning, unusually, as a
  self-naming index of common SaaS-marketing anti-patterns (decoy
  pricing, hollow testimonials, padded stats) — useful for what to
  avoid, in the vendor's own words

**Use when building:** a component library, design template, or
portfolio/showcase site; or as a reskin-hygiene checklist reference
when adapting any third-party template for a real launch.

**Do NOT use as:** a real-product positioning, trust-strategy, or
copy-voice reference — there is no real business behind "Shape AI";
the self-aware comedic copy, the hollow trust-logo strip, the
unsourced stats, and the admitted decoy pricing are all explicitly
flagged as things to avoid on a real product, not to emulate (see
`aceternity-schedule-marketing-template/analysis.md` §28, §37).

Full study: `aceternity-schedule-marketing-template/analysis.md`.
Extracted patterns: `patterns/layout/component-showcase-bento-grid.md`,
`patterns/hero/widget-style-product-preview.md`.
