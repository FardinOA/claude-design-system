---
description: Scaffold a full SaaS product — marketing site, app/dashboard, auth, billing — as needed. Gathers scope first, then composes the right skill chain per surface, with security-review mandatory wherever auth or payments appear.
argument-hint: [optional: one-line product pitch]
---

# SaaS Product

A "SaaS product" is several distinct surfaces stitched together — a
marketing site, an app shell, auth, billing, settings — each governed by
a different skill chain. Scaffolding all of it with one generic pass
produces something that half-works everywhere and is actually correct
nowhere. Scope first. If `$ARGUMENTS` was supplied, treat it as a
starting point only.

## Phase 1 — Requirements

**Ask directly, in one message**:
1. What problem does this solve, and for whom, specifically? (not the
   pitch-deck version — the actual job the product does)
2. Is this greenfield or adding a surface to an existing product? If
   existing, what design tokens, auth provider, or payments provider
   already exist that this needs to fit into?

**Then call `AskUserQuestion`** (batch together, up to 4 per call):
1. Which surfaces does this build need *right now*? multiSelect:
   *Marketing/landing site*, *App dashboard*, *Auth (signup/login)*,
   *Billing/subscription*, *Settings/account*, *Onboarding flow*. Build
   only what's needed now — per `design-philosophy` §4: "design the
   smallest useful, shippable version... design the nice-to-have part
   later."
2. Pricing model? Options: *Free/freemium*, *Flat subscription*,
   *Usage-based*, *Sales-led, no self-serve price*
3. Register — `design-philosophy` §3 axes. Options: *Serious &
   premium*, *Playful & accessible*, *Clinical & trustworthy*, *Bold &
   loud*

## Phase 2 — Route, per surface selected in Phase 1

- **Marketing/landing site** →
  `design-philosophy → design-tokens → layout-system →
  landing-page-design → typography → color-system → component-design →
  copywriting → staff-frontend-engineer → accessibility-specialist →
  design-review → awwwards-judge`
- **App dashboard** →
  `design-philosophy → design-tokens → layout-system → dashboard-design
  → data-visualization → component-design → react-architect /
  nextjs-architect → accessibility-specialist → design-review`
- **Auth, billing, or any surface touching payments or user input** →
  the relevant chain above, plus `security-review` — **non-negotiable**
  per `CLAUDE.md`'s routing table, "always, no exceptions," regardless
  of how simple the flow looks.
- **Onboarding or settings forms** → add `forms` to the chain for
  field-necessity and validation-timing rules.
- **Pricing/billing surface specifically** → before laying it out, run
  `landing-page-design` §3's Pricing Anatomy table — the default cards
  + "Recommended" pill + checkmark list needs checking against the
  pricing model and register from Phase 1, not inherited by default.

Design tokens, register, and the component library are decided **once**
— in Phase 2, for whichever surface is built first — and every
subsequent surface reuses them. Do not redefine the palette or type
scale per surface.

## Phase 3 — Review gate (non-negotiable)

- `design-review` on every surface built
- `code-review` on all shipped code
- `security-review` on every surface touching auth or billing — no
  exceptions, regardless of scope size
- `ux-review` across the cross-surface flow (marketing → signup →
  onboarding → app) if more than one surface was built
- `awwwards-judge` on the marketing surface only, if one was built
