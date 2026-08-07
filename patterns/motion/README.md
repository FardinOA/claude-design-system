# Motion Patterns

Populated by `39-website-case-study`. See the `patterns/README.md` for the
file format.

Cross-reference `19-motion-principles`.

Every motion pattern must identify the specific communicative purpose
the motion serves.

A pattern that says:

> "Smooth fade-in animation."

is not useful.

A pattern must explain:

- what changes
- why it changes
- what the user should understand
- what triggers the motion
- what relationship the motion communicates
- which motion register it belongs to
- when the motion should NOT be used

"It feels nice", "feels premium", "adds polish", or "looks cool" are
not acceptable explanations without a concrete functional reason.

---

# Motion as Communication

Treat animation as part of the product's communication system.

Every meaningful animation should primarily serve one or more purposes:

- state change
- spatial relationship
- attention direction
- hierarchy
- continuity
- feedback
- orientation
- progress
- cause and effect
- transformation
- confirmation
- error communication
- anticipation
- demonstration
- brand expression

Identify the dominant purpose.

---

# Motion Trigger

Determine what causes the motion:

- page load
- scroll
- hover
- focus
- click
- drag
- keyboard input
- state change
- data change
- navigation
- component mount
- component unmount
- viewport entry
- pointer movement
- user gesture

Explain why that trigger is appropriate.

---

# Motion Subject

Identify what actually moves:

- typography
- container
- image
- product UI
- icon
- cursor
- navigation
- background
- illustration
- 3D object
- layout
- entire section

Do not describe motion without identifying its subject.

---

# Motion Property

Record the properties being changed:

- opacity
- transform
- position
- scale
- rotation
- blur
- color
- size
- clipping
- mask
- height
- width
- layout
- perspective
- depth

Determine whether the chosen property reinforces the intended meaning.

---

# Spatial Relationships

When motion moves an element, determine whether it communicates:

- where the element came from
- where it is going
- what it belongs to
- what caused the change
- what expanded
- what collapsed
- what replaced what

Motion should preserve spatial continuity where possible.

---

# State Change

Analyze whether motion communicates:

- selected
- active
- expanded
- collapsed
- loading
- success
- error
- disabled
- completed
- entering
- exiting

Determine whether the user could understand the state change
without relying solely on animation.

---

# Attention Direction

Analyze how motion directs attention.

Determine:

- what moves first
- what moves second
- what remains still
- where the user's eye is expected to go
- whether movement competes with more important content

Do not allow multiple competing animations to demand attention
simultaneously without a clear reason.

---

# Timing

Record observable:

- delay
- duration
- stagger
- sequencing
- repetition
- looping
- interruption behavior

Do not treat specific timing values as universal rules.

Explain the relationship between timing and the communicative purpose.

For example:

- Fast → immediate feedback
- Slower → spatial transition or emphasis
- Stagger → establishes hierarchy
- Loop → ongoing state or ambient behavior

Use these as analytical categories, not rigid prescriptions.

---

# Easing

Identify the apparent easing style where observable:

- linear
- ease-in
- ease-out
- ease-in-out
- spring
- overshoot
- custom

Explain why the easing supports the interaction.

Do not recommend spring physics simply because it feels modern.

---

# Sequencing

Analyze multi-stage motion.

Determine:

- what starts first
- what follows
- what overlaps
- what waits
- what remains static

Explain how sequencing establishes:

- hierarchy
- cause and effect
- narrative
- spatial relationships

---

# Scroll Motion

Analyze:

- reveal
- parallax
- sticky transitions
- scale
- pinning
- horizontal movement
- section transformation
- progress indicators

Determine whether scroll motion:

- reveals information progressively
- communicates spatial depth
- creates continuity
- directs attention
- demonstrates a product
- is merely decorative

---

# Hover & Pointer Motion

Inspect:

- button movement
- cursor transformation
- magnetic interactions
- image movement
- text transitions
- underline animation
- card response
- pointer tracking

Determine whether hover motion:

- communicates interactivity
- provides feedback
- reveals information
- reinforces hierarchy

Do not assume pointer effects belong on touch devices.

---

# Microinteractions

Analyze small interactions such as:

- button press
- toggle
- checkbox
- input validation
- copy action
- save action
- favorite
- notification
- tooltip
- dropdown

Determine what information the microinteraction communicates.

---

# Page Transitions

If page transitions exist, analyze:

- old page exit
- new page entrance
- shared elements
- continuity
- loading
- perceived performance

Determine whether the transition:

- preserves context
- communicates navigation
- reduces perceived loading
- creates unnecessary delay

---

# Loading & Skeleton Motion

Analyze:

- loading indicators
- skeletons
- progress bars
- streaming
- optimistic UI
- placeholder transitions

Determine whether the motion communicates actual system state.

Never use fake progress simply to make waiting feel shorter unless
the product context genuinely supports it.

---

# Feedback Motion

Analyze motion used after user actions.

Examples:

