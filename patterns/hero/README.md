# Hero Patterns

Populated by `39-website-case-study`.
See `patterns/README.md` for the pattern format.

Each pattern must address one or more axes from
`11-landing-page-design` §3's Hero Anatomy table:

- badge / eyebrow presence
- headline length
- headline tone
- supporting copy length
- CTA count
- CTA pairing
- visual type
- visual prominence
- layout split
- content alignment
- hero height
- whitespace density
- product visibility
- social proof
- interaction density
- motion intensity

A pattern that only says:

> "Large headline with a button below."

is not useful.

The pattern must identify the specific design register it belongs to
and, equally importantly, the registers where it would be inappropriate.

---

## Hero as the Primary Experience

Treat the hero as the first product experience, not a marketing
container.

Analyze what the hero accomplishes within the first few seconds:

- What does the visitor understand?
- What does the visitor notice first?
- What emotion is created?
- What does the visitor expect to happen next?
- What action is being encouraged?
- What makes the hero memorable?
- What establishes the product's identity?

Determine the hero's primary job:

- explain
- demonstrate
- differentiate
- establish trust
- create curiosity
- create desire
- communicate status
- drive conversion
- introduce a visual world
- immediately demonstrate the product

A hero may have multiple jobs, but identify the dominant one.

---

## Visual Composition

Analyze:

- focal point
- visual weight
- text-to-visual ratio
- alignment
- asymmetry
- negative space
- grid relationship
- edge tension
- depth
- layering
- cropping
- scale
- section boundaries

Determine how the composition directs the eye.

Do not simply describe the layout.

Explain why the composition works.

---

## Hero Visual

When a visual exists, identify its role:

- product screenshot
- interactive product demo
- video
- 3D object
- illustration
- photography
- typography
- diagram
- data visualization
- abstract visual
- animation
- mixed media
- no visual

Determine whether the visual is:

- decorative
- explanatory
- demonstrative
- emotional
- interactive
- trust-building
- brand-defining

A visual that looks impressive but does not contribute to the product story
should be identified as such.

---

## Product Demonstration

If the hero demonstrates the product, analyze:

- what is shown
- what is intentionally hidden
- animation sequence
- interaction model
- information density
- zoom level
- cropping
- timing
- relationship between the UI and headline
- whether the demo communicates value without explanation

Extract the underlying pattern.

Example:

> Progressive product reveal

Not:

> Screenshot underneath headline.

Explain why the progressive reveal works and when it should be used.

---

## Motion

Inspect the hero before declaring the pattern complete.

Analyze:

- initial page-load animation
- text entrance
- visual entrance
- stagger
- scale
- blur
- opacity
- parallax
- cursor interaction
- mouse tracking
- scroll interaction
- video
- 3D motion
- looping animation
- transition into the next section

Determine:

- what moves
- when it moves
- how much it moves
- why it moves
- whether motion communicates meaning
- whether motion creates anticipation
- whether motion reinforces hierarchy
- whether motion is purely decorative

Record timing and sequencing where observable.

Never recommend animation simply because the source uses animation.

---

## Interaction

If the hero is interactive, test it.

Inspect:

- buttons
- hover states
- cursor behavior
- product previews
- sliders
- tabs
- video controls
- interactive demos
- 3D interaction
- pointer effects
- scroll interactions

Explain how interaction changes the user's understanding or behavior.

---

## Brand Expression

Determine how the hero communicates the brand without relying entirely
on the logo.

Analyze:

- typography
- color
- imagery
- motion
- composition
- language
- visual metaphor
- density
- restraint
- personality

Ask:

> If the logo disappeared, would this still feel like the same product?

If yes, explain why.

---

## Copy Strategy

Analyze:

- headline promise
- specificity
- emotional register
- functional register
- technical register
- metaphor
- supporting copy
- CTA language
- CTA hierarchy

Identify whether the headline is:

- benefit-led
- outcome-led
- product-led
- problem-led
- provocative
- emotional
- technical
- editorial
- minimalist
- descriptive

Record the appropriate context for the register.

---

## Trust

Analyze whether the hero uses:

- customer logos
- metrics
- ratings
- testimonials
- security badges
- awards
- customer names
- product usage numbers
- recognizable integrations

Determine whether trust appears:

- inside the hero
- immediately below
- embedded into the product visual
- delayed until later

Explain why.

---

## Responsive Behavior

Do not analyze only desktop.

Inspect:

- tablet
- mobile
- narrow viewport
- landscape if relevant

Record how the hero changes:

- typography
- alignment
- visual position
- CTA arrangement
- image crop
- animation
- navigation
- spacing
- content priority

Identify what disappears, moves, or transforms.

A responsive hero should be treated as a distinct composition,
not a shrunken desktop version.

---

## Accessibility

Evaluate:

- heading hierarchy
- CTA labels
- contrast
- focus states
- keyboard interaction
- reduced motion
- text embedded in images
- animated content
- video controls
- touch targets

Identify accessibility tradeoffs introduced by the visual treatment.

---

## Performance

Evaluate the likely cost of the hero:

- video
- 3D
- WebGL
- large images
- fonts
- JavaScript
- animation
- canvas
- external embeds

Determine whether the visual impact justifies the technical cost.

Identify opportunities to achieve a similar effect more efficiently.

---

# Pattern Extraction

Every extracted hero pattern must contain:

## Pattern Name

Give the pattern a memorable descriptive name.

Example:

> Editorial Product Reveal

Not:

> Hero 01

---

## Register

Identify the design register.

Examples:

- Minimal / Luxury
- Editorial
- Product-led
- Technical
- Playful
- Experimental
- Enterprise
- Conversion-focused
- Brand-led
- Immersive

---

## Core Idea

Explain the underlying design principle in 1–3 sentences.

---

## Anatomy

Describe the structural ingredients.

---

## Why It Works

Explain:

- hierarchy
- psychology
- storytelling
- usability
- brand expression
- conversion

---

## Best For

Identify appropriate:

- industries
- products
- audiences
- brand personalities
- business goals

---

## Wrong For

Explicitly identify situations where the pattern should NOT be used.

This is mandatory.

---

## Motion

Describe the appropriate motion language.

---

## Interaction

Describe meaningful interaction opportunities.

---

## Responsive Strategy

Explain how the pattern should transform on smaller screens.

---

## Accessibility

Document relevant considerations.

---

## Performance

Document likely performance costs and mitigation strategies.

---

## Original Implementation Opportunities

Suggest ways to reinterpret the principle without copying the
source website.

---

# Pattern Quality Standard

Reject patterns that are merely descriptive.

Bad:

> Large headline on the left and image on the right.

Good:

> Split-screen Product Proof

> Uses a short outcome-led headline and a dominant product interface
> positioned opposite the copy. The product occupies more visual weight
> than the text, making the interface itself the primary proof of value.
> Best suited to mature SaaS products where the UI is a major differentiator.
> Poor fit for early-stage products whose interface requires extensive
> explanation.

The second example teaches a reusable design decision.

---

# Final Hero Analysis

After extracting patterns, produce:

1. Hero Strategy
2. Hero Anatomy
3. Visual Composition
4. Copy Strategy
5. Product Demonstration
6. Motion Analysis
7. Interaction Analysis
8. Brand Expression
9. Responsive Behavior
10. Accessibility
11. Performance
12. Extracted Patterns
13. Anti-Patterns
14. Reusable Principles

The goal is not to reproduce the analyzed hero.

The goal is to understand the decisions deeply enough to create a
new hero with the same level of intentionality while remaining original.
