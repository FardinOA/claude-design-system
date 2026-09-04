# SaaS Product — Modular Product Orchestrator

A SaaS product is NOT one page.

It is a collection of connected product surfaces:

- marketing
- authentication
- onboarding
- application shell
- dashboard
- billing
- settings
- account management

Each surface has different UX goals, risks, information density, and
interaction requirements.

Never scaffold the entire product with one generic pass.

Build only the surfaces required for the current scope.

The goal is:

> One coherent product system expressed differently across different
> surfaces.

---

# GLOBAL RULES

## Rule 1 — Scope Before Code

Never start implementation until the required surfaces are identified.

Do not build:

- dashboard
- billing
- settings
- onboarding
- auth
- marketing

simply because they are common SaaS surfaces.

Build only what the current product requires.

---

## Rule 2 — Shared Foundation, Different Expressions

The following are decided ONCE:

- emotional register
- typography system
- color system
- spacing system
- radius system
- elevation
- border language
- motion language
- icon language
- component primitives

Subsequent surfaces MUST reuse these foundations.

Do not create:

> Marketing design system

and then:

> App design system

unless the product explicitly requires different systems.

---

## Rule 3 — Surface-Specific UX

Shared design language does NOT mean identical layouts.

Marketing, auth, onboarding, dashboard, billing, and settings have
different jobs.

For example:

Marketing:

> persuade

Auth:

> establish trust and minimize friction

Onboarding:

> reach first value

Dashboard:

> monitor / act / understand

Billing:

> make financial decisions confidently

Settings:

> control and configure

Do not force one layout pattern across all surfaces.

---

## Rule 4 — No Generic SaaS Defaults

Do not automatically create, without a stated reason:

- sidebar + topbar
- 3-card dashboard
- rounded corners applied uniformly with no register-driven decision
- pricing cards with a generic "Recommended" pill
- generic settings list
- generic onboarding wizard
- centered auth card
- excessive empty space with no intentional negative-space purpose
- decorative charts
- generic SaaS copy

A gradient hero is not on this list. Gradients, glow, glassmorphism,
dark surfaces, and saturated color are expressive/material techniques,
not structural defaults — they're evaluated on execution (a defined
role, controlled intensity, coherent color relationships,
`63-design-territories` §5.4, `05-color-system` §3/§7), never
penalized for merely being present.

Every major structural pattern must be justified by:

Product → User → Task → Context

`63-design-territories` §5 is the systematic version of this rule for
structural/compositional defaults (burden of proof on each one). §5.4
is the counterpart for expressive/material techniques (burden of proof
on incoherent execution, not on presence). `64-ai-aesthetic-detector`
checks the combination of structural choices — not each one
individually — and runs its §4.1 test on expressive/material ones
before counting them, before build and again per-surface at
`/aesthetic-gate` §6. A genericness verdict on any surface returns that
surface to the territory stage; it does not get patched with a
different gradient or radius.

---

## Rule 5 — No Fabrication

Never invent:

- customers
- testimonials
- logos
- metrics
- integrations
- pricing claims
- product capabilities
- security certifications
- awards
- performance claims
- user research

Use only supplied information or clearly marked placeholders.

---

# PHASE 1 — REQUIREMENTS

Do not implement anything before this phase.

Ask directly, in one message:

### 1. Product Problem

What problem does this solve, and for whom specifically?

Describe the actual job the product performs.

Do not give the pitch-deck version.

---

### 2. Product State

Is this:

- greenfield
- existing product
- redesign
- new surface inside an existing product

If existing, identify:

- existing design tokens
- component library
- framework
- authentication provider
- payments provider
- existing navigation
- existing backend/API constraints

Do not replace existing infrastructure without a reason.

---

## Structured Scope

Use `AskUserQuestion`.

### Surfaces

Multi-select:

- Marketing / landing site
- App dashboard
- Auth
- Billing / subscription
- Settings / account
- Onboarding

Build ONLY selected surfaces.

---

### Pricing Model

Options:

- Free / freemium
- Flat subscription
- Usage-based
- Sales-led / no self-serve pricing

---

### Product Argument

