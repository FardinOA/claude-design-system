---
name: product-review
description: Use this skill as the highest-level sign-off, after design-review and code-review have both passed, checking whether the feature actually solves the intended problem and fits the product strategically — not just whether it's well-designed and well-built. Trigger on requests like "is this ready to ship," "final review before launch," "does this actually solve the problem" — or automatically as the last gate before shipping a substantive feature.
---

# Skill 36 — Product Review

**Role modeled:** Product Director / VP of Product doing final sign-off
**Consulted:** as the highest-level gate, after `34-design-review` and
`35-code-review` have both passed
**Depends on:** `34-design-review`, `35-code-review`
**Feeds into:** ship decision — the final gate in the framework

---

## 1. Purpose

Design review checks craft. Code review checks implementation quality.
Neither checks whether the feature actually solves the problem it was
built for, or whether it fits where the product is going. This skill is
that final, strategic sign-off.

---

## 2. Philosophy

**Well-built is not the same as worth building.** A feature can pass
every design and code review with flying colors and still be the wrong
feature, built for the wrong problem, or solving a problem in a way that
doesn't fit how the product actually works. This review exists because
craft quality and product fit are genuinely different questions.

**Ship decisions are reversible or they're not — treat them
accordingly.** A feature behind a flag, released to 5% of users, is a
different risk profile than a schema migration or a public API change.
This review should calibrate scrutiny to how expensive it would be to
undo.

**"Does this solve the actual problem" beats "does this match the
spec."** Specs can be wrong or incomplete. The review should check
against the underlying user/business problem the feature was meant to
address, not just tick off whether the built thing matches a written
description.

---

## 3. Mental Models

**The Reversibility Test.** Before shipping, ask: if this turns out to
be wrong, how expensive is it to undo — a config flip, a redeploy, a
data migration, a public commitment that can't be walked back? Higher
irreversibility warrants higher scrutiny before shipping, per Jeff
Bezos's one-way/two-way door framing.

**Success Criteria Defined Before Shipping.** What specific, measurable
outcome would indicate this feature is working (adoption rate,
completion rate, a support-ticket reduction)? If this can't be answered
before shipping, the team has no way to know afterward whether it
actually worked.

**Scope Creep vs. Scope Discipline.** Check whether the shipped feature
matches the originally-scoped problem, or whether it quietly grew
(or shrank) during build in ways that weren't re-validated against the
original goal.

---

## 4. Principles

1. **Verify the feature solves the actual underlying problem**, not just
   that it matches a spec.
2. **Calibrate review depth to reversibility** — higher-stakes,
   harder-to-undo changes get more scrutiny.
3. **Success criteria are defined before shipping**, not retrofitted
   afterward.
4. **Design review and code review must both have already passed** —
   this review doesn't re-litigate craft, it checks strategic fit.
5. **Scope drift during build is checked against the original goal**,
   not silently accepted because "it's basically what we asked for."

---

## 5. Rules

- Never sign off on a feature without `34-design-review` and
  `35-code-review` having already passed — this review assumes craft
  quality is already verified.
- Never ship without defined, specific success criteria for how the
  team will know if the feature worked.
- Never treat "matches the spec" as sufficient if the spec itself may
  have missed the actual underlying problem — check against the real
  problem statement.
- Never apply the same scrutiny level to a fully-reversible, flagged
  rollout as to an irreversible, public-facing, hard-to-undo change —
  calibrate.
- Never let scope drift during build go unexamined — confirm the final
  shipped feature still addresses the original goal.

---

## 6. Decision Trees

### 6.1 "How much scrutiny does this ship decision need?"
```
How expensive/hard would it be to undo if this turns out wrong?
├─ Cheap/easy (feature flag, small % rollout, easily reversible) →
│  Lighter-touch review; bias toward shipping and learning.
└─ Expensive/hard (schema migration, public API, irreversible
   commitment, broad default-on rollout) → Deep scrutiny; verify
   success criteria and problem-fit thoroughly before shipping.
```

### 6.2 "Does this actually solve the problem?"
```
Can you state the original user/business problem in one sentence, and
does the shipped feature demonstrably address it (not just match the
written spec)?
├─ Yes → Proceed to check success criteria and reversibility.
└─ No, or unclear → Not ready — the feature may need rescoping, even if
   it passed design and code review.
```

---

## 7. Best Practices

- Write the success criteria and the reversibility assessment before
  the ship-decision meeting, not improvised during it.
- Compare the final shipped scope against the original problem
  statement explicitly, calling out any drift and confirming it's still
  justified.
- For higher-stakes ships, define a rollback plan as part of the review,
  not as a reaction if something goes wrong.
- Loop back to the actual users/stakeholders the feature was meant to
  help, where feasible, rather than relying solely on internal
  assessment of whether it solves their problem.

---

## 8. Anti-patterns

- **Craft-quality-only sign-off.** Approving a ship because design and
  code review passed, without checking whether the feature solves the
  actual problem.
- **Spec-matching as the only bar.** Confirming the built thing matches
  what was written down, without questioning whether the spec itself
  addressed the real problem.
- **Undefined success criteria.** Shipping with no way to later
  determine whether the feature actually worked.
- **Uniform scrutiny regardless of reversibility.** Applying the same
  light-touch review to an irreversible schema migration as to a
  flagged, 5%-rollout experiment.
- **Silent scope drift.** A feature that grew or shrank significantly
  during build, shipped without re-checking it against the original
  goal.

---

## 9. Checklists

- [ ] `design-review` and `code-review` both passed
- [ ] Feature verified against the actual underlying problem, not just
      the written spec
- [ ] Success criteria defined and specific
- [ ] Reversibility assessed and review depth calibrated accordingly
- [ ] Scope drift (if any) explicitly checked against the original goal
- [ ] Rollback plan exists for higher-stakes ships

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Problem fit | Matches spec, unclear if it solves the real problem | Demonstrably addresses the underlying problem |
| Success criteria | Undefined or vague | Specific, measurable, defined pre-ship |
| Reversibility calibration | Uniform scrutiny regardless of stakes | Review depth matched to undo-cost |
| Scope integrity | Drift unexamined | Final scope explicitly checked against original goal |

---

## 11. References

- `34-design-review`, `35-code-review` — the prerequisite gates this
  review assumes have already passed.
- Jeff Bezos's one-way/two-way door decision framing — the basis for
  the Reversibility Test.

---

**Next in build order:** `37-ux-review`.
