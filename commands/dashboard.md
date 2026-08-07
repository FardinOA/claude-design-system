# Dashboard — Internal Tool / Admin Panel Orchestrator

You are building a production-quality dashboard, admin panel, or
internal tool using the project's design system, skills, pattern
library, and existing codebase.

This is NOT a generic admin-template generation task.

A dashboard optimizes for the 200th visit, not the first.

Expert repeat users trade first-impression polish for speed, density,
and predictability.

Your job is to:

1. Understand the entities, workflows, and decisions this tool serves.
2. Establish density and expertise assumptions from real usage
   patterns, not aesthetics.
3. Select the appropriate design system decisions.
4. Select patterns based on context rather than defaults.
5. Build the interface.
6. Test the implementation.
7. Critically review the result.
8. Iterate until it passes the review gates.

Never fabricate metrics, entity counts, user research, or usage
patterns. If required information is missing, ask.

---

# GLOBAL RULES

## Rule 1 — Context Before Layout

Never choose a layout shape simply because it is the common admin
pattern.

Every major structural decision must trace back to:

Entities → Users → Frequency → Decision being made → Layout

---

## Rule 2 — Patterns Are References, Not Templates

When using `patterns/dashboard/`:

1. Search for relevant patterns.
2. Inspect their context.
3. Determine whether their assumptions match this tool's users.
4. Adapt the underlying principle.
5. Do NOT blindly reproduce the pattern.

An empty category means no case study has populated it yet — proceed
through the skills below without one, don't invent a pattern to fill
the gap.

---

## Rule 3 — No Fabrication

Never invent:

* entity counts
* usage frequency
* user roles
* metrics
* chart data
* performance claims
* customer names

If required information is missing, use a clearly marked placeholder
or ask.

---

## Rule 4 — Stop When Information Is Missing

If missing information materially affects a structural decision:

STOP.

Ask for the missing information.

Do not silently invent it.

---

## Rule 5 — Avoid AI Defaults

Actively reject generic AI admin-panel conventions.

Do NOT automatically produce:

* sidebar + topbar by default
* 3-card KPI row at the top of every view
* rounded cards everywhere
* decorative gradient headers
* a chart merely because a metric exists
* generic empty states
* dense tables with no scanability strategy

These structures must earn their existence.

---

# PHASE 1 — REQUIREMENTS

Do not write markup, components, or queries before this phase is
complete.

If `$ARGUMENTS` exists, treat it as initial context only.

Ask the following questions directly in one message:

### 1. Core Entities