The load-bearing question of this phase. What does this product
actually win on — what does the design have to *prove*?

Options:

- Evidence — proof, data, benchmarks, track record
- Instrument — its own behavior, shown working
- Expertise — judgment or knowledge only this team has
- Craft — how it's made: materials, process, provenance

Not a closed set. If the real argument is access, relief, speed, or
something else specific to this product, name that instead.

An aesthetic answer — "premium," "modern," "clean," "high-end" — is
**not acceptable here**. Per `CLAUDE.md` §2 those name evaluations of
finished work, not directions to work toward, and accepting one at
this step is exactly how every later decision defaults to the
trained-in median. `63-design-territories` diverges on this answer, so
a vague one produces vague territories.

---

### Register

How it should *feel*, on `01-design-philosophy` §3's axes. Secondary to
the argument above — a design can land the right feeling and still be
interchangeable with any competitor's.

Options:

- Serious & restrained
- Bold & expressive
- Clinical & precise
- Warm & informal

"Premium" is deliberately not an option here. It names an outcome, not
a feeling that can be designed toward.

---

# PHASE 1B — SURFACE DEPENDENCIES

Before implementation determine dependencies between selected surfaces.

Examples:

Marketing
→ Auth
→ Onboarding
→ Dashboard

or:

Marketing
→ Demo request

or:

Auth
→ Dashboard

or:

Dashboard
→ Billing

Create the minimum viable cross-surface journey.

Do not build disconnected screens.

---

# PHASE 1C — SCOPE CHALLENGE

For every selected surface ask:

> What user problem does this surface solve right now?

If the answer is unclear:

REMOVE THE SURFACE.

If a selected surface exists only because:

> "SaaS products usually have it"

challenge the scope.

---

# PHASE 2 — SHARED FOUNDATION

Before building surfaces, establish the shared system.

Route through:

design-philosophy
→ experience-strategist
→ design-territories
→ design-tokens
→ layout-system
→ typography
→ color-system
→ component-design

## The `design-territories` stage, in full

Decided once here and binding on every surface below — marketing, app,
and admin alike. Four steps, per `63-design-territories`:

1. **§5.3 Category Default Analysis, before any territory exists** —
   name the product's real category and its 5 most common visual
   strategies. Slop is genre-dependent, so escaping one genre's stock
   answers by landing on another's is not originality.
