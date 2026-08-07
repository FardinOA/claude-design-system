# Pricing Patterns

Populated by `39-website-case-study`.
See `patterns/README.md` for the file format.

Cross-reference `44-product-psychology` (trust, perceived value,
risk reduction, anchoring, commitment, and decision-fatigue considerations
specific to pricing), and `11-landing-page-design` §3's Pricing Anatomy
table.

Treat every pricing decision as a register-driven design decision.

The following are analysis axes, not defaults:

- number of tiers
- card layout
- tier naming
- featured-tier treatment
- price prominence
- billing frequency
- monthly / annual toggle
- feature-list presentation
- feature grouping
- comparison density
- CTA hierarchy
- enterprise treatment
- visual emphasis
- social proof
- guarantees
- usage limits
- interactive pricing
- calculator / estimator
- custom pricing
- visual tone
- information density

A pattern that simply says:

> "Three cards with a Recommended pill and checkmarks."

is not a useful pattern.

That is a common implementation default.

A useful pattern explains:

- which user objection it addresses
- which decision problem it solves
- which product maturity it fits
- which brand register it belongs to
- why the visual treatment works
- when it should NOT be used

---

# Pricing as a Decision Experience

Treat pricing as a decision-making experience rather than a collection
of price cards.

Analyze what the pricing section helps the visitor answer:

- Which plan is for me?
- What will I actually pay?
- What do I get?
- What changes between tiers?
- Why should I upgrade?
- What happens if I outgrow the plan?
- Can I cancel?
- Is this trustworthy?
- What happens if I need something custom?

Identify the primary decision the pricing section is designed to produce.

---

# Pricing Psychology

Cross-reference `44-product-psychology`.

Analyze:

- anchoring
- perceived value
- price framing
- loss aversion
- risk reduction
- social proof
- commitment
- uncertainty
- decision fatigue
- feature overload
- comparison difficulty
- trust
- urgency where applicable

Determine which psychological objections the design addresses.

Do not recommend psychological techniques simply because they appear
on the source website.

Determine whether they are appropriate for the product and audience.

---

# Objection Mapping

Every meaningful pricing pattern should identify the objection it addresses.

Examples:

> "I'm not sure which plan I need."

Pattern response:

Simplified plan differentiation.

---

> "The price feels too high."

Pattern response:

Outcome/value framing.

---

> "I don't trust this company yet."

Pattern response:

Trust signals near the pricing decision.

---

> "I need something more flexible."

Pattern response:

Usage-based or custom enterprise path.

---

> "I don't want to commit."

Pattern response:

Low-friction trial or monthly option.

---

# Pricing Architecture

Analyze:

- number of plans
- plan hierarchy
- plan progression
- naming
- feature differentiation
- price progression
- value progression
- enterprise path

Determine whether the architecture communicates:

- simplicity
- choice
- scalability
- premium positioning
- accessibility
- flexibility

Explain why.

---

# Card Layout

Analyze whether pricing uses:

- cards
- rows
- comparison table
- horizontal tiers
- vertical tiers
- single-plan presentation
- calculator
- slider
- custom quote
- hybrid structure

Do not assume cards are superior.

Determine why the chosen structure is appropriate.

---

# Featured Tier

If one tier is emphasized, analyze:

- border
- background
- scale
- color
- shadow
- label
- typography
- position
- CTA treatment
- motion

Determine whether the emphasis communicates:

- best value
- most popular
- recommended
- highest conversion opportunity
- premium positioning

Also determine whether the featured treatment creates unnecessary
bias or confusion.

---

# Price Presentation

Analyze:

- price size
- currency
- billing period
- annual savings
- per-user framing
- usage framing
- starting-at pricing
- custom pricing
- hidden pricing
- price comparison

Determine what information is visible immediately and what is
progressively disclosed.

---

# Billing Toggle

If present, inspect:

- location
- default state
- animation
- savings messaging
- accessibility
- mobile behavior

Determine whether the toggle:

- simplifies the decision
- encourages annual commitment
- creates unnecessary friction

Do not automatically treat an annual toggle as a best practice.

---

# Feature Presentation

Analyze:

- checkmarks
- grouped features
- expandable sections
- comparison tables
- tooltips
- feature limits
- usage meters
- highlighted differences
- feature descriptions

Determine whether the presentation helps users compare plans
without overwhelming them.

---

# CTA Strategy

Analyze:

- CTA wording
- CTA prominence
- CTA hierarchy
- CTA consistency
- CTA position
- secondary actions
- enterprise CTA
- trial CTA
- demo CTA

Determine whether the CTA matches the user's level of commitment.

For example:

Low commitment:

> Start free

Higher commitment:

> Buy now

Enterprise:

> Talk to sales

Do not assume every SaaS should use the same CTA.

---

# Trust & Risk Reduction

Inspect pricing-adjacent trust signals:

