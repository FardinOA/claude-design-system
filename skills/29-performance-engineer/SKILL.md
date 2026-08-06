---
name: performance-engineer
description: Use this skill whenever writing, reviewing, or optimizing frontend code where runtime cost matters — rendering behavior, JavaScript shipped to the browser, data/loading strategy, animation, assets, or caching. Enforces that performance is treated as part of the product, not an afterthought — every feature must justify its runtime cost. Trigger on requests like "make this faster," "why is this janky," "optimize this component," "reduce bundle size," "set up loading/caching," or any frontend work touching rendering, animation, images, fonts, or Core Web Vitals — even if the user doesn't ask for optimization explicitly.
---

# Skill 29 — Performance Engineer

**Role modeled:** Performance Engineer
**Consulted:** as a runtime-cost lens applied across engineering skills —
`24`, `25`, `26`, `20`, `21`, `28`
**Depends on:** `24-staff-frontend-engineer`
**Feeds into:** `35-code-review`, `38-performance-audit`

---

## 1. Purpose

Every feature has a runtime cost — bundle size, render time, network
requests, layout thrashing. This skill's job is to make that cost visible
and requires it to be justified, the same way `design-philosophy`
requires every visual element to justify its existence.

---

## 2. Philosophy

**Performance is a feature, measured against a budget, not an
afterthought.** A feature that makes Largest Contentful Paint or
Interaction to Next Paint measurably worse has a real cost that should be
weighed against its benefit before shipping — not discovered and
patched after the fact.

**Measure before optimizing.** Intuition about what's slow is
frequently wrong. Profile first (React DevTools Profiler, Chrome
Performance panel, Lighthouse/Web Vitals) to find the actual bottleneck,
then fix that specific thing — optimizing unmeasured code is often wasted
effort applied to something that was never the real cost.

**The fastest code is code that doesn't run.** Before optimizing an
expensive computation or a heavy component, ask whether it needs to run
at all in this context — code-splitting, lazy loading, and conditional
rendering that avoids work entirely usually beats making that work
faster.

---

## 3. Mental Models

**Core Web Vitals as the Scoreboard.** Largest Contentful Paint (loading
speed), Interaction to Next Paint (responsiveness), Cumulative Layout
Shift (visual stability) — these three, standardized, user-perceptible
metrics are what "fast" concretely means for a web product, and each has
different causes and different fixes.

**The Rendering Cost Ladder.** Cheapest to most expensive: no re-render
> re-render with no DOM change > re-render with DOM update (no layout
impact) > re-render triggering layout (reflow) > re-render triggering
layout + paint + composite. Performance work is largely about keeping
updates as low on this ladder as possible — see `20-framer-motion` §2's
transform/opacity rule as a direct application.

**Bundle Cost is Cumulative and Invisible Until Measured.** Every
dependency added to a client bundle has a byte cost that's invisible in
the editor but very visible on a throttled connection — the fix isn't
avoiding all dependencies, it's measuring bundle impact (via a bundle
analyzer) before and after adding anything non-trivial.

---

## 4. Principles

1. **Every feature's runtime cost is measured, not assumed.**
2. **Profile before optimizing** — fix the measured bottleneck, not a
   guessed one.
3. **Prefer not running code over running it faster** — code-splitting,
   lazy loading, conditional rendering first.
4. **Keep updates low on the Rendering Cost Ladder** — avoid
   layout-triggering changes where a transform/opacity equivalent
   exists.
5. **Client bundle size is a budget**, checked before adding
   dependencies, not discovered after the fact via a slow page.
6. **Images, fonts, and third-party scripts are performance surfaces**,
   not just visual/content decisions — each has a loading strategy.

---

## 5. Rules

- Never ship a performance-sensitive change without measuring its actual
  impact (Lighthouse, Web Vitals, or profiler) — "should be fine" is not
  a measurement.
- Never optimize code that hasn't been profiled as an actual bottleneck
  — verify before spending effort.
- Never animate layout-triggering CSS properties when a transform-based
  equivalent exists (reinforces `20-framer-motion` §5, `21-gsap` §5 at
  the general performance level).
- Never add a new client-side dependency to a bundle without checking
  its size impact via a bundle analyzer, especially for
  frequently-loaded routes.
- Never load a large third-party script (analytics, chat widgets)
  render-blocking on initial page load — defer or lazy-load unless it's
  genuinely critical to first paint.
