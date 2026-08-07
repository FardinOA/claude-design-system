---
description: Runs `49-reimagine`'s Diagnose-Before-Rebuild phase with its five review lenses (design, code, accessibility, performance, SEO) parallelized across independent agents instead of one long serial pass, then reconciles the findings into a Keep/Rebuild/Remove triage before any rebuild work starts. For a small existing product, running the skill directly in one pass is simpler and sufficient.
argument-hint: [path or URL of the existing product to reimagine]
---

# Reimagine (Parallel Diagnosis)

`49-reimagine` opens with a diagnosis phase — auditing the existing
product against this plugin's own review skills before deciding what
to rebuild. The five lenses (design, code, accessibility, performance,
SEO) don't depend on each other's findings, so — same reasoning as
`/review-branch` and `/case-study` — they parallelize cleanly instead of
running one long serial pass.

## 1. Scope, once, shared

Before dispatching anything, establish what's actually being
reimagined: the repo/site path, which surfaces are in scope (the whole
product, or specific pages/flows), and the product's current register
if already documented (`design-philosophy` §3) or "unknown, infer it."
This context goes to every dispatched agent — none of them independently
re-discovers the product's scope.

## 2. Dispatch the five diagnosis lenses in parallel

Dispatch 5 `general-purpose` agents concurrently, each given: (a) the
full text of `49-reimagine/SKILL.md` §2-3 so every agent shares the
Diagnose-Before-Rebuild philosophy and the Keep/Rebuild/Remove framing
its findings feed into, (b) the full text of its one assigned lens
skill, (c) the shared scope from step 1, and (d) an instruction to
return findings as a flat list: `surface/feature → what's wrong →
severity → which skill rule it violates` — not a full report in that
skill's own format.

- **Agent A — Design**: `34-design-review`'s full 10-category rubric
  against every in-scope surface (also flag any hero/nav/footer/
  pricing/button/background/cursor pattern matching an anti-pattern this
  plugin already documents in `references/anti-patterns.md`)
- **Agent B — Code**: `35-code-review`'s architecture/types/security/
  a11y gate against the existing codebase
- **Agent C — Accessibility**: `30-accessibility-specialist`'s WCAG AA
  floor, checked directly (not just as a code-review subset)
- **Agent D — Performance**: `38-performance-audit`'s measured Core Web
  Vitals and bundle-budget checks
- **Agent E — SEO**: `46-seo`'s crawlability/metadata/indexed-URL checks
  — flag anything a later URL-structure change would put at risk

## 3. Reconcile into the Keep/Rebuild/Remove triage

Merge the five agents' findings into one list, deduplicated where
multiple lenses flag the same surface (e.g., a hero that's both a
design-review anti-pattern and a performance-budget violation). For
each existing surface/feature, run it through `49-reimagine` Decision
Tree 6.1: no findings against it → **Keep**; findings show the purpose
holds but execution is broken/generic/inaccessible → **Rebuild**;
findings plus a Chesterton's Fence check show the purpose itself no
longer applies → **Remove**. Every surface gets one of these three,
written down — nothing left undecided.

## 4. Hand off to the normal chain

For everything triaged **Rebuild**, route it through `CLAUDE.md` §1's
normal routing table exactly as a greenfield surface — a rebuilt hero
still owes the full landing-page-design chain, a rebuilt button still
owes the full component-design chain. Decide rollout strategy per
`49-reimagine` Decision Tree 6.2 before implementation starts on any
conversion-critical or SEO-carrying surface.
