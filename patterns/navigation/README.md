# Navigation Patterns

Populated by `39-website-case-study`.
See `patterns/README.md` for the file format.

Cross-reference:

- `03-layout-system` — Navigation Is Not Fixed
- `43-information-architect` — sitemap, hierarchy, taxonomy, and
  navigation derived from user goals
- `42-ux-researcher` — mental models, discoverability, and user journeys
- `40-apple-judge` — One-Fewer Test and unnecessary navigation removal
- `44-product-psychology` — attention, cognitive load, confidence, and
  decision-making

Navigation must be treated as an information architecture system,
not merely a header component.

A pattern that says:

> "Logo + 5 links + CTA."

is not useful.

A useful pattern must explain:

- what information architecture it supports
- what user mental model it assumes
- which navigation register it belongs to
- why the structure works
- how much information it exposes
- what the user is trying to accomplish
- when the pattern should NOT be used

---

# Navigation Before Chrome

Cross-reference `43-information-architect`.

Never design navigation before understanding the sitemap.

Determine:

- primary user goals
- top-level destinations
- content hierarchy
- frequency of use
- relationship between destinations
- user priority
- product complexity

Then determine how much of that hierarchy should be exposed
through navigation.

Navigation should be derived from information architecture.

Never force the sitemap to fit a pre-existing navigation component.

---

# Navigation Model

Identify the primary navigation model:

- top navigation
- sidebar
- bottom navigation
- contextual navigation
- tab navigation
- command navigation
- mega menu
- hybrid navigation
- progressive disclosure
- search-first
- navigation embedded within content

Explain why the model fits the product.

---

# Information Density

Analyze:

- item count
- nesting depth
- grouping
- labels
- icon usage
- secondary navigation
- dropdowns
- mega menus
- hidden destinations

Determine whether the navigation is:

- minimal
- moderate
- dense
- complex

Explain whether the density is appropriate.

Do not treat fewer navigation items as automatically better.

---

# User Mental Model

Determine:

What does the user expect to find here?

Does the navigation match the user's mental model?

Analyze:

- terminology
- grouping
- ordering
- hierarchy
- naming
- discoverability

Identify any mismatch between the product's internal structure
and the user's expected structure.

---

# Primary Navigation

Analyze:

- item count
- order
- labels
- grouping
- active state
- hierarchy
- CTA pairing
- logo placement

Determine which destinations receive priority and why.

---

# CTA Strategy

If the navigation includes a CTA, analyze:

- CTA type
- wording
- placement
- visual weight
- relationship to navigation items
- relationship to the page's primary conversion goal

Determine whether the CTA:

- supports the navigation
- competes with navigation
- creates useful hierarchy
- adds unnecessary noise

Do not assume every navigation needs a CTA.

---

# Chrome Weight

Analyze the visual weight of the navigation:

- height
- background
- border
- shadow
- blur
- transparency
- typography
- iconography
- color
- spacing

Classify the register:

- invisible
- minimal
- editorial
- branded
- prominent
- immersive
- utility-heavy

Determine how the navigation interacts with the visual identity.

---

# Sticky Behavior

Determine whether navigation is:

- static
- sticky
- fixed
- hide-on-scroll
- reveal-on-scroll
- transform-on-scroll

If sticky, analyze:

- transition
- height changes
- background changes
- shadow
- blur
- compression
- CTA behavior

Explain why the behavior helps the user.

Never recommend sticky navigation automatically.

---

# Scroll Behavior

Test:

- scrolling down
- scrolling up
- rapid scrolling
- returning to top

Observe whether navigation:

- disappears
- compresses
- changes appearance
- remains persistent
- reveals itself contextually

Determine whether this improves access or creates distraction.

---

# Desktop Navigation

Analyze:

- available width
- item distribution
- whitespace
- logo position
- CTA position
- dropdown behavior
- hover states

Determine whether the composition feels:

- balanced
- dense
- sparse
- editorial
- product-oriented

---

# Mobile Navigation

Do not treat mobile as a collapsed desktop navigation.

Inspect:

- hamburger
- bottom navigation
- full-screen menu
- drawer
- accordion
- nested navigation
- search
- CTA
- account controls

Test:

- opening
- closing
- back navigation
- nested menus
- scrolling
- focus behavior

Determine how the information architecture transforms.

---

# Dropdowns

If dropdowns exist, analyze:

- trigger
- hover vs click
- delay
- placement
- width
- grouping
- headings
- descriptions
- icons
- featured content
- CTA
- motion

Determine whether the dropdown improves discoverability or hides
important destinations.

---

# Mega Menus

If present, analyze:

- grouping
- columns
- hierarchy
- featured destination
- visual anchors
- descriptions
- promotional content

Determine whether the information density is justified.

A mega menu should solve a real information architecture problem.

It should not exist simply because the product has many links.

---

# Search

If navigation includes search, inspect:

- placement
- keyboard shortcut
- autocomplete
- recent searches
- command palette
- filters
- keyboard navigation
- mobile behavior