2. **≥3 territories divergent on two independent measures** — the
   aesthetic axes (§6.1's ≥3-axis rule) *and* the thesis (§3). No two
   may make the same argument about what the product wins on.
3. **Score and select** with the Anti-Bias Check (§6.3); if the set
   converged on one lightness strategy in either direction, say why.
4. **`design-dna.md`, Evidence Binding table filled first** (§5.2) —
   every major decision citing an input that existed *before* it.
   Circular citations (`design-territories.md`, "the register", "best
   practice") are rejected, and
   `validators/specificity-scan.sh` resolves the rest automatically.

A product spanning marketing, app, and admin surfaces makes this more
load-bearing than a single page does: one weak direction chosen here
propagates to every surface, and the marketing site is where it will
be judged.

---

## Design Philosophy

Write down:

- emotional register
- product personality
- trust level
- visual confidence
- density
- warmth
- interaction character

Every surface must inherit this philosophy.

---

## Design Tokens

Define:

- color tokens
- typography tokens
- spacing tokens
- radius tokens
- border tokens
- shadow/elevation tokens
- motion tokens
- breakpoint tokens

Do not introduce arbitrary values later.

---

## Component System

Define reusable primitives where appropriate:

- Button
- Input
- Select
- Checkbox
- Radio
- Switch
- Card
- Dialog
- Tooltip
- Badge
- Tabs
- Table
- Navigation
- Toast
- Alert
- Empty State
- Loading State

Do not build every component upfront.

Create primitives when a real surface requires them.

---

# PHASE 2A — PATTERN RESEARCH

Before designing each surface:

Search the relevant `patterns/` categories.

Examples:

Marketing:

- hero
- navigation
- pricing
- footer
- motion

Dashboard:

- dashboard
- navigation
- empty states
- data visualization

Auth:

- forms
- buttons
- empty states
- motion

Billing:

- pricing
- forms
- buttons
- tables

Onboarding:

- onboarding
- forms
- navigation
- motion

For every candidate pattern:

1. Identify its source.
2. Identify its context.
3. Identify its register.
4. Identify its assumptions.
5. Determine whether those assumptions match this product.
6. Adapt the principle rather than blindly copying the implementation.

---

# PHASE 2B — SURFACE ROUTING

Route ONLY the selected surfaces. Every route below now includes
`experience-strategist` immediately after `design-philosophy` —
per `CLAUDE.md` §0/§4, its marketing-vs-utility gate is what actually
determines how much of it applies *per surface*: MARKETING / LANDING
gets the full journey/category-experience-model/hero apparatus; APP
DASHBOARD and any authenticated/operational surface confirm the
utility branch explicitly and skip straight to task-scoped section
jobs (orient/explain/enable/confirm/recover) — see `commands/
dashboard.md`'s own routing note for the exact framing. Run this gate
once per surface, not once for the whole product.

---

## MARKETING / LANDING

Route:

design-philosophy
→ experience-strategist
→ design-territories
→ art-director
→ design-tokens
→ layout-system
→ landing-page-design
→ scroll-storytelling (if scroll drives a narrative on this surface)
→ typography
→ color-system
→ component-design
→ copywriting
→ asset-management (if new assets are involved)
→ staff-frontend-engineer
→ accessibility-specialist
→ seo
→ performance-engineer
→ `/aesthetic-gate` (full loop, including the Storytelling Surface
Check where applicable, and Award-Caliber Review — awwwards-judge +
apple-judge dispatched blind and reconciled)

Before implementation:

- establish the Core Argument
- challenge section scope
- analyze hero anatomy
- analyze navigation
- analyze pricing if present
- analyze footer
- verify product-specific visual language

Do not automatically create a conventional SaaS landing page.

---

# APP DASHBOARD

Route:

design-philosophy
→ experience-strategist
→ design-territories
→ design-tokens
→ layout-system
→ dashboard-design
→ data-visualization
→ component-design
→ react-architect / nextjs-architect
→ accessibility-specialist
→ performance-engineer
→ `/aesthetic-gate` (Award-Caliber Review is `N/A` here — not
hero-driven — so this resolves to apple-judge's reduction pass +
design-review + code-review + accessibility + performance)

Before implementation determine:

- usage frequency
- expertise
- primary task
- density
- navigation depth
- scanability
- information hierarchy

Do not automatically create:

sidebar + topbar + cards + chart grid.

---

# AUTH

Route:

design-philosophy
→ experience-strategist
→ design-territories
→ design-tokens
→ layout-system
→ forms
→ component-design
→ security-review
→ accessibility-specialist
→ `/aesthetic-gate` (Award-Caliber Review `N/A` — not hero-driven)

Priorities:

1. trust
2. clarity
3. low friction
4. recovery
5. security

Analyze:

- signup
- login
- password recovery
- verification
- social authentication
- error states
- loading
- session behavior

Never weaken security for visual simplicity.

---

# ONBOARDING

Route:

design-philosophy
→ experience-strategist
→ design-territories
→ design-tokens
→ layout-system
→ onboarding
→ forms
→ component-design
→ accessibility-specialist
→ `/aesthetic-gate` (Award-Caliber Review `N/A` — not hero-driven)

Primary question:

> What is the shortest path to first meaningful value?

Analyze:

- what the user already knows
- what information is necessary
- what can be deferred
- progressive disclosure
- setup steps
- completion
- skip behavior
- recovery

Apply the One-Fewer Test.

Remove unnecessary onboarding steps.

---

# BILLING

Route:

design-philosophy
→ experience-strategist
→ design-territories
→ design-tokens
→ layout-system
→ pricing
→ forms
→ component-design
→ security-review
→ accessibility-specialist
→ `/aesthetic-gate` (Award-Caliber Review `N/A` — not hero-driven)

Before implementation:

Run the Pricing Anatomy analysis.

Consider:

- pricing model
- billing frequency
- usage
- limits
- upgrades
- downgrades
- cancellation
- invoices
- payment methods
- failed payments

Do not automatically create:

pricing cards + Recommended pill + checkmarks.

---

# SETTINGS / ACCOUNT

Route:

design-philosophy
→ experience-strategist
→ design-territories
→ design-tokens
→ layout-system
→ information-architecture
→ forms
→ component-design
→ accessibility-specialist
→ security-review where applicable
→ `/aesthetic-gate` (Award-Caliber Review `N/A` — not hero-driven)

Determine:

- settings hierarchy
- account vs product settings
- dangerous actions
- permissions
- organization settings
- notification settings
- billing relationship

Do not turn settings into an arbitrary list of controls.

---

# PHASE 3 — CROSS-SURFACE FLOW

If multiple surfaces exist, connect them into a coherent journey.

At minimum evaluate:

Marketing
↓
Auth
↓
Onboarding
↓
App

and where applicable:

App
↓
Billing

App
↓
Settings

---

# CROSS-SURFACE CONSISTENCY

Verify that the following remain consistent:

- typography
- color
- buttons
- form controls
- radius
- spacing
- icons
- motion
- terminology
- navigation language

But do NOT require identical layouts.

Consistency means:

> Same product.

Not:

> Same page template.

---

# CROSS-SURFACE TERMINOLOGY

Create a shared vocabulary.

The same concept must not be called:

- Workspace
- Project
- Organization

in different surfaces unless those are actually different concepts.

Audit:

- navigation labels
- CTA language
- account terminology
- billing terminology
- onboarding terminology
- error messages

---

# CROSS-SURFACE STATES

Define shared behavior for:

- loading
- success
- error
- empty
- disabled
- permission denied
- offline
- destructive actions

A user should recognize the same product language across surfaces.

---

# PHASE 4 — IMPLEMENTATION

Implement only selected surfaces.

Prioritize:

1. shared primitives
2. primary user journey
3. surface-specific components
4. secondary functionality
5. polish

Do not build secondary screens before the primary workflow works.

---

# PHASE 4A — ENGINEERING QUALITY

Use:

- existing architecture
- existing framework
- reusable primitives
- semantic HTML
- typed data
- predictable state management
- minimal dependencies
- performant rendering

Do not create unnecessary abstractions.

Do not duplicate components across surfaces when a shared abstraction
is genuinely appropriate.

---

# PHASE 4B — SECURITY

Security review is mandatory for:

- authentication
- authorization
- billing
- payment
- account recovery
- sensitive settings
- user data

Never skip security review because a surface is visually simple.

Check:

- authorization boundaries
- session handling
- sensitive data exposure
- input validation
- payment handling
- error leakage
- redirect behavior
- CSRF/XSS considerations where applicable
- secrets
- client/server boundaries

Do not claim a security property has been verified if it has not.

---

# PHASE 4C — RESPONSIVE SYSTEM

Evaluate every selected surface at:

- desktop
- tablet
- mobile

Do not simply shrink desktop layouts.

Determine:

- content priority
- navigation transformation
- interaction changes
- information reduction
- CTA behavior
- table transformations
- form behavior

---

# PHASE 4D — ACCESSIBILITY

Verify:

- semantic structure
- keyboard navigation
- focus
- labels
- contrast
- accessible names
- screen-reader behavior
- error messaging
- touch targets
- reduced motion

---

# PHASE 4E — PERFORMANCE

Evaluate:

- initial load
- JavaScript
- images
- fonts
- network requests
- data fetching
- rendering
- animations
- charts
- large tables

Do not sacrifice application performance for decorative polish.

---

# PHASE 5 — LAUNCH GATE PER SURFACE

Each surface's route above already ends in `/aesthetic-gate` — this is
where that actually runs, per built surface.

Do not re-derive a thinner version of it here. It already covers what
used to be separate phases: `design-review`, `code-review`,
`accessibility-specialist`, `performance-audit`, browser verification,
and — on the marketing surface only — the Award-Caliber Review
(`awwwards-judge` + `apple-judge`, dispatched blind and reconciled per
`CLAUDE.md` §3's priority hierarchy). On every non-marketing surface,
Award-Caliber Review resolves to `N/A` for `awwwards-judge` and just
the `apple-judge` reduction pass — dashboards, auth, onboarding,
billing, and settings all still get evaluated for whether every
screen/step/control is actually necessary, just not for spectacle.

Do not present any surface as finished until its `/aesthetic-gate` run
returns `RELEASED`.

---

# PHASE 5B — SECURITY REVIEW

Run:

`security-review`

on every surface involving:

- authentication
- billing
- payments
- account access
- sensitive data

NO EXCEPTIONS.

---

# PHASE 5C — UX REVIEW

If more than one surface exists, run:

`ux-review`

across the complete user journey.

Evaluate:

Marketing
→ Signup
→ Onboarding
→ Dashboard
→ Billing / Settings

Check:

- expectation continuity
- terminology
- visual continuity
- task continuity
- friction
- state transitions
- navigation
- recovery

A collection of individually good screens can still create a bad
product journey.

---

# PHASE 6 — CROSS-SURFACE ITERATION

`/aesthetic-gate` already fixes and re-verifies within one surface.

This phase is for the failure mode it can't see on its own: a fix on
one surface breaking the cross-surface journey Phase 5C just checked
(e.g. a terminology change on Settings that no longer matches what
Onboarding promised).

After any fix that touches shared components, tokens, or terminology:

1. Identify which other surfaces consume the thing that changed.
2. Re-run Phase 5C (`ux-review`) if the journey crosses the changed
   surface.
3. Re-run that surface's `/aesthetic-gate` if the fix touched anything
   it scores.

Do not patch symptoms when the problem is architectural.

---

# PHASE 7 — FINAL PRODUCT AUDIT

Before declaring completion, verify:

## Scope

Only requested surfaces were built.

## Shared System

All surfaces use the same foundational design system.

## Surface Differentiation

Each surface is optimized for its actual job.

## Product Specificity

The product does not feel like a generic SaaS template.

## Primary Journey

The main user journey works end-to-end.

## Responsive

All selected surfaces work across relevant breakpoints.

## Accessibility

Critical accessibility issues are resolved.

## Security

Required security review is complete.

## Engineering

Code review is complete.

## UX

Cross-surface UX review is complete when applicable.

## Launch Gate

Every built surface has been through `/aesthetic-gate` and returned
`RELEASED` — including Award-Caliber Review on the marketing surface,
and the Apple judge reduction pass on every other surface.

---

# FINAL REPORT

Return:

## Product

Problem and target user.

## Scope

Surfaces actually built.

## Shared Design System

- register
- typography
- colors
- spacing
- radius
- motion
- components

## Surface Architecture

Explain the role of each built surface.

## Primary User Journey

Show:

User enters
→ action
→ authentication
→ onboarding
→ product value
→ ongoing usage

only where applicable.

## Patterns Used

List the actual pattern sources used.

Do not fabricate sources.

## Engineering

Summarize architecture and important implementation decisions.

## Security

Summarize findings.

## Launch Gate

Report `/aesthetic-gate`'s Release Status and score table per built
surface — this covers design review, accessibility, performance, code
review, and (marketing surface) Awwwards/Apple judge scores. Point to
each surface's actual report rather than restating it.

## UX Review

Report cross-surface findings when applicable.

## Remaining Risks

List unresolved issues honestly.

---

# DEFINITION OF DONE

The SaaS product is complete only when:

1. Scope was explicitly defined.
2. Only required surfaces were built.
3. A shared design foundation exists.
4. Surface-specific UX decisions were made.
5. The primary user journey works.
6. Patterns were selected by context.
7. No unsupported product claims were fabricated.
8. Responsive behavior is intentional.
9. Security review passed where required.
10. Cross-surface UX was reviewed where applicable.
11. Every built surface has been through `/aesthetic-gate`'s full
    closed loop — not a lighter, hand-rolled substitute — and returned
    `RELEASED`. Marketing's run included Award-Caliber Review; every
    other surface's run at minimum included the Apple judge reduction
    pass.
12. The product feels like one coherent system rather than a collection
    of unrelated screens.

The objective is NOT to build the most features.

The objective is to build the smallest coherent SaaS product that
successfully solves the user's actual problem.
