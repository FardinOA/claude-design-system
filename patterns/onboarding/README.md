# Onboarding Patterns

Populated by `39-website-case-study`. See the
`patterns/README.md` for the file format.

Cross-reference:

- `42-ux-researcher` for Expectation Gap, user goals, mental models,
  journey stages, friction, and first-value analysis.
- `40-apple-judge` for the One-Fewer Test and removal of unnecessary
  decisions, screens, fields, and instructions.
- `44-product-psychology` for motivation, cognitive load, commitment,
  progress, trust, and behavioral reinforcement.

A pattern must explain the onboarding decision, not merely describe
the screens.

A description such as:

> "Three-step onboarding with a progress bar."

is not a useful pattern.

The pattern must identify:

- which journey stage it addresses
- what user goal it supports
- what the user already knows
- what the user does not yet know
- what assumption the product makes
- what friction it removes
- what decision it asks the user to make
- what value it delivers
- when the pattern should NOT be used

---

# Onboarding as a Journey

Analyze onboarding as a complete experience:

Expectation

↓

Entry

↓

Orientation

↓

Setup

↓

First meaningful action

↓

First value

↓

Confidence

↓

Habit / return

Determine where the analyzed experience begins and ends.

Do not assume onboarding begins at account creation.

It may begin:

- before signup
- during signup
- immediately after signup
- inside the first product interaction
- after the first successful action

---

# Expectation Gap

Cross-reference `42-ux-researcher`.

Determine:

What did the user expect before entering onboarding?

What does the product actually present?

Where does the expectation gap appear?

Does onboarding:

- confirm expectations
- correct expectations
- exceed expectations
- create confusion

Document how the experience closes that gap.

---

# User Goal

Identify the user's immediate goal.

Examples:

- create a project
- import data
- invite a team
- build a workflow
- publish something
- connect an integration
- complete a task
- understand the product

Do not confuse the product's setup requirements with the user's goal.

---

# First Value

Identify the earliest meaningful moment where the user understands:

> "This product is useful to me."

Document:

- what happens
- how long it takes
- what the user must do
- what the product does automatically
- what feedback is provided

This is more important than the number of onboarding screens.

---

# One-Fewer Test

Cross-reference `40-apple-judge`.

For every onboarding step ask:

Can this step be:

- removed?
- automated?
- deferred?
- combined?
- pre-filled?
- inferred?
- completed later?

Record unnecessary:

- screens
- questions
- fields
- confirmations
- permissions
- tutorials
- choices
- instructions

Do not praise an onboarding flow for being comprehensive if it
introduces unnecessary work.

---

# Progressive Disclosure

Analyze what information is revealed:

- immediately
- during setup
- after first action
- after first success
- when needed
- never

Determine whether the experience teaches users only what they need
at each stage.

---

# Personalization

Inspect whether onboarding asks for:

- role
- goals
- company size
- industry
- experience
- preferences
- workflow
- use case

Determine:

Why the information is requested.

What the product does with it.

Whether the personalization is worth the effort.

Never treat personalization questions as automatically valuable.

---

# Setup vs Value

Separate:

## Setup Work

Things the user must do so the product can function.

from:

## Value Work

Things the user wants to accomplish.

Analyze whether the product:

- minimizes setup
- hides setup
- automates setup
- delays setup
- turns setup into value

---

# Empty States

Inspect the first-time product experience.

Analyze:

- empty states
- example content
- templates
- suggested actions
- sample projects
- demo data
- educational copy

Determine whether the empty state:

- teaches
- motivates
- demonstrates
- guides
- overwhelms

---

# Guidance

Analyze:

- tooltips
- coach marks
- walkthroughs
- checklists
- inline instructions
- contextual help
- tours
- videos
- AI assistance

Determine whether guidance appears:

- before action
- during action
- after action

Prefer contextual guidance over information that users must memorize.

---

# Forms

Analyze every onboarding field.

For each field determine:

- Why is it required?
- Can it be inferred?
- Can it be deferred?
- Can it use a default?
- Can it be completed later?

Evaluate:

- field count
- grouping
- labels
- validation
- error handling
- autofill
- keyboard behavior
- mobile experience

---

# Account Creation

If signup is part of onboarding, analyze:

- email/password
- OAuth
- magic links
- SSO
- verification
- account creation timing

Determine whether signup occurs:

- before value
- after value
- during value creation

