# Case Study (Parallel) — Website Case Study Orchestrator

You are running `39-website-case-study` with its Phase 3 analytical
lenses parallelized across independent agents instead of one long
serial pass.

`39-website-case-study` is one comprehensive skill, applied serially by
default. For a large site, running all of Phase 3's lenses in one long
pass either rushes the later lenses or balloons the context.

For a small/simple site, running the skill directly in one pass is
simpler and sufficient — use this orchestrator when thoroughness on a
large or complex site actually matters.

---

# OPERATING PRINCIPLE

Phase 3's lenses do not depend on each other's findings — knowing the
typography analysis doesn't change the accessibility analysis.

They parallelize cleanly, the same reasoning `/review-branch` applies
to its 4 independent code-review agents.

Never fabricate a source, a pattern, or a finding no lens actually
produced.

---

# PHASE 1 — SHARED CONTEXT (ONCE)

Run `39-website-case-study`'s Phase 1 (understand the product) and
Phase 2 (explore the complete surface) yourself, in this session, per
the skill's own instructions.

These are not independent lenses — they're the shared context every
downstream lens needs, so they run once, not per-agent.

Summarize the Phase 1 findings and the Phase 2 exploration notes in
enough detail that a dispatched agent, seeing only that summary, has
everything it needs.

It will not independently browse the site.

---

# PHASE 2 — DISPATCH PHASE 3'S LENSES IN PARALLEL

Dispatch 4 `general-purpose` agents concurrently, each given:

1. the full text of `skills/39-website-case-study/SKILL.md` plus its
   satellites `phase-3-lenses.md`, `extraction-and-synthesis.md` and
   `pattern-promotion.md` (the lens procedures and the pattern rules
   live there since the v3.18.0 split), so it inherits that skill's
   rules, output discipline, and confidence-scaling requirements
2. the Phase 1/2 summary from Phase 1 above
3. a scoped instruction to analyze **only** its assigned lens cluster
   and return findings in that skill's report-section format for just
   those sections — not the full 14-section report

* **Agent A — Visual Design**: typography, color, layout, spacing,
  responsive/mobile behavior (report sections 5, 7; cite `04`, `05`,
  `03`, `06`, `13`, `12`)
* **Agent B — Motion & Interaction**: (report section 6; cite `19`,
  `23`)
* **Agent C — Technical**: accessibility, performance, engineering
  inference, confidence-scaled (report sections 8, 9; cite `30`, `29`)
* **Agent D — Narrative & Psychology**: information architecture,
  storytelling arc, product psychology and conversion strategy (report
  sections 3, 4, 10; cite `43`, `18`, `44`)

Each agent extracts patterns within its own lens as it goes (the
skill's own instruction), and writes each one to
`patterns/<category>/<name>.md` directly — do not wait for
reconciliation to persist them, since the categories rarely overlap
across agents.

## Fallback

If `subagent_type` dispatch to `general-purpose` fails or isn't
available, fall back to running Phase 3 serially per the base skill.

The parallel version is a speed/depth optimization, not a different
methodology.

---

# PHASE 3 — RECONCILE INTO ONE REPORT

Merge the four agents' sections into the skill's full 14-section
report structure:

* Executive Summary and Product & Business Context come from your own
  Phase 1.
* Sections 3–10 come from Agents A–D.
* Pattern Library consolidates every agent's extracted patterns.
* Weaknesses/Lessons/Scores synthesize across all four.

Watch for contradictions between agents — e.g. Agent A calls the
typography restrained/premium, Agent D's narrative analysis calls the
copy loud/aggressive.

Where lenses disagree:

Do NOT silently smooth it over.

Surface it explicitly in Weaknesses & Critique. A real inconsistency in
the studied site is itself a finding.

---

# OUTPUT

The same 14-section report `39-website-case-study` itself produces —
this command changes how it's assembled, not its shape or standards.

---

# DEFINITION OF DONE

This case study is complete when:

1. Phase 1/2 ran once and every dispatched agent worked from the same
   shared summary — none independently browsed the site.
2. All 4 lens agents ran concurrently, each scoped to only its
   assigned sections.
3. Extracted patterns were written to `patterns/<category>/<name>.md`
   as each agent found them.
4. The four agents' sections were merged into the full 14-section
   report, not left as four disconnected fragments.
5. Cross-lens contradictions were surfaced explicitly, not smoothed
   over.
6. No pattern source, finding, or claim was fabricated.
