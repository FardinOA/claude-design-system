---
description: Design and build a dashboard or internal tool — gathers users, density tolerance, and core workflows before routing through the dashboard-design + data-visualization chain.
argument-hint: [optional: one-line description of what this dashboard manages]
---

# Dashboard

A dashboard optimizes for the 200th visit, not the first — per
`dashboard-design`, expert repeat users trade first-impression polish for
speed and density. The requirements phase here is about *usage
patterns*, not aesthetics. Do not lay out a single view before Phase 1
is answered. If `$ARGUMENTS` was supplied, treat it as a starting point.

## Phase 1 — Requirements

**Ask directly, in one message**:
1. What are the core entities being managed here (e.g. "orders,
   customers, refunds")?
2. What are the 2-3 most frequent actions a user takes? This determines
   what's one click away versus buried in a menu — get it wrong and the
   whole information architecture is wrong.
3. What decision is this dashboard actually helping someone make, day to
   day? A dashboard with no decision behind it is a data dump, not a
   tool.

**Then call `AskUserQuestion`** (batch together, up to 4 per call):
1. Who uses this, and how often? Options: *Internal team, daily/hourly*,
   *Internal team, occasional*, *External customers, self-serve*,
   *Mixed internal + external*
2. Expertise level of the primary user? Options: *Expert/power user —
   favor density*, *Occasional/casual — favor guidance and whitespace*,
   *Mixed — needs progressive disclosure*
3. Data visualization needs? multiSelect: *Time-series trends*,
   *Comparisons/rankings*, *Real-time/live-updating metrics*,
   *Tabular/exportable data*, *None — just records and forms*
4. Existing design tokens? Options: *Existing tokens, reuse them*,
   *Existing but inconsistent, needs a pass*, *Greenfield, define now*

## Phase 2 — Route

Per `CLAUDE.md`'s routing table row for "Dashboard / internal tool /
SaaS app":

```
design-philosophy → design-tokens → layout-system → dashboard-design →
data-visualization → component-design → react-architect /
nextjs-architect → accessibility-specialist
```

Chart-type selection comes from `data-visualization`'s "chart type
follows the question, not novelty" rule — if Phase 1 named the actual
question each visualization answers (trend? comparison? single number?
distribution?), the chart type is close to already decided. Don't reach
for something novel because it's more visually interesting.

**Navigation shape is a decision, not a default.** Run
`layout-system`'s Decision Tree 6.6 before defaulting to a sidebar: how
many top-level sections does this dashboard actually have, and how
deep do they nest? Sidebar-by-default without checking this is exactly
the failure `dashboard-design`'s Sidebar vs. Top Bar mental model
exists to prevent — a handful of flat, un-nested sections may genuinely
be better served by a top bar that gives the data more vertical room.

## Phase 3 — Review gate (non-negotiable)

- `design-review`
- `code-review` — a dashboard is application code, not a static page
- Re-run the `accessibility-specialist` checklist explicitly — dense,
  data-heavy UIs are where accessibility regressions hide (low-contrast
  small text, keyboard traps in data tables, missing labels on icon-only
  actions)
