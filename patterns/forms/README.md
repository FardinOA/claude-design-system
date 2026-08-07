# Form Patterns

Populated by `39-website-case-study`. See the `patterns/README.md` for the
file format.

Cross-reference:

- `17-forms` — field-necessity audits, validation timing, actionable
  errors, input behavior, autofill, accessibility, and submission states.
- `42-ux-researcher` — user intent, context, mental models, and friction.
- `40-apple-judge` — One-Fewer Test.
- `44-product-psychology` — cognitive load, confidence, trust, and
  commitment.

A form pattern is a reusable interaction principle, not a description
of a collection of inputs.

A pattern that says:

> "Rounded inputs with a button underneath."

is not useful.

A useful pattern must explain:

- what the user is trying to accomplish
- what context the form appears in
- how many fields were observed
- which fields are required
- why those fields are necessary
- when validation occurs
- how errors are communicated
- how the form reduces cognitive load
- which register it fits
- when the pattern should NOT be used

---

# Form Context

Identify the form's purpose:

- signup
- login
- onboarding
- checkout
- payment
- contact
- search
- filtering
- configuration
- profile
- settings
- content creation
- upload
- booking
- application
- multi-step workflow

Do not assume patterns transfer between contexts.

---

# Field Count

Always record the observed field count.

Classify the form:

- 1–2 fields
- 3–5 fields
- 6–8 fields
- 9–12 fields
- 13+ fields

For larger forms, identify whether fields are:

- necessary
- conditionally required
- optional
- deferred
- inferred
- automatically populated

A pattern observed in a 2-field signup must not automatically be
recommended for a 12-field checkout.

---

# User Goal

Identify exactly what the user is trying to accomplish.

Examples:

- create an account
- submit information
- purchase
- request information
- configure a product
- complete onboarding
- search
- filter
- create content

Determine whether every field contributes directly or indirectly
to that goal.

---

# Field Necessity Audit

Cross-reference `17-forms`.

For every field ask:

1. Why is this information required?
2. Is it necessary at this moment?
3. Can it be inferred?
4. Can it be autofilled?
5. Can it be deferred?
6. Can it be requested later?
7. Can the product proceed without it?

Identify fields that exist primarily for the company's convenience
rather than the user's immediate goal.

---

# Field Grouping

Analyze:

- field order
- grouping
- sections
- headings
- progressive disclosure
- conditional fields
- related inputs
- repeated information

Determine whether grouping follows:

- user mental model
- task sequence
- information dependency
- business structure

Do not organize fields according to internal database structure
unless that structure matches the user's mental model.

---

# Labels & Instructions

Analyze:

- labels
- placeholders
- helper text
- examples
- descriptions
- required indicators

Determine whether instructions are:

- visible before input
- shown during input
- shown after an error
- progressively disclosed

Do not use placeholders as the only field labels when that would
reduce clarity or accessibility.

---

# Input Type

Identify whether the interface uses:

- text
- email
- password
- number
- date
- time
- select
- combobox
- radio
- checkbox
- toggle
- textarea
- file upload
- search
- autocomplete
- segmented control
- slider

Determine whether the input mechanism matches the user's decision.

Do not use a dropdown when a small set of visible choices would
be faster to understand.

---

# Validation Timing

Analyze whether validation occurs:

- on blur
- during input
- after submission
- after a complete field
- asynchronously
- continuously

Determine why the timing works.

Avoid patterns that create unnecessary interruption or anxiety.

---

# Error Handling

Inspect:

- error location
- message wording
- field highlighting
- focus movement
- recovery instructions
- preserved input
- server errors
- network errors

Errors must be actionable.

A message such as:

> "Invalid input."

is insufficient if the user cannot understand how to fix it.

---

# Error Recovery

Determine what happens when the user makes a mistake.

Can they:

- understand the problem?
- correct it immediately?
- retain previously entered data?
- recover without restarting?
- understand what caused the error?

Document whether the system preserves user effort.

---

# Submission

Analyze:

- CTA wording
- button placement
- loading state
- disabled state
- optimistic feedback
- success state
- failure state

Determine whether the CTA communicates the actual action.

Prefer:

> Create account

over:

> Submit

when appropriate.

---

# Multi-Step Forms

If the form has multiple steps, analyze:

- step count
- grouping
- progress indicator
- next/back controls
- save state
- validation
- branching
- conditional steps
- ability to return to previous steps

Determine whether splitting the form reduces cognitive load
or simply hides its total complexity.

---

# Progressive Disclosure

Analyze whether advanced fields are:

- hidden
- collapsed
- conditional
- shown after a selection
- revealed only when relevant

Determine whether progressive disclosure reduces complexity
without making important information difficult to discover.

---

# Autofill & Defaults

Inspect:

- browser autofill
- saved information
- smart defaults
- inferred values
- remembered preferences
- location detection
- account information

