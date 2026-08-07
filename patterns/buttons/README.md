# Button Patterns

Unlike the other categories in `patterns/`, this category is NOT
populated by `39-website-case-study`.

Buttons are components rather than page surfaces.

This category is populated directly from real, shipped button code
provided by the user.

## Non-Fabrication Rule

Every button pattern MUST trace to an actual button that exists in
real shipped code.

Do not create button patterns from:

- screenshots alone
- design inspiration
- imagined implementations
- generic UI conventions
- component libraries that were not actually provided
- inferred code
- AI-generated examples

If the actual implementation is unavailable, do not create a pattern.

The pattern must be traceable to:

- the provided project
- the actual component/code
- the date the source was provided

The `Source` field must identify the project and date provided.

---

# Source

Every pattern must include:

- project
- source file/component where available
- date provided
- relevant implementation reference

Example:

> Source: Acme SaaS / Button.tsx / provided 2026-08-07

Do not invent source information.

---

# Button Personality Is Not Fixed

Cross-reference `09-component-design`.

Button design must be analyzed using the following axes:

- corner radius
- fill treatment
- hover motion

Do not treat one button style as the universal system default.

Every pattern must identify its appropriate register.

---

# Register

Classify the button into the appropriate personality register:

## Sharp / Clinical

Typically characterized by:

- sharper corners
- restrained visual treatment
- low decorative motion
- strong precision
- technical or analytical character

Potential fit:

- developer tools
- infrastructure
- enterprise systems
- technical products
- data-heavy interfaces

---

## Rounded / Balanced

Typically characterized by:

- moderate corner radius
- balanced fill
- restrained interaction
- broad product applicability

Potential fit:

- SaaS
- productivity
- professional products
- general-purpose applications

---

## Pill / Warm

Typically characterized by:

- large radius
- softer silhouette
- stronger friendliness
- expressive interaction

Potential fit:

- consumer products
- lifestyle
- creator products
- friendly SaaS
- community products

Do not assume the register from appearance alone.

Use the actual implementation and surrounding product context.

---

# Button Anatomy

Analyze the actual implementation.

Record:

- height
- width behavior
- padding
- typography
- font weight
- icon placement
- icon size
- gap
- corner radius
- border
- fill
- text treatment
- shadow
- focus treatment
- disabled treatment
- loading treatment

Do not invent values that are not observable in the source.

---

# Corner Radius

Record the actual implementation.

Determine whether the radius is:

- sharp
- subtle
- balanced
- rounded
- pill

Explain how the radius contributes to the button's personality.

Do not recommend rounded buttons simply because they are common.

---

# Fill Treatment

Analyze:

- solid fill
- outline
- ghost
- text
- tonal
- gradient
- transparent
- bordered
- layered

Determine:

- hierarchy
- contrast
- emphasis
- context

Explain why the treatment fits the product.

---

# Button Hierarchy

Analyze button roles:

- primary
- secondary
- tertiary
- destructive
- success
- navigation
- utility
- icon-only

Determine how visual hierarchy communicates importance.

---

# Hover Motion

Cross-reference `19-motion-principles`.

Inspect actual hover behavior.

Record whether the button uses:

- color transition
- opacity
- scale
- translation
- shadow
- border change
- icon movement
- underline
- background movement
- magnetic interaction
- no motion

For every motion pattern answer:

1. What changes?
2. Why does it change?
3. What does the user understand?
4. What interaction triggered it?

"It feels premium" is not sufficient.

---

# Interaction States

Inspect actual implementation for:

- default
- hover
- focus
- active
- pressed
- disabled
- loading
- success
- error

Do not assume states exist if they are not present in the provided code.

---

# Focus

Analyze:

- focus ring
- focus-visible behavior
- outline
- contrast
- offset
- keyboard behavior

Determine whether focus remains clearly distinguishable.

---

# Disabled State

If implemented, inspect:

- opacity
- color
- cursor
- interaction blocking
- tooltip/helper messaging

Determine whether disabled state communicates why the action
cannot currently be performed.

---

# Loading State

If implemented, analyze:

- spinner
- progress
- text change
- icon
- width preservation
- interaction locking

Determine whether loading preserves spatial stability.

Avoid buttons jumping in size when their state changes.

---

# Iconography

Analyze:

- icon position
- icon size
- icon-to-text ratio
- icon meaning
- directional icons
- loading icons

Determine whether the icon:

- clarifies the action
- reinforces meaning
- adds unnecessary decoration

---

# Button Copy

If actual copy is available, analyze:

- verb
- specificity
- length
- hierarchy
- commitment level

Prefer analysis such as:

> "Create workspace"

over generic observations such as:

> "Has a CTA."

Do not rewrite the source button unless the task explicitly
requests copy improvement.

