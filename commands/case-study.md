---
description: Runs website-case-study with Phase 3's analytical lenses parallelized across independent agents instead of one long serial pass — for a large or complex site where thoroughness matters and the lenses (visual, motion, accessibility/performance, psychology/narrative) are genuinely independent of each other. For a small/simple site, running the skill directly in one pass is simpler and sufficient.
argument-hint: [site or product to study]
---

# Case Study (Parallel)

`39-website-case-study` is one comprehensive skill, applied serially by
default. For a large site, running all of Phase 3's lenses in one long
pass either rushes the later lenses or balloons the context. Since the
lenses don't depend on each other's findings — knowing the typography
analysis doesn't change the accessibility analysis — they parallelize
cleanly, the same reasoning `/review-branch` applies to its 4
independent code-review agents.

## 1. Phase 1 + 2 — once, shared

Run `39-website-case-study`'s Phase 1 (understand the product) and
Phase 2 (explore the complete surface) yourself, in this session, per
the skill's own instructions — these aren't independent lenses, they're
the shared context every downstream lens needs, so they run once, not
per-agent.

Summarize the Phase 1 findings and the Phase 2 exploration notes in
enough detail that a dispatched agent, seeing only that summary, has
everything it needs — it won't independently browse the site.

## 2. Dispatch Phase 3's lenses in parallel

Dispatch 4 `general-purpose` agents concurrently, each given: (a) the
full text of `skills/39-website-case-study/SKILL.md` so it inherits
that skill's rules, output discipline, and confidence-scaling
requirements, (b) the Phase 1/2 summary from step 1, and (c) a scoped
instruction to analyze **only** its assigned lens cluster and return
findings in that skill's report-section format for just those sections
— not the full 14-section report.

- **Agent A — Visual Design**: typography, color, layout, spacing,
  responsive/mobile behavior (report sections 5, 7; cite `04`, `05`,
  `03`, `06`, `13`, `12`)
- **Agent B — Motion & Interaction**: (report section 6; cite `19`,
  `23`)
- **Agent C — Technical**: accessibility, performance, engineering
  inference, confidence-scaled (report sections 8, 9; cite `30`, `29`)
- **Agent D — Narrative & Psychology**: information architecture,
  storytelling arc, product psychology and conversion strategy (report
  sections 3, 4, 10; cite `43`, `18`, `44`)

Each agent extracts patterns within its own lens as it goes (the
skill's own instruction), and writes each one to
`patterns/<category>/<name>.md` directly — don't wait for reconciliation
to persist them, since the categories rarely overlap across agents.

## 3. Reconcile into one report

Merge the four agents' sections into the skill's full 14-section
report structure (Executive Summary and Product & Business Context come
from your own Phase 1; sections 3–10 from agents A–D; Pattern Library
consolidates every agent's extracted patterns; Weaknesses/Lessons/Scores
synthesize across all four).

Watch for contradictions between agents (e.g. Agent A calls the
typography restrained/premium, Agent D's narrative analysis calls the
copy loud/aggressive) — where lenses disagree, that's worth surfacing
explicitly in Weaknesses & Critique, not silently smoothed over; a real
inconsistency in the studied site is itself a finding.

If `subagent_type` dispatch to `general-purpose` fails or isn't
available, fall back to running Phase 3 serially per the base skill —
the parallel version is a speed/depth optimization, not a different
methodology.

## Output

The same 14-section report `39-website-case-study` itself produces —
this command changes how it's assembled, not its shape or standards.