Determine how much work the product performs for the user.

---

# Form Psychology

Analyze:

- perceived effort
- trust
- commitment
- uncertainty
- privacy concerns
- fear of mistakes
- perceived completion time

Determine how the interface reduces hesitation.

For sensitive information, inspect whether the product explains
why the information is required.

---

# Motion

Inspect:

- field transitions
- validation feedback
- error animation
- success states
- conditional fields
- step transitions
- loading states

Determine what each animation communicates.

Never introduce motion merely to make a form feel polished.

---

# Responsive Behavior

Analyze:

- desktop
- tablet
- mobile

Inspect:

- field width
- stacking
- keyboard behavior
- input types
- CTA placement
- sticky submission controls
- modal behavior
- spacing

A mobile form should optimize for touch and keyboard interaction,
not simply shrink the desktop layout.

---

# Accessibility

Evaluate:

- labels
- field associations
- keyboard navigation
- focus order
- focus visibility
- error announcements
- autocomplete attributes
- semantic controls
- touch targets
- contrast
- screen-reader behavior

Pay particular attention to focus management after validation errors
and dynamic field insertion.

---

# Performance

Evaluate:

- client-side validation
- async validation
- third-party fields
- payment widgets
- file uploads
- autocomplete
- unnecessary JavaScript

Determine whether technical implementation creates noticeable
interaction delays.

---

# Pattern Extraction

Every extracted form pattern must contain:

## Pattern Name

Give the pattern a meaningful name.

Example:

> Progressive Commitment Form

Not:

> Form 04

---

## Context

State exactly where it was observed.

Example:

> 3-field SaaS signup form.

or:

> 11-field checkout flow.

---

## Field Count

State the observed field count.

---

## User Goal

What is the user trying to accomplish?

---

## Core Idea

Explain the underlying interaction principle.

---

## Field Strategy

Explain:

- required fields
- optional fields
- deferred fields
- inferred fields
- conditional fields

---

## Validation Strategy

Explain when and how validation occurs.

---

## Error Strategy

Explain how errors are communicated and recovered from.

---

## Why It Works

Explain:

- cognitive load
- friction
- confidence
- clarity
- task completion

No unexplained adjectives.

---

## Register

Identify the appropriate register.

Examples:

- Minimal
- Utility
- Enterprise
- Friendly
- Premium
- Developer
- Conversion-focused
- Editorial
- High-trust
- Data-heavy

---

## Best For

Identify:

- form context
- field count
- audience
- complexity
- device

---

## Wrong For

This field is mandatory.

Explain when the pattern should not be transferred.

Especially identify cases where:

- field count differs significantly
- user intent differs
- risk differs
- information sensitivity differs
- workflow complexity differs

---

## Motion

Document meaningful motion.

---

## Responsive Strategy

Explain mobile and tablet behavior.

---

## Accessibility

Document relevant considerations.

---

## Performance

Document technical implications.

---

## Original Implementation Opportunities

Explain how to adapt the underlying principle to another product
without copying the analyzed implementation.

---

# Anti-Patterns

Record form patterns that create unnecessary friction.

Examples:

- Asking unnecessary questions
- Long forms without grouping
- Placeholder-only labels
- Generic "Submit" buttons
- Validation only after submission
- Aggressive validation while typing
- Destructive field clearing
- Losing entered data after errors
- Unclear required fields
- Excessive dropdowns
- Poor mobile input types
- CAPTCHA before demonstrating value
- Asking for information before explaining why
- Multi-step forms that hide complexity rather than reduce it
- Disabled CTA with no explanation
- Errors that describe the problem but not the solution

For every anti-pattern explain:

Why it fails.

What should replace it.

---

# Transferability Test

Before adding a pattern to the library, answer:

1. What form context was this observed in?
2. How many fields did it contain?
3. What was the user's goal?
4. What level of trust was required?
5. What information was sensitive?
6. What assumptions did the pattern make?
7. What would change for a larger form?
8. What would change for a smaller form?
9. What would change on mobile?
10. When should this pattern NOT be reused?

If the pattern cannot answer these questions, reject it.

---

# Final Form Analysis

After analysis, produce:

1. Form Strategy
2. User Goal
3. Context
4. Field Count
5. Field Necessity Audit
6. Field Grouping
7. Input Strategy
8. Validation
9. Error Handling
10. Error Recovery
11. Submission
12. Multi-Step Behavior
13. Progressive Disclosure
14. Autofill & Defaults
15. Psychology
16. Motion
17. Responsive Behavior
18. Accessibility
19. Performance
20. Extracted Patterns
21. Anti-Patterns
22. Transferability
23. Reusable Principles

The goal is not to reproduce the analyzed form.

The goal is to understand how the form minimizes user effort while
collecting the information genuinely required for the task.
