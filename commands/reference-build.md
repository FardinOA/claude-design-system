# Reference Build — Reference-Grounded Product Orchestrator

The entry point for a build that opens with named reference sites
instead of an abstract brief — *"build something in the spirit of
these three sites, but original"* rather than *"build a modern
software agency website."*

This command does not add new design skills. `39-website-case-study`
already reverse-engineers a third-party site into reusable lessons;
`63-design-territories` already requires a Category Default Analysis
before any territory is generated. This command is the thin
orchestration layer that sits in front of both: it turns a list of
URLs into the evidence those two skills already know how to consume,
then hands off to the existing pipeline unchanged. Everything after
Design Territories is the normal chain — this command does not
reimplement `/landing-page`, `/marketing-site`, `/dashboard`, or
`/aesthetic-gate`.

Use this instead of `/experience-design` when the brief names specific
reference sites. Use `/case-study` directly instead when the goal is
research output only, with no build attached. Use `/experience-design`
directly when there are no references to study.

---

## OPERATING PRINCIPLE

References are evidence, never instructions. Every reference feeds this
pipeline as a **Level 3 principle** (`39-website-case-study` §3's Four
Levels) — the reasoning behind a decision — never as a Level 1 surface
detail or a Level 2 pattern to be reproduced. The question this command
answers, every phase, is *"what should this product borrow
conceptually from these references"* — never *"which one should this
look like."*

This is not a new rule invented for this command. It is
`39-website-case-study` §7's Non-Copying Rule, `63-design-territories`
§5.2's Evidence Binding (an evidenced reason must predate the decision
it justifies), and `CLAUDE.md` §7's tier-3 status for case-study-derived
intelligence (advisory, filtered through Context Transfer Analysis,
never itself a visual direction) — applied together, for the first time,
to a brief that supplies its own evidence up front instead of the
command having to go find some.