---

# Sizing

Analyze actual variants:

- small
- medium
- large
- full-width
- icon-only
- compact

Determine where each size is used.

---

# Context

Record where the button actually appears:

- hero
- navigation
- pricing
- form
- modal
- dashboard
- table
- card
- settings
- onboarding
- footer

A button pattern must preserve its original context.

---

# Button Density

Analyze:

- number of buttons
- spacing
- hierarchy
- competing actions
- grouping

Determine whether multiple buttons create:

- clear hierarchy
- balanced choice
- decision fatigue

---

# Responsive Behavior

If responsive implementation is provided, analyze:

- width changes
- stacking
- mobile sizing
- touch target
- icon behavior
- text changes

Do not infer responsive behavior if it is not present in the source.

---

# Accessibility

Analyze the actual implementation for:

- semantic `<button>`
- keyboard interaction
- focus-visible
- contrast
- accessible name
- icon-only labels
- disabled semantics
- loading announcements

Identify missing accessibility behavior when observable.

Do not fabricate accessibility behavior that cannot be verified.

---

# Performance

Analyze implementation cost where relevant:

- CSS transitions
- JavaScript event handlers
- layout-affecting animation
- filters
- shadows
- complex hover effects
- third-party dependencies

Prefer implementation observations over speculative performance claims.

---

# Pattern Extraction

Every extracted button pattern must contain:

## Pattern Name

Give the pattern a memorable name.

Example:

> Restrained Technical Primary

Not:

> Blue Button 01

---

## Source

Mandatory.

Include:

- project
- file/component where available
- date provided

Every pattern must be traceable to actual supplied code.

---

## Register

Mandatory.

Choose:

- Sharp / Clinical
- Rounded / Balanced
- Pill / Warm

---

## Context

Where does the button actually appear?

---

## Role

Examples:

- primary
- secondary
- tertiary
- destructive
- utility
- navigation
- icon-only

---

## Anatomy

Document the actual implementation.

---

## Corner Radius

State the observed implementation and its personality effect.

---

## Fill

State the actual fill treatment.

---

## Hover Motion

State the actual hover behavior and its communicative purpose.

---

## Interaction States

Document only states actually present or verifiable.

---

## Why It Works

Explain:

- hierarchy
- context
- interaction
- brand
- usability

Do not use unexplained adjectives.

---

## Best For

Identify the contexts and product registers where the pattern
is appropriate.

---

## Wrong For

This field is mandatory.

Explain where the pattern should NOT be transferred.

---

## Responsive Strategy

Only document responsive behavior that is supported by the source.

---

## Accessibility

Document verified behavior and observable gaps.

---

## Performance

Document implementation implications supported by the source.

---

## Adaptation Opportunities

Explain how the underlying design principle could be adapted
to another product.

Do not reproduce the source code unless explicitly requested.

---

# Anti-Patterns

Record actual problematic implementations when supported by the
provided source.

Examples:

- insufficient focus state
- ambiguous icon-only button
- excessive hover movement
- layout shift during loading
- weak primary/secondary hierarchy
- inaccessible disabled state
- decorative motion without communication
- touch target too small
- excessive button variants
- inconsistent radius
- inconsistent interaction behavior

Do not label something an anti-pattern merely because it differs
from a preferred design style.

Explain the actual usability or system problem.

---

# Cross-Pattern Analysis

When multiple real button implementations are available, compare:

- radius
- fill
- typography
- height
- iconography
- hover motion
- focus behavior
- loading behavior
- context
- register

Identify recurring design language.

Do not merge distinct implementations into one pattern unless
their underlying principle is genuinely shared.

---

# Transferability Test

Before adding a button pattern, answer:

1. Is the actual source code available?
2. Which project shipped it?
3. When was it provided?
4. Where was the button used?
5. What register does it belong to?
6. What radius was actually used?
7. What fill treatment was actually used?
8. What hover behavior was actually used?
9. Which interaction states exist?
10. Which assumptions does the pattern make?
11. Where would this pattern be inappropriate?
12. What can be reused without copying the implementation?

If the source cannot be verified, reject the pattern.

---

# Final Button Analysis

After analyzing supplied button code, produce:

1. Source
2. Context
3. Register
4. Role
5. Anatomy
6. Radius
7. Fill
8. Typography
9. Iconography
10. Interaction States
11. Hover Motion
12. Focus
13. Loading
14. Disabled State
15. Responsive Behavior
16. Accessibility
17. Performance
18. Extracted Pattern
19. Anti-Patterns
20. Transferability
21. Reusable Principles

The goal is not to build a generic button gallery.

The goal is to build a verified library of real button implementations
and extract the design principles behind them without fabricating
anything that was not actually shipped.
