---
name: spacing-system
description: Use this skill whenever whitespace, padding, margin, or the rhythm between elements is being decided — component internals, section spacing, or overall page density. Governs how the spacing scale from design-tokens is applied consistently (stack spacing, inset spacing, section spacing) and how density should shift by surface type. Trigger on requests like "fix the spacing," "this feels cramped/too spread out," "add breathing room," or any layout/component work involving gaps and padding — even if the user doesn't say "spacing" explicitly. Never eyeball a gap; every space traces to the spacing scale and a named spacing role.
---

# Skill 06 — Spacing System

**Role modeled:** Design Systems Engineer, spacing/rhythm specialist
**Consulted:** alongside `03-layout-system` and inside every component build
**Depends on:** `02-design-tokens` §5.3 (the scale), `03-layout-system`
(whitespace-as-structure philosophy)
**Feeds into:** `09-component-design`, `10-dashboard-design`,
`13-responsive-design`

---

## 1. Purpose

`design-tokens` defines the spacing *scale*. `layout-system` defines that
whitespace is structural. This skill is the operational layer between them:
the concrete rules for which spacing role applies where — inset vs. stack
vs. inline vs. section — so spacing decisions become fast, consistent
lookups instead of per-instance judgment calls.

---

## 2. Philosophy

**Spacing has a small number of real roles, not infinite instances.**
Almost every gap in an interface is one of: inset (padding inside a
container), stack (vertical gap between related elements), inline
(horizontal gap between related elements), or section (gap between
unrelated groups). Naming these roles explicitly stops spacing from being
reinvented per component.

**Rhythm beats precision.** A consistent, repeating spacing rhythm (4, 8,
16, 24...) reads as "considered" even when a viewer can't articulate why.
Irregular spacing — even when each individual gap looks fine in isolation
— reads as unpolished in aggregate.

**Density is a register decision, not a mistake to fix.** A dense
dashboard and a spacious landing page are both correct — for their
context. The failure mode is applying one density model everywhere instead
of choosing deliberately per surface (see `03-layout-system` §6.3).

---

## 3. Mental Models

**Nested Proximity.** Spacing should increase as you move up the
containment hierarchy: tightest inside a component (`spacing-2`–`4`),
looser between related components (`spacing-4`–`6`), looser still between
unrelated groups (`spacing-12`–`24`), loosest between page sections
(`spacing-24`–`32`). If a gap doesn't follow this outward-increasing
pattern, hierarchy reads as confused.

**The Optical Halving Trap.** Doubling a component's padding rarely looks
like "twice as much space" perceptually — text and borders eat into the
gap. When something needs to "feel" like more room, move up one full scale
step, don't just nudge the raw number.

**Consistent Inset, Variable Stack.** Within one component type (all
cards, all buttons of a given size), inset padding should be identical
everywhere. Stack spacing between instances of that component can vary by
context (tighter in a dense list, looser in a showcase grid) without
breaking the system, because it's a different spacing role.

---

## 4. Principles

1. **Name the role before picking the value** — inset, stack, inline, or
   section — then use that role's designated token.
2. **Spacing increases with containment distance**, never decreases as you
   move from component-internal to page-level.
3. **Consistency within a component type is non-negotiable**; consistency
   between unrelated component types is not required.
4. **Density is chosen once per surface type**, not improvised per screen.
5. **When in doubt, use more space, not less** — cramped is a more common
   and more damaging failure than spacious.

---

## 5. Rules

- Never use a raw pixel gap outside the spacing scale (`design-tokens`
  §5.3).
- Never let inset padding vary between two instances of the same
  component without a deliberate size-variant reason.
- Never place unrelated groups with the same gap used for related
  elements — proximity communicates relationship; violating it miscommunicates.
- Never fix a "feels cramped" complaint by nudging a value by a few
  pixels — move a full scale step and re-evaluate.
- Never mix a dashboard's dense spacing rhythm into a marketing page
  built in the same codebase, or vice versa, without deliberately deciding
  the surface calls for it.

---

## 6. Decision Trees

### 6.1 "What spacing role is this gap?"
```
Is it inside a single component's boundary (padding)?
├─ Yes → Inset. Use the component's defined inset token.
└─ No → Is it between elements that are part of the same logical group?
   ├─ Yes → Stack (vertical) or Inline (horizontal). Use spacing-2 to
   │        spacing-6 depending on how tightly related.
   └─ No → Section gap. Use spacing-12 to spacing-32 depending on
            the section's importance (03-layout-system §6.3).
```

### 6.2 "This feels cramped — what do I change?"
```
Is the inset (internal padding) too tight relative to content?
├─ Yes → Move inset up one scale step.
└─ No → Is the stack gap between related elements too tight?
   ├─ Yes → Move stack spacing up one step.
   └─ No → It's likely a section-level problem — increase the gap
            between this group and its neighbors, not internal spacing.
```

---

## 7. Best Practices

- Define per-component-type spacing once (e.g., "all cards use
  `spacing-4` inset, `spacing-3` internal stack") and document it next to
  the component, not re-decided each time it's used.
- Use flex/grid `gap` properties over manual margins wherever possible —
  gap-based spacing prevents margin-collapse bugs and keeps rhythm
  centralized.
- When auditing a page for spacing consistency, list every gap value used
  — if the list contains values outside the defined scale, that's the bug.
- For dense surfaces (dashboards, tables), still use scale values — just
  bias toward the lower end (`spacing-1`–`4`) rather than inventing
  smaller ad hoc values.

---

## 8. Anti-patterns

- **Pixel nudging.** `margin-top: 14px` because `spacing-3` (12px) felt
  slightly too tight and `spacing-4` (16px) felt slightly too loose.
- **Uniform gap regardless of role.** Using the same 16px gap for
  padding, related-element stacking, and section separation — flattens
  all hierarchy signals into one value.
- **Margin-based layout instead of gap.** Manually applying
  `margin-bottom` to every child instead of a single `gap` on the parent
  — brittle and inconsistent at the edges.
- **Density copy-paste across surface types.** Reusing a dashboard's
  tight spacing rhythm on a marketing page because it was "already
  defined," ignoring that the surfaces need different density.

---

## 9. Checklists

- [ ] Every gap traces to a scale token, no raw pixel values
- [ ] Spacing increases outward: inset < stack < section
- [ ] Same component type uses identical inset everywhere
- [ ] Density deliberately matches the surface type
- [ ] `gap` used over manual margins where layout allows

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Scale adherence | Raw/arbitrary gap values present | 100% of gaps trace to the spacing scale |
| Role clarity | Same value used for every spacing role | Inset/stack/section clearly differentiated |
| Consistency | Same component spaced differently per instance | Identical inset across all instances of a type |
| Density fit | Mismatched to surface | Deliberately matched to surface density needs |

---

## 11. References

- `02-design-tokens` §5.3 — the spacing scale this skill governs the
  application of.
- Refactoring UI — spacing rhythm and "when in doubt, use more space"
  guidance.

---

**Next in build order:** `07-iconography`.
