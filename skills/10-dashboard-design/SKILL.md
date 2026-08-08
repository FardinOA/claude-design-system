---
name: dashboard-design
description: Use this skill when designing dashboards, admin panels, analytics views, or any information-dense internal tool where expert users return frequently. Governs data density, scanability, progressive disclosure, and default view selection so dashboards optimize for speed of repeated use over first-impression polish. Trigger on requests like "design a dashboard," "build an admin panel," "analytics view," "internal tool UI" — even if not explicitly named.
---

# Skill 10 — Dashboard Design

**Role modeled:** Product Designer specializing in data-dense internal
tools
**Consulted:** for any dashboard/admin/analytics surface
**Depends on:** `03-layout-system`, `06-spacing-system`,
`15-data-visualization`
**Feeds into:** `26-react-architect`, `37-ux-review`

---

## 1. Purpose

Dashboards are used by returning experts, not first-time visitors —
optimizing them like a marketing page (generous whitespace, big
persuasive type) actively hurts the people who use them daily. This skill
sets the rules for density, scanability, and defaults that make repeated
use fast.

---

## 2. Philosophy

**Optimize for the 500th visit, not the first.** A landing page's job is
to impress a stranger once. A dashboard's job is to get an expert user to
the number or action they need in under two seconds, every single day.
These call for opposite design instincts.

**Density is a feature, not a compromise.** Expert users generally want
*more* information visible at once, not less — scrolling and clicking
through generously-spaced cards to find one number is friction, not
elegance, for someone who already knows what they're looking for.

**The default view should answer the most common question with zero
interaction.** If 80% of visits are "is everything okay," the default
view should answer that at a glance, with drill-down available for the
remaining 20% of visits that need detail.

---

## 3. Mental Models

**Inverted Pyramid of Data.** Most important/actionable number at the
top, largest and clearest. Supporting detail below, denser and smaller.
Raw/exportable data at the bottom or behind a table view. This mirrors
journalism's inverted pyramid — lead with the answer, follow with support.

**Scan Path, Not Read Path.** Dashboards are scanned in an F-pattern
(`03-layout-system` §3), not read linearly — labels and key numbers need
to be scannable independent of full sentence context, since users are
pattern-matching for anomalies, not reading prose.

**Progressive Disclosure.** Show the summary by default; put full detail
one click away (expand, drill-in, modal) rather than showing everything
at once. This is how density and clarity coexist — density at the summary
level, full detail on demand.

**Sidebar vs. Top Bar Is an Information-Architecture Decision, Not a
Default.** A persistent left sidebar is the common shape for dashboards
because it scales to deep, nested section hierarchies without competing
for the horizontal space content needs — but it's not automatic. Fewer
than roughly 5-6 top-level sections with no real nesting often works
fine as a top bar, freeing vertical space that a data-dense view usually
wants more than a marketing page does. Choosing sidebar-by-default
without checking this is the dashboard version of `layout-system`'s
Navigation Is Not Fixed problem — see that skill's Decision Tree 6.6.

---

## 4. Principles

1. **Answer the most common question with zero clicks** in the default
   view.
2. **Density over decoration** — spacing and type choices favor fitting
   more real information over generous breathing room.
3. **Numbers get the most visual weight**, not illustrations or icons.
4. **Consistent units and precision** across all metrics — mixing
   "1.2K" and "1,204" on the same screen breaks scanning.
5. **Every chart/table needs an empty and loading state** designed with
   the same care as the populated state (`16-empty-states`).

---

## 5. Rules

- Never use landing-page-level whitespace (`spacing-24`+) between
  dashboard modules — use `06-spacing-system`'s tighter section spacing
  (`spacing-8`–`12`).
- Never bury the single most important metric below the fold or behind
  an interaction on the primary dashboard view.
- Never mix number formatting conventions (abbreviated vs. full,
  different decimal precision) for the same metric type across the
  screen.
- Never auto-refresh data without a visible indicator — silent data
  changes break trust and cause users to question numbers they already
  read.
- Never require more than one click to get from "something looks off" to
  "here's why" for the primary metrics.

---

## 6. Decision Trees

### 6.1 "Should this go in the default view or behind a drill-down?"
```
Does the majority of users need this on most visits?
├─ Yes → Default view, above the fold.
└─ No → Behind progressive disclosure (expand/detail view/separate tab).
```

### 6.2 "How should this metric be formatted?"
```
Is precision important for this specific number (financial totals,
exact counts for compliance)?
├─ Yes → Full precision, consistently.
└─ No, it's a scanning-context number (view counts, rough trends) →
   Abbreviated (1.2K, 3.4M), consistently across all instances of that
   metric type.
```

---

## 7. Best Practices

- Design the empty state and loading skeleton for every chart/table at
  the same time as the populated state, not as an afterthought.
- Use consistent card/module sizing across a dashboard grid so scanning
  position (top-left = most important) stays meaningful.
- Default time ranges and filters to what the majority of users need most
  often, and make the default itself visible (not just applied silently).
- Test the dashboard's default view against the "most common question"
  it needs to answer — if it takes more than a glance, redesign the
  default, not just the styling.
- Before designing a dashboard layout from scratch, run Design
  Precedent Review (`01-design-philosophy` §3): check `patterns/
  dashboard/` for relevant precedent, filter candidates through a
  Context Transfer Analysis (`patterns/README.md`), and transform
  whatever survives rather than executing it as found.

---

## 8. Anti-patterns

- **Marketing-page dashboards.** Generous whitespace, oversized
  illustrative icons, decorative gradients on what should be a dense,
  scannable data surface.
- **Everything above the fold, nothing prioritized.** Cramming 20 equally
  weighted metrics into the first screen with no ranking.
- **Inconsistent number formatting.** "1.2K" next to "1,204" next to
  "~1200" for what should be the same metric type.
- **Silent auto-refresh.** Numbers changing on screen with no indicator,
  causing users to distrust what they're looking at.
- **No empty/loading states.** A blank white box or endless spinner where
  a chart should be, with no indication of what's wrong or how long to
  wait.

---

## 9. Checklists

- [ ] Most common question answerable in the default view, zero clicks
- [ ] Density matches expert-user, repeat-use context (tight, not
      generous)
- [ ] Number formatting consistent per metric type across the screen
- [ ] Empty and loading states designed for every chart/table
- [ ] Auto-refresh (if present) has a visible indicator

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Default-view utility | Requires clicks to answer common question | Answers it at a glance |
| Density fit | Landing-page spacing on a data surface | Density matches expert repeat-use context |
| Consistency | Mixed number formats/units | Fully consistent per metric type |
| State coverage | Empty/loading states missing | Every module has designed empty/loading states |

---

## 11. References

- Edward Tufte — information density and data-ink ratio.
- Nielsen Norman Group — dashboard usability research.

---

**Next in build order:** `11-landing-page-design`.