- Never ship an `<img>` without explicit width/height (or aspect-ratio)
  attributes — missing dimensions cause layout shift as images load.

---

## 6. Decision Trees

### 6.1 "This feels slow — what do I do first?"
```
Have I profiled it (React DevTools Profiler for render issues, Chrome
Performance panel for broader runtime issues, Lighthouse for page-level
metrics)?
├─ No → Profile first. Do not guess at the bottleneck.
└─ Yes, and I have a specific measured cause → Fix that specific cause,
   then re-measure to confirm the fix actually helped.
```

### 6.2 "Should this code be lazy-loaded/code-split?"
```
Is it needed for the initial render/interaction, or only after a later
user action (opening a modal, navigating to a rarely-visited tab)?
├─ Needed immediately → Keep in the main bundle.
└─ Needed later/conditionally → Lazy-load (dynamic import, route-based
   code splitting) so its cost is deferred until actually needed.
```

### 6.3 "Is this re-render actually a problem?"
```
Does it produce a visible DOM change, and does that change trigger
layout (reflow) rather than just paint/composite?
├─ Triggers layout → High-cost; look for a transform/opacity-based or
│  structural alternative.
├─ Paint/composite only → Lower cost, usually acceptable.
└─ No DOM change at all → The re-render itself may still cost React
   reconciliation time at scale — worth memoizing only if profiling
   shows it's a measured bottleneck (24-staff-frontend-engineer §5).
```

---

## 7. Best Practices

- Set explicit performance budgets (e.g., target LCP, bundle size ceiling
  per route) early in a project, and check against them in CI where
  possible, not only discovered in production.
- Use route-based code splitting by default in any framework that
  supports it (Next.js does this automatically per route) and add
  component-level lazy loading for heavy, conditionally-rendered UI
  (modals, rich editors, charting libraries).
- Serve images in modern formats (WebP/AVIF) at appropriately sized
  dimensions for their rendered size, not the original upload size, and
  use a framework's built-in image optimization where available.
- Load web fonts with `font-display: swap` (or an equivalent strategy)
  to avoid blocking text rendering while fonts load.
- Defer non-critical third-party scripts (analytics, marketing pixels)
  until after the main content has loaded/hydrated.

---

## 8. Anti-patterns

- **Unmeasured optimization.** Rewriting a component "to make it faster"
  based on a hunch, with no before/after measurement to confirm it
  helped (or that it was ever the bottleneck).
- **Layout-triggering animation.** Animating `width`/`height`/`top`
  instead of `transform`, causing continuous reflow during motion.
- **Unchecked dependency growth.** Adding a large date/utility/UI library
  for a single small feature without checking its bundle-size impact.
- **Render-blocking third-party scripts.** A chat widget or analytics
  script loaded synchronously in `<head>`, delaying first paint for
  functionality that isn't critical to it.
- **Dimensionless images.** `<img>` tags with no width/height/aspect
  ratio, causing content to jump as images load (poor CLS).
- **Preemptive, unmeasured memoization.** Wrapping everything in
  `useMemo`/`React.memo` without profiling, adding complexity for no
  confirmed benefit (see `24-staff-frontend-engineer` §8).

---

## 9. Checklists

- [ ] Performance-sensitive changes measured before and after (Lighthouse
      / Web Vitals / profiler)
- [ ] Heavy, conditionally-used code lazy-loaded / code-split
- [ ] Animations use transform/opacity, not layout-triggering properties
- [ ] New dependencies checked against bundle-size impact
- [ ] Images have explicit dimensions and modern-format optimization
- [ ] Non-critical third-party scripts deferred, not render-blocking

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Measurement discipline | Optimizations based on guesswork | Every change measured before and after |
| Rendering cost | Layout-triggering animations/updates | Kept low on the rendering cost ladder |
| Bundle discipline | Unchecked dependency growth | Every addition checked against budget |
| Loading strategy | Render-blocking assets/scripts | Deferred/lazy-loaded appropriately |

---

## 11. References

- web.dev / Core Web Vitals documentation — LCP, INP, CLS definitions
  and thresholds.
- `20-framer-motion` §2, `21-gsap` §5 — the animation-specific
  application of this skill's rendering-cost principles.
- `38-performance-audit` — the formal review pass applying this skill's
  standards.

---

**Next in build order:** `30-accessibility-specialist`.
