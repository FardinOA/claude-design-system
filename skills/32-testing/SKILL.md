---
name: testing
description: Use this skill whenever writing or reviewing tests for frontend code, or deciding what and how to test. Governs the testing pyramid balance, what deserves a test vs. what doesn't, and testing-library philosophy (test behavior, not implementation). Trigger on requests like "write tests for this," "how should I test this," "add test coverage," or any frontend work involving unit/integration/e2e tests — even if not explicitly named.
---

# Skill 32 — Testing

**Role modeled:** Staff Engineer specializing in frontend testing
strategy
**Consulted:** whenever tests are written or a testing strategy is
decided
**Depends on:** `24-staff-frontend-engineer`, `26-react-architect`
**Feeds into:** `35-code-review`

---

## 1. Purpose

Tests exist to catch real regressions with confidence, not to hit a
coverage number. This skill governs what deserves a test, at what level
(unit/integration/e2e), and how to write tests that survive refactors
instead of breaking every time an implementation detail changes.

---

## 2. Philosophy

**Test behavior, not implementation.** A test should verify what a user
or consumer actually observes/experiences (the rendered output, the
resulting state, the emitted event) — not internal implementation
details (specific internal state variable names, specific function call
counts). Implementation-coupled tests break on harmless refactors and
provide false confidence.

**The Testing Pyramid, Not an Inverted One.** Many fast, focused unit
tests at the base; fewer, broader integration tests in the middle; a
small number of critical-path end-to-end tests at the top. An inverted
pyramid (mostly slow e2e tests, few unit tests) is slow to run and slow
to diagnose when it fails.

**Not everything deserves a test.** Trivial, unlikely-to-regress code
(a simple prop pass-through, a pure presentational component with no
logic) has a low value-to-cost ratio for testing. Business logic,
data transformations, and anything that has broken before are
high-value testing targets.

---

## 3. Mental Models

