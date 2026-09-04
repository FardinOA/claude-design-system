# Inspiration Brief Template

Produced by `/inspiration-search` **before** design or ideation starts,
written into the **consuming project** next to `business-context.md`,
`experience-model.md`, and `design-dna.md`.

This is the artifact the design process consumes. Reference analysis
does not reach implementation as conversation memory — it reaches it as
this file, and the implementation agent is handed this path explicitly.

**Status:** tier-3 advisory evidence (`CLAUDE.md` §7 — case-study-derived
design intelligence). Never binding the way `design-dna.md` is. Filtered
through Context Transfer Analysis (`patterns/README.md`) before anything
here justifies a decision.

**Non-copying:** every row below is a Level 3 principle
(`39-website-case-study` §3) — the reasoning behind a decision, never
"do it like reference X" and never a Level 1 surface description. A row
that names a layout, a component, or "reference X's version of Y" is
invalid — send it back to a principle or drop it.

---

## 0. Task Profile

| Field | This task |
|---|---|
| Screen / surface type | |
| Primary user tasks | |
| Content density | sparse / medium / dense |
| Important component types | |
| Platform | |
| Product context | (category, register, audience — from `business-context.md`) |

<!-- This profile is the query. It comes from the product's own
documents and the design request — never from the references. -->

---

## 1. Retrieved Sources

| # | Source (slug) | Tier | Matched on | Card |
|---|---|---|---|---|
| A | | user | screen_type: dashboard, components: table+filter | `~/.claude/sudo-designer/inspiration/<slug>/card.md` |

<!-- Top 5–8 only. If fewer than 3 cleared the retrieval threshold, say
so here explicitly rather than padding the list. -->

**Retrieval query run:** `<the inspiration-index.sh search invocation>`
**Sources considered but not selected, and why:** <one line each — a
documented rejection is real reasoning>

---

## 2. Why Each Source Was Selected

| Source | Aspect it was retrieved for | The specific thing worth taking |
|---|---|---|
| A | information density | how row height + column count scale with data importance, not uniformly |
| B | typography hierarchy | building hierarchy from weight + spacing, not size alone |

---

## 3. Reference Role Assignment

Each retrieved source gets **exactly one** role. Several references
never average into one style — they each own one decision.

| Source | Role | Owns this decision |
|---|---|---|
| A | information density | table/list rhythm, section spacing scale |
| B | typography | type scale, weight relationships |
| C | navigation | nav structure, wayfinding |
| D | card grouping | how related items cluster |

Any retrieved source with no assignable role → drop it from the brief.

---

## 4. Approved Principles

The **only** rows here that `design-dna.md`'s Evidence Binding table
(`63-design-territories` §5.2) may cite. Each is a Level 3 principle
with a `principle-id` (for code annotations) and a trace to its source.

| principle-id | Principle (Level 3) | Source | Trace | Applies to this product because | Does NOT apply if |
|---|---|---|---|---|---|
| dense-row-scaling | row height and density scale with data consequence, not applied uniformly | A | `<slug>/observations.md` §Layout | this dashboard's users triage high-stakes alerts alongside routine rows (`business-context.md` §2) | every row carries equal weight |

<!-- principle-id is kebab-case, unique in this file. It is what a code
annotation cites:  <!-- inspiration: <source-slug>#dense-row-scaling --> -->

---

## 5. Rejected Principles

Characteristics that must **not** be inherited from the retrieved
sources. `dislike` dimensions on any retrieved card are auto-listed
here; add any others the task rules out.

| From source | Characteristic | Why it must not carry over |
|---|---|---|
| A | its saturated multi-accent palette | user marked color `dislike`; this product's register is calm/clinical |
| B | full-bleed motion-led hero | wrong for a utility surface entered repeatedly |

---

## 6. User Preference Constraints

Verbatim from each retrieved source's `preferences.md`. These outrank
the retrieval scorer — an explicit constraint is honored even if the
tag match was strong.

| Source | LIKES | DISLIKES | USE-ONLY | IGNORE | Notes |
|---|---|---|---|---|---|
| A | layout, hierarchy | color, motion | — | footer | |
| C | — | — | navigation | — | "only the nav" |

If a source is USE-ONLY, confirm §3's role for it is one of the
use-only dimensions — otherwise it should not be in this brief.

---

## 7. Conflict Resolutions

Where retrieved sources disagree, decide deliberately — do not blend.

| Tension | Source X says | Source Y says | Decision for this product | Why |
|---|---|---|---|---|
| density | A: dense, information-first | E: sparse, spacious | dense | users compare many records per session; whitespace-heavy layouts would force excessive scrolling (`experience-model.md` §4) |

---

## 8. Adaptation Rules

How each approved principle is transformed for *this* product rather
than transplanted. (`01-design-philosophy` Originality Through
Transformation.)

| principle-id | As observed in the source | As adapted here |
|---|---|---|
| dense-row-scaling | 3 density tiers keyed to a project-status enum | 2 tiers keyed to alert severity; driven by our severity field, not theirs |

---

## 9. Decision Log (appended during implementation)

Filled in as the build proceeds — the consumption-side half of
traceability.

| Design decision | principle-id | Source | Where in the code |
|---|---|---|---|
| alert rows 44px, routine rows 32px | dense-row-scaling | `<slug>` | `components/AlertTable.tsx:40` |

---

**Once complete**, hand off:
- to `63-design-territories` — §4 Approved Principles feed §5.2 Evidence
  Binding; §7 conflict decisions and §0 Task Profile inform §5.3.
- to the implementation agent — this file's path, explicitly, in the
  dispatch prompt.
- to `/aesthetic-gate` — §5 Rejected Principles and §6 DISLIKES are
  re-checked against the shipped surface.
