---
name: reimagine
description: Use this skill whenever an existing product — a live site, a running app, or an inherited codebase the user owns or is directly responsible for — needs to be rethought and rebuilt, not just restyled. This is an orchestration layer that sits above the rest of this plugin's routing table: it decides WHAT deserves rebuilding (via a five-lens parallel diagnosis, an explicit Keep/Rebuild/Remove triage, Chesterton's Fence before any removal, and impact-ranked prioritization); the specialist skills (design-philosophy through security-review) still decide HOW to rebuild it. Also governs pattern selection from `patterns/` for each rebuild, migration/rollout strategy as part of the design itself, before/after validation against the original, and a regression check against unrelated surfaces before anything is called done. Trigger on requests like "redesign this site," "modernize this app," "rebuild this repo," "this codebase/product feels dated, rethink it," "reimagine this" — even if the user doesn't name this skill directly. Distinct from `39-website-case-study`: that skill studies a third-party site you don't have access to, for reusable lessons; this skill rebuilds a product you actually own or are responsible for. Reimagining a template-recolored hero into a differently-recolored hero is not a reimagine — it still owes every rule the rest of this plugin enforces.
---

# Skill 49 — Reimagine

**Role modeled:** Redesign/Rebuild Lead — an orchestration layer that
sits *above* the rest of this plugin's routing table, deciding what
deserves rebuilding; it never decides how
**Consulted:** whenever the artifact being worked on already exists and
has real users, real code, and real history — not a greenfield build
**Depends on:** `34-design-review`, `35-code-review`,
`30-accessibility-specialist`, `38-performance-audit`, `46-seo` (the
five diagnosis lenses), `patterns/` (pattern selection for rebuilds)
**Feeds into:** the full normal chain per `CLAUDE.md` §1, once scope is
decided — this skill decides *what* to rebuild, *in what order*, and
*how carefully*; it never rebuilds anything itself

```
                          49-reimagine
                               │
            ┌──────────┬───────┼───────┬──────────┐
         diagnose    triage  prioritize        route
                                                    │
        ┌───────────┬────────────┬─────────────────┼──────────┬───────────┐
   landing-page   dashboard   component          forms      motion   accessibility
     -design       -design     -design                                performance
                                                                          SEO
                                                                        security
```

---

## 1. Purpose

"Reimagine" does not mean "look at this and redesign everything." It
means a controlled sequence: **audit → diagnose → preserve what works →
rebuild what fails → remove what no longer serves the product.** The
existing product is evidence, not a blank canvas and not scaffolding to
either blindly preserve or blindly discard — getting this wrong in
either direction is a real failure. Reskinning without rethinking ships
the same generic product in new colors; rewriting everything from zero
throws away load-bearing decisions nobody remembers the reason for
until they're gone.

This skill sits **above** the rest of the routing table, not beside it.
It never decides how a hero, a button, or a form should look —
`landing-page-design`, `component-design`, `forms`, and the rest still
own that. It decides *whether* a surface needs their attention at all,
in what order, and only after diagnosis and implementation have been
kept as two separate phases.

---

## 2. Philosophy

**Diagnose before you rebuild.** The current state is data. Running
this plugin's own review skills (`design-review`, `code-review`,
`accessibility-specialist`, `performance-audit`, `seo`) against what
already exists — before deciding what changes — turns "this feels
dated, redo it" into a specific, evidenced list of what's actually
broken, generic, or debt-laden versus what's simply unfamiliar because
it's a few years old. Not everything old is bad, and not everything
new is automatically better; trend-chasing a rebuild is the same
failure `design-philosophy` already names for a first build, just
aimed at something that used to work.

**Diagnosis and implementation are separate phases.** Findings get
gathered, reconciled, and triaged completely before a single line of
rebuild work starts. Beginning implementation while diagnosis is still
running means building on an incomplete picture — the undiagnosed-
rebuild failure this skill exists to prevent, arrived at anyway just
by rushing the sequence.

**Chesterton's Fence applies to code and design equally.** Don't remove
a fence until you know why it was put up. A component that looks
over-engineered might be handling an edge case discovered in
production. A hero element that looks arbitrary might be there because
analytics showed it converts. A URL structure that looks messy might be
carrying years of accumulated search ranking. The instinct to "clean
this up" needs to survive an actual check of what depends on it first.