If at any point a reference stops being evidence and starts being a
target — "make the hero like reference B's," "use their case-study
layout" — stop and restate it as a principle with a source citation
(`templates/reference-synthesis-template.md` §7's format) or drop it.

---

## PHASE 0 — INTAKE AND SCOPE GATE

Confirm before anything else:

1. **The reference list** — URLs or supplied material, at least 2,
   3+ recommended (see Phase 2's fallback note for fewer).
2. **The goal** — what's being built, for whom, and the explicit
   instruction that this is a *new, original* product, not a
   recreation. If the user's own brief asks for a clone ("make it
   exactly like X"), say so explicitly and ask them to confirm whether
   they actually want `/reference-build`'s non-copying pipeline or a
   literal port — do not silently proceed to build a clone under this
   command's name.
3. **Marketing vs. utility** — this command assumes a marketing-facing
   surface (the same set `CLAUDE.md` §0.1 names: landing page,
   marketing site, agency/portfolio/studio site, product launch).
   Reference-grounded dashboards are unusual but not impossible; if
   this is a utility surface, say so and route to `/dashboard` directly
   — `65-experience-strategist` §4's gate still applies, references
   still inform §4 below via `63-design-territories`'s visual-identity
   pass, but the narrative apparatus in Phases 4-5 does not.

State the Non-Copying Rule to the user explicitly, once, here — not
buried in a later phase — since it's the premise the rest of the
command operates under.

---

## PHASE 1 — PRODUCT THINKING (unchanged)

Per `CLAUDE.md` §1.2: if `business-context.md` / `product-spec.md`
don't already exist for this product, run the Product Intelligence
chain (`41-product-strategist` → `42-ux-researcher` →
`43-information-architect` if multi-page → `47-content-research` if
content-heavy) and write them now. References inform *how* a category
is understood in Phase 2-3 below; they never substitute for this
product's own positioning, audience, and goals.

---

## PHASE 2 — REFERENCE INTELLIGENCE

For each reference in Phase 0's list, run `39-website-case-study` in
full — directly for a small/simple site, or via `/case-study` (its
Phase-3-lens parallel orchestrator) for a large or complex one. Do not
skip any phase of that skill to save time; a shortened case study
produces exactly the screenshot-narration failure mode §8 of that
skill exists to catch, and this command's later Evidence Binding
citations are only as good as the case study backing them.

Per reference, this produces:

- One `analysis.md` under `references/inspiration/<name>/` (the full
  39-item report)
- Patterns written to `patterns/<category>/` wherever Decision Tree
  6.6 clears them
- A Design Intelligence Record (report item 40) — the condensed,
  machine-reusable summary Phase 2A below actually works from

**Honor the Observation Capability Check.** This session very likely
has `WebFetch`/source inspection only, not live browser automation —
state that plainly in each `analysis.md`'s Phase 0, and do not let
Phase 2A below smuggle in a claim ("their scroll animation feels
smooth") that Phase 0 didn't earn. A reference studied honestly with
gaps is more useful than one with invented motion/interaction detail.

**Fallback — fewer than 3 references.** With exactly 2, Phase 2A's
comparison still runs, but with only 2 data points, "common in this
category" (§4 below) is a weak claim — flag it as such rather than
overstating confidence. With exactly 1, do not attempt a Category
Default Analysis from it alone; that reference still produces a full,
valid case study and Phase 3+ still consults its principles, but
`63-design-territories` §5.3's own default category-analysis process
(list the category's 5 common strategies from general knowledge) must
run alongside it rather than being replaced by it.

---

## PHASE 2A — REFERENCE SYNTHESIS

Fill `templates/reference-synthesis-template.md` from the completed
`analysis.md` files — this is comparison and aggregation of what
already exists, not new research:

- §0-2: the reference list, Non-Copying Declaration, and Product DNA
  signatures, pulled directly from each `analysis.md`.
- §3: the cross-reference comparison — what different bet each
  reference makes, per `39-website-case-study` §3's Category Context
  model, never a features checklist.
- §4: **Category Default Analysis Input** — every strategy shared by
  2+ references. This is real, observed category-median evidence,
  stronger than `63-design-territories` §5.3's own generic process,
  and gets handed to that step directly in Phase 5 below.
- §5-6: convergent principles (run `39-website-case-study` §3's
  "Three or More References Deserve a Synthesis" model if 3+ agree)
  and divergent approaches.
- §7: **the pre-authorized citation pool** — every row a Level 3
  principle with a source citation, the only reference-derived material
  `design-dna.md`'s Evidence Binding table may cite later. A row that
  names a layout, a component, or "reference X's version of Y" instead
  of a principle fails this section — send it back to Level 3 or drop
  it.
- §8: the aggregated Non-Copying / what-not-to-borrow list.
- §9: Experience-Map comparanda for Phase 4.
- §10: the Visual QA Baseline for Phase 8.

Write `reference-synthesis.md` and keep it next to `business-context.md`
and `product-spec.md`. It is tier-3, advisory evidence
(`CLAUDE.md` §7) — never itself a design decision, and never binding
the way `design-dna.md` is.

---

## PHASE 3 — HANDOFF INTO EXPERIENCE DESIGN

Hand off to `/experience-design` (or run its phases inline), with one
addition to its own Phase 0: it now also reads `reference-synthesis.md`
§9 (Experience-Map Comparanda) alongside `business-context.md` /
`product-spec.md`. References may show how other products in this
category compressed or reordered the default journey — genuinely
useful comparison data for Phase 2's journey-mapping step — but the
journey `65-experience-strategist` produces is still derived from
*this* product's audience and goal, never copied from a reference's
shape.

Run `/experience-design`'s Phases 1-8 exactly as specified there,
through to a written, critiqued `experience-model.md`. Nothing in this
phase is different from a normal build except the additional comparanda
input — do not duplicate that command's phases here.

---

## PHASE 4 — DESIGN TERRITORIES, SEEDED WITH REFERENCE EVIDENCE

Run `63-design-territories` exactly as specified in its own skill file,
with two reference-specific additions:

1. **§5.3's Category Default Analysis is seeded from
   `reference-synthesis.md` §4**, not generated generically — the
   command already has real, observed evidence for "what this category's
   stock answers currently are." Use it as the primary input; supplement
   with the skill's own general-knowledge process only where the
   reference set didn't cover something relevant.
2. **An additional divergence check runs alongside Decision Tree 6.1**:
   could any generated territory be mistaken for a recombination of the
   *studied references themselves* (not just the category in the
   abstract)? A territory that reads as "reference A's palette with
   reference C's layout" has failed exactly the same way a territory
   that reads as "the AI-SaaS median" fails — it's not a new territory,
   it's a collage. Discard and regenerate per 6.1's existing procedure.

**Evidence Binding, extended.** `design-dna.md`'s Evidence Binding table
(`63-design-territories` §5.2) may cite `reference-synthesis.md` §7 rows
— and *only* §7 rows, never a bare "reference X" citation — as valid
evidence, on the same "existed before the decision" logic the section
already requires. A §7 row is a Level 3 principle with its own source
citation into a specific `analysis.md` section, so citing it satisfies
§5.2's rule without becoming circular. Citing anything else from the
reference set (a raw visual observation, a pattern-library entry without
having gone through §7's promotion) does not satisfy Evidence Binding —
route it back through Phase 2A first.

Everything else in this phase — the 15-field territory treatment, the
scoring table, the Anti-Bias Check, the Swapped-Product Test — runs
unchanged. References inform what a territory diverges *from*; they
never supply the territory itself.

---

## PHASE 5 — DESIGN DNA → MOTION / IMMERSIVE ROUTING

Unchanged from the normal chain (`CLAUDE.md` §1.3, `/immersive-site` if
warranted). Where a reference's Motion Intelligence section
(`analysis.md` item 16) documented a technique worth considering, it
enters here the same way any other input does — as a principle
("scroll position drives a state transformation, not just a reveal")
via `reference-synthesis.md` §7, never as "implement their scroll
effect." `57-immersive-experience` §6.1 still selects the Immersion
Level independently; a reference using heavy motion is not itself a
reason to select a high level for this product.

---

## PHASE 6 — IMPLEMENTATION

Unchanged. `24-staff-frontend-engineer` and the matching framework
skills (`25-nextjs-architect`, `26-react-architect`, `27-typescript-
expert`, `28-tailwind-expert`) build against `design-dna.md`, same as
any other build. This command supplies stronger, evidenced input
upstream of implementation — it does not change how implementation
itself runs.

---

## PHASE 7 — VISUAL QA AGAINST REFERENCES

Run this before `/aesthetic-gate`, in addition to it — this phase is
specific to a reference-grounded build and doesn't exist in a normal
chain. Two checks, both against `reference-synthesis.md`, neither a
pixel comparison:

1. **Craft-parity check**, against §10's Visual QA Baseline: does the
   built product clear an equivalent bar of typographic discipline,
   spacing rhythm, motion purpose, and responsive reflow quality to the
   references studied — using the same lenses those were measured with
   (`04-typography`, `05-color-system`, `19-motion-principles`,
   `13-responsive-design`) — without reproducing any reference's
   specific values.
2. **Non-copying structural check**, against §1 and §8: with the logo
   and copy swapped, would this build be mistaken for one of the
   studied references, structurally — not "also has a hero," but the
   same section sequence, the same signature interaction, the same
   compositional bet. If yes, this is a finding at the same severity as
   a genericness REJECT — route back to Design Territories (Phase 4)
   and select or regenerate a territory, never patch a surface value on
   the same structure (`CLAUDE.md` §1.4).

Record both checks' results before proceeding to Phase 8.

---

## PHASE 8 — AESTHETIC / AWWWARDS REVIEW

Hand off to `/aesthetic-gate`, run in full, unchanged. `64-ai-aesthetic-
detector`'s genericness check (§6) now has two things to check against
instead of one: the standard generic-AI-aesthetic clusters, and (via
Phase 7 above) whether the build converged back toward the specific
references it was supposed to diverge from. A REJECT from either routes
per `CLAUDE.md` §0.2 — back to Design Territories or Experience Design,
whichever layer the finding traces to, never a patch.

---

## PHASE 9 — ITERATE

Standard `/aesthetic-gate` iteration loop. No reference-specific
addition here beyond what Phase 7/8 already surfaced — fix, re-verify
in the browser, re-review, sign off.

---

## DEFINITION OF DONE

This command is complete when:

1. Phase 0's scope gate ran explicitly, including the Non-Copying Rule
   stated to the user up front, before any reference was studied.
2. Every supplied reference has a complete `39-website-case-study`
   report (`analysis.md`), honest about its Observation Capability
   Check — no interaction/motion/responsive claim beyond what the
   tooling actually supported.
3. `reference-synthesis.md` exists, fully filled, and its §7 (the only
   valid reference-derived citation pool) contains Level 3 principles
   with source citations only — no Level 1/2 rows survived.
4. `experience-model.md` and `design-dna.md` exist, produced by the
   unmodified `/experience-design` and `63-design-territories` chains,
   seeded by `reference-synthesis.md` but not dictated by it.
5. Every reference-derived row in `design-dna.md`'s Evidence Binding
   table cites a `reference-synthesis.md` §7 row specifically, never a
   bare reference name.
6. Phase 7's craft-parity and non-copying structural checks both ran
   and passed before `/aesthetic-gate`, and any structural-similarity
   finding was routed back to Design Territories, not patched.
7. `/aesthetic-gate` ran to sign-off, with `64-ai-aesthetic-detector`'s
   check informed by both the standard clusters and the studied
   reference set.
