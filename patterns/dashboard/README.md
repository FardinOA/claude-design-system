# Dashboard Patterns

Populated by `39-website-case-study`. See the `patterns/README.md` for the
file format.

Cross-reference:

- `10-dashboard-design` — density, scanability, progressive disclosure,
  dashboard composition, sidebar-vs-topbar, information hierarchy,
  responsive behavior.
- `43-information-architect` — information hierarchy, navigation,
  grouping, taxonomy, and user mental models.
- `42-ux-researcher` — journey stage, task frequency, expertise,
  expectations, and cognitive load.
- `40-apple-judge` — One-Fewer Test and unnecessary interface complexity.
- `44-product-psychology` — attention, confidence, decision-making,
  cognitive load, and perceived control.
- `16-empty-states` — first-use, zero-results, and cleared states.
- `19-motion-principles` — meaningful state transitions and feedback.

A dashboard pattern is not a collection of cards.

A useful pattern explains:

- who uses it
- how often they use it
- what they are trying to accomplish
- what they need to notice first
- what decisions they make
- how much information they can reasonably process
- what expertise it assumes
- how the interface prioritizes information
- how the layout supports repeated use

A description such as:

> "Sidebar with six navigation items and a 3-column card grid."

is not a useful pattern.

The pattern must explain the underlying information and interaction
strategy.

---

# Dashboard Context

Identify the dashboard's primary purpose:

- monitoring
- analysis
- operations
- administration
- reporting
- workflow
- configuration
- creation
- communication
- project management
- financial management
- analytics
- developer tooling
- customer management

Determine whether the dashboard is primarily:

- read-oriented
- action-oriented
- monitoring-oriented
- decision-oriented
- workflow-oriented

---

# Usage Frequency

This field is mandatory.

Classify usage as:

- multiple times per day
- daily
- several times per week
- weekly
- monthly
- occasional

Explain how usage frequency affects:

- navigation
- density
- discoverability
- shortcuts
- persistent controls
- personalization
- onboarding

A dashboard optimized for a daily expert user should not automatically
be used for an occasional user.

---

# Expertise Level

This field is mandatory.

Classify the expected user as:

- beginner
- casual
- intermediate
- experienced
- expert

Determine what the interface assumes the user already understands.

Analyze:

- terminology
- icon reliance
- data density
- shortcuts
- advanced controls
- progressive disclosure
- default views

---

# Primary User Goal

Identify the user's highest-priority task.

Examples:

- understand business performance
- monitor system health
- identify problems
- complete daily operations
- manage customers
- review financial metrics
- configure a workspace
- manage a project

Do not confuse the dashboard's available features with the user's
primary goal.

---

# Scanability

Cross-reference `10-dashboard-design`.

Analyze the visual scanning path.

Determine:

- what users see first
- what they see second
- what requires deliberate inspection
- where attention stops
- which elements dominate visually

Analyze:

- headings
- numbers
- charts
- cards
- tables
- status indicators
- alerts
- whitespace

A dashboard should support rapid comprehension when rapid
comprehension is part of the user's task.

---

# Information Hierarchy

Determine:

### Primary Information

What must be understood immediately?

### Secondary Information

What supports the primary decision?

### Tertiary Information

What is available when deeper investigation is needed?

Explain how visual hierarchy communicates these levels.

---

# Density

Analyze:

- number of components
- number of data points
- text density
- whitespace
- chart density
- table density
- control density

Classify:

- sparse
- balanced
- dense
- extremely dense

Do not treat sparse layouts as inherently premium.

Density should correspond to:

- usage frequency
- expertise
- task urgency
- information complexity

---

# Dashboard Composition

Analyze the structural layout:

- grid
- list
- table
- split pane
- timeline
- cards
- charts
- mixed composition
- command-center layout

Determine why the composition fits the user's task.

---

# Sidebar vs Topbar

Cross-reference `10-dashboard-design` and `43-information-architect`.

Analyze:

- navigation depth
- item count
- hierarchy
- frequency of destination changes
- available horizontal space
- contextual navigation

Determine whether the interface benefits from:

- sidebar
- topbar
- bottom navigation
- contextual navigation
- hybrid navigation

Do not assume dashboards require sidebars.

---

# Navigation Density

Analyze:

- top-level items
- nested items
- active states
- workspace switching
- account controls
- search
- command palette
- shortcuts

Determine whether navigation is optimized for:

