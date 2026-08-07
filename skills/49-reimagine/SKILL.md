---
name: reimagine
description: Use this skill whenever an existing product — a live site, a running app, or an inherited codebase the user owns or is directly responsible for — needs to be rethought and rebuilt, not just restyled. Governs the Diagnose-Before-Rebuild sequence (audit the current state with this plugin's own review skills before deciding anything), the Keep/Rebuild/Remove triage applied explicitly to every existing surface and feature, Chesterton's Fence for both code and design (don't remove what you don't understand yet), and migration/rollout strategy as part of the design itself, not an afterthought. Trigger on requests like "redesign this site," "modernize this app," "rebuild this repo," "this codebase/product feels dated, rethink it," "reimagine this" — even if the user doesn't name this skill directly. Distinct from `39-website-case-study`: that skill studies a third-party site you don't have access to, for reusable lessons; this skill rebuilds a product you actually own or are responsible for. Reimagining a template-recolored hero into a differently-recolored hero is not a reimagine — it still owes every rule the rest of this plugin enforces.
---

# Skill 49 — Reimagine

**Role modeled:** Redesign/Rebuild Lead — the person accountable for
taking an existing, live product through a full rethink without
breaking what it already has going for it
**Consulted:** whenever the artifact being worked on already exists and
has real users, real code, and real history — not a greenfield build
**Depends on:** `34-design-review`, `35-code-review`,
`30-accessibility-specialist`, `38-performance-audit`, `46-seo` (the
diagnosis lenses), then the full normal chain per `CLAUDE.md` §1 once
the rebuild scope is decided (`01-design-philosophy` onward)
**Feeds into:** whichever design/engineering chain the diagnosis routes
into — this skill decides *what* to rebuild and *how carefully*, not a
replacement for the chain that actually rebuilds it

---

## 1. Purpose

An existing product is not a blank canvas. It has working code someone
depends on, URLs search engines have indexed, a brand users already
recognize, and flows users have built muscle memory for. "Reimagine"
means rethinking the product from first principles — the same rigor
this plugin applies to a greenfield build — while treating everything
already in production as *evidence to evaluate*, not scaffolding to
either blindly preserve or blindly discard. Getting this wrong in
either direction is a real failure: reskinning without rethinking ships
the same generic product in new colors; rewriting everything from zero
throws away load-bearing decisions nobody remembers the reason for
until they're gone.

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
existing product through this plugin's own review lenses: `design-review`
(the 10-category correctness gate), `code-review` (architecture/types/
security/a11y), `accessibility-specialist` (WCAG AA floor),
`performance-audit` (measured Core Web Vitals), and `seo` (crawlability,
indexed-page equity). The output is a scored, specific list — not a
vibe — of what's actually failing versus what merely looks unfamiliar.

**The Keep / Rebuild / Remove Triage.** Every existing surface, flow,
and feature gets sorted explicitly, not left implicit:
- **Keep** — works, matches (or can trivially be tuned to match) the
  intended register, no real debt. Resist the urge to touch it just
  because a rebuild is underway elsewhere.
- **Rebuild** — the underlying purpose still holds, but the execution
  is generic, dated, inaccessible, or genuinely broken. Routes through
  this plugin's normal chain (`CLAUDE.md` §1) for that surface, informed
  by *why* the old version failed, not built from zero with no memory
  of it.
- **Remove** — the diagnosis (usage data, a stated business reason, or
  evidence nothing depends on it) shows this no longer serves a real
  purpose. Removal still passes the Chesterton's Fence check below
  before it's final.

Nothing exists in an unexamined fourth bucket ("we just didn't get to
it") — that's how a reimagine quietly ships as a partial reskin.

**Chesterton's Fence, Applied to Code and Design.** Before removing or
rewriting anything non-trivial: can you state *why* it's there? If not,
find out first — check git blame/commit history and tickets for code,
check analytics/support history/stated business reasons for design —
before assuming it's dead weight. A fence that turns out to guard a
real edge case, a compliance requirement, or a proven conversion lift
should move to Keep, not Remove, once its reason is understood.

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
rollout strategy alongside the redesign itself: big-bang replacement,
a feature-flagged phased rollout, or an A/B test — the choice depends
on how conversion-critical or equity-carrying the surface is (Decision
Tree 6.2), not on which is more convenient to ship.

---

## 4. Principles

1. **Diagnose with this plugin's own review skills before deciding what
   to rebuild** — evidence, not a vibe, drives the scope.
2. **Every existing surface/feature gets an explicit Keep/Rebuild/Remove
   decision** — nothing silently carried over, nothing silently cut.
3. **A reimagine still owes every rule the rest of this plugin
   enforces** — inheriting the old genericism isn't cheaper, it's the
   same failure with extra steps.
4. **Chesterton's Fence is checked before removal**, for code and
   design alike — understand why something exists before deciding it
   shouldn't.
5. **Migration/rollout strategy is decided with the redesign**, not
   after it, scaled to how much equity or conversion risk is on the
   line.
6. **SEO, brand recognition, and critical user muscle memory are
   preserved by default** — changed only with a stated reason and a
   mitigation.

---

## 5. Rules

- Never start rebuilding before running the diagnosis (`design-review`,
  `code-review`, `accessibility-specialist`, `performance-audit`, `seo`)
  against the current state.
- Never leave an existing surface or feature in an undecided fourth
  bucket — every one gets Keep, Rebuild, or Remove, stated explicitly.
- Never remove or rewrite non-trivial code or design without checking
  why it exists first (commit history, tickets, analytics, a stated
  business reason).
- Never change an indexed URL structure without a redirect plan
  (`46-seo`), or a conversion-critical flow without a rollout/monitoring
  plan (Decision Tree 6.2).
- Never accept the current implementation's genericism as the new
  baseline just because it's already there — a recolored hero rebuilt
  into a differently-recolored hero is not a reimagine.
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
   broken) — does the underlying purpose still hold?
   ├─ Yes → Rebuild, routed through the normal chain (CLAUDE.md §1),
   │  informed by why the old version failed.
   └─ No, evidence (usage data, a stated reason, or confirmed zero
      dependents after the Chesterton's Fence check) shows the purpose
      itself no longer applies → Remove.
```

### 6.2 "Big-bang replacement, or phased/flagged rollout?"
```
Is this surface conversion-critical (checkout, signup, primary
pricing) or does it carry real SEO/brand equity risk if changed
abruptly?
├─ Yes → Phased: feature-flagged rollout, monitored metrics, or an
│  A/B test before full replacement. Redirect plan in place before
│  any URL changes go live (46-seo).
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

---

## 7. Best Practices

- Run the diagnosis lenses (§3) as an explicit first phase with its own
  written output — a scored list of what's broken, generic, or debt-
  laden — before any redesign conversation starts, the same way
  `website-case-study` separates observation from judgment.
- Write the Keep/Rebuild/Remove triage down as a real artifact (a table:
  surface → bucket → reason), not an implicit understanding in one
  person's head — it's the thing future reviewers check the rebuild
  against.
- For anything landing in Remove, search commit history/tickets/
  analytics for evidence *before* finalizing — a five-minute check beats
  discovering the removed thing was load-bearing after launch.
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

---

## 10. Checklists

- [ ] Diagnosis run (`design-review`, `code-review`,
      `accessibility-specialist`, `performance-audit`, `seo`) before any
      rebuild decision
- [ ] Every existing surface/feature has an explicit Keep/Rebuild/Remove
      decision, written down
- [ ] Chesterton's Fence check done for everything landing in Remove
- [ ] Rebuilt surfaces routed through the full normal chain
      (`CLAUDE.md` §1) — no lighter bar because it already existed
- [ ] SEO-carrying URLs mapped with a redirect plan before old routes
      are removed
- [ ] Rollout strategy (big-bang vs. phased/flagged) decided per
      Decision Tree 6.2, matched to conversion/equity risk
- [ ] Brand-recognition elements and critical muscle-memory flows
      changed only with a stated reason and mitigation

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Diagnosis rigor | Rebuild scope decided from a first impression | Scoped from this plugin's own review lenses, specific and evidenced |
| Triage completeness | Surfaces left in an undecided fourth bucket | Every surface explicitly Keep/Rebuild/Remove, written down |
| Fence discipline | Removed/rewrote without checking why it existed | Chesterton's Fence check done before every removal |
| Rebuild rigor | Rebuilt surfaces get a lighter bar "because they already existed" | Rebuilt surfaces owe the full normal chain, same as greenfield |
| Migration care | Big-bang cutover on a conversion-critical or SEO-carrying surface | Rollout strategy matched to actual risk, redirects mapped |

---

## 12. References

- `39-website-case-study` — the counterpart skill for a site you don't
  own or can't rebuild; this skill's the one for a product you do.
- `34-design-review`, `35-code-review`, `30-accessibility-specialist`,
  `38-performance-audit`, `46-seo` — the diagnosis lenses this skill's
  Phase 1 runs before any rebuild decision.
- `24-staff-frontend-engineer` — the architecture-shape judgment call
  behind Decision Tree 6.3's rewrite-vs-refactor branch.
- `44-product-psychology`'s Trust Ledger — the mechanism behind why
  changing a critical flow carries real short-term cost even when the
  new version is genuinely better.
- `CLAUDE.md` §1 — the full routing table a rebuilt surface is routed
  through once the triage decides it needs one.

---

**Research-adjacent skill** — standalone, independent of build order,
applied whenever the artifact already exists and has real users behind
it.
