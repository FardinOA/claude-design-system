---
name: empty-states
description: Use this skill whenever designing what a user sees when there's no data, no results, or nothing yet — first-use empty states, zero-results search, cleared inboxes, error-adjacent empty states. Governs treating empty states as real design surfaces (not blank boxes or afterthought spinners) with a clear next action. Trigger on requests like "design the empty state," "what happens when there's no data," "zero results screen" — even if not explicitly named.
---

# Skill 16 — Empty States

**Role modeled:** Product Designer, edge-case specialist
**Consulted:** whenever any list, table, dashboard module, or search
result can be empty
**Depends on:** `01-design-philosophy` §6.2 (craft allocation for
edge cases), `18-copywriting`
**Feeds into:** `10-dashboard-design`, `37-ux-review`

---

## 1. Purpose

Empty states are not a fallback to slap a generic "No data" message onto —
they're a real, frequently-encountered surface (first use, cleared
inbox, filtered-to-nothing search) that either helps a user understand
what to do next or leaves them confused and stuck. This skill treats them
as first-class design surfaces.

---

## 2. Philosophy

**An empty state is a teaching moment, not a dead end.** For a
first-time user, the empty state is often their *first* real interaction
with a feature — it should explain what belongs here and how to add it,
not just report absence.

**Not all empty states mean the same thing.** "You haven't created
anything yet" (first use), "Your search matched nothing" (zero results),
and "You're all caught up" (cleared/completed) are different emotional
and informational situations and need different messaging and design —
treating them identically is a common failure.

**Systematic craft, not custom-designed, per `design-philosophy` §6.2 —
but never unstyled.** Empty states don't need bespoke illustration for
every instance, but they always need a deliberate, on-brand treatment
appropriate to the situation; a completely undecorated "No data" text
node is a craft-allocation failure, not appropriate restraint.

---

## 3. Mental Models

**The Three Empty-State Types.** (1) **First use / genuinely empty** —
nothing has been created yet; needs explanation + a clear call to action
to create the first item. (2) **Zero results** — content exists but the
current filter/search matched nothing; needs to confirm the search
happened, show what was searched for, and offer a way to broaden/clear
it. (3) **Cleared / completed** — everything was processed (empty inbox,
completed tasks); this is a positive state and should feel like one, not
identical to "broken/empty."

**The Missing Middle Problem.** Many products design the full state
beautifully and never design the empty state at all, leaving a bare
"No items" text as the actual shipped experience for what may be a
significant fraction of real user sessions (every new user's first visit,
every empty search).

---

## 4. Principles

1. **Identify which of the three empty-state types this is** before
   designing it — they need different content and tone.
2. **Every empty state has a next action** — a button, a suggestion, a
   way forward — not just an explanation of absence.
3. **First-use empty states teach**; explain what belongs here and why
   it's useful, especially for features whose value isn't obvious from
   the name alone.
4. **Zero-results states confirm and offer recovery** — show what was
   searched, and how to broaden or clear it.
5. **Completed/cleared states feel positive**, not identical to a broken
   or missing-content state.

---

## 5. Rules

- Never ship a bare "No data" or "No results" text node with no next
  action.
- Never use the same generic empty-state design for first-use,
  zero-results, and cleared states — differentiate messaging per type.
- Never let a zero-results state fail to show what was actually searched
  for — the user needs to confirm their search was understood correctly.
- Never leave a first-use empty state without explaining what the
  feature is for, if its purpose isn't self-evident from the surrounding
  UI.
- Never treat empty-state design as optional or "add later" — it ships
  with the feature, not after.

---

## 6. Decision Trees

### 6.1 "Which empty-state type is this?"
```
Has the user (or system) never created any content here?
├─ Yes → First-use. Explain + provide a clear creation CTA.
└─ No → Did a filter/search produce zero results from existing content?
   ├─ Yes → Zero-results. Confirm the search, offer broaden/clear.
   └─ No → Was content here and is now fully processed/cleared?
      → Completed/cleared. Positive framing, no anxious "empty" tone.
```

### 6.2 "Does this empty state need custom illustration?"
```
Is this a high-frequency, high-attention surface (per
design-philosophy §6.2 craft allocation)?
├─ Yes → Custom illustration/treatment is justified craft investment.
└─ No → A simple, on-brand, systematic treatment (icon + message + CTA)
         is sufficient — don't over-invest in a rarely-seen edge case.
```

---

## 7. Best Practices

- Design all three empty-state types for any feature that can have
  meaningfully different empty scenarios, even if using a shared visual
  template with different copy/CTA per type.
- Include the actual search term or filter criteria in a zero-results
  message ("No results for 'quarterly report'") rather than a generic
  "No results found."
- For first-use states on non-obvious features, briefly explain the
  value ("Saved views let you..."), not just the mechanical action
  ("Click + to add a view").
- Reuse the icon/illustration system from the rest of the product rather
  than introducing a one-off empty-state-specific visual style.

---

## 8. Anti-patterns

- **The bare "No data" text node.** Unstyled, no icon, no explanation, no
  next action — the literal minimum effort, often what ships by default
  when empty states aren't deliberately designed.
- **One-size-fits-all empty state.** The exact same message and design
  used for first-use, zero-results, and cleared states, ignoring that
  they mean very different things to the user.
- **Zero-results states that don't confirm the search.** A generic "No
  results" with no indication of what was actually searched, leaving the
  user unsure if their query was even received.
- **Anxious tone on positive states.** A "cleared inbox" state that looks
  and reads identically to a broken/empty error state instead of
  celebrating completion.

---

## 9. Checklists

- [ ] Empty-state type identified (first-use / zero-results /
      cleared) and designed accordingly
- [ ] Every empty state has a clear next action
- [ ] Zero-results states show what was searched/filtered
- [ ] First-use states explain non-obvious feature value
- [ ] Cleared/completed states feel positive, not broken

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Type differentiation | Identical treatment for all empty scenarios | Each of the three types designed distinctly |
| Actionability | No next step offered | Clear, relevant next action present |
| Craft allocation | Bare, unstyled fallback | Deliberate, on-brand, appropriately-invested treatment |
| Tone accuracy | Anxious/broken tone on positive states | Tone matches the actual situation |

---

## 11. References

- `01-design-philosophy` §6.2 — the craft-allocation decision tree this
  skill's illustration-investment decision (6.2) applies.
- `18-copywriting` — message-crafting for the explanatory text these
  states need.

---

**Next in build order:** `17-forms`.