- discovery
- speed
- repeated use
- complex information architecture

---

# Primary Metrics

If metrics exist, analyze:

- number of metrics
- ordering
- hierarchy
- comparison periods
- trends
- deltas
- targets
- status
- context

Determine whether metrics communicate:

- current state
- change
- performance
- risk
- opportunity

Avoid recording "large metric cards" as a pattern without explaining
what information the treatment prioritizes.

---

# Charts

Analyze:

- chart type
- data density
- axes
- labels
- legends
- annotations
- comparison
- time range
- interaction
- filtering
- drill-down

Determine whether the visualization matches the analytical question.

Do not treat chart style as interchangeable.

---

# Tables

Analyze:

- column count
- sorting
- filtering
- pagination
- grouping
- row actions
- selection
- sticky columns
- density
- responsive behavior

Determine whether the table is:

- scanning-oriented
- comparison-oriented
- editing-oriented
- reporting-oriented

---

# Filters

Inspect:

- global filters
- local filters
- date ranges
- saved filters
- filter chips
- dropdowns
- search
- advanced filtering

Determine:

- when filters appear
- how persistent they are
- how clearly active filters are communicated
- how easily users can reset them

---

# Personalization

Analyze whether users can customize:

- widget order
- visible metrics
- dashboards
- saved views
- filters
- density
- themes
- columns

Determine whether personalization reduces friction or introduces
unnecessary configuration.

---

# Progressive Disclosure

Cross-reference `10-dashboard-design`.

Determine what information is:

- immediately visible
- revealed on hover
- revealed on click
- available through drill-down
- hidden behind advanced controls

Analyze whether progressive disclosure protects users from complexity
without hiding important information.

---

# Alerts & Status

Analyze:

- notifications
- warnings
- errors
- success states
- health indicators
- severity
- urgency

Determine whether alerts are:

- persistent
- temporary
- contextual
- prioritized

Avoid treating every alert as equally important.

---

# Actions

Determine the dashboard's primary actions.

Analyze:

- CTA hierarchy
- contextual actions
- bulk actions
- row actions
- quick actions
- destructive actions
- keyboard shortcuts

Determine whether actions appear near the information required
to make the decision.

---

# Empty, Loading & Error States

Cross-reference `16-empty-states`.

Distinguish:

- first-use
- zero-results
- cleared
- loading
- partial loading
- error
- permission denied
- unavailable data

A dashboard should not look broken simply because it has no data yet.

---

# Motion

Inspect:

- metric updates
- chart transitions
- filtering
- sorting
- panel expansion
- navigation
- notifications
- loading
- success/error feedback

Determine what motion communicates.

Avoid decorative dashboard motion that competes with dense information.

---

# Responsive Dashboard

Analyze:

- desktop
- tablet
- mobile

Determine how the dashboard transforms.

Possible transformations:

- multi-column → single column
- sidebar → drawer
- table → condensed list
- cards → stacked sections
- filters → bottom sheet
- secondary controls → overflow menu

Do not assume that a desktop dashboard should simply stack vertically
on mobile.

Determine which information remains highest priority.

---

# Mobile Priority

Identify what survives on mobile.

Classify:

### Must Have

Required for the primary task.

### Useful

Important but secondary.

### Deferrable

Can move behind interaction.

### Removable

Not necessary for the mobile workflow.

---

# Accessibility

Evaluate:

- semantic structure
- keyboard navigation
- focus order
- data-table semantics
- chart accessibility
- color-only indicators
- contrast
- screen-reader descriptions
- focus states
- touch targets
- reduced motion

Pay particular attention to dashboards that communicate status
through color or charts.

---

# Performance

Analyze:

- data fetching
- chart rendering
- polling
- real-time updates
- large tables
- virtualization
- images
- animations
- client-side filtering
- third-party analytics

Determine whether implementation supports the dashboard's usage
frequency.

A dashboard opened multiple times per day should not feel heavy
because of unnecessary initialization cost.

---

# Brand Expression

Determine how the dashboard expresses the product's visual identity.

Analyze:

- typography
- spacing
- color
- data visualization language
- component styling
- iconography
- motion
- density

Determine whether the dashboard feels like:

- a branded product
- a generic admin template
- a developer tool
- an enterprise system
- an editorial data experience
- a premium application

---

# Expert Efficiency

For experienced users inspect:

- keyboard shortcuts
- command palette
- bulk actions
- saved views
- persistent filters
- quick actions
- contextual actions
- information density