**A live product carries migration risk a greenfield build doesn't.**
Changing a checkout flow, a primary nav, or an indexed URL isn't just a
design decision — it's a decision with existing users and existing
search equity on the other side of it. Rollout strategy (phased,
flagged, monitored) is part of the redesign, not a deployment detail
decided after the design is "done."

**New is not automatically better.** A rebuilt surface has to be
checked against the original, not assumed superior because it shipped
more recently. If a rebuild doesn't measurably or observably improve on
what it replaced — in design, UX, accessibility, performance, SEO, or
code health — that's a finding to report, not a footnote to skip.

**A reimagine still owes every rule this plugin already enforces.**
The existing product's genericism is not a lower bar just because it's
already shipped. A hero rebuilt from one recolored template into
another recolored template, a button restyled without a register
decision behind it, a background swapped from plain-blue to
plain-purple — none of that is a reimagine. It's the same failure this
plugin catches everywhere else, now laundered through a "redesign"
label.

---

## 3. Mental Models

**Diagnose Before Rebuild.** Before any redesign decision, run the
existing product through five independent lenses, dispatched in
parallel, not serially: `design-review` (the 10-category correctness
gate, plus a check against `references/anti-patterns.md`),
`code-review` (architecture/types/security/a11y, evaluated against the
actual codebase, never inferred from screenshots), `accessibility-
specialist` (an independent WCAG AA audit — never assumed covered by
the code-review lens alone), `performance-audit` (measured Core Web
Vitals and bundle cost, with measured results kept explicitly distinct
from potential risk), and `seo` (crawlability, indexed-URL equity, and
anything a future URL/IA change could put at risk). Each lens returns a
flat findings list — `surface/feature → what's wrong → severity →
violated rule → evidence` — not an essay, and not a redesign proposal.
Severity is Critical/High/Medium/Low. The output is a scored, specific
list — not a vibe — of what's actually failing versus what merely looks
unfamiliar.

**Cross-Lens Finding Reconciliation.** Independent lenses will
sometimes flag the same surface from different angles — a generic hero
(design lens) that also ships a 1.8MB unoptimized background image
(performance lens). These are two separate findings requiring two
separate fixes, kept as two entries, not merged into one inflated-
severity finding. Combine two lenses' findings into a single cross-lens
entry only when they're describing the *same underlying problem* seen
from two angles — never let overlapping findings on the same surface
artificially inflate its apparent severity.

**The Keep / Rebuild / Remove Triage.** Every existing surface, flow,
and feature gets sorted explicitly, not left implicit:
- **Keep** — purpose still holds, UX is fundamentally sound,
  implementation is healthy, accessibility and performance are
  acceptable, design is coherent. Keep does not mean "never touch it
  again" — it means the underlying solution is preserved; minor polish
  can still happen during implementation. Resist the urge to touch it
  just because a rebuild is underway elsewhere.
- **Rebuild** — the underlying purpose still holds, but the execution
  is generic, dated, inaccessible, broken, or the architecture itself
  prevents quality. The underlying purpose survives; the execution
  doesn't. Routes through this plugin's normal chain (`CLAUDE.md` §1)
  for that surface, informed by *why* the old version failed, not built
  from zero with no memory of it.
- **Remove** — used only when the feature's original purpose no longer
  applies, the user journey has changed, it creates unnecessary
  complexity, another feature supersedes it, or evidence shows it no
  longer earns its place. Never remove something merely because "I'd
  design it differently" — that's a Rebuild judgment, not a Remove one.
  Removal still passes the Chesterton's Fence check below before it's
  final.

