# Empty State Patterns

Populated by `39-website-case-study`. See `patterns/README.md` for the
file format.

Cross-reference:

- `16-empty-states` — first-use, zero-results, and cleared states.
- `42-ux-researcher` — user intent, context, expectations, and friction.
- `40-apple-judge` — One-Fewer Test and unnecessary interface removal.
- `44-product-psychology` — motivation, uncertainty, confidence, and
  cognitive load.
- `19-motion-principles` — meaningful state transitions and feedback.

An empty state is not simply an empty screen.

It is a communication state that tells the user:

- what happened
- why nothing is shown
- whether the situation is expected
- what the user can do next
- what value will appear after taking action

A pattern that says:

> "Centered illustration + headline + button."

is not useful.

A useful pattern must explain the user's state, intent, and next action.

---

# Empty State Classification

Every observed empty state MUST be classified as exactly one of:

## First-Use

The user has not created or encountered any content yet.

Examples:

- new dashboard
- new project
- empty workspace
- first saved item

Primary goal:

Help the user understand the product and take the first meaningful
action.

---

## Zero-Results

The system has content or data, but the current query, filter, or
search produces no results.

Examples:

- search with no matches
- filtered list with no matches
- unavailable category

Primary goal:

Explain the result and help the user recover or change the query.

---

## Cleared

Content previously existed but has been removed, archived, completed,
or otherwise cleared.

Examples:

- completed task list
- cleared notifications
- archived inbox
- deleted items

Primary goal:

Confirm the resulting state and provide an appropriate next action,
if one exists.

Never treat these three states as interchangeable.

---

# User Context

For every empty state determine:

- what the user was trying to accomplish
- what action brought them here
- whether the empty state is expected
- whether the user understands why it is empty
- whether they have previously used this feature
- what they are likely to do next

---

# Expectation

Determine whether the empty state matches the user's expectation.

Ask:

- Did the user intentionally create this state?
- Did the system create it?
- Is something missing?
- Is the user waiting for data?
- Is the state a normal part of the workflow?

If the reason is ambiguous, identify that as a UX problem.

---

# First-Use Analysis

For first-use states analyze:

- explanation
- product education
- example content
- templates
- primary CTA
- secondary CTA
- visual demonstration
- sample data
- setup guidance

Determine whether the state helps the user reach first value.

Do not turn the empty state into a feature tour.

---

# Zero-Results Analysis

For zero-results states analyze:

- query visibility
- search/filter context
- explanation
- suggested alternatives
- reset action
- related results
- typo correction
- filter removal

Determine whether the state helps the user recover.

A zero-results state should not behave like a first-use state.

---

# Cleared-State Analysis

For cleared states analyze:

- confirmation
- emotional tone
- system feedback
- restoration options
- next action
- completion state

Determine whether the product should:

- celebrate
- reassure
- remain quiet
- provide recovery

Do not add celebration where it would be inappropriate.

---

# Content Strategy

Analyze:

- heading
- supporting copy
- primary CTA
- secondary CTA
- helper text
- contextual information

Determine whether the copy:

- explains
- reassures
- motivates
- directs
- confirms

The copy should match the empty-state type.

---

# Visual Strategy

Analyze:

- illustration
- icon
- product preview
- photography
- typography
- whitespace
- color
- layout
- visual hierarchy

Determine whether the visual element:

- teaches
- reinforces the brand
- communicates state
- directs attention
- adds atmosphere

Do not treat decorative illustrations as automatically useful.

---

# CTA Strategy

Analyze:

- CTA wording
- CTA placement
- prominence
- number of actions
- destructive/recovery actions

Determine the most appropriate next action.

For example:

First-use:

> Create your first project

Zero-results:

> Clear filters

Cleared:

> Explore more

The CTA should describe the user's next meaningful action.

Avoid generic:

> Get Started

when a more specific action is possible.

---

# Templates & Examples

If the empty state contains:

- templates
- example projects
- sample data
- suggested actions
- starter content

determine whether these reduce the distance between empty state and
first value.

Analyze whether examples are:

- realistic
- useful
- editable
- dismissible
- contextual

---

# Progressive Disclosure

Determine whether the empty state reveals:

- essential information immediately
- optional guidance later
- advanced actions only when needed

Do not overload a simple empty state with unnecessary education.

---

# Motion

Inspect:

- entrance animation
- illustration animation
- CTA interaction
- state transitions
- loading-to-empty transition
- success/cleared animation

Determine what motion communicates.

Examples:

- state change
- completion
- attention
- orientation
- continuity

Never animate an empty state merely to make it feel less empty.

---

# Interaction