- success
- error
- save
- delete
- upload
- purchase
- submission

Determine whether feedback is:

- immediate
- understandable
- appropriately prominent
- reversible where necessary

---

# Brand Motion

Identify whether motion contributes to the product's visual identity.

Analyze:

- recurring movement language
- transitions
- easing
- rhythm
- scale
- pacing
- reveal style

Determine whether the brand could be recognized through motion alone.

Brand motion should remain subordinate to usability.

---

# Motion Hierarchy

Determine which animations are:

### Primary

Must be noticed.

### Secondary

Supports understanding.

### Ambient

Creates atmosphere.

### Decorative

Adds visual character.

Decorative motion must never compete with functional motion.

---

# Motion Density

Evaluate the overall motion system.

Determine:

- how much of the page moves
- how frequently movement occurs
- whether animations compete
- whether there are quiet areas
- whether the page has visual breathing room

A premium motion system should have intentional stillness.

Do not animate everything.

---

# Accessibility

Cross-reference `19-motion-principles`.

Evaluate:

- reduced-motion support
- essential information without animation
- focus visibility
- flashing
- vestibular triggers
- autoplay
- motion interruption
- keyboard interaction

Determine what happens when motion is reduced or disabled.

A motion pattern must remain understandable without animation
when animation is not essential.

---

# Performance

Analyze likely implementation cost:

- transform / opacity
- layout animation
- large blur
- filters
- canvas
- WebGL
- video
- particle systems
- scroll listeners
- pointer tracking
- JavaScript animation
- expensive compositing

Identify whether the visual result justifies the technical cost.

Prefer efficient implementation where equivalent communication
can be achieved.

---

# Responsive Motion

Analyze whether motion changes across:

- desktop
- tablet
- mobile

Determine whether:

- pointer interactions disappear
- parallax is reduced
- animation distance changes
- duration changes
- complex sequences simplify
- motion is removed

Mobile should not inherit desktop motion blindly.

---

# Pattern Extraction

Every extracted motion pattern must contain:

## Pattern Name

Give the pattern a meaningful name.

Example:

> Spatial Reveal

Not:

> Fade Animation 04

---

## Communicative Purpose

This field is mandatory.

State exactly what the motion communicates:

- state
- space
- attention
- feedback
- progress
- hierarchy
- continuity
- transformation
- anticipation
- brand

---

## Trigger

What causes the animation?

---

## Subject

What moves?

---

## Motion Properties

What properties change?

---

## Timing

Describe duration, delay, sequence, and repetition where observable.

---

## Easing

Describe the apparent motion character.

---

## Core Idea

Explain the underlying motion principle.

---

## Why It Works

Explain the user's understanding or behavior that the motion improves.

Do not use unexplained adjectives.

---

## Best For

Identify:

- interaction types
- product types
- page sections
- user states
- brand registers

---

## Wrong For

This field is mandatory.

Explain situations where the motion would:

- distract
- delay
- overwhelm
- reduce accessibility
- increase performance cost
- communicate the wrong relationship

---

## Reduced Motion

Explain the appropriate non-motion alternative.

---

## Responsive Strategy

Explain how the pattern changes on smaller screens.

---

## Accessibility

Document relevant considerations.

---

## Performance

Document technical implications.

---

## Original Implementation Opportunities

Explain how to reinterpret the motion principle for another product
without copying the analyzed implementation.

---

# Anti-Patterns

Record motion that creates problems.

Examples:

- Animation without communicative purpose
- Everything moving simultaneously
- Excessive parallax
- Long blocking transitions
- Decorative loading states
- Hover-only information
- Motion that obscures content
- Repeated entrance animations
- Excessive blur
- Scroll hijacking
- Fake progress
- Unnecessary cursor effects
- Motion that ignores reduced-motion preferences
- Expensive animation with negligible UX benefit

For every anti-pattern explain:

Why it fails.

What communication is missing.

What should replace it.

---

# Motion Quality Test

Before accepting a motion pattern, answer:

1. What changed?
2. Why did it change?
3. What should the user understand?
4. What triggered it?
5. What relationship does it communicate?
6. Could the user understand the state without it?
7. Does it compete with more important information?
8. What happens with reduced motion?
9. What is the performance cost?
10. Is the motion necessary?

If these questions cannot be answered, reject the pattern.

---

# Final Motion Analysis

After analysis, produce:

1. Motion Strategy
2. Motion Language
3. Motion Hierarchy
4. State Changes
5. Spatial Relationships
6. Attention Direction
7. Timing
8. Easing
9. Scroll Motion
10. Hover & Pointer Motion
11. Microinteractions
12. Page Transitions
13. Loading & Feedback
14. Brand Motion
15. Motion Density
16. Responsive Motion
17. Accessibility
18. Performance
19. Extracted Patterns
20. Anti-Patterns
21. Reusable Principles

The goal is not to reproduce the analyzed animation.

The goal is to understand the communication system behind the motion
well enough to create an original motion language appropriate to a
different product.
