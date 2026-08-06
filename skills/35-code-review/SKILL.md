---
name: code-review
description: Use this skill as the mandatory final gate on any non-trivial code change before considering it done. Synthesizes staff-frontend-engineer, react-architect, typescript-expert, tailwind-expert, performance-engineer, accessibility-specialist, and security-review into a single scored review pass. Trigger on requests like "review this code," "is this PR ready," "check this implementation" — or automatically at the end of any substantive code-writing task.
---

# Skill 35 — Code Review

**Role modeled:** Staff Engineer conducting final code review
**Consulted:** as the mandatory final gate on any non-trivial code
**Depends on:** synthesizes `24`, `25`, `26`, `27`, `28`, `29`, `30`,
`31`, `32` — verifies they were actually applied
**Feeds into:** `36-product-review`

---

## 1. Purpose

The engineering counterpart to `34-design-review` — the mandatory gate
that verifies architecture, type safety, styling discipline,
performance, accessibility, and security rules from the engineering
skills were actually followed, not just theoretically known.

---

## 2. Philosophy

**Review the diff, not just the destination.** Understanding *why* a
change was made the way it was — not just whether the final result
works — is what catches subtle architectural drift (a quick fix that
introduces a pattern the codebase will regret) versus a genuinely sound
solution that happens to look different from what the reviewer expected.

**A code review that only says "LGTM" isn't a review.** Every review
should be able to point to specific lines and specific rules — from
`24-staff-frontend-engineer`, `31-security-review`, etc. — the same
rubric-based specificity `34-design-review` requires for design.

**Blocking issues and suggestions are different categories.** A
security vulnerability or a broken accessibility requirement blocks
merge. A stylistic preference or a "consider extracting this" is a
suggestion, not a blocker. Conflating the two either lets real problems
through or turns review into unnecessary friction over taste.

---

## 3. Mental Models

**Severity Tiers.** **Blocking** (security vulnerability, broken
accessibility, incorrect logic, violates a hard Rule from an upstream
skill) → must fix before merge. **Should-fix** (architecture debt,
missing test for meaningful logic, performance concern without
measurement) → fix before merge unless there's a documented reason to
defer. **Suggestion** (naming preference, alternative pattern) → author's
discretion, non-blocking.

**The Five-Skill Sweep.** Every non-trivial PR gets checked against:
architecture (`staff-frontend-engineer`/`react-architect`), types
(`typescript-expert`), styling (`tailwind-expert`, if applicable),
performance (`performance-engineer`), accessibility
(`accessibility-specialist`), and — for any security-sensitive surface —
`security-review`. Skipping a relevant sweep is how violations slip
through.

**Regression Risk Assessment.** Beyond "does this work," ask "what
could this break elsewhere" — check for derived-state bugs
(`staff-frontend-engineer` §6.1), missing test coverage for the changed
logic (`32-testing`), and whether existing tests still meaningfully
cover the new behavior.

---

## 4. Principles

1. **Every review is specific**, citing the actual rule/skill a line
   violates — not a vague "this could be better."
2. **Blocking vs. should-fix vs. suggestion are explicitly
   distinguished** — reviewers state severity, not just observations.
3. **Security and accessibility issues are always blocking**, never
   downgraded to suggestions.
4. **The relevant skill sweep is run every time**, not selectively
   based on how confident the reviewer feels.
5. **A fixed review comment is re-verified**, not assumed resolved
   because the author said so.

---

## 5. Rules

- Never approve a PR with an unresolved blocking-severity issue
  (security, accessibility, broken logic).
- Never let "it works" substitute for "it follows the architecture
  rules" — working code can still violate `staff-frontend-engineer`'s
  derived-state or effect-usage rules in ways that will cause bugs
  later.
- Never skip the security sweep (`31-security-review`) on any PR
  touching auth, user input, payments, or file handling — this is
  non-negotiable regardless of how small the change looks.
- Never approve based solely on the PR description without reading the
  actual diff — descriptions can be incomplete or inaccurate.
- Never leave a review comment without a clear severity — ambiguity
  between "must fix" and "just a thought" wastes the author's time.

---

## 6. Decision Trees

### 6.1 "What severity is this issue?"
```
Does it violate a security or accessibility hard rule, or cause
incorrect behavior?
├─ Yes → Blocking.
└─ No, is it a meaningful architecture/maintainability concern
   (derived state, missing test for real logic, unmeasured perf risk)?
   ├─ Yes → Should-fix.
   └─ No, it's a stylistic/naming preference → Suggestion,
      non-blocking.
```

### 6.2 "Does this PR need the security sweep?"
```
Does it touch authentication, user input handling, file uploads,
payments, or any client/server trust boundary?
├─ Yes → Full 31-security-review sweep, mandatory.
└─ No → Standard sweep (architecture, types, performance,
   accessibility) is sufficient.
```

---

## 7. Best Practices

- Read the diff with the relevant skill's Rules section open
  side-by-side for anything non-trivial, rather than relying on memory
  of the rules.
- Check that new logic has appropriate test coverage per
  `32-testing`'s risk-based decision tree, not a blanket "needs more
  tests" comment.
- Verify fixes to prior review comments by re-reading the actual
  updated diff, not by trusting a "done" comment.
- For architecture-level disagreements, reference the specific
  principle from the relevant skill rather than a personal preference —
  keeps the discussion anchored to shared standards.

---

## 8. Anti-patterns

- **Rubber-stamp approval.** "LGTM" with no specific engagement with the
  diff's actual content.
- **Vague feedback.** "This could be cleaner" with no specific line,
  rule, or suggested alternative.
- **Downgrading security/accessibility to suggestions.** Treating a
  missing server-side validation or a keyboard-trap as "nice to have"
  rather than blocking.
- **Skipping the security sweep on "small" auth-adjacent changes.** A
  minor-looking change to a login flow reviewed without the full
  security checklist.
- **Trusting "fixed" without re-verifying.** Marking a review comment
  resolved because the author said so, without checking the actual
  updated code.

---

## 9. Checklists

- [ ] Architecture reviewed against `staff-frontend-engineer`/
      `react-architect`
- [ ] Types reviewed against `typescript-expert`
- [ ] Styling reviewed against `tailwind-expert` (if applicable)
- [ ] Performance-sensitive changes checked against
      `performance-engineer`
- [ ] Accessibility checked against `accessibility-specialist`
- [ ] Security sweep run if the PR touches any sensitive surface
- [ ] Every comment labeled with a clear severity
- [ ] All blocking issues resolved and re-verified before approval

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Specificity | Vague, non-actionable feedback | Specific, rule-cited, actionable feedback |
| Severity clarity | Blocking/suggestion conflated | Every comment clearly severity-labeled |
| Sweep completeness | Skips relevant skill checks | Full relevant skill sweep run every time |
| Security rigor | Security sweep skipped on sensitive PRs | Always run on any security-relevant surface |
| Resolution verification | Trusts "fixed" claims | Re-verifies actual updated code |

---

## 11. References

- `24` through `32` — the engineering skills this review synthesizes and
  enforces.
- Google Engineering Practices — code review guidelines, a widely-cited
  reference for review severity and scope discipline.

---

**Next in build order:** `36-product-review`.
