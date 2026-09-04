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

Do NOT automatically produce, without a stated reason:

* sidebar + topbar by default
* 3-card KPI row at the top of every view
* rounded corners applied uniformly with no register-driven decision
* a gradient header with no defined role (pure decoration, no
  hierarchy or focal purpose — a gradient used *with* a stated role is
  not this failure, see `05-color-system` §7)
* a chart merely because a metric exists
* generic empty states
* dense tables with no scanability strategy

These structures must earn their existence — per `63-design-territories`
§5, with a stated product-specific reason, not genre convention. A
gradient, rounded corner, or dark surface is never itself the finding —
`63-design-territories` §5.4 and `05-color-system` §3 evaluate
execution (defined role, coherent relationships), not presence.
`64-ai-aesthetic-detector` checks the selected territory before build
and the shipped dashboard after, scoring structural items as
combinations and running §4.1's Intentional vs. Generic Application
test on expressive/material ones before counting them; a genericness
verdict returns to the territory stage, not a surface patch.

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

Once requirements are complete, route through — per `CLAUDE.md` §1's
"Dashboard / internal tool / SaaS app" row:

`design-philosophy`
→ `experience-strategist` (`CLAUDE.md` §0/§4 — the marketing-vs-utility
gate. A dashboard is the canonical utility surface: confirm that
explicitly, then skip the journey/category-experience-model/hero
apparatus entirely — applying the immersive, story-driven quality bar
here is exactly as wrong as flat generic chrome on a launch page. What
still applies: naming each view's actual task, per this skill's §5
Section Job Model scoped to task jobs — orient, explain, enable,
confirm, recover — not persuasion jobs)
→ `design-territories` (§1.4 — ≥3 divergent directions scored and
selected before tokens; the answer for a dashboard is rarely the same
territory as a marketing site's, and defaulting it to one anyway is
the same genericism failure). Four required steps, per
`63-design-territories`: **§5.3 Category Default Analysis first**
(name the real category and its 5 stock strategies before any
territory exists — for internal tools these are near-black chrome,
monospace numerics, dense tables, sidebar-plus-topbar, and a blue
accent), then ≥3 territories divergent on **both** the aesthetic axes
(§6.1) **and** the thesis (§3), then selection with the Anti-Bias
Check (§6.3), then `design-dna.md` with its **Evidence Binding table
filled first** (§5.2 — every decision citing an input that predates
it; circular citations to `design-territories.md` or "the register"
are rejected). A dashboard's evidence is unusually concrete: real
data shapes, actual row counts, observed session length, the tasks
in `experience-model.md`. There is little excuse for an unbound
decision here.
→ `design-tokens`
→ `layout-system`
→ `dashboard-design`
→ `data-visualization`
→ `component-design`
→ `react-architect` / `nextjs-architect`
→ `accessibility-specialist`
→ `performance-engineer`

Not every step runs every time — the router determines applicability.

Do not skip a relevant skill simply because the output looks visually
convincing.

Implementation and the launch gate come after this chain, in Phase 3
and Phase 4 below — not folded into it.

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

# PHASE 4 — LAUNCH GATE

Implementation is not followed by a single static review pass. Run:

`/aesthetic-gate`

against the built dashboard, and do not hand-roll a thinner version of
what it already does. It runs the full closed loop, in order:

```text
BROWSER VERIFICATION (actually navigate, filter, sort, paginate,
submit forms, trigger bulk actions, keyboard-navigate tables, resize
to mobile/tablet, hit loading/error/empty/permission-denied states)
   ↓
PARALLEL REVIEW (design-review, accessibility-specialist,
performance-audit, code-review — Award-Caliber Review resolves to
`N/A` for awwwards-judge here, since a dashboard isn't hero-driven,
but apple-judge's reduction pass still applies in full)
   ↓
RECONCILE FINDINGS against CLAUDE.md §3's priority hierarchy
   ↓
FIX everything BLOCKING
   ↓
BROWSER VERIFICATION AGAIN
   ↓
RE-REVIEW
   ↓
FINAL SIGN-OFF
```

This subsumes what this command used to check inline: large-table and
chart rendering cost, interaction QA across filters/sorting/
pagination/bulk actions, `design-review`, `code-review`, and the
dense-UI-specific accessibility regressions (keyboard traps in data
tables, sortable headers without accessible state, focus loss on
filter/pagination updates). Don't re-run a lighter version of those
here — `/aesthetic-gate` runs them with actual evidence (browser
observation, measured performance, scored rubrics), not
inferred-from-source judgment.

The `apple-judge` reduction pass is the relevant aesthetic bar for
this surface: is every panel, control, and metric actually necessary,
could two things become one, does the result feel inevitable rather
than accumulated. A dashboard with a KPI row, a chart nobody reads, and
a table that already contains the same numbers fails this even if each
piece is individually well-built.

If `/aesthetic-gate` returns `BLOCKED`, fix what it flagged and hand
back to it — it re-runs its own loop, not a separate iteration cycle
maintained here.

Do not present the dashboard as finished until `/aesthetic-gate`
returns `RELEASED`.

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

## Launch Gate

Report `/aesthetic-gate`'s Release Status, score table, and any
blocking/high-priority issues verbatim — this command doesn't
duplicate that report, it points to it. If `/aesthetic-gate` hasn't
been run yet, say so explicitly rather than reporting the dashboard as
finished.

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
9. `/aesthetic-gate` has been run — not skipped, not replaced with a
   lighter inline check — and returned `RELEASED`.
10. The final result is specific to this tool's actual workflows
    rather than a generic admin template.

The objective is not to build the most impressive-looking dashboard.

The objective is to build the fastest, clearest tool for the specific
decisions its users make every day.
