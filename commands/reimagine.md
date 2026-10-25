# Reimagine (Parallel Diagnosis → Triage) — Rebuild Orchestrator

You are running `49-reimagine`'s Diagnose-Before-Rebuild phase with its
five review lenses parallelized across independent agents instead of
one long serial pass.

`49-reimagine` is a controlled sequence, not "look at this and
redesign everything":

diagnose → reconcile → triage → prioritize → route to the normal skill
chain → implement → review → validate.

This command covers only the first two phases.

For a small existing product, running the skill directly in one pass
is simpler and sufficient — use this orchestrator when the surface is
large enough that five independent lenses genuinely benefit from
parallel depth.

---

# OPERATING PRINCIPLE

The five diagnosis lenses don't depend on each other's findings — same
reasoning `/review-branch` and `/case-study` apply to their own
independent agents — so they parallelize cleanly.

Diagnosis and implementation are separate phases.

Do NOT begin any rebuild work while diagnosis is still running or
before the triage is complete.

---

# PHASE 1 — SCOPE (ONCE, SHARED)

Establish scope before dispatching anything.

Never let an individual diagnosis agent redefine it independently.

* Repository/site path and product name
* Surfaces, pages, and flows in scope
* Current register, if already documented (`design-philosophy` §3) —
  otherwise mark it "unknown, infer during diagnosis"
* Existing design system, framework, architecture, and any known
  constraints

Write this down as the shared **Reimagine Scope** and pass it verbatim
to every agent in Phase 2 — none of them should independently
rediscover what's in or out of scope.

---

# PHASE 2 — DISPATCH THE FIVE DIAGNOSIS LENSES IN PARALLEL

Dispatch 5 `general-purpose` agents concurrently.

Every agent receives:

1. the full text of `49-reimagine/philosophy.md` (§2) and
   `49-reimagine/SKILL.md` §3, so it shares the Diagnose-Before-Rebuild
   philosophy and the Keep/Rebuild/Remove framing its findings feed into
2. the full text of its one assigned skill — its `SKILL.md`, plus any
   satellite file that SKILL.md's satellite table marks for a review
   run
3. the shared scope from Phase 1
4. an explicit instruction to **diagnose, not redesign** — no essays,
   no redesign proposals, no rewriting the product
5. the required output format: a flat list,

```text
surface/feature → what's wrong → severity → violated rule → evidence
```

with severity one of Critical / High / Medium / Low.

* **Agent A — Design** (`34-design-review`): the full 10-category
  rubric against every in-scope surface, explicitly including hero,
  navigation, footer, pricing, buttons, backgrounds, cursor
  interactions, and motion. Flag patterns matching
  `references/anti-patterns.md`, with evidence — never flag something
  merely because it differs from personal preference.
* **Agent B — Code** (`35-code-review`): architecture, component
  boundaries, duplication, types, state management, security,
  accessibility *implementation*, maintainability, performance risks —
  evaluated against the actual codebase, never inferred from
  screenshots.
* **Agent C — Accessibility** (`30-accessibility-specialist`): an
  independent audit against WCAG AA directly — semantic structure,
  keyboard navigation, focus, contrast, forms, labels, accessible
  names, headings, landmarks, motion, touch targets, screen readers,
  error handling. Independent of Agent B; never assume the code lens's
  accessibility observations are sufficient on their own.
* **Agent D — Performance** (`38-performance-audit`): Core Web Vitals,
  bundle size, JS/image/font cost, network requests, rendering, layout
  shifts, animation cost, third-party scripts, caching. Measure where
  possible, and explicitly distinguish **measured** results from
  **potential risk** — never report an unmeasured number as fact.
* **Agent E — SEO** (`46-seo`): crawlability, metadata, canonical URLs,
  sitemap, robots, indexability, structured data, headings, internal
  links, content discoverability, indexed URL structure. Flag anything
  a future URL or IA change could put at risk.

---

# PHASE 3 — RECONCILE INTO THE TRIAGE

Merge the five agents' findings per `49-reimagine`'s Cross-Lens Finding
Reconciliation model (§3):

* Deduplicate only where two lenses point at the *same underlying
  problem* — combine into one cross-lens entry, citing both agents.
* Keep findings separate when they target the same surface but require
  different fixes (e.g. a generic hero structure from the Design agent
  and an oversized hero asset from the Performance agent stay as two
  entries).

For every existing surface/feature, run the reconciled findings through
`49-reimagine` Decision Tree 6.1 and produce one row per surface:

| Surface / Feature | Findings | Purpose | Decision | Reason |
| --- | --- | --- | --- | --- |

Every row must resolve to exactly **Keep**, **Rebuild**, or **Remove**.

Nothing is left in an undecided fourth bucket.

Anything trending toward Remove gets a Chesterton's Fence check first
(§3): if the reason the surface exists can't be established, mark it
"purpose unclear — requires verification" instead of removing it.

---

# HANDOFF

The triage table is the deliverable of this command.

From here, follow `49-reimagine` directly for the remaining phases:

1. rank and bucket every Rebuild item P0–P3 (Decision Tree 6.4)
2. select a rollout strategy (Decision Tree 6.2)
3. check `patterns/` before designing each rebuild from scratch
4. route each Rebuild surface through its normal skill chain
   (`CLAUDE.md` §1) exactly as a greenfield surface
5. close with before/after validation and a regression check (§10)
   before calling any of it done

---

# DEFINITION OF DONE

This diagnosis phase is complete when:

1. Scope was fixed once and passed identically to all 5 agents.
2. All 5 lenses ran concurrently, each diagnosing only — no redesign
   proposals.
3. Findings were reconciled per the Cross-Lens model, not simply
   concatenated.
4. Every existing surface resolved to exactly Keep, Rebuild, or
   Remove — nothing left undecided.
5. Any Remove candidate without a clear reason for existing was
   flagged "purpose unclear," not silently removed.
6. No rebuild work started before the triage table was complete.