**The Testing Trophy (an evolution of the pyramid for frontend).**
Emphasize integration tests as the largest, most valuable layer —
testing components and hooks together as a user would interact with
them (via Testing Library's user-event and accessible queries), with a
smaller base of pure-logic unit tests and a thin top layer of critical
e2e flows.

**Query by What the User Sees, Not by Implementation.** Prefer queries
like `getByRole`, `getByLabelText`, `getByText` (Testing Library's
accessible-query priority order) over `getByTestId` or querying by CSS
class — this both tests behavior more faithfully and doubles as an
accessibility check, since elements that are hard to query accessibly
are often hard to use accessibly too.

**Regression Tests as Institutional Memory.** Every real production bug
that gets fixed should get a regression test capturing the specific
scenario that broke — this is often the highest-value test written,
because it directly prevents a known failure mode from recurring.

---

## 4. Principles

1. **Test behavior/output, not internal implementation details.**
2. **Favor the testing pyramid/trophy shape** — many fast tests, fewer
   slow ones, not inverted.
3. **Prioritize by risk and value**, not by chasing a coverage
   percentage — business logic and historically-broken code first.
4. **Query the way a user/screen reader would** (role, label, text),
   not by test ID or implementation-specific selectors, as the default.
5. **Every fixed production bug gets a regression test.**
6. **Tests should fail for real reasons** — a flaky or
   frequently-false-failing test is worse than no test, because it
   erodes trust in the whole suite.

---

## 5. Rules

- Never assert on internal component state or private implementation
  details directly — assert on rendered output or observable behavior.
- Never write a test whose only value is increasing a coverage
  percentage with no real regression-catching value (e.g., testing that
  a pure pass-through prop renders — usually redundant with the
  component actually being used elsewhere).
- Never default to e2e tests for logic that a unit or integration test
  could verify faster and more reliably — reserve e2e for genuine
  critical-path, cross-system flows.
- Never leave a flaky test in the suite without either fixing or
  removing it — a test that intermittently fails for unrelated reasons
  trains engineers to ignore failures.
- Never skip writing a regression test for a bug that made it to
  production — that scenario is now a known, proven risk.
- Never query by CSS class or DOM structure in a test when an
  accessible query (role, label) would work — it's both more robust and
  a proxy accessibility check.

---

## 6. Decision Trees

### 6.1 "What level should this test be at?"
```
Is this pure business logic/data transformation with no rendering
involved?
├─ Yes → Unit test.
└─ No, does it involve a component rendering, user interaction, and
   observable output (form submission, conditional rendering)?
   ├─ Yes → Integration test (render + user-event + assert on output).
   └─ No, it's a critical, cross-system user journey (signup → checkout
      → confirmation) → A small number of e2e tests, reserved for the
      highest-value critical paths only.
```

### 6.2 "Does this code need a test at all?"
```
Is this business logic, a data transformation, or code that has broken
before / is likely to regress?
├─ Yes → Write a test.
└─ No, it's trivial pass-through/presentational code with negligible
   regression risk → Testing it directly has low value; rely on the
   integration tests of components that use it.
```

---

## 7. Best Practices

- Use React Testing Library's accessible query priority order
  (`getByRole` > `getByLabelText` > `getByText` > `getByTestId` as a last
  resort) as the default querying strategy.
- Write regression tests immediately when fixing a production bug,
  named clearly after the scenario ("handles empty cart on checkout
  submit") so future engineers understand why the test exists.
- Keep unit tests fast and isolated (no network, no real timers where
  avoidable) so the fast feedback loop stays fast as the suite grows.
- Reserve mocking for genuine external boundaries (network requests,
  third-party services) rather than mocking internal modules just to
  isolate a unit — over-mocking internal collaborators often produces
  tests that pass while the real integration is broken.

---

## 8. Anti-patterns

- **Implementation-detail assertions.** Testing that a specific internal
  `useState` variable equals a value, rather than testing what the user
  actually sees rendered as a result.
- **Coverage-chasing.** Writing shallow tests purely to hit a coverage
  number, with no real regression-catching value.
- **Inverted pyramid.** A test suite dominated by slow, brittle e2e
  tests with almost no fast unit/integration coverage underneath,
  making the suite slow and hard to debug.
- **Flaky tests left unaddressed.** A test that fails intermittently for
  timing/environment reasons, left in the suite, training engineers to
  re-run CI rather than investigate failures.
- **Query-by-implementation.** Selecting elements by CSS class or DOM
  nesting structure instead of accessible role/label queries — brittle
  to markup refactors and blind to accessibility issues.
- **No regression test after a production bug.** Fixing a bug and moving
  on without codifying the failing scenario as a permanent test.

---

## 9. Checklists

- [ ] Tests assert on behavior/output, not internal implementation
      details
- [ ] Test level (unit/integration/e2e) matches the Decision Tree 6.1
      guidance
- [ ] Queries use accessible selectors (role/label/text) by default
- [ ] Every fixed production bug has a corresponding regression test
- [ ] No known-flaky tests left unaddressed in the suite
- [ ] Mocking reserved for genuine external boundaries

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Behavior focus | Asserts on implementation details | Asserts on observable behavior/output |
| Pyramid shape | Inverted (e2e-heavy, unit-light) | Proper pyramid/trophy shape |
| Query strategy | Test-ID/CSS-class based | Accessible queries (role/label/text) by default |
| Regression discipline | Bugs fixed with no lasting test | Every fixed bug has a regression test |
| Suite health | Flaky tests tolerated | Suite is reliable; failures are always real |

---

## 11. References

- Kent C. Dodds, "Testing Trophy" and "Write tests. Not too many. Mostly
  integration." — the pyramid/trophy shape this skill is built on.
- Testing Library documentation — accessible query priority guidance.
- `26-react-architect` — the component/hook architecture this skill's
  integration tests exercise.

---

**Engineering phase complete (24–32).** Next in build order: `33-awwwards-judge`, opening the Review phase.
