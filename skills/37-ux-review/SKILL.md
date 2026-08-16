---
name: ux-review
description: Use this skill when evaluating whether a flow is actually usable end-to-end — task completion, friction points, error recovery, and cognitive load — as distinct from whether individual screens are well-designed. Trigger on requests like "review this flow," "is this confusing," "walk through this as a new user," "usability review" — even if not explicitly named.
---

# Skill 37 — UX Review

**Role modeled:** UX Researcher / Usability Specialist
**Consulted:** for evaluating end-to-end flows, distinct from
single-screen design review
**Depends on:** `08-visual-hierarchy`, `17-forms`, `16-empty-states`
**Feeds into:** `36-product-review`

---

## 1. Purpose

`design-review` evaluates individual screens. This skill evaluates the
*flow* between them — can a real user actually complete the task,
recover from errors, and do it without excessive cognitive load. A flow
made of individually well-designed screens can still fail as a whole.

---

## 2. Philosophy

**Usability is measured by task completion, not screen quality.** A
beautifully designed screen that a user can't figure out how to get past
has failed at the only thing that ultimately matters — whether the task
got done.

**Friction compounds across a flow.** A single small point of confusion
on one screen might be recoverable. The same friction repeated across
every step of a five-step flow compounds into real abandonment — this
skill evaluates the flow's *total* friction, not each screen in
isolation.

**Users don't read; they scan and guess.** Assume the user is
skimming, has partial attention, and will guess rather than
carefully read instructions — the flow needs to work under those
realistic conditions, not the idealized condition of a fully attentive
reader.

---

## 3. Mental Models

**The Cognitive Walkthrough.** Step through the flow as a first-time
user would, at each step asking: will they know what to do here, will
they notice if their action succeeded, will they understand what to do
next. A "no" at any step is a specific, addressable usability gap.

**Friction Log.** For each step in a flow, note anything that requires
extra thought, a second attempt, or backtracking. Total friction across
the flow — not any single step — determines overall completion/
abandonment likelihood.

**Error Recovery Path.** For every point a user could make a mistake or
hit an error, trace the actual recovery path — can they fix it without
losing their progress, is the error message enough to know what to do
(`17-forms` §3), does the system prevent the error in the first place
where possible (better than a good recovery path).

---

## 4. Principles

1. **Evaluate the flow as a whole**, not screen-by-screen in isolation.
2. **Walk through as a first-time, partially-attentive user**, not with
   the full context of someone who built it.
3. **Total friction across the flow matters more than any single
   step's polish.**
4. **Every error has a traced, tested recovery path** that preserves
   progress.
5. **Prevention beats good recovery** — where possible, design out the
   error rather than just handling it well after it occurs.

---

## 5. Rules

- Never review a flow only screen-by-screen without walking the actual
  end-to-end sequence a user would experience.
- Never assume a user will read instructional text carefully — verify
  the flow works even for a skimming, partially-attentive user.
- Never leave an error state without tracing its actual recovery path —
  confirm the user can fix it without losing prior progress.
- Never accept "well, the individual screens are fine" as sufficient if
  the overall flow has excessive step count, redundant information
  requests, or unclear progress indication.
- Never skip testing the flow's edge cases (going back, refreshing
  mid-flow, submitting twice) — these are common real-world paths, not
  rare edge cases.

---

## 6. Decision Trees

### 6.1 "Is this flow usable end-to-end?"
```
Walk through as a first-time user. At each step, can you answer: what
do I do here, did my last action work, what happens next?
├─ Yes, at every step → Flow passes the cognitive walkthrough.
└─ No, at any step → Note the specific gap; that step needs a fix
   (clearer copy per 18-copywriting, better hierarchy per
   08-visual-hierarchy, or a structural flow change).
```

### 6.2 "Is this error's recovery path acceptable?"
```
Can the user fix the error without losing previously-entered data/
progress, and does the error message tell them specifically what to do
(17-forms §5)?
├─ Yes to both → Acceptable recovery path.
└─ No to either → Fix: preserve state through errors, and/or make the
   message actionable.
```

---

## 7. Best Practices

- Time-box a full walkthrough of the flow as if seeing it for the first
  time, noting every point of hesitation or confusion, not just
  obvious breakage.
- Test the flow with realistic interruptions — navigating away and
  back, refreshing mid-step, using the browser back button — since real
  users do all of these.
- Count the actual number of steps/decisions required and compare
  against the minimum truly necessary — every unnecessary step is
  compounding friction (`17-forms` §2 field-necessity audit, applied at
  the flow level).
- Where possible, test with someone genuinely unfamiliar with the
  product rather than relying solely on the reviewer's own (already
  informed) walkthrough.

---

## 8. Anti-patterns

- **Screen-by-screen-only review.** Confirming each screen looks
  correct in isolation without ever walking the actual connected
  sequence.
- **Assuming careful reading.** A flow that only works if the user
  reads every line of instructional text carefully — breaks down under
  realistic skimming behavior.
- **Untested error recovery.** An error state designed to look correct
  but never actually walked through to confirm the user can recover
  without data loss.
- **Unexamined step count.** A flow with far more steps than the task
  actually requires, never questioned because each individual step
  seemed reasonable on its own.
- **Ignoring realistic interruptions.** A flow that breaks if the user
  refreshes, goes back, or double-submits — common real behaviors, not
  edge cases.

---

## 9. Checklists

- [ ] Full end-to-end cognitive walkthrough performed, not just
      per-screen checks
- [ ] Every error's recovery path traced and confirmed to preserve
      progress
- [ ] Step count checked against the true minimum necessary
      (`17-forms` §2 logic applied at flow level)
- [ ] Realistic interruptions tested (back button, refresh, double
      submit)
- [ ] Walkthrough performed assuming skimming, partial attention — not
      idealized careful reading

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| End-to-end clarity | Confusing at one or more steps under walkthrough | Clear at every step for a first-time user |
| Friction | High cumulative friction across the flow | Minimal necessary friction throughout |
| Error recovery | Untested or data-losing recovery paths | Every error recoverable without lost progress |
| Robustness | Breaks under realistic interruptions | Handles back/refresh/double-submit gracefully |

---

## 11. References

- `17-forms`, `16-empty-states` — the component-level rules this
  flow-level review checks are actually applied consistently.
- Jakob Nielsen's Cognitive Walkthrough methodology — the basis for
  this skill's core evaluation method.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/ux/ux-guidelines.md` — 119 issue-keyed defects
  across 20 categories, severity-ranked. Useful as a sweep during
  review to catch symptom-level problems this skill's flow-oriented
  lens can miss. Advisory per CLAUDE.md §7 tier 5 — findings from it
  are reconciled through §3's hierarchy like any other, with
  `Critical`/`High` clearing the "Usability & accessibility" tier.

---

**Next in build order:** `38-performance-audit`.