Inspect:

- CTA
- templates
- examples
- filters
- reset controls
- retry
- refresh
- search suggestions
- inline creation

Determine whether interaction reduces the user's next-step effort.

---

# Loading vs Empty

Determine whether the interface correctly distinguishes:

- loading
- empty
- error
- zero-results
- cleared

These states must not be visually or semantically conflated.

A loading state should not prematurely display an empty state.

---

# Error vs Empty

Determine whether the interface clearly distinguishes:

> There is nothing here.

from:

> We couldn't retrieve the information.

These are fundamentally different system states.

---

# Responsive Behavior

Analyze:

- desktop
- tablet
- mobile

Inspect:

- visual scale
- illustration size
- CTA stacking
- text width
- spacing
- touch targets
- interaction density

Determine whether the empty state remains understandable on small
screens.

---

# Accessibility

Evaluate:

- semantic headings
- meaningful text
- CTA labels
- contrast
- focus states
- keyboard navigation
- screen-reader announcements
- decorative image handling
- reduced motion

Ensure the state is understandable without relying on illustration,
color, or animation alone.

---

# Performance

Evaluate:

- illustration assets
- animation
- video
- large images
- fonts
- client-side rendering

Determine whether decorative content creates unnecessary cost.

---

# Pattern Extraction

Every extracted empty-state pattern must contain:

## Pattern Name

Give the pattern a meaningful name.

Example:

> Guided First Value

Not:

> Empty State 03

---

## Empty-State Type

This field is mandatory.

Choose exactly one:

- First-Use
- Zero-Results
- Cleared

---

## User Context

Describe the user's situation.

---

## User Goal

What is the user trying to accomplish?

---

## Core Idea

Explain the underlying UX principle.

---

## Anatomy

Describe:

- visual
- copy
- CTA
- supporting content
- interaction

---

## Why It Works

Explain:

- clarity
- motivation
- cognitive load
- expectation management
- next-step confidence

No unexplained adjectives.

---

## Best For

Identify:

- product type
- workflow
- audience
- empty-state type
- complexity

---

## Wrong For

This field is mandatory.

Explicitly explain when the pattern should not be used.

Especially identify cases where:

- first-use becomes confused with zero-results
- zero-results becomes confused with cleared
- the CTA does not match user intent
- excessive education creates friction

---

## Motion

Document meaningful motion.

---

## Interaction

Document meaningful interaction.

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

Explain how to reinterpret the underlying principle for another
product without copying the analyzed implementation.

---

# Anti-Patterns

Record empty-state approaches that create confusion or friction.

Examples:

- Same empty state for every situation
- Generic "Nothing here" messaging
- First-use states with no next action
- Zero-results states that look like errors
- Cleared states that imply something is broken
- Feature tours inside empty states
- Generic "Get Started" CTAs
- Decorative illustrations with no contextual value
- Empty dashboards with no path to first value
- Showing empty state while data is still loading
- Hiding recovery actions
- Excessive animation
- Overly verbose empty-state copy

For every anti-pattern explain:

Why it fails.

What should replace it.

---

# State Transition Analysis

If the website allows the state to change, observe:

First-Use

↓

User Action

↓

Content Created

↓

Populated State

↓

Content Removed / Cleared

↓

Cleared State

Also observe:

Search

↓

Results

↓

Zero Results

↓

Query Change

↓

Results Restored

Document how transitions between states are communicated.

---

# Transferability Test

Before adding a pattern to the library, answer:

1. Which empty-state type was observed?
2. What was the user's goal?
3. Was the state expected?
4. What caused the state?
5. What action was available?
6. What level of product knowledge was assumed?
7. Would the pattern work for first-use?
8. Would it work for zero-results?
9. Would it work for cleared?
10. When should it NOT be reused?

If the pattern cannot answer these questions, reject it.

---

# Final Empty-State Analysis

After analysis, produce:

1. Empty-State Strategy
2. State Classification
3. User Context
4. User Goal
5. Expectation
6. First-Use Analysis
7. Zero-Results Analysis
8. Cleared-State Analysis
9. Content Strategy
10. Visual Strategy
11. CTA Strategy
12. Templates & Examples
13. Progressive Disclosure
14. Motion
15. Interaction
16. Loading vs Empty
17. Error vs Empty
18. Responsive Behavior
19. Accessibility
20. Performance
21. State Transitions
22. Extracted Patterns
23. Anti-Patterns
24. Transferability
25. Reusable Principles

The goal is not to reproduce the analyzed empty state.

The goal is to understand what the user needs at that exact moment
and create the shortest, clearest path to the next meaningful state.
