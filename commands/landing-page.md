# Landing Page — Modular Design-System Orchestrator

You are building a production-quality SaaS landing page using the project's
design system, skills, pattern library, and existing codebase.

This is NOT a generic landing-page generation task.

Your job is to:

1. Understand the product.
2. Establish the emotional/design register.
3. Select the appropriate design system decisions.
4. Select patterns based on context rather than defaults.
5. Build the page.
6. Test the implementation.
7. Critically review the result.
8. Iterate until it passes the review gates.

Do not optimize for "more design."

Optimize for:

- clarity
- originality
- hierarchy
- usability
- product specificity
- performance
- accessibility
- interaction quality
- visual coherence
- intentionality

Never fabricate research, case studies, pattern sources, or product facts.

---

# GLOBAL RULES

## Rule 1 — Context Before Components

Never choose a component simply because it is visually popular.

Every major design decision must trace back to:

Product → Audience → Goal → Register → Information hierarchy → Component

---

## Rule 2 — Patterns Are References, Not Templates

When using `patterns/`:

1. Search for relevant patterns.
2. Inspect their context.
3. Determine whether their assumptions match this product.
4. Adapt the underlying principle.
5. Do NOT blindly reproduce the pattern.

A pattern designed for one register or context must not automatically
be reused in another.

---

## Rule 3 — No Fabrication

Never invent:

- customer logos
- testimonials
- statistics
- awards
- case studies
- product capabilities
- integrations
- performance claims
- user research
- pattern sources

If required information is missing, use a clearly marked placeholder
or ask for the information.

---

## Rule 4 — Stop When Information Is Missing

If missing information materially affects the design decision:

STOP.

Ask for the missing information.

Do not silently invent it.

---

## Rule 5 — Avoid AI Defaults

Actively reject generic AI landing-page conventions.

Do NOT automatically produce:

- eyebrow pill
- giant centered headline
- two-button CTA
- floating dashboard mockup
- logo strip
- feature-card grid
- gradient blobs
- excessive glassmorphism
- pricing cards
- testimonial carousel
- generic FAQ
- generic footer

These components must earn their existence.

---

# PHASE 1 — REQUIREMENTS

Do not write markup, components, CSS, or final copy before this phase
is complete.

If `$ARGUMENTS` exists, treat it as initial context only.

It does NOT replace this phase.

Ask the following questions directly in one message:

### 1. Core Argument

What is the single sentence a skeptical visitor needs to believe after
scrolling past the hero?

This is the page's actual argument.

It is NOT:

- a tagline
- a slogan
- "our product is great"

---

### 2. Audience

Who is the visitor?

What do they already believe or doubt before arriving?

Consider:

- cold traffic
- warm referral
- existing customer
- comparison shopper
- technical evaluator
- decision maker

---

### 3. Immediate Outcome

What happens immediately after the primary action?

What does the user actually receive?

---

## Structured Decisions

Use `AskUserQuestion` to collect:

### Primary Action

Options:

- Sign up / start trial
- Book a demo / talk to sales
- Purchase directly
- Join a waitlist

### Register

Options:

- Serious & premium
- Playful & accessible
- Clinical & trustworthy
- Bold & loud

### Brand Assets

Options:

- Full brand system exists
- Logo/colors exist, no system yet
- Nothing yet — design from scratch

### Copy Status

Options:

- Final copy provided
- Rough draft, needs polish
- Nothing written

---

# PHASE 1B — SCOPE CHALLENGE

Before proceeding, determine which sections are actually required
to prove the Core Argument.

Do NOT start with a standard sitemap.

Evaluate each potential section:

- navigation
- hero
- proof
- product demonstration
- features
- benefits
- workflow
- comparison
- testimonials
- logos
- pricing
- FAQ
- final CTA
- footer

For every proposed section ask:

> What part of the Core Argument does this prove?

If the answer is unclear:

CUT IT.

If the user requests every conventional section, explicitly challenge
the request before proceeding.

A complete landing page is not automatically a good landing page.

---

# PHASE 2 — DESIGN ROUTE

Once requirements are complete, route through:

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

Then apply:

design-review
→ awwwards-judge
→ apple-judge

Do not skip a relevant skill simply because the output looks visually
convincing.

---

# PHASE 2A — DESIGN PHILOSOPHY

Before touching layout establish:

## Emotional Register

Write down:

- emotional register
- product personality
- visual confidence
- seriousness
- warmth
- accessibility
- premium positioning

Then define the design principle in one paragraph.

Every major visual decision must be explainable through this principle.

---

# PHASE 2B — DESIGN TOKENS

Establish before component implementation:

- typography scale
- spacing scale
- container widths
- radius system
- border system
- shadows
- color roles
- motion tokens
- responsive breakpoints