Determine whether the interface rewards expertise without making
the product inaccessible to beginners.

---

# Beginner Orientation

For beginner users inspect:

- terminology
- explanations
- defaults
- empty states
- contextual help
- onboarding
- progressive disclosure

Determine whether complexity is introduced gradually.

---

# Pattern Extraction

Every extracted dashboard pattern must contain:

## Pattern Name

Give the pattern a meaningful name.

Example:

> High-Frequency Command Center

Not:

> Dashboard Grid 03

---

## Usage Frequency

Mandatory.

Examples:

- multiple times per day
- daily
- weekly
- occasional

---

## Expertise Level

Mandatory.

Examples:

- beginner
- casual
- intermediate
- experienced
- expert

---

## Primary User Goal

What is the user trying to accomplish?

---

## Dashboard Type

Examples:

- monitoring
- analytics
- operations
- reporting
- workflow
- administration

---

## Density

State the observed information density.

---

## Information Hierarchy

Explain:

- primary
- secondary
- tertiary information

---

## Navigation Model

Explain:

- sidebar
- topbar
- hybrid
- contextual
- other

and why it fits the information architecture.

---

## Core Idea

Explain the underlying dashboard principle.

---

## Anatomy

Describe the structural ingredients.

---

## Why It Works

Explain:

- scanability
- cognitive load
- task efficiency
- hierarchy
- discoverability
- confidence

No unexplained adjectives.

---

## Best For

Identify:

- usage frequency
- expertise
- product type
- information complexity
- task urgency

---

## Wrong For

This field is mandatory.

Explain when the pattern creates:

- excessive density
- insufficient information
- unnecessary configuration
- poor discoverability
- cognitive overload
- slow repeated use

---

## Motion

Document meaningful motion.

---

## Interaction

Document meaningful interaction.

---

## Responsive Strategy

Explain desktop, tablet, and mobile transformation.

---

## Accessibility

Document relevant considerations.

---

## Performance

Document technical implications.

---

## Original Implementation Opportunities

Explain how the underlying principle can be adapted to another product
without copying the analyzed implementation.

---

# Anti-Patterns

Record dashboard approaches that create unnecessary complexity.

Examples:

- Dashboard as a collection of random cards
- Equal visual weight for every metric
- Excessive charts
- Too much whitespace for expert workflows
- Excessive density for casual users
- Sidebar created without information-architecture justification
- Too many navigation levels
- Unnecessary personalization
- Every metric treated as critical
- Charts without analytical purpose
- Tables too dense to scan
- Tables too simplified for expert workflows
- Filters hidden behind excessive interaction
- Real-time updates without meaningful need
- Decorative dashboard animation
- Mobile dashboard that simply stacks desktop components
- Empty dashboard with no path to first value
- Configuration before usefulness

For every anti-pattern explain:

Why it fails.

What should replace it.

---

# Usage & Expertise Transferability Test

Before adding a dashboard pattern to the library, answer:

1. How frequently was the dashboard used?
2. What expertise level did users have?
3. What was the primary user goal?
4. How much information did users need simultaneously?
5. How time-sensitive were the decisions?
6. What navigation depth existed?
7. What density was observed?
8. What would change for beginners?
9. What would change for expert users?
10. What would change for occasional users?
11. What would change on mobile?
12. When should the pattern NOT be reused?

If the pattern cannot answer these questions, reject it.

---

# Final Dashboard Analysis

After analysis, produce:

1. Dashboard Strategy
2. User Context
3. Usage Frequency
4. Expertise Level
5. Primary User Goal
6. Dashboard Type
7. Scanability
8. Information Hierarchy
9. Density
10. Composition
11. Navigation Model
12. Primary Metrics
13. Charts
14. Tables
15. Filters
16. Personalization
17. Progressive Disclosure
18. Alerts & Status
19. Actions
20. Empty / Loading / Error States
21. Motion
22. Responsive Behavior
23. Mobile Priority
24. Accessibility
25. Performance
26. Brand Expression
27. Expert Efficiency
28. Beginner Orientation
29. Extracted Patterns
30. Anti-Patterns
31. Transferability
32. Reusable Principles

The goal is not to reproduce the analyzed dashboard.

The goal is to understand how information density, hierarchy,
navigation, expertise, usage frequency, and task urgency combine
to create an efficient interface for a specific class of user.
