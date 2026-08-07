---
description: Runs `49-reimagine`'s Diagnose-Before-Rebuild phase with its five review lenses (design, code, accessibility, performance, SEO) parallelized across independent agents instead of one long serial pass, reconciles the findings, and produces the Keep/Rebuild/Remove triage before any rebuild work starts. For a small existing product, running the skill directly in one pass is simpler and sufficient.
argument-hint: [path or URL of the existing product to reimagine]
---

# Reimagine (Parallel Diagnosis → Triage)

`49-reimagine` is a controlled sequence, not "look at this and redesign
everything": diagnose → reconcile → triage → prioritize → route to the
normal skill chain → implement → review → validate. This command covers
the first two phases — the five diagnosis lenses don't depend on each
other's findings, so — same reasoning as `/review-branch` and
`/case-study` — they parallelize cleanly instead of running one long
serial pass. **Diagnosis and implementation are separate phases: do not
begin any rebuild work while diagnosis is still running or before the
triage below is complete.**

## Phase 1 — Scope, once, shared

Establish scope before dispatching anything, and never let an
individual diagnosis agent redefine it independently:

- Repository/site path and product name
- Surfaces, pages, and flows in scope
- Current register, if already documented (`design-philosophy` §3) —
  otherwise mark it "unknown, infer during diagnosis"
- Existing design system, framework, architecture, and any known
  constraints

Write this down as the shared **Reimagine Scope** and pass it verbatim
to every agent in Phase 2 — none of them should independently
rediscover what's in or out of scope.

## Phase 2 — Dispatch the five diagnosis lenses in parallel

Dispatch 5 `general-purpose` agents concurrently. Every agent receives:
(a) the full text of `49-reimagine/SKILL.md` §2–3, so it shares the
Diagnose-Before-Rebuild philosophy and the Keep/Rebuild/Remove framing
its findings feed into; (b) the full text of its one assigned skill;
(c) the shared scope from Phase 1; (d) an explicit instruction to
**diagnose, not redesign** — no essays, no redesign proposals, no
rewriting the product; and (e) the required output format: a flat list,

```text
surface/feature → what's wrong → severity → violated rule → evidence
```

with severity one of Critical / High / Medium / Low.

- **Agent A — Design** (`34-design-review`): the full 10-category rubric
  against every in-scope surface, explicitly including hero, navigation,
  footer, pricing, buttons, backgrounds, cursor interactions, and
  motion. Flag patterns matching `references/anti-patterns.md`, with
  evidence — never flag something merely because it differs from
  personal preference.
- **Agent B — Code** (`35-code-review`): architecture, component
  boundaries, duplication, types, state management, security,
  accessibility *implementation*, maintainability, performance risks —
  evaluated against the actual codebase, never inferred from
  screenshots.
- **Agent C — Accessibility** (`30-accessibility-specialist`): an
  independent audit against WCAG AA directly — semantic structure,
  keyboard navigation, focus, contrast, forms, labels, accessible
  names, headings, landmarks, motion, touch targets, screen readers,
  error handling. Independent of Agent B; never assume the code lens's
  accessibility observations are sufficient on their own.
- **Agent D — Performance** (`38-performance-audit`): Core Web Vitals,
  bundle size, JS/image/font cost, network requests, rendering, layout
  shifts, animation cost, third-party scripts, caching. Measure where
  possible, and explicitly distinguish **measured** results from
  **potential risk** — never report an unmeasured number as fact.
- **Agent E — SEO** (`46-seo`): crawlability, metadata, canonical URLs,
  sitemap, robots, indexability, structured data, headings, internal
  links, content discoverability, indexed URL structure. Flag anything
  a future URL or IA change could put at risk.

## Phase 3 — Reconcile into the triage

Merge the five agents' findings per `49-reimagine`'s Cross-Lens Finding
Reconciliation model (§3): deduplicate only where two lenses point at
the *same underlying problem* (combine into one cross-lens entry,
citing both agents); keep findings separate when they target the same
surface but require different fixes (e.g. a generic hero structure
from the Design agent and an oversized hero asset from the Performance
agent stay as two entries).

For every existing surface/feature, run the reconciled findings through
`49-reimagine` Decision Tree 6.1 and produce one row per surface:

| Surface / Feature | Findings | Purpose | Decision | Reason |
|---|---|---|---|---|

Every row must resolve to exactly **Keep**, **Rebuild**, or **Remove** —
nothing left in an undecided fourth bucket. Anything trending toward
Remove gets a Chesterton's Fence check first (§3): if the reason the
surface exists can't be established, mark it "purpose unclear —
requires verification" instead of removing it.

## Handoff

The triage table is the deliverable of this command. From here, follow
`49-reimagine` directly for the remaining phases: rank and bucket every
Rebuild item P0–P3 (Decision Tree 6.4), select a rollout strategy
(Decision Tree 6.2), check `patterns/` before designing each rebuild
from scratch, route each Rebuild surface through its normal skill chain
(`CLAUDE.md` §1) exactly as a greenfield surface, and close with
before/after validation and a regression check (§10) before calling any
of it done.