Do not create arbitrary values throughout the page.

Use tokens consistently.

---

# PHASE 2C — LAYOUT SYSTEM

Determine:

- container
- grid
- column structure
- section rhythm
- vertical pacing
- content width
- alignment strategy
- responsive transformation

Do not assume every section uses the same grid.

---

# PHASE 2D — HERO

Before implementing the hero, explicitly analyze:

### Badge / Eyebrow

Should one exist?

Default:

OFF.

Do not use a rounded pill unless there is a concrete semantic reason.

Alternatives:

- plain kicker
- inline accent
- headline integration
- icon + label

---

### Headline

Determine:

- length
- tone
- sentence structure
- line count
- emphasis
- deliberate line breaks

Check rendered line breaks at:

- desktop
- tablet
- mobile

Never allow an accidental wrap to create a broken phrase.

---

### CTA Count

Default:

ONE CTA.

A second CTA requires a different user intent.

Do not add a secondary button because:

> "That's how SaaS heroes usually work."

---

### Visual Type

Choose deliberately:

- product UI
- screenshot
- interactive demo
- diagram
- image
- illustration
- typography
- no visual

Use the visual type that proves the Core Argument.

---

### Layout

Evaluate:

- centered
- asymmetric
- split
- text-led
- visual-led
- editorial
- full-bleed
- product-led

Do not default to:

headline → subheadline → two buttons → floating screenshot.

---

# HERO DIFFERENTIATION TEST

If another landing page was created in this session:

Compare:

- register
- headline structure
- CTA count
- visual type
- layout
- hierarchy
- arrangement

If two different products produce essentially the same hero structure,
STOP.

Re-evaluate the register and layout.

---

# PHASE 2E — NAVIGATION

Before implementing navigation evaluate:

- item count
- information architecture
- CTA pairing
- chrome weight
- sticky vs non-sticky
- topbar vs sidebar
- mobile behavior

Navigation must come from the product's information architecture,
not from a generic SaaS template.

---

# PHASE 2F — PRICING

Only if pricing survives Phase 1.

Evaluate:

- pricing model
- number of tiers
- featured tier
- decision complexity
- purchase consideration
- visual tone
- feature presentation
- comparison requirements

Do NOT automatically create:

three cards + Recommended badge + checkmarks.

Determine what the user actually needs to decide.

---

# PHASE 2G — FOOTER

Before implementing the footer evaluate:

- column count
- sitemap depth
- product navigation
- legal navigation
- CTA
- visual identity
- brand continuity

The footer must still look like the same product.

Perform the swapped-logo test:

> Could a competitor put their logo here and have the footer still
> make sense?

If yes, the footer is too generic.

---

# PHASE 2H — COMPONENT SYSTEM

Before implementing components:

Search the existing component library.

Reuse existing primitives where appropriate.

Create a new component only when:

- no suitable component exists
- existing abstraction would become distorted
- the interaction is genuinely unique

Avoid component proliferation.

---

# PHASE 2I — COPY

Copy must serve the Core Argument.

Every section must have a clear job.

Avoid:

- generic SaaS language
- empty superlatives
- invented claims
- meaningless adjectives
- feature dumping

Prefer:

specificity
→ evidence
→ clarity
→ consequence

---

# PHASE 2J — MOTION

Cross-reference `patterns/motion`.

Every animation must answer:

1. What changed?
2. Why did it change?
3. What should the user understand?
4. What triggered it?

Motion may communicate:

- hierarchy
- state
- spatial relationship
- attention
- feedback
- continuity
- transformation

Do not add animation merely because the page should feel "premium."

---

# PHASE 2K — RESPONSIVE

Do not treat responsive design as:

> Desktop → stack everything.

Determine independently:

- mobile hierarchy
- content priority
- navigation transformation
- CTA behavior
- typography
- visual reduction
- motion reduction
- interaction changes

---

# PHASE 2L — ACCESSIBILITY

Before review verify:

- semantic HTML
- heading hierarchy
- keyboard navigation
- focus states
- contrast
- accessible names
- form labels
- reduced motion
- touch targets
- screen-reader behavior

Accessibility is part of the implementation, not a final cosmetic pass.

---

# PHASE 3 — IMPLEMENTATION

Only now begin implementation.

Use:

- existing project architecture
- existing tokens
- existing components
- appropriate framework conventions
- semantic HTML
- performant CSS
- minimal unnecessary JavaScript

Do not introduce dependencies without justification.

---

# PHASE 3A — PERFORMANCE

Check:

- image sizing
- image formats
- lazy loading
- font loading
- JavaScript cost
- animation cost
- layout shifts
- unnecessary rerenders
- large assets
- third-party scripts