Nothing exists in an unexamined fourth bucket ("we just didn't get to
it") — that's how a reimagine quietly ships as a partial reskin.

**Chesterton's Fence, Applied to Code and Design.** Before removing or
rewriting anything non-trivial: can you state *why* it's there? If not,
find out first — check git blame/commit history and tickets for code,
check analytics/support history/stated business reasons for design —
before assuming it's dead weight. If the reason genuinely can't be
established, don't confidently remove it: mark it "purpose unclear —
requires verification" and investigate further before removal. A fence
that turns out to guard a real edge case, a compliance requirement, or
a proven conversion lift moves to Keep, not Remove, once its reason is
understood.

**Preserve Equity, Rebuild Everything Else.** Three categories of
existing equity deserve a deliberate decision before they're touched,
not an accidental one: **SEO** (indexed URLs, metadata, backlink
targets — changing a URL structure without redirects is a real, often
irreversible ranking loss, see `46-seo`), **brand recognition**
(elements users already associate with the product — a logo mark, a
signature color, a named feature), and **critical muscle memory**
(login, checkout, primary navigation landmarks — flows used often
enough that even a *better* redesign carries real short-term confusion
cost). None of these are permanently off-limits — but changing one
needs a stated reason and a mitigation (redirects, a changelog/
in-product callout, a phased rollout), not a silent swap.

**Migration Is Part of the Design, Not an Afterthought.** Decide
rollout strategy alongside the redesign itself — incremental, parallel,
replacement, migration, or hybrid — the choice depends on how
conversion-critical or equity-carrying the surface is (Decision Tree
6.2), not on which is more convenient to ship. For conversion-critical
or SEO-carrying surfaces, never replace the existing implementation
blindly: URL continuity, redirects, metadata continuity, analytics
continuity, conversion tracking, a rollback plan, and feature flags
(where appropriate) all get decided before implementation starts.

**Rebuild Prioritization Is Not Chronological.** Once triage produces a
list of Rebuild items, they don't get worked in discovery order or all
at once. Rank by impact — conversion impact, user impact, accessibility
severity, security severity, performance impact, SEO impact, technical
dependency, implementation complexity, in that order — then bucket into
P0 (must change before release) through P3 (polish). See Decision Tree
6.4. Work one tier to completion — through review and before/after
validation — before starting the next.

**Pattern Selection Answers "Why This Product," Not "Which Pattern
Scores Highest."** For every Rebuild surface, check `patterns/` for an
existing, register-tagged example before designing from scratch — the
same discipline `09-component-design` already applies to buttons.
Selecting a pattern is not picking the most visually striking option
available; it has to fit this product's context, register, audience,
interaction model, information density, and implementation constraints.
A pattern that doesn't answer "why does this fit *this* product" isn't
a fit, however well it scored elsewhere. Never fabricate a pattern
source — every pattern used gets cited to where it actually came from.

**Before/After Validation Closes the Loop.** A rebuild isn't done when
it ships — it's done when the new version is checked against the
original: is the design actually more coherent, is the user's task
easier, are known accessibility issues resolved, did performance
improve or regress (measured, not assumed), was search visibility
preserved, is the implementation healthier, does the surface still
serve its original purpose. "New = better" is an assumption to verify,
never a conclusion to state without checking.

**Regression Is the Safety Net a Reimagine Owes the Rest of the
Product.** A rebuild of one surface must not silently break something
unrelated. Before the work is called done: existing routes, navigation,
forms, authentication, billing, analytics, indexed SEO URLs and
redirects, responsive behavior, accessibility, performance, and any
shared component the rebuilt surface touches all get checked. A
reimagination that fixes the hero and quietly breaks checkout has not
succeeded.

---

## 4. Principles

1. **Diagnose with five independent lenses before deciding what to
   rebuild** — evidence, not a first impression, drives the scope.
2. **Diagnosis completes before implementation starts** — the two
   phases never overlap.
3. **Every existing surface/feature gets an explicit Keep/Rebuild/
   Remove decision** — nothing silently carried over, nothing silently
   cut, nothing left in an undecided fourth bucket.
4. **Chesterton's Fence is checked before every removal**, for code and
   design alike — understand why something exists before deciding it
   shouldn't; mark "purpose unclear" rather than guess.
5. **Rebuild items are prioritized by impact** (conversion, user,
   accessibility, security, performance, SEO, dependency, complexity),
   not by discovery order, and worked tier by tier.
6. **Migration/rollout strategy is decided with the redesign**, not
   after it, scaled to how much equity or conversion risk is on the
   line.
7. **A reimagine still owes every rule this plugin already enforces**
   — inheriting the old genericism isn't cheaper, it's the same failure
   with extra steps. Every Rebuild surface checks `patterns/` first,
   and any pattern used must state why it fits this specific product.
8. **A rebuild is validated against its original and checked for
   regressions** in unrelated surfaces before it's called done — never
   assume new means better.

---

## 5. Rules

- Never start rebuilding before running all five diagnosis lenses
  (`design-review`, `code-review`, `accessibility-specialist`,
  `performance-audit`, `seo`) against the current state.
- Never let diagnosis and implementation overlap — implementation
  starts only after findings are reconciled and triaged.
- Never leave an existing surface or feature in an undecided fourth
  bucket — every one gets Keep, Rebuild, or Remove, stated explicitly.
- Never flag something as an anti-pattern merely because it differs
  from personal preference — every design-lens finding needs evidence.
- Never infer code quality from screenshots — the code lens audits the
  actual codebase.
- Never assume the code-review lens's accessibility observations are
  sufficient — accessibility gets its own independent audit against
  WCAG AA.
- Never report an unmeasured performance number as fact — distinguish
  measured results from potential risk explicitly.
- Never remove or rewrite non-trivial code or design without checking
  why it exists first (commit history, tickets, analytics, a stated
  business reason) — mark "purpose unclear, requires verification"
  rather than guess.
- Never remove something merely because "I'd design it differently" —
  that's a Rebuild decision, not a Remove one.
- Never change an indexed URL structure without a redirect plan
  (`46-seo`), or a conversion-critical flow without a rollout/monitoring
  plan (Decision Tree 6.2).
- Never accept the current implementation's genericism as the new
  baseline just because it's already there — a recolored hero rebuilt
  into a differently-recolored hero is not a reimagine.
- Never select a pattern for a rebuild because it's the most visually
  interesting option in the library — it has to be justified against
  this product's context, register, and constraints. Never fabricate a
  pattern source.
- Never silently rebuild a surface triaged Keep, and never expand scope
  mid-implementation — if new information suggests a Keep/Rebuild/
  Remove decision was wrong, stop and formally revise the triage before
  continuing.
- Never call a rebuild done without before/after validation and a
  regression check against unrelated surfaces.
- Never treat "reimagine" as a shortcut around the normal skill routing
  (`CLAUDE.md` §1) — the current product is context for the rebuild
  decision, not a substitute for design-philosophy through the rest of
  the chain.

---

## 6. Decision Trees

### 6.1 "Keep, Rebuild, or Remove?"
```
For this specific existing surface/feature — does the diagnosis
(§3) show it working, accessible, performant, and matching (or
trivially tunable to) the intended register?
├─ Yes → Keep. Resist touching it just because other surfaces are
│  being rebuilt.
└─ No, something's actually wrong (generic, inaccessible, dated,
   broken, or architecture prevents quality) — does the underlying
   purpose still hold?
   ├─ Yes → Rebuild, routed through the normal chain (CLAUDE.md §1),
   │  informed by why the old version failed.
   └─ No — evidence (usage data, a stated reason, or a Chesterton's
      Fence check confirming zero dependents) shows the purpose itself
      no longer applies → Remove. If the reason can't be established,
      mark "purpose unclear — requires verification" instead of
      guessing.
```

### 6.2 "Big-bang replacement, or phased/flagged rollout?"
```
Is this surface conversion-critical (checkout, signup, primary
pricing) or does it carry real SEO/brand equity risk if changed
abruptly?
├─ Yes → Phased: feature-flagged rollout, monitored metrics, or an
│  A/B test before full replacement. Confirm URL continuity, redirects,
│  metadata continuity, analytics/conversion-tracking continuity, and a
│  rollback plan before implementation starts (46-seo for the redirect
│  plan specifically).
└─ No — low-risk, internal-only, or pre-launch context → Big-bang
   replacement is fine; the migration overhead isn't worth it here.
```

### 6.3 "Full rewrite or incremental refactor, for this codebase?"
```
Does the existing architecture's *shape* (layer boundaries, state
placement, folder structure per 24-staff-frontend-engineer) still
hold, even if individual components/styles need rebuilding?
├─ Yes → Incremental refactor — rebuild surface-by-surface within the
│  existing architecture; lower risk, ships value continuously.
└─ No, the architecture itself is the problem (tangled boundaries,
   no real state ownership, unsalvageable coupling) → A scoped
   rewrite is justified — but still staged (Decision Tree 6.2), never
   a single big-bang cutover on a product with real users.
```

### 6.4 "How do I prioritize multiple Rebuild items?"
```
Rank every Rebuild item by, in order: conversion impact → user impact
→ accessibility severity → security severity → performance impact →
SEO impact → technical dependency → implementation complexity.

Bucket the ranked list:
├─ Must change before release → P0
├─ Major product/UX impact → P1
├─ Meaningful improvement → P2
└─ Polish → P3

Work P0 to completion (through review and before/after validation,
§7/§10) before starting P1 — don't rebuild everything simultaneously.
```

---

## 7. Best Practices

- Run the five diagnosis lenses (§3) as an explicit first phase with
  its own written output — a scored list of what's broken, generic, or
  debt-laden — before any redesign conversation starts, the same way
  `website-case-study` separates observation from judgment.
- When two lenses flag the same surface for different underlying
  reasons, record both findings and note the overlap explicitly — don't
  let it read as double the severity (§3's Cross-Lens Reconciliation).
- Write the Keep/Rebuild/Remove triage down as a real artifact (a
  table: surface → findings → purpose → decision → reason), not an
  implicit understanding in one person's head — it's the thing future
  reviewers check the rebuild against.
- For anything landing in Remove, search commit history/tickets/
  analytics for evidence *before* finalizing — a five-minute check beats
  discovering the removed thing was load-bearing after launch.
- Write the Rebuild Priority list (P0–P3) as a real, ranked artifact
  before implementation starts, not an implicit sense of "what feels
  most important."
- For every Rebuild surface, search `patterns/` before designing from
  scratch, and state in one sentence why the selected pattern (or the
  decision not to reuse one) fits this specific product.
- Treat the rebuilt surfaces exactly as a greenfield build for the
  purpose of routing — a rebuilt hero still owes `landing-page-design`'s
  Hero Anatomy table, a rebuilt button still owes `component-design`'s
  Button Personality model, in full, not a lighter version because "it
  already existed before."
- For SEO-carrying surfaces, map old URL → new URL and confirm redirects
  before the old routes are ever removed from production.

---

## 8. Anti-patterns

- **The reskin masquerading as a reimagine.** New colors, new fonts, same
  generic hero/nav/footer/pricing/button/background structure —
  cosmetic change with none of the underlying rethink.
- **The undiagnosed rebuild.** Deciding what to redo from a first
  impression ("this looks dated") instead of running the actual review
  lenses first — ends up rebuilding things that were fine and missing
  things that weren't.
- **The silent fourth bucket.** Surfaces quietly left neither explicitly
  kept nor explicitly rebuilt — they just don't get touched, and nobody
  decided that on purpose.
- **The fence torn down blind.** Removing a weird-looking component or
  an oddly-placed design element without checking why it was there,
  discovering the reason only after something breaks in production or a
  conversion metric drops.
- **New-equals-better.** Shipping a rebuild without checking it against
  the original across design/UX/accessibility/performance/SEO/code —
  assuming a more recent build is automatically an improvement.
- **Scope creep mid-implementation.** Quietly expanding a Rebuild task
  to cover adjacent surfaces that were triaged Keep, without stopping to
  formally revise the triage.
- **The highest-scoring pattern, wrong product.** Picking a pattern from
  the library because it's visually impressive rather than because it
  fits this product's register and constraints.
- **Unmeasured performance claims.** Reporting a Core Web Vital or
  bundle-size number as fact when it was estimated, not measured.
- **The big-bang cutover on a live, conversion-critical flow.** Replacing
  checkout or signup in one irreversible deploy with no flag, no
  monitoring, and no rollback plan.
- **The silently broken URL structure.** Changing indexed page paths as
  part of a "clean redesign" with no redirect plan, quietly forfeiting
  accumulated search ranking.

---

## 9. Examples

**Weak (reskin, not reimagine):**
> We're modernizing the site — new color palette, new font, refreshed
> icons.

**Strong (actual reimagine, diagnosis-driven):**
> `design-review` flagged the pricing table as a generic three-card
> template with an unearned "Most Popular" badge (`landing-page-design`
> §3's Pricing Anatomy anti-pattern); `performance-audit` flagged the
> hero's unoptimized background video costing 2.1s of LCP;
> `accessibility-specialist` flagged the nav's icon-only mobile menu
> with no accessible label. Triage: pricing table → Rebuild (purpose
> holds, execution doesn't); hero video → Rebuild as a compositor-only
> animated background per `art-director`'s Background Decision Stack;
> nav → Rebuild with a labeled control; the actual product-description
> copy block below the fold → Keep, it tested well and isn't part of
> the diagnosis's findings. URL structure unchanged; redirects mapped
> for the two pages whose slugs are changing.

**Cross-lens findings, kept separate (different fixes):**
```
Hero → generic visual structure → High → design-review anti-pattern → Design agent
Hero → 1.8MB unoptimized background asset → High → performance budget violation → Performance agent
```
Both findings target the hero, but they require different fixes (a
structural/visual rebuild vs. an asset-optimization fix) — kept as two
entries, not merged into one inflated-severity finding.

**Cross-lens findings, combined (same underlying problem):**
```
Hero → generic structure + oversized asset → High → design + performance → Design Agent + Performance Agent
```
Used only when both lenses are pointing at the same root cause, not
just the same surface.

---

## 10. Checklists

- [ ] Scope established once, shared with every diagnosis lens — not
      independently redefined per lens
- [ ] Five diagnosis lenses (design, code, accessibility, performance,
      SEO) run independently, not serially
- [ ] Findings reconciled — duplicates merged only where they share a
      root cause, not just a surface
- [ ] Every surface/feature has exactly one decision: Keep, Rebuild, or
      Remove, written down
- [ ] Chesterton's Fence check completed before every Remove
- [ ] Rebuild items ranked and bucketed P0–P3 by impact (Decision Tree
      6.4)
- [ ] Rollout strategy selected (incremental/parallel/replacement/
      migration/hybrid) per Decision Tree 6.2, with URL/redirect/
      analytics/rollback continuity addressed for conversion- or
      SEO-critical surfaces
- [ ] Every Rebuild surface routed through its full normal skill chain
      (`CLAUDE.md` §1) — no shortcut, no lighter bar for having existed
      before
- [ ] Pattern sources checked in `patterns/` and justified for fit, not
      auto-selected by visual appeal; no fabricated sources
- [ ] Implementation limited to the current priority tier — no silent
      scope expansion into surfaces triaged Keep
- [ ] Post-implementation review run: `design-review`, `code-review`,
      `accessibility-specialist`, `performance-audit`, `seo`,
      `security-review` where applicable, `awwwards-judge` for
      marketing surfaces
- [ ] Before/after validation performed — design, UX, accessibility,
      performance, SEO, code, and original purpose all explicitly
      checked, not assumed improved
- [ ] Regression check completed against unrelated routes, navigation,
      forms, auth, billing, analytics, redirects, responsive behavior,
      accessibility, performance, and shared components

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Diagnosis rigor | Rebuild scope decided from a first impression | Scoped from five independent review lenses, specific and evidenced |
| Triage completeness | Surfaces left in an undecided fourth bucket | Every surface explicitly Keep/Rebuild/Remove, written down |
| Fence discipline | Removed/rewrote without checking why it existed | Chesterton's Fence check done before every removal |
| Prioritization discipline | Rebuilt in discovery order or all at once | Ranked P0–P3 by impact, worked tier by tier |
| Rebuild rigor | Rebuilt surfaces get a lighter bar "because they already existed" | Rebuilt surfaces owe the full normal chain, same as greenfield |
| Pattern fit | Highest-rated/most striking pattern picked regardless of fit | Every pattern selection justified against this product's context |
| Migration care | Big-bang cutover on a conversion-critical or SEO-carrying surface | Rollout strategy matched to actual risk, redirects mapped |
| Before/after rigor | New assumed better, no validation | Explicitly checked against the original across every dimension |
| Regression safety | Unrelated surfaces broken silently | Full regression check before calling the work done |

---

## 12. References

- `39-website-case-study` — the counterpart skill for a site you don't
  own or can't rebuild; this skill's the one for a product you do.
- `34-design-review`, `35-code-review`, `30-accessibility-specialist`,
  `38-performance-audit`, `46-seo` — the five diagnosis lenses this
  skill's Phase 1 runs before any rebuild decision.
- `24-staff-frontend-engineer` — the architecture-shape judgment call
  behind Decision Tree 6.3's rewrite-vs-refactor branch.
- `patterns/` — the pattern library every Rebuild surface checks before
  designing from scratch, per `09-component-design`'s own discipline
  for buttons.
- `44-product-psychology`'s Trust Ledger — the mechanism behind why
  changing a critical flow carries real short-term cost even when the
  new version is genuinely better.
- `CLAUDE.md` §1 — the full routing table a rebuilt surface is routed
  through once the triage decides it needs one.

---

**Research-adjacent skill** — standalone, independent of build order,
sits above the rest of the routing table: it decides what deserves
rebuilding and in what order; the specialist skills decide how.