Explain why.

---

# Progress & Feedback

Analyze:

- progress indicators
- checklists
- completion states
- loading
- success feedback
- milestones
- achievement signals

Determine whether progress:

- reduces uncertainty
- motivates completion
- creates unnecessary pressure
- adds visual noise

---

# Motion

Inspect onboarding motion:

- screen transitions
- progress animations
- loading states
- success states
- field transitions
- contextual reveals
- celebrations

Determine whether motion:

- explains state
- provides feedback
- creates continuity
- celebrates success
- reduces uncertainty

Do not treat animation as inherently positive.

---

# Error Recovery

Test or inspect what happens when users:

- enter invalid data
- skip steps
- go backwards
- refresh
- lose connection
- make the wrong choice
- abandon setup

Determine:

Can users recover?

Does the product preserve progress?

Are errors understandable?

---

# Skip / Defer Strategy

Inspect whether users can:

- skip
- postpone
- return later
- change answers
- undo setup decisions

Determine whether forcing completion is justified.

---

# Responsive Onboarding

Analyze:

- desktop
- tablet
- mobile

Determine how onboarding changes across devices.

Pay particular attention to:

- form density
- keyboard behavior
- navigation
- progress indicators
- CTA placement
- modal behavior
- touch targets

---

# Accessibility

Evaluate:

- keyboard navigation
- focus management
- screen readers
- labels
- validation
- error announcements
- contrast
- touch targets
- reduced motion

Pay particular attention to focus management when onboarding
changes screens or opens dialogs.

---

# Performance

Evaluate whether onboarding introduces:

- unnecessary JavaScript
- large assets
- videos
- heavy animations
- third-party integrations
- slow API dependencies

Determine whether the first-value experience is delayed by technical
implementation.

---

# Pattern Extraction

Every extracted onboarding pattern must contain:

## Pattern Name

Give the pattern a meaningful name.

Example:

> Value Before Setup

Not:

> Onboarding Flow 01

---

## Journey Stage

Identify the stage:

- expectation
- entry
- orientation
- setup
- first action
- first value
- confidence
- habit

---

## User Goal

What is the user trying to accomplish?

---

## Assumed Knowledge

What does the product assume the user already understands?

---

## Required Knowledge

What must the user learn?

---

## Friction Removed

What unnecessary effort does the pattern eliminate?

---

## Core Idea

Explain the underlying UX principle.

---

## Anatomy

Describe the structural ingredients.

---

## Why It Works

Explain:

- cognitive load
- motivation
- expectation management
- feedback
- confidence
- time-to-value

---

## Best For

Identify:

- product types
- user experience levels
- audiences
- complexity
- business models

---

## Wrong For

This field is mandatory.

Explain when the pattern creates:

- confusion
- insufficient setup
- missing context
- premature complexity
- unnecessary friction

---

## Motion

Describe meaningful motion opportunities.

---

## Interaction

Describe important interaction behavior.

---

## Responsive Strategy

Explain how the pattern adapts to smaller screens.

---

## Accessibility

Document relevant considerations.

---

## Performance

Document technical implications.

---

## Original Implementation Opportunities

Explain how the principle can be adapted to another product
without copying the analyzed experience.

---

# Anti-Patterns

Record onboarding approaches that create unnecessary friction.

Examples:

- Forced product tours
- Too many setup questions
- Asking for information before explaining why
- Requiring integrations immediately
- Feature dumps
- Multiple permission requests
- Mandatory profile completion
- Long forms
- Unskippable tutorials
- Fake progress indicators
- Premature personalization
- Empty dashboards with no guidance
- Teaching features before users have a reason to care

For every anti-pattern explain:

Why it fails.

What should replace it.

---

# Final Onboarding Analysis

After completing the analysis, produce:

1. Onboarding Strategy
2. Journey Map
3. Expectation Gap
4. User Goal
5. First-Value Moment
6. Setup vs Value Analysis
7. Progressive Disclosure
8. Personalization
9. Guidance
10. Forms
11. Progress & Feedback
12. Error Recovery
13. Skip / Defer Strategy
14. Motion
15. Responsive Behavior
16. Accessibility
17. Performance
18. Extracted Patterns
19. Anti-Patterns
20. Reusable Principles

The goal is not to reproduce the onboarding flow.

The goal is to understand how the experience moves a new user from
uncertainty to meaningful value with the fewest necessary steps.
