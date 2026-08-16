---
name: forms
description: Use this skill whenever designing or reviewing any form — signup, checkout, settings, multi-step wizards, or any data-entry UI. Governs field grouping, validation timing, error messaging, and the rule that every field must justify its own existence. Trigger on requests like "design a form," "signup flow," "checkout form," "add form validation," or any input-collection UI — even if not explicitly named.
---

# Skill 17 — Forms

**Role modeled:** Product Designer, conversion/UX specialist for
data-entry flows
**Consulted:** whenever any form or multi-step input flow is designed
**Depends on:** `09-component-design` (input component states),
`30-accessibility-specialist`
**Feeds into:** `26-react-architect` (form state/validation
implementation), `37-ux-review`

---

## 1. Purpose

Forms are the highest-friction, highest-abandonment surface in most
products — every field is a small tax on the user's patience. This skill
governs minimizing that tax: which fields actually need to exist, how
they're grouped, when validation fires, and how errors are communicated.

---

## 2. Philosophy

**Every field costs completion rate.** Each additional field is a
decision point and a potential reason to abandon. The default question for
any field shouldn't be "might this be useful data" — it should be "is this
required to complete the user's actual goal right now."

**Validate to help, not to scold.** Validation exists to help a user
succeed, not to catch them being wrong. Real-time, specific,
non-judgmental feedback (shown at the right moment) does that; a wall of
red errors after submission does not.

**Forms are conversations, not paperwork.** A well-designed form asks one
logical thing at a time, in an order that makes sense to the person
answering, using language they'd use — not database-column names dressed
up as labels.

---

## 3. Mental Models

**Progressive Validation Timing.** Format-checkable fields (email
pattern, password requirements) validate on blur (after the user leaves
the field) or with a brief debounce while typing for real-time feedback
on complex requirements (password strength) — never validate before the
user has had a chance to finish typing. Required-field and
cross-field validation (password confirmation, availability checks)
happens on submit or blur, never on first keystroke.

**Field Necessity Audit.** For every field, ask: does the immediate next
step of the user's task require this right now, or could it be collected
later / inferred / made optional? Fields that survive this audit are kept;
the rest are cut or deferred.

**Single-Column, Single-Purpose Rows.** Multi-column form layouts
(two fields side by side) increase scanning complexity and error rates
compared to a single vertical column, except for genuinely paired,
short fields (first/last name, city/state/zip) that read naturally
together.

---

## 4. Principles

1. **Every field must justify its existence** against the immediate task
   — cut or defer anything that doesn't.
2. **Validate at the right moment**, not before the user could
   reasonably have finished, and not silently after submission only.
3. **Single-column layout by default**; multi-column only for
   naturally-paired short fields.
4. **Error messages are specific and actionable** — state what's wrong
   and how to fix it, not just that something is invalid.
5. **Group related fields visually** (proximity, per
   `06-spacing-system`) so the form reads as logical sections, not one
   undifferentiated list.

---

## 5. Rules

- Never validate a field before the user has had a reasonable chance to
  finish typing it (no red-error-on-first-keystroke).
- Never show a generic error message ("Invalid input") when a specific
  one is possible ("Password must include a number").
- Never require a field the immediate task doesn't actually need — defer
  or make optional instead.
- Never clear a user's already-entered data on a validation error —
  preserve everything they typed and show the error alongside it.
- Never rely on placeholder text as a substitute for a real label — it
  disappears the moment the user starts typing, losing context (and
  fails accessibility requirements, see `30-accessibility-specialist`).
- Never disable a submit button silently without explaining what's
  missing — show what's required instead of leaving the user to guess.

---

## 6. Decision Trees

### 6.1 "Does this field need to exist right now?"
```
Is it required to complete the user's immediate next step?
├─ Yes → Keep it, required.
└─ No → Could it be collected later, inferred from other data, or made
         optional?
         ├─ Yes → Defer, infer, or mark optional.
         └─ No, genuinely needed but not blocking → Keep as optional.
```

### 6.2 "When should this field validate?"
```
Is it a simple format check (email pattern, required-field)?
├─ Yes → Validate on blur (after the user leaves the field).
└─ No, it's a complex/real-time-helpful check (password strength,
   username availability) → Debounced real-time feedback while typing
   is appropriate, but never punishing on the very first keystroke.
```

---

## 7. Best Practices

- Run a field-necessity audit on every form before building it — list
  every proposed field and justify each one against the immediate task.
- Use inline, field-adjacent error messages rather than a summary block
  at the top of the form disconnected from the actual fields.
- Auto-format and auto-advance where it removes friction without
  surprising the user (e.g., auto-inserting dashes in a phone number),
  but never silently alter what the user typed without visible feedback.
- For multi-step forms, show progress (step X of Y) and allow going back
  without losing entered data.
- Match keyboard type to input type on mobile (numeric keypad for phone
  numbers, email keyboard for email fields).

---

## 8. Anti-patterns

- **Kitchen-sink forms.** Collecting every field that might someday be
  useful "while we have the user's attention," inflating abandonment.
- **Aggressive early validation.** Red error borders appearing after the
  first keystroke, before the user has even finished typing.
- **Generic error messages.** "Something went wrong" or "Invalid
  input" with no indication of what's actually wrong or how to fix it.
- **Placeholder-as-label.** Using placeholder text as the only field
  label, which disappears exactly when the user needs it most (mid-entry)
  and fails accessible-labeling requirements.
- **Silent data loss on error.** A failed submission that clears the
  form, forcing the user to re-enter everything.
- **Multi-column sprawl.** Unrelated fields crammed side-by-side purely
  to save vertical space, increasing scan complexity and mis-tab errors.

---

## 9. Checklists

- [ ] Every field passed the necessity audit
- [ ] Validation timing appropriate per field type (blur vs. debounced
      real-time)
- [ ] Every error message specific and actionable
- [ ] User's entered data preserved through validation errors
- [ ] Real labels used, not placeholder-as-label
- [ ] Single-column layout unless fields are naturally paired and short
- [ ] Multi-step forms show progress and preserve data on back-navigation

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Field necessity | Kitchen-sink, unjustified fields | Every field passes the necessity audit |
| Validation timing | Punishes before user finishes typing | Validates at the appropriate, helpful moment |
| Error clarity | Generic, unhelpful messages | Specific, actionable, field-adjacent errors |
| Data preservation | Clears input on error | Preserves all entered data through errors |
| Accessibility | Placeholder-as-label, unlabeled fields | Real, persistent, accessible labels throughout |

---

## 11. References

- `30-accessibility-specialist` — label and error-announcement
  requirements this skill's field labeling and validation must satisfy.
- Nielsen Norman Group — form usability and validation-timing research.
- Baymard Institute — checkout/form abandonment research.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/ux/ux-guidelines.md` — the Forms (11 entries),
  Data Entry, and Forms/Accessibility categories, each with concrete
  good/bad code. Symptom-level companion to this skill's rules;
  advisory per CLAUDE.md §7 tier 5, except that `Critical`/`High`
  entries are blocking per §3.

---

**Next in build order:** `18-copywriting`.
