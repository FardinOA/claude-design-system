---
name: performance-audit
description: Use this skill as the formal, metrics-based final performance gate before shipping — measuring Core Web Vitals, bundle size, and runtime cost against defined budgets, distinct from performance-engineer's ongoing implementation-time discipline. Trigger on requests like "audit performance," "check Core Web Vitals," "is this fast enough to ship," "performance review before launch" — or automatically before shipping a substantive feature.
---

# Skill 38 — Performance Audit

**Role modeled:** Performance Engineer conducting formal pre-ship audit
**Consulted:** as the final, metrics-based gate before shipping,
distinct from `29-performance-engineer`'s ongoing implementation-time
discipline
**Depends on:** `29-performance-engineer`
**Feeds into:** `36-product-review`

---

## 1. Purpose

`29-performance-engineer` governs day-to-day implementation choices.
This skill is the formal checkpoint — a real, measured audit against
defined budgets, run before a substantive feature or page ships,
producing a pass/fail result rather than an ongoing set of habits.

---

## 2. Philosophy

**An audit measures reality, not intent.** Following every rule in
`performance-engineer` throughout implementation is good practice, but
this audit exists because good intentions don't guarantee good measured
outcomes — real production-like conditions (throttled network, mid-tier
device) can reveal problems that felt fine in local development.

**Budgets make "fast enough" concrete.** "Feels fast" is not a
pass/fail criterion. Explicit budgets (target LCP, INP, CLS, bundle size
per route) turn a subjective feeling into a testable, defensible gate.

**Regressions are caught before they compound.** A single feature
adding 40KB to a shared bundle seems small in isolation; a year of such
additions without a gate compounds into a genuinely slow product. The
audit exists specifically to catch each increment before it accumulates.

---

## 3. Mental Models

**The Three Pillars, Measured.** Loading (LCP), responsiveness (INP),
visual stability (CLS) — each measured with real tooling (Lighthouse,
WebPageTest, or field data via CrUX/RUM) against a defined target, not
estimated.

**Budget as a CI Gate.** Where feasible, performance budgets are
enforced automatically (bundle-size CI checks, Lighthouse CI score
thresholds) so regressions are caught at PR time, not discovered after
shipping to production.

**Realistic Conditions, Not Developer Conditions.** A developer's local
machine and fast office wifi routinely mask real-world performance
problems experienced by users on mid-tier phones and throttled
connections — the audit tests under simulated realistic conditions
(e.g., Lighthouse's mobile/throttled preset), not local-fast conditions.

---

## 4. Principles

1. **Measure against explicit, pre-defined budgets** — not a subjective
   "feels fast" judgment.
2. **Test under realistic (throttled, mid-tier device) conditions**, not
   local developer conditions.
3. **Audit the three Core Web Vitals explicitly** — LCP, INP, CLS — not
   just a single aggregate score.
4. **Catch bundle-size and dependency regressions before shipping**, not
   after they've compounded across many changes.
5. **This is a pass/fail gate**, feeding into `36-product-review`, not
   an optional advisory note.

---

## 5. Rules

- Never ship a substantive feature/page without measuring actual Core
  Web Vitals against the project's defined budget.
- Never audit only on a fast local connection/high-end device — use a
  realistic throttled/mid-tier simulation at minimum.
- Never allow a bundle-size increase past the defined budget without an
  explicit, documented justification and sign-off.
- Never treat a single aggregate performance score as sufficient without
  checking the individual LCP/INP/CLS breakdown — an aggregate can mask
  one badly failing metric.
- Never skip the audit because "the change seemed small" — small
  changes are exactly what compound into large regressions over time
  when ungated.

---

## 6. Decision Trees

### 6.1 "Does this pass the performance audit?"
```
Measure LCP, INP, CLS, and bundle size (route-specific) under
realistic throttled conditions.
Compare each against the defined budget.
├─ All within budget → Pass.
└─ Any metric over budget → Fail; identify the specific cause (per
   29-performance-engineer's decision trees) and fix before re-auditing.
```

### 6.2 "A metric is over budget — what's the likely cause?"
```
Which metric failed?
├─ LCP → Check largest content element's load path: image
│         optimization, render-blocking resources, server response
│         time.
├─ INP → Check for long-running JavaScript blocking the main thread
│         during interaction, or expensive re-renders
│         (29-performance-engineer §6.3).
└─ CLS → Check for dimensionless images/embeds, late-injected content
          (ads, banners) shifting layout, or web fonts causing reflow.
```

---

## 7. Best Practices

- Define performance budgets per route/page type at project setup
  (e.g., landing pages: LCP < 2.0s; dashboard: INP < 200ms), not
  improvised at audit time.
- Automate the audit where possible (Lighthouse CI, bundle-size CI
  checks) so it runs on every PR rather than only before major
  launches.
- Track field data (real user monitoring / CrUX) alongside lab data
  (Lighthouse) — lab data catches regressions early; field data confirms
  what real users actually experience across varied devices/networks.
- Re-audit after any fix, the same re-verification discipline as
  `34-design-review` and `35-code-review`, to confirm the fix actually
  resolved the measured issue.

---

## 8. Anti-patterns

- **"Feels fast" as the bar.** Shipping based on subjective impression
  from a fast developer machine with no actual measurement.
- **Local-only testing.** Auditing exclusively under ideal local
  network/device conditions, missing problems real users on average
  hardware/networks would hit.
- **Aggregate-score-only review.** Checking a single Lighthouse score
  without breaking down LCP/INP/CLS individually, missing a metric that
  failed badly while others compensated in the aggregate.
- **Ungated bundle growth.** No CI check on bundle size, allowing
  gradual accumulation of dependency weight across many "small"
  PRs.
- **One-time-only auditing.** Running this audit once at initial launch
  and never again, missing gradual regressions introduced afterward.

---

## 9. Checklists

- [ ] LCP, INP, and CLS each measured individually against defined
      budgets
- [ ] Tested under realistic throttled/mid-tier conditions, not just
      local-fast
- [ ] Bundle size checked against budget for the affected route(s)
- [ ] Any over-budget metric traced to a specific cause and fixed
- [ ] Re-audited after fixes to confirm resolution
- [ ] Automated CI checks in place where feasible for ongoing
      regression prevention

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Measurement rigor | Subjective "feels fast" assessment | Explicit LCP/INP/CLS measurement against budgets |
| Realistic conditions | Local-fast-only testing | Throttled/mid-tier realistic conditions tested |
| Bundle discipline | No size regression checks | Bundle size gated against defined budget |
| Ongoing coverage | One-time audit only | Automated, continuous regression prevention in place |

---

## 11. References

- `29-performance-engineer` — the implementation-time discipline this
  audit formally verifies.
- web.dev / Core Web Vitals — measurement definitions and current
  recommended thresholds.
- Lighthouse CI, WebPageTest, Chrome UX Report (CrUX) — the tooling
  referenced for lab and field measurement.

---

**Review phase complete (33–38). All 38 skills built.**

See `README.md` for the complete framework index and `CLAUDE.md` for
routing rules across all 38 skills.
