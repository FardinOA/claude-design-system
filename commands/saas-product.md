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

Do not automatically create:

- sidebar + topbar
- 3-card dashboard
- rounded cards everywhere
- gradient hero
- pricing cards
- "Recommended" pill
- generic settings list
- generic onboarding wizard
- centered auth card
- excessive empty space
- decorative charts
- generic SaaS copy

Every major pattern must be justified by:

Product → User → Task → Context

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

### Register

Options:

- Serious & premium
- Playful & accessible
- Clinical & trustworthy
- Bold & loud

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
→ design-tokens
→ layout-system
→ typography
→ color-system
→ component-design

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

Route ONLY the selected surfaces.

---

## MARKETING / LANDING

Route:

design-philosophy
→ design-tokens
→ layout-system
→ landing-page-design
→ typography
→ color-system
→ component-design
→ copywriting
→ staff-frontend-engineer
→ accessibility-specialist
→ design-review
→ awwwards-judge
→ apple-judge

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
→ design-tokens
→ layout-system
→ dashboard-design
→ data-visualization
→ component-design
→ react-architect / nextjs-architect
→ accessibility-specialist
→ design-review
→ apple-judge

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
→ design-tokens
→ layout-system
→ forms
→ component-design
→ security-review
→ accessibility-specialist
→ design-review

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
→ design-tokens
→ layout-system
→ onboarding
→ forms
→ component-design
→ accessibility-specialist
→ design-review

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
→ design-tokens
→ layout-system
→ pricing
→ forms
→ component-design
→ security-review
→ accessibility-specialist
→ design-review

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
→ design-tokens
→ layout-system
→ information-architecture
→ forms
→ component-design
→ accessibility-specialist
→ security-review where applicable
→ design-review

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

# PHASE 5 — SURFACE REVIEW

Run:

`design-review`

on EVERY built surface.

Report actual scores.

Do not use:

> Looks good.

---

# PHASE 5A — CODE REVIEW

Run:

`code-review`

on all shipped code.

Evaluate:

- architecture
- duplication
- maintainability
- correctness
- component boundaries
- state management
- performance
- error handling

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

# PHASE 5D — AWWWARDS REVIEW

Run `awwwards-judge` ONLY on the marketing surface.

Do not apply the marketing rubric blindly to application surfaces.

---

# PHASE 5E — APPLE JUDGE

Run `apple-judge` on EVERY built surface — marketing, dashboard, auth,
onboarding, billing, settings.

Unlike `awwwards-judge`, this is not restricted to hero-driven
surfaces. It evaluates reduction — is every element/screen/step/word
actually necessary, could two things become one, does it feel
inevitable rather than accumulated — and that question applies just as
much to a settings page as to a landing hero.

On the marketing surface, `apple-judge` and `awwwards-judge` can
genuinely conflict — one wants less, the other wants a bigger moment.
Resolve per `CLAUDE.md` §3: favor whichever the product's actual
register calls for, and state explicitly which bar won and why. Do not
split the difference into something that clears neither bar.

---

# PHASE 6 — ITERATION

For every failed review criterion:

1. Identify root cause.
2. Identify affected surface.
3. Fix the underlying issue.
4. Re-test.
5. Re-score.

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

## Marketing

Awwwards review is complete when marketing exists.

## Reduction

Apple judge review is complete on every built surface.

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

## Accessibility

Summarize findings.

## Security

Summarize findings.

## Performance

Summarize findings.

## Design Review

Report actual scores per surface.

## Code Review

Report actual findings.

## UX Review

Report cross-surface findings when applicable.

## Awwwards Review

Report marketing score when applicable.

## Apple Judge Review

Report the score per surface. Note any conflict with the Awwwards
review and which bar won.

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
9. Accessibility was reviewed.
10. Performance was reviewed.
11. Code review passed.
12. Security review passed where required.
13. Cross-surface UX was reviewed where applicable.
14. Marketing received Awwwards review where applicable.
15. Every built surface received Apple judge review, and any conflict
    with the Awwwards review on the marketing surface was resolved
    explicitly, not split down the middle.
16. Failed review criteria were iterated on.
17. The product feels like one coherent system rather than a collection
    of unrelated screens.

The objective is NOT to build the most features.

The objective is to build the smallest coherent SaaS product that
successfully solves the user's actual problem.
