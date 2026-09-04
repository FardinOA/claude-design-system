# Inspiration Search — Retrieval + Inspiration Brief

Before designing a screen, work out what it actually is, then retrieve
**only the relevant** references from the inspiration library and turn
them into an `inspiration-brief.md` the design process consumes.

Run standalone at the start of any design task, or let
`/experience-design` invoke it as part of Phase 0 (Phase 2 wiring). The
library is built by `/inspiration-add`.

Architecture: `docs/inspiration-library-architecture.md`.

---

## OPERATING PRINCIPLE

- **Never retrieve the whole library.** The task profile is the query;
  only references that match it come back.
- **Never average references.** Each retrieved source gets exactly one
  role. A sparse reference and a dense one are not blended — one is
  chosen for this product, with the reason stated.
- **The user's explicit preferences outrank the scorer.** A `dislike`
  dimension never influences the design even if that reference scored
  highest; a `use-only` reference contributes only its named aspect.
- **Inspiration is evidence, not instruction.** Every row in the brief
  is a Level 3 principle with a trace back to a `card.md` / `observations.md`.
  The brief is tier-3 advisory (`CLAUDE.md` §7), never binding.

---

## PHASE 1 — TASK PROFILE

Establish, from the design request and the product's own documents
(`business-context.md`, `product-spec.md`, `experience-model.md` if they
exist) — **not** from any reference:

| Field | Source |
|---|---|
| Screen / surface type | the request |
| Primary user tasks | `experience-model.md` / the request |
| Content density | expected data/content volume |
| Important component types | what this screen is made of |
| Platform | `business-context.md` |
| Product context (category, register, audience) | `business-context.md` |

Write this as §0 of the brief. Map each field to taxonomy tags
(`references/inspiration/_index/taxonomy.md`).

---

## PHASE 2 — RETRIEVE

```
validators/inspiration-index.sh build      # refresh, in case the library changed
validators/inspiration-index.sh search \
  --screen-type <tags> --components <tags> --characteristics <tags> \
  --product-category <tags> --platform <tags> \
  [--dimension <name> ...]   [--limit 8]
```

- `--dimension` restricts to cards where that dimension is retrievable —
  use it when the task is specifically about, say, typography or motion,
  so `use-only` / `ignore` / `dislike` cards are filtered correctly.
- The script returns a ranked table (score, id, tier, matched-on,
  retrievable-dims, dir). Take the top 5–8.
- **If fewer than 3 clear the threshold, say so** in the brief — do not
  broaden the query just to pad the list, and do not fall back to
  reading the whole library. A thin result is a real signal that the
  library doesn't cover this surface yet.
- If the script is unavailable (no `awk`), fall back to reading
  `_index/index.json`; if that's missing, tell the user to run
  `/inspiration-add` / `inspiration-index.sh build` first.

For each retrieved source, open its `card.md` (only these 5–8, never
more) to read the dimension notes and preference constraints.

---

## PHASE 3 — ASSIGN ROLES, RESOLVE CONFLICTS

1. **Role assignment** — give each retrieved source exactly one role
   tied to the dimension(s) it was retrieved for and that its
   preferences allow (`brief §3`). A source with no assignable role is
   dropped from the brief.
2. **Conflict resolution** — where two sources disagree (dense vs.
   sparse, editorial vs. utilitarian, flat vs. layered), decide *for
   this product* using the Task Profile and `experience-model.md`, and
   record the decision + reason in `brief §7`. Never split the
   difference.
3. **Context Transfer Analysis** (`patterns/README.md`, 10 axes) on each
   surviving principle — HIGH / MEDIUM / LOW / DO-NOT-TRANSFER. A LOW or
   DO-NOT-TRANSFER principle is dropped with its rejection noted.

---

## PHASE 4 — WRITE THE BRIEF

Fill `templates/inspiration-brief-template.md` into the consuming
project (next to `experience-model.md` / `design-dna.md`):

- **§1 Retrieved Sources** — the 5–8, with the exact search invocation
  and the sources considered-but-not-selected.
- **§2 Why Each** — the specific thing worth taking from each.
- **§3 Role Assignment** — one role per source.
- **§4 Approved Principles** — the citeable pool. Each row: a unique
  kebab-case `principle-id`, the Level 3 principle, source, trace
  (`<slug>/observations.md §<Dimension>`), why it applies to *this*
  product (cite `business-context.md` / `experience-model.md`), and its
  boundary.
- **§5 Rejected Principles** — auto-populated from every retrieved
  card's `dislike` dimensions, plus anything the task rules out.
- **§6 User Preference Constraints** — verbatim from each `preferences.md`.
- **§7 Conflict Resolutions** — from Phase 3.
- **§8 Adaptation Rules** — how each approved principle is transformed
  for this product (`01-design-philosophy` Originality Through
  Transformation), not transplanted.
- **§9 Decision Log** — left empty; filled during implementation.

---

## OUTPUT / HANDOFF

- Report the retrieved sources, their roles, and any thin-result
  warning.
- State the brief's path.
- Hand off:
  - to `63-design-territories` — §4 Approved Principles are valid
    Evidence Binding citations for `design-dna.md`; §7 + §0 inform
    §5.3's Category Default Analysis.
  - to the implementation agent — pass the brief's path **explicitly**
    in the dispatch prompt; it is not conversation memory.
  - to `/aesthetic-gate` — §5 and §6 are re-checked against the shipped
    surface.

---

## DEFINITION OF DONE

1. The Task Profile was derived from the product's documents and the
   request — never from a reference.
2. `inspiration-index.sh search` ran with a real query; the whole
   library was **not** loaded.
3. At most 8 sources retrieved; a result of fewer than 3 was reported as
   such, not padded.
4. Every retrieved source has exactly one role, or was dropped.
5. Every conflict between sources was resolved explicitly for this
   product, with a reason — none blended.
6. `inspiration-brief.md` exists, fully filled, with §4 as
   principle-id'd Level 3 rows each carrying a source trace.
7. §5 Rejected Principles includes every `dislike` dimension from every
   retrieved card.
8. §6 carries every retrieved source's preference constraints verbatim.
9. The brief's path was handed to the next step explicitly.
