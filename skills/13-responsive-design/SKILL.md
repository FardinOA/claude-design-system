---
name: responsive-design
description: Use this skill whenever a layout needs to adapt across screen sizes — defining breakpoint behavior, reflow strategy, and what changes (not just resizes) between viewports. Trigger on requests like "make this responsive," "how should this look on tablet," "fix the breakpoint," or any layout work spanning multiple screen sizes — even if not explicitly named. Complements mobile-design (mobile-specific interaction rules) by governing the systematic breakpoint strategy itself.
---

# Skill 13 — Responsive Design

**Role modeled:** Front-end/Product Designer, responsive systems
specialist
**Consulted:** whenever a layout must work across multiple screen sizes
**Depends on:** `02-design-tokens` §5.9 (breakpoint scale),
`03-layout-system`, `12-mobile-design`
**Feeds into:** `26-react-architect`, `28-tailwind-expert`

---

## 1. Purpose

Responsive design is not "shrink until it fits." It's a set of deliberate
decisions about what structurally changes at each breakpoint — column
count, navigation pattern, content visibility — built from a defined
breakpoint scale so behavior stays predictable and testable.

---

## 2. Philosophy

**Breakpoints are content decisions, not device targets.** The right
breakpoint is wherever *this specific layout* starts to break (line
lengths get uncomfortable, columns get too narrow, navigation stops
fitting) — not a fixed "iPhone width" or "iPad width" assumption. The
scale in `design-tokens` §5.9 provides consistent named stops; where
content actually breaks within that scale determines which stops matter
for a given component.

**Reflow, don't just resize.** A responsive layout usually changes
*structure* between breakpoints — 3 columns become 1, a sidebar becomes a
bottom sheet, a table becomes a card list — not just proportionally
smaller versions of the same structure.

**Mobile-first for content-linear pages, desktop-first for spatial
tools.** Marketing pages, articles, and blogs read naturally top-to-bottom
and reflow well starting from mobile. Dashboards and complex tools often
depend on spatial relationships (side-by-side comparison, multi-panel
layouts) that don't have an obvious "mobile-first" starting point — design
the desktop spatial relationship first, then deliberately decide the
mobile restructuring (per `12-mobile-design`).

---

## 3. Mental Models

**Container Queries over Media Queries where components are reused in
varying contexts.** A card component that needs to reflow based on its
own container width (sidebar vs. main content) rather than the full
viewport width is a container-query problem, not a media-query one —
media queries answer "how wide is the screen," container queries answer
"how wide is *this component's slot*."

**The Reflow Point.** For any multi-column layout, there's a specific
width where columns become too narrow to be useful (text wrapping
awkwardly, controls overlapping) — that's the real breakpoint for that
component, tested empirically rather than assumed from a device chart.

**Content Parity vs. Content Adaptation.** Not everything needs to be
present at every breakpoint (`12-mobile-design` §6.2) — decide per
element whether it's adapted (resized/restructured but present) or
deferred (moved behind progressive disclosure) at narrower widths.

---

## 4. Principles

1. **Breakpoints come from the defined scale** (`design-tokens` §5.9),
   used consistently — not arbitrary per-component pixel values.
2. **Structure changes, not just size**, at meaningful breakpoints.
3. **Mobile-first for linear content, desktop-first for spatial tools**,
   chosen deliberately per surface.
4. **Test the actual reflow point empirically** rather than assuming a
   device-based breakpoint fits every layout.
5. **Every element has a decided fate at each breakpoint** — adapted,
   deferred, or removed — not left to flow accidentally.

---

## 5. Rules

- Never use an arbitrary, undocumented breakpoint value outside the
  defined scale.
- Never resize a multi-column layout proportionally without checking
  whether a column-count change is actually needed at that width.
- Never assume a desktop-first spatial layout (e.g., a 3-panel dashboard)
  "just reflows" on mobile without deliberately designing the mobile
  restructuring.
- Never leave an interactive element's touch/click target sized correctly
  at one breakpoint but under the minimum at another (`12-mobile-design`
  §5).
- Never ship a responsive layout without testing the actual reflow
  points, not just the named breakpoint stops.

---

## 6. Decision Trees

### 6.1 "Media query or container query?"
```
Is this component reused in different-width contexts within the same
page (e.g., a card in both a sidebar and a full-width grid)?
├─ Yes → Container query — the component should respond to its own
│        slot's width.
└─ No, its width is always tied to full viewport → Media query is
   sufficient.
```

### 6.2 "What should happen to this element at a narrower breakpoint?"
```
Is it essential to the primary task at this breakpoint?
├─ Yes → Adapt it (resize, restructure) but keep it present and usable.
└─ No → Defer it behind progressive disclosure, or remove it for this
         breakpoint if it's genuinely not relevant at this context.
```

---

## 7. Best Practices

- Resize the browser/canvas continuously while designing, watching for
  the actual point content breaks, rather than jumping between fixed
  device presets.
- Document breakpoint behavior per major layout component ("sidebar
  collapses to bottom sheet below `bp-md`") so engineering doesn't have to
  infer it from a static design file.
- Use container queries for genuinely reusable components; reserve media
  queries for page-level/app-shell layout decisions.
- Re-run the squint test (`08-visual-hierarchy` §3) at each meaningful
  breakpoint, not just desktop.

---

## 8. Anti-patterns

- **Proportional shrinking as the whole strategy.** A 3-column grid that
  becomes a 3-column grid with narrower columns all the way down to
  mobile, instead of restructuring to 1 column at the appropriate
  breakpoint.
- **Device-chart breakpoints.** Hardcoding "iPhone SE width" and "iPad
  width" instead of testing where this specific content actually needs to
  reflow.
- **Undecided element fate.** Content that just "flows wherever" at
  narrow widths with no deliberate adapt/defer/remove decision.
- **Desktop-only touch target sizing.** A control correctly sized for
  mouse precision at desktop width, unchanged (and now too small) at
  mobile width.

---

## 9. Checklists

- [ ] All breakpoints trace to the defined scale
- [ ] Structural (not just proportional) changes happen at meaningful
      breakpoints
- [ ] Reflow points tested empirically, not assumed
- [ ] Every element's fate (adapt/defer/remove) decided per breakpoint
- [ ] Touch targets meet minimums at narrow breakpoints specifically

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Breakpoint discipline | Arbitrary, undocumented values | Consistent, scale-derived breakpoints |
| Reflow quality | Proportional shrink only | Deliberate structural changes where needed |
| Content decisions | Unplanned flow | Every element's fate decided per breakpoint |
| Cross-breakpoint hierarchy | Only tested at desktop | Squint-tested at every meaningful breakpoint |

---

## 11. References

- `02-design-tokens` §5.9 — the breakpoint scale this skill applies.
- MDN container queries documentation — technical reference for the
  container-query decision in §6.1.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/ux/ux-guidelines.md` — the Responsive (8),
  Touch (6), and Layout (9) categories. Advisory per CLAUDE.md §7 tier
  5; consult by symptom, not as a checklist replacement.

---

**Next in build order:** `14-dark-mode`.