- free trial
- money-back guarantee
- cancellation policy
- security badges
- customer logos
- ratings
- testimonials
- usage numbers
- payment methods
- enterprise credentials
- support availability

Determine where trust is introduced relative to the decision point.

---

# Enterprise Pricing

If enterprise pricing exists, analyze whether it is:

- a fourth tier
- separate CTA
- custom card
- contact-sales section
- dedicated panel
- embedded within pricing
- deliberately separated from self-serve plans

Explain why the chosen structure works.

---

# Interactive Pricing

Test all pricing interactions.

Inspect:

- billing toggles
- sliders
- quantity controls
- usage calculators
- seat selectors
- plan switching
- feature comparison
- currency selectors
- regional pricing
- expandable details

Observe:

- hover
- focus
- pressed
- loading
- transitions
- validation
- state changes

Document whether interaction improves understanding or simply adds
visual complexity.

---

# Motion

Inspect:

- tier transitions
- price changes
- toggle animation
- featured-tier animation
- hover states
- CTA interactions
- expandable features
- calculator transitions

Determine whether motion:

- communicates state
- reinforces hierarchy
- clarifies change
- creates delight
- distracts

Never add motion solely because the source uses it.

---

# Responsive Pricing

Analyze desktop, tablet, and mobile.

Determine how pricing transforms:

- columns → horizontal scroll
- columns → stacked cards
- cards → accordion
- comparison table → condensed rows
- feature lists → expandable sections
- billing controls → mobile controls

Document which information is prioritized or removed.

A mobile pricing experience should be treated as its own decision
experience rather than simply a collapsed desktop layout.

---

# Accessibility

Evaluate:

- semantic headings
- table semantics
- keyboard navigation
- focus states
- toggle accessibility
- screen-reader labels
- color-only differentiation
- touch targets
- contrast
- reduced motion

Identify accessibility risks introduced by the pricing design.

---

# Performance

Evaluate:

- interactive calculators
- animations
- pricing data
- JavaScript
- external payment widgets
- dynamic content

Determine whether implementation complexity is justified by the
decision-making benefit.

---

# Pattern Extraction

Every extracted pricing pattern must contain:

## Pattern Name

Give the pattern a memorable name.

Example:

> Progressive Commitment Pricing

Not:

> Pricing Cards 01

---

## Register

Identify the design register.

Examples:

- Minimal
- Premium
- Enterprise
- Developer-first
- Startup
- Transparent
- Editorial
- Conversion-focused
- Usage-based
- Product-led
- Luxury
- Playful

---

## Core Idea

Explain the underlying decision principle.

---

## Objection Addressed

State the specific user concern this pattern resolves.

---

## Anatomy

Describe the structural ingredients.

---

## Why It Works

Explain:

- psychology
- hierarchy
- clarity
- trust
- perceived value
- conversion

---

## Best For

Identify appropriate:

- products
- audiences
- business models
- pricing models
- brand personalities

---

## Wrong For

This field is mandatory.

Identify when the pattern would create:

- confusion
- unnecessary choice
- distrust
- visual overload
- inappropriate pressure
- poor conversion

---

## Motion

Describe meaningful motion opportunities.

---

## Interaction

Describe useful interaction opportunities.

---

## Responsive Strategy

Explain how the pattern should transform on smaller screens.

---

## Accessibility

Document relevant considerations.

---

## Performance

Document technical implications.

---

## Original Implementation Opportunities

Explain how the underlying principle can be reinterpreted for a
different product without copying the source.

---

# Anti-Patterns

Explicitly record problematic pricing patterns.

Examples:

- Too many tiers
- Indistinguishable plans
- Fake differentiation
- Excessive feature lists
- Hidden pricing
- Aggressive urgency
- Confusing discounts
- Overuse of recommended badges
- Poor mobile comparison
- Weak enterprise path
- CTA ambiguity
- Pricing without value explanation

Explain why each fails.

---

# Pattern Quality Standard

Reject descriptions such as:

> Three pricing cards with different prices.

Instead produce:

> Progressive Value Ladder

> Organizes plans around increasing outcomes rather than increasing
> feature counts. Each tier introduces a meaningful capability that
> corresponds to a more advanced customer need. Best suited to SaaS
> products with clearly differentiated user maturity levels. Poor fit
> when plans differ only by quotas, where a usage-based model may be
> easier to understand.

The second example teaches a reusable design decision.

---

# Final Pricing Analysis

After analysis, produce:

1. Pricing Strategy
2. Pricing Architecture
3. Decision Journey
4. Objection Mapping
5. Pricing Psychology
6. Visual Hierarchy
7. Feature Presentation
8. CTA Strategy
9. Trust Strategy
10. Interactive Pricing
11. Motion
12. Responsive Behavior
13. Accessibility
14. Performance
15. Extracted Patterns
16. Anti-Patterns
17. Reusable Principles

The goal is not to reproduce the pricing section.

The goal is to understand the decision architecture deeply enough to
create an original pricing experience appropriate to a different
product.