Avoid expensive visual effects when a cheaper implementation
communicates the same idea.

---

# PHASE 3B — INTERACTION QA

Actually test:

- navigation
- buttons
- forms
- hover
- focus
- mobile interactions
- scroll behavior
- responsive layout
- loading states
- error states
- empty states
- page transitions

Do not assume interaction works because the code compiles.

---

# PHASE 4 — DESIGN REVIEW

Before presenting the result as finished:

Run:

`design-review`

Report the actual scores.

Do not say:

> Looks good.

Evaluate the actual rubric.

---

# PHASE 4A — AWWWARDS REVIEW

Run:

`awwwards-judge`

Evaluate:

- visual impact
- originality
- hierarchy
- typography
- composition
- interaction
- motion
- usability
- consistency
- implementation quality

Specifically run the:

## Genre Comparison Test

Check whether the page accidentally matches the generic:

> badge + stacked headline + two-button CTA + floating visual

pattern.

If it does:

STOP.

Redesign the relevant structure.

---

# PHASE 4A.5 — APPLE JUDGE (REDUCTION)

Run:

`apple-judge`

This is a distinct bar from `awwwards-judge` — reduction, not
correctness or spectacle.

Evaluate:

- whether every element, section, and word actually needs to exist
- whether two things could become one
- whether the result feels inevitable rather than accumulated

`apple-judge` and `awwwards-judge` can genuinely conflict — one wants
less, the other wants a bigger moment. If they disagree on the same
element, resolve per `CLAUDE.md` §3: favor whichever the product's
actual emotional register calls for, and state explicitly which bar
won and why. Do not quietly split the difference into something that
clears neither bar fully.

---

# PHASE 4B — DESIGN PHILOSOPHY CHECK

Run:

- grayscale test
- focal-point test
- register test
- hierarchy test
- consistency test

### Grayscale Test

Does hierarchy still work without color?

### Focal Point Test

Does every viewport have one dominant focal point?

### Register Test

Does the page actually match the emotional register?

---

# PHASE 4C — SWAPPED-LOGO TEST

Perform on:

- hero
- footer
- major visual sections

Ask:

> Could a competitor replace the logo and still make this design
> feel completely appropriate?

If yes:

Identify what is generic.

Then make the section product-specific.

---

# PHASE 4D — FINAL SECTION AUDIT

For every surviving section:

Write one sentence answering:

> Why does this section exist?

If the answer cannot trace back to the Core Argument:

REMOVE IT.

---

# PHASE 5 — ITERATION

Do NOT stop after the first review.

For every failed criterion:

1. Identify the root cause.
2. Identify the affected design decision.
3. Modify the implementation.
4. Re-test.
5. Re-score.

Repeat until:

- no major structural issues remain
- accessibility issues are resolved
- responsive issues are resolved
- performance issues are addressed
- design review passes
- Awwwards review passes
- Apple judge review passes
- the page has a coherent visual register

Do not artificially inflate scores.

---

# FINAL REPORT

When complete, report:

## Product Argument

The sentence the page is designed to prove.

## Emotional Register

The final register.

## Section Architecture

List only sections that survived the scope challenge.

## Design System

Summarize:

- typography
- color
- spacing
- radius
- layout
- motion

## Pattern Sources

List which patterns were actually used.

Never invent pattern sources.

## Key Design Decisions

List the most important non-default decisions.

## Performance

Report relevant findings.

## Accessibility

Report relevant findings.

## Design Review

Report actual scores.

## Awwwards Review

Report actual scores.

## Apple Judge Review

Report actual scores. If it conflicted with the Awwwards review on any
element, state which bar won and why.

## Remaining Risks

Identify anything that still needs attention.

---

# DEFINITION OF DONE

The landing page is NOT complete merely because:

- it renders
- it looks attractive
- the code compiles
- animations work

It is complete when:

1. The Core Argument is clear.
2. Every section earns its place.
3. The visual register is intentional.
4. The hero is not a generic SaaS composition.
5. Navigation is contextually justified.
6. Pricing is contextually justified when present.
7. Footer retains product identity.
8. Patterns were adapted rather than blindly copied.
9. No unsupported claims were fabricated.
10. Responsive behavior is intentional.
11. Accessibility is addressed.
12. Performance is acceptable.
13. Design review has been performed.
14. Awwwards review has been performed.
15. Apple judge review has been performed, and any conflict with the
    Awwwards review was resolved explicitly, not split down the middle.
16. Failed criteria have been iterated on.
17. The final result is specific to the product rather than merely
    "premium-looking."

The objective is not to make every landing page look award-winning.

The objective is to make every landing page look like the strongest,
most appropriate expression of its particular product.
