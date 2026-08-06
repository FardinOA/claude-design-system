---
name: copywriting
description: Use this skill whenever UI copy, microcopy, headlines, error messages, button labels, or marketing copy are being written. Governs voice consistency, clarity-over-cleverness for UI text, and the specific rules for button labels, error messages, and empty-state copy. Trigger on requests like "write the copy for this," "what should this button say," "improve this error message," "write a headline" — even if not explicitly named.
---

# Skill 18 — Copywriting

**Role modeled:** Product Copywriter / UX Writer
**Consulted:** whenever any user-facing text is written — UI labels,
error messages, empty states, marketing copy
**Depends on:** `01-design-philosophy` §3 (emotional register)
**Feeds into:** `11-landing-page-design`, `16-empty-states`, `17-forms`

---

## 1. Purpose

Words are a UI surface like any other, with their own hierarchy and
craft — and the highest-leverage, lowest-cost lever available for
improving comprehension and conversion. This skill governs writing copy
that's clear first, on-voice second, and clever only when the first two
aren't compromised.

---

## 2. Philosophy

**Clarity is the whole job for UI copy.** A clever button label that's
ambiguous about what happens when clicked has failed regardless of how
delightful the wordplay is. Marketing headlines can afford more voice risk
than a button label that gates a real user action.

**Voice is consistent, not uniform.** The product's voice (the emotional
register from `design-philosophy` §3, expressed in words) should be
recognizable across a stern error message and a celebratory success
message — but the *tone* shifts appropriately per context even while the
underlying voice stays the same person.

**Specific beats generic, always.** "Your file was deleted" beats "Action
completed." "3 items in your cart" beats "Cart updated." Specificity
costs almost nothing to write and meaningfully increases trust and
comprehension.

**Write for scanning, not reading.** Most UI copy is scanned, not read
word-by-word — front-load the important word in a sentence or label
(verb-first for actions: "Delete project" not "The project can be
deleted by clicking here").

---

## 3. Mental Models

**Voice vs. Tone.** Voice is the product's consistent personality
(formal/casual, warm/clinical — tied to `design-philosophy`'s register).
Tone is how that voice modulates per situation — the same voice sounds
different delivering an error versus a celebration, the way one person's
personality still comes through whether they're apologizing or
celebrating.

**The Verb-First Rule for Actions.** Buttons and action labels lead with
the verb ("Delete account," "Save changes," "Add member") rather than
burying it ("Account deletion," "Changes"). This front-loads the most
scannable, decision-relevant word.

**The Error Message Formula.** What happened (specific) + why, if useful
+ what to do next. "This email is already registered. Try logging in
instead, or use a different email." beats "Error: invalid email."

---

## 4. Principles

1. **Clarity beats cleverness** for any copy gating a real action (forms,
   errors, buttons); voice/personality has more room in marketing and
   celebratory contexts.
2. **Specific over generic**, always — name the actual thing, count, or
   consequence.
3. **Verb-first for actions and buttons.**
4. **One voice, contextually modulated tone** — recognizable as the same
   product whether reassuring or urgent.
5. **Errors explain what happened and what to do next**, not just that
   something failed.
6. **Match copy length to context** — dense UI needs terse labels;
   marketing headlines can afford more breathing room, tied to
   `03-layout-system`'s whitespace-scales-with-import principle.

---

## 5. Rules

- Never ship a button label that doesn't state the actual action
  ("Submit," "OK," "Continue" are acceptable only when the action is
  genuinely unambiguous from context; prefer specific verbs otherwise).
- Never write an error message without stating what to do next, when a
  next step exists.
- Never use jargon or internal terminology in user-facing copy that the
  user wouldn't recognize from their own vocabulary.
- Never let marketing copy make a claim the product can't actually back
  up — specific, checkable claims build more trust than unfalsifiable
  superlatives.
- Never write two different labels for the same action in different
  parts of the product (e.g., "Delete" in one place, "Remove" in
  another, for the identical action).

---

## 6. Decision Trees

### 6.1 "How much personality can this copy have?"
```
Does this copy gate a real action or convey a critical status
(error, form field, confirmation)?
├─ Yes → Clarity-first. Minimal wordplay; voice shows through word
│        choice and warmth, not cleverness that risks ambiguity.
└─ No, it's marketing/celebratory/low-stakes → More room for voice and
   personality, still bounded by the product's register.
```

### 6.2 "This error occurred — how do I write the message?"
```
Is there a specific, actionable next step for the user?
├─ Yes → State what happened (specific) + the next step.
└─ No, it's a system-level failure with no user action available →
   State what happened, reassure appropriately (e.g., "we're looking
   into it"), and give a way to get help (contact/support link) if
   available.
```

---

## 7. Best Practices

- Read copy aloud — if it sounds like something an actual person would
  say to a friend, it usually reads well in the UI; if it sounds like
  legal or technical documentation, revise it.
- Keep a living glossary of preferred terms (e.g., always "workspace,"
  never "org" and "team" interchangeably) so vocabulary stays consistent
  across the product.
- Write the empty/error/edge-case copy at the same time as the primary
  flow's copy, not as an afterthought (ties to `01-design-philosophy`
  §8's uniform-craft anti-pattern).
- Test headlines and CTAs against the Skeptical Stranger model
  (`11-landing-page-design` §3) — would this specific phrase survive a
  first-time, mildly skeptical reader?

---

## 8. Anti-patterns

- **Cleverness over clarity in action copy.** A button labeled "Let's
  do this!" where it's unclear whether that means submit, continue, or
  cancel.
- **Generic error messages.** "Something went wrong," "Invalid input,"
  "Error 400" with no specific explanation or next step.
- **Internal jargon leaking into UI.** Database field names, internal
  project codenames, or engineering terminology showing up as user-facing
  labels.
- **Inconsistent terminology.** The same concept called three different
  things ("team," "org," "workspace") across different screens.
- **Unfalsifiable marketing claims.** "The best tool for your business"
  with nothing specific or checkable behind it.
- **Copy as an afterthought.** Lorem-ipsum or placeholder text shipped in
  production because "the designer will write real copy later."

---

## 9. Checklists

- [ ] Every button/action label leads with a specific verb
- [ ] Every error message states what happened and, if possible, what to
      do next
- [ ] No internal jargon in user-facing copy
- [ ] Terminology consistent across the entire product
- [ ] Marketing claims are specific and checkable, not generic
      superlatives
- [ ] Empty/error/edge-case copy written with the same care as primary
      flow copy

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Clarity | Ambiguous or clever-at-the-cost-of-clear | Unambiguous, especially in action-gating copy |
| Specificity | Generic placeholders ("Error," "Success") | Specific, concrete language throughout |
| Voice consistency | Terminology and tone vary by screen | Consistent voice and vocabulary product-wide |
| Actionability | Errors state only that something failed | Errors state what happened and next steps |

---

## 11. References

- `01-design-philosophy` §3 — the emotional register this skill's voice
  decisions trace back to.
- Nicely Said (Kate Kiefer Lee & Nicole Fenton) — practical UX writing
  guidance.
- Mailchimp Content Style Guide — a widely-referenced public example of
  a documented product voice.

---

**Design phase complete (09–18).** Next in build order: `19-motion-principles`, opening the Motion phase.