Determine whether search is:

- primary navigation
- secondary navigation
- power-user navigation
- fallback navigation

---

# Contextual Navigation

Analyze navigation that appears based on:

- current page
- current workflow
- user role
- selected object
- application state

Determine whether contextual navigation reduces cognitive load.

---

# Navigation Motion

Inspect:

- menu opening
- dropdown reveal
- drawer animation
- active-state transitions
- underline animation
- icon transformation
- scroll transformations
- page transitions

Determine whether motion:

- communicates state
- establishes spatial relationships
- provides feedback
- improves continuity
- adds unnecessary decoration

---

# Interaction States

Inspect:

- default
- hover
- focus
- active
- selected
- pressed
- disabled
- loading
- expanded
- collapsed

Every meaningful navigation state should be documented.

---

# Accessibility

Evaluate:

- keyboard navigation
- focus management
- skip links
- semantic landmarks
- ARIA
- menu semantics
- focus trapping
- Escape behavior
- screen-reader labels
- touch targets
- contrast
- reduced motion

Pay particular attention to:

- dropdown keyboard behavior
- mobile drawer focus
- nested navigation
- active-page announcement

---

# Performance

Analyze:

- navigation JavaScript
- mega-menu assets
- animation
- blur
- backdrop filters
- images
- fonts
- client-side state

Determine whether visual effects create unnecessary rendering cost.

---

# Brand Expression

Determine whether navigation:

- disappears into the interface
- establishes the brand
- acts as a visual signature
- creates a sense of premium quality
- creates an editorial experience
- intentionally breaks conventional navigation patterns

Ask:

> If the logo were removed, would the navigation still feel like this
> product?

Explain why.

---

# One-Fewer Test

Cross-reference `40-apple-judge`.

For every navigation item ask:

Does the user actually need this?

Can two destinations become one?

Can this move into contextual navigation?

Can this become search?

Can this become progressive disclosure?

Can this disappear completely?

Do not optimize navigation by simply reducing item count.

Optimize for:

- clarity
- discoverability
- speed
- confidence
- low cognitive load

---

# Pattern Extraction

Every extracted navigation pattern must contain:

## Pattern Name

Give the pattern a meaningful name.

Example:

> Quiet Utility Navigation

Not:

> Header 03

---

## Register

Examples:

- Minimal
- Editorial
- Enterprise
- Product-first
- Developer-first
- Luxury
- Immersive
- Utility
- Content-heavy
- Marketing
- Application

---

## Information Architecture Fit

Explain:

- sitemap structure
- hierarchy
- depth
- number of destinations
- user goals

---

## Mental Model

Describe what the user is expected to understand.

---

## Core Idea

Explain the underlying navigation principle.

---

## Anatomy

Describe:

- navigation model
- item structure
- CTA
- chrome
- hierarchy
- interaction

---

## Why It Works

Explain:

- discoverability
- cognitive load
- hierarchy
- efficiency
- brand
- usability

---

## Best For

Identify:

- product types
- audiences
- sitemap complexity
- user frequency
- brand register

---

## Wrong For

This field is mandatory.

Explain when the pattern creates:

- hidden destinations
- excessive complexity
- poor discoverability
- navigation overload
- unnecessary interaction
- mobile friction

---

## Motion

Document meaningful motion.

---

## Interaction

Document important interaction behavior.

---

## Responsive Strategy

Explain how navigation transforms across:

- desktop
- tablet
- mobile

---

## Accessibility

Document relevant requirements.

---

## Performance

Document technical implications.

---

## Original Implementation Opportunities

Explain how the principle can be adapted to a different product
without copying the analyzed website.

---

# Anti-Patterns

Record navigation approaches that create unnecessary friction.

Examples:

- Too many top-level items
- Navigation based on internal company structure
- Ambiguous labels
- Excessive dropdown depth
- Mega menus without information architecture justification
- CTA overload
- Hidden primary destinations
- Hover-only navigation
- Desktop navigation simply collapsed into mobile
- Excessive sticky behavior
- Decorative navigation animation
- Inconsistent active states
- Navigation that changes unpredictably
- Search used to hide poor information architecture

For each anti-pattern explain:

Why it fails.

What should replace it.

---

# Final Navigation Analysis

After analysis, produce:

1. Navigation Strategy
2. Sitemap Relationship
3. Information Architecture
4. User Mental Model
5. Navigation Model
6. Density Analysis
7. CTA Strategy
8. Chrome Analysis
9. Sticky / Scroll Behavior
10. Dropdown / Mega Menu Analysis
11. Search Analysis
12. Mobile Navigation
13. Motion
14. Interaction States
15. Accessibility
16. Performance
17. Brand Expression
18. Extracted Patterns
19. Anti-Patterns
20. Reusable Principles

The goal is not to reproduce the analyzed navigation.

The goal is to understand the relationship between information
architecture, user mental models, interaction, visual hierarchy,
and brand expression well enough to create an original navigation
appropriate to a different product.