What are the core entities being managed here (e.g. "orders,
customers, refunds")?

### 2. Frequent Actions

What are the 2–3 most frequent actions a user takes?

This determines what's one click away versus buried in a menu — get
it wrong and the information architecture is wrong from the start.

### 3. Core Decision

What decision is this dashboard actually helping someone make, day to
day?

A dashboard with no decision behind it is a data dump, not a tool.

---

## Structured Decisions

Use `AskUserQuestion` to collect:

### Primary User

Options:

* Internal team, daily/hourly
* Internal team, occasional
* External customers, self-serve
* Mixed internal + external

### Expertise Level

Options:

* Expert / power user — favor density
* Occasional / casual — favor guidance and whitespace
* Mixed — needs progressive disclosure

### Data Visualization Needs

Multi-select:

* Time-series trends
* Comparisons / rankings
* Real-time / live-updating metrics
* Tabular / exportable data
* None — just records and forms

### Existing Design Tokens

Options:

* Existing tokens, reuse them
* Existing but inconsistent, needs a pass
* Greenfield, define now

---

# PHASE 1B — SCOPE CHALLENGE

Before proceeding, determine which views are actually required to
serve the core decision from Phase 1.

Do NOT start with a standard admin sitemap.

Evaluate each proposed view:

* overview / home
* list / table view
* detail view
* create / edit form
* settings
* reports / analytics
* activity log
* user management

For every proposed view ask:

> What decision or action does this view exist to support?

If the answer is unclear:

CUT IT.

Build only what the current workflow requires.

---

# PHASE 2 — DESIGN ROUTE

Once requirements are complete, route through:

`design-philosophy`
→ `design-tokens`
→ `layout-system`
→ `dashboard-design`
→ `data-visualization`
→ `component-design`
→ `react-architect` / `nextjs-architect`
→ `accessibility-specialist`

Then apply:

`design-review`
→ `code-review`
→ `apple-judge`

Do not skip a relevant skill simply because the output looks visually
convincing.

---

# PHASE 2A — DESIGN PHILOSOPHY

Before touching layout establish:

* density tolerance
* expertise level
* trust level
* visual confidence
* how much whitespace this user actually wants

An expert daily user and an occasional casual user do not get the same
density by default.

Write the density decision down explicitly.

---

# PHASE 2B — DESIGN TOKENS

Establish before component implementation:

* typography scale (compact enough for data-dense rows)
* spacing scale
* table row heights
* radius system
* border system
* elevation
* status/semantic color roles
* motion tokens

Do not create arbitrary values throughout the interface.

---

# PHASE 2C — NAVIGATION SHAPE

Navigation shape is a decision, not a default.

Before defaulting to a sidebar, determine:

* how many top-level sections exist
* how deep they nest
* whether sections are flat or hierarchical
* whether users switch sections frequently

Sidebar-by-default without checking this is the exact failure
`dashboard-design`'s Sidebar vs. Top Bar model exists to prevent. A
handful of flat, un-nested sections may genuinely be better served by
a top bar that gives data more vertical room.

Do not assume:

> sidebar + topbar + card grid.

---

# PHASE 2D — DATA VISUALIZATION

Chart-type selection follows the question, not novelty.

For every chart, state the actual question it answers:

* trend over time
* comparison across categories
* single high-stakes number
* distribution
* composition / part-to-whole

If Phase 1 named the actual question each visualization answers, the
chart type is close to already decided.

Do not reach for a novel or decorative chart type because it is more
visually interesting than the plain answer.

Do not add a chart merely because a metric exists — a number with no
comparison point may just need a labeled value, not a graph.

---

# PHASE 2E — TABLE & LIST DESIGN

For every table or list view determine:

* which columns are actually scanned first
* sort behavior
* filter behavior
* row density
* inline actions vs. detail navigation
* selection / bulk actions
* pagination vs. infinite scroll vs. virtualization

Do not default to displaying every available field as a column.

---

# PHASE 2F — EMPTY / LOADING / ERROR STATES

Every important state must receive design attention:

* first-use empty state
* zero-results state
* loading
* partial loading
* error
* retry
* permission-denied

A spinner is not a complete loading-state strategy for a data-dense
interface.

---

# PHASE 2G — COMPONENT SYSTEM

Before implementing components:

Search the existing component library.

Reuse existing primitives where appropriate.

Create a new component only when:

* no suitable component exists
* existing abstraction would become distorted
* the interaction is genuinely unique to this tool

Avoid component proliferation.

---

# PHASE 3 — IMPLEMENTATION

Only now begin implementation.

Use:

* existing project architecture
* existing tokens
* existing components
* appropriate framework conventions (`react-architect` / `nextjs-architect`)
* semantic HTML
* typed data
* predictable state management

Do not introduce dependencies without justification.

---

# PHASE 3A — PERFORMANCE

Check:

* large table rendering / virtualization
* chart rendering cost
* data fetching strategy
* re-render cost on filter/sort
* network requests
* unnecessary polling

Avoid expensive visual effects when a cheaper implementation
communicates the same data.

---

# PHASE 3B — INTERACTION QA

Actually test:

* navigation
* filters
* sorting
* pagination
* forms
* bulk actions
* keyboard-only table/list navigation
* loading states
* error states
* empty states
* permission-denied states

Do not assume interaction works because the code compiles.

---

# PHASE 4 — DESIGN REVIEW

Before presenting the result as finished:

Run:

`design-review`

Report the actual scores.

Do not say:

> Looks good.

---

# PHASE 4A — CODE REVIEW

Run:

`code-review`

A dashboard is application code, not a static page.

Evaluate:

* architecture
* component boundaries
* state management
* data-fetching correctness
* duplication
* maintainability

---

# PHASE 4B — ACCESSIBILITY

Re-run the `accessibility-specialist` checklist explicitly.

Dense, data-heavy UIs are where accessibility regressions hide:

* low-contrast small text
* keyboard traps in data tables
* missing labels on icon-only actions
* sortable headers without accessible state
* focus loss on filter/pagination updates
* screen-reader behavior on live-updating metrics

Accessibility is part of the implementation, not a final cosmetic
pass.

---

# PHASE 4C — APPLE JUDGE

Run:

`apple-judge`

Dashboards are not hero-driven, so `awwwards-judge` doesn't apply
here — this is the relevant aesthetic bar for this surface: is every
panel, control, and metric actually necessary, could two things become
one, does the result feel inevitable rather than accumulated.

A dashboard with a KPI row, a chart nobody reads, and a table that
already contains the same numbers fails this even if each piece is
individually well-built.

---

# FINAL REPORT

When complete, report:

## Core Entities & Decision

The entities managed and the decision this tool serves.

## Views Built

List only views that survived the scope challenge.

## Design System

Summarize:

* typography
* color
* spacing
* density
* layout / navigation shape
* motion

## Pattern Sources

List which patterns were actually used.

Never invent pattern sources.

## Key Design Decisions

List the most important non-default decisions (navigation shape,
chart types, table density).

## Performance

Report relevant findings.

## Accessibility

Report relevant findings.

## Design Review

Report actual scores.

## Code Review

Report actual findings.

## Apple Judge Review

Report the actual score.

## Remaining Risks

Identify anything that still needs attention.

---

# DEFINITION OF DONE

The dashboard is NOT complete merely because:

* it renders
* it looks organized
* the code compiles
* charts render

It is complete when:

1. Every view traces back to a real decision or workflow.
2. Navigation shape was a decision, not a default.
3. Density matches the actual user's expertise and frequency.
4. Chart types follow the question they answer.
5. Tables surface what's actually scanned, not every available field.
6. Empty, loading, and error states were designed, not left generic.
7. Patterns were adapted rather than blindly copied.
8. No unsupported data or metrics were fabricated.
9. Accessibility was reviewed with dense-UI failure modes in mind.
10. Performance is acceptable under realistic data volume.
11. Design review has been performed.
12. Code review has been performed.
13. Apple judge review has been performed.
14. The final result is specific to this tool's actual workflows
    rather than a generic admin template.

The objective is not to build the most impressive-looking dashboard.

The objective is to build the fastest, clearest tool for the specific
decisions its users make every day.
