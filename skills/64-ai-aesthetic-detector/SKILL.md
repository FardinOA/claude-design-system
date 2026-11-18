---
name: ai-aesthetic-detector
description: Use this skill to detect generic-AI website PATTERNS and COMBINATIONS (not single elements) and to compare a design against defaults and its rejected territories. Run it on a selected design-territories.md/design-dna.md before build, and on the rendered surface at /aesthetic-gate §6. A high genericness verdict triggers RE-IMAGINE back to 63-design-territories, never a patch.
---

# Skill 64 — AI Aesthetic Detector

**Role modeled:** The outside critic doing genre pattern-matching —
"I've seen this exact site shape a dozen times this week" — a failure
mode that survives every individual rubric score because each choice
in isolation looked defensible; it's the *combination* that reads as
generated.

**Consulted:** (a) against `design-territories.md`/`design-dna.md`
before implementation begins, to catch a "winning" territory that
quietly reconstructed the generic default under a different name; (b)
against the shipped, rendered surface as `/aesthetic-gate` §6 — this
skill is that section's canonical detection logic, referenced rather
than duplicated. Both runs are dispatched as
`agents/genericness-detector.md`, blind, with the surface and the
product documents only — the author running this skill inline on its
own work is a self-review, not a verdict (§8, first anti-pattern).

**Depends on / Feeds into:** → `references.md`.

**Satellite files** (moved verbatim, § numbers kept):

| File | Holds | Read when |
|---|---|---|
| `rationale.md` | §2, §3 | a rule's intent is unclear |
| `cluster-notes.md` | §4 notes on Clusters 5, 7 | either cluster counts a member |
| `reimagine-tree.md` | §6.1 Cluster 8 exception, §6.2 | §6.1 returns REJECT |
| `session-cross-check.md` | §7.3 | other surfaces were built this session |
| `anti-patterns.md` | §8 | before recording a verdict |
| `checklist-territory-stage.md` | §9, territory-stage run | run against `design-dna.md` |
| `checklist-post-build.md` | §9, post-build run | run at `/aesthetic-gate` §6 |
| `references.md` | §11, header fields | locating a related skill or command |

---

## 1. Purpose

Individually, a dark background, a gradient, a rounded card, and a pill
badge are all legitimate design choices — no single one of them proves
anything. The generic-AI-aesthetic failure is a **combination
signature**: several of these specific elements co-occurring in the
specific arrangement that reads, instantly, as "a website a model
generated" rather than "a website someone designed for this product."
A checklist that flags individual elements either over-triggers (bans
dark mode outright, which is wrong — see `63-design-territories` §5)
or under-triggers (each element defended individually, "well, THIS
gradient has a reason"). This skill's job is pattern-matching at the
combination level, the same way a human critic recognizes a template
shape at a glance before they could articulate which single element
gave it away.

The second, related failure this skill catches: a design that clears
every individual rubric — hierarchy, spacing, contrast, accessibility —
and is still indistinguishable from "another premium SaaS website."
Passing every itemized check is not the same as being distinctive; §7
is a comparative evaluation, not an itemized one.

---

## 2. Philosophy
→ moved to `rationale.md`. Read it when a rule's intent is unclear.

---

## 3. Mental Models
→ moved to `rationale.md`. Same trigger as §2.

---

## 4. Section A — The Combination Signature

Score how many members of each cluster are present **simultaneously**
in the surface under review. A cluster match strength of "most members
present" is the actual finding — not any single member. Before scoring
Cluster 1 specifically, run §4.1 first — that cluster mixes structural
members with expressive/material ones, and they are not counted the
same way.

### 4.1 Intentional vs. Generic Application — required before scoring any expressive/material member

A dark surface, a gradient, a glow, a glass card, or a saturated accent
color is a legitimate design tool. None of them is a Cluster 1 member
by presence alone. Before counting one toward Cluster 1's score,
classify it:

**Intentional expressive technique — does NOT count toward the
cluster score:**
- Has a defined visual role (draws focus, signals depth, marks a
  state, sets atmosphere) — not "it's just there."
- Applied consistently across the surface, not reinvented per
  component.
- Intensity (opacity, blur radius, saturation, scale) is a controlled,
  deliberate value.
- Color relationships are considered in relation to the rest of the
  palette (`05-color-system` §3), not an arbitrary stock value.
- Strengthens hierarchy, focal direction, or depth rather than sitting
  on top of the composition decoratively.

**Generic application — counts toward the cluster score:**
- Present with no stated role, apparently because it's the default the
  generation reached for.
- No relationship to this product's register, content, or brand.
- Competes with other unrelated effects in the same view with no
  shared logic (a glow, a grid, and a gradient all animating
  independently).
- Could be removed without changing the design's underlying logic —
  it was layered on top, not built into the system.
- Substitutes for hierarchy or composition the layout should be
  creating on its own.

This mirrors `63-design-territories` §5.4, run here against the
shipped surface rather than the territory record. When in doubt,
check `design-dna.md` for a stated role — a technique with one is
intentional by construction; the absence of any stated role across
several co-occurring techniques is itself evidence for "generic."

### Cluster 1 — "SaaS-Generic"
- Dark navy/black surface as the base *(expressive/material — run §4.1)*
- Blue-to-purple (or similar) gradient as the primary accent
  *(expressive/material — run §4.1)*
- Giant centered hero composition *(structural)*
- A glowing ambient orb or blur blob in the background
  *(expressive/material — run §4.1)*
- A floating dashboard/product mockup as the hero visual *(structural)*
- Glass/frosted-blur cards *(expressive/material — run §4.1)*

*Match strength:* count a structural member whenever it's present.
Count an expressive/material member only when §4.1 classifies it
"generic application" — an intentional, well-executed instance of any
of these does not add to the score, however many are on screen. 4+
members counted simultaneously = strong signal. 2-3 = worth naming
explicitly and checking each counted member's stated reason against
`design-dna.md`. 0-1 = not this cluster. A surface with all six
elements present but every expressive one classified "intentional" by
§4.1 scores on its structural members only (at most 2) — that is a
PASS on this cluster, not a near-miss.

### Cluster 2 — "Template-Generic"
- Pill-shaped eyebrow badge above the headline
- Centered headline + centered gray subhead
- Two-button CTA pair (solid + outline)
- Repeated 3-column feature-card grid
- Generic logo strip / "trusted by" wall
- Testimonial carousel with rounded avatar + quote
- Accordion FAQ
- 4-column link-dump footer + copyright bar

*Match strength:* same scale as Cluster 1 — this is the anatomy
`design-philosophy` §8 already names as "the single most common
failure mode," scored here systematically instead of by feel.

### Cluster 3 — "Motion-Generic"
- Every section using the same fade-up-on-scroll animation
- No animation variety across an entire page (identical duration,
  easing, and trigger for every element)
- Motion present with no stated communicative purpose
  (`19-motion-principles`' "why did this move" test failing repeatedly)

*Match strength:* this cluster is about *uniformity*, not any single
animation — one fade-up is not a finding; every section using the
identical one is.

### Cluster 4 — "Pricing/Card-Generic"
- Three pricing cards, one with a "Most Popular"/"Recommended" pill
- Checkmark-bullet feature lists with no differentiation logic
- Identical card shape/radius/shadow reused for pricing, features,
  and testimonials with no register-driven variation

### Cluster 5 — "Warm-Editorial-Generic"
- A warm cream/oat canvas as the base — the `#F4F1EA` neighbourhood
  *(expressive/material — run §4.1)*
- A high-contrast serif at display scale as the page's only voice
  *(structural — it is a hierarchy strategy, not a family choice)*
- A terracotta / warm-clay accent near `#D97757` *(expressive/material
  — run §4.1)*
- A single generous centred measure with nothing else competing for the
  page *(structural)*

*Match strength:* same scale as Cluster 1. On a Cluster 5 hit, read
`cluster-notes.md` first: why this one is the framework's own leak.

### Cluster 6 — "Acid-Dark-Generic"
- A near-black canvas *(expressive/material — run §4.1)*
- Exactly one bright acid-green or vermilion accent doing every job on
  the page — links, buttons, focus rings, chart series, hover
  *(structural: the accent's frequency, not its hue, is the decision
  being defaulted)*
- Everything else held at flat neutral grey, so the accent reads as
  designed by being the only thing that isn't
- Type set almost entirely in one weight, with contrast carried by the
  accent rather than by hierarchy *(structural)*

*Match strength:* same scale as Cluster 1. Score this cluster
separately from it rather than folding it in — they share darkness and
share nothing else, and a detector tuned to blue/violet gradients waves
this one straight through. That is `CLAUDE.md` §6.1's "slop is
genre-dependent" in a single case.

### Cluster 7 — "Broadsheet-Generic"
- Hairline rules separating every section, column, and list row
- `border-radius: 0` applied as a global reset rather than as a
  per-element decision with a stated reason
- Dense multi-column newspaper columns on content nobody reads in
  columns
- A display serif at masthead scale with no editorial hierarchy
  underneath it — one big voice, then undifferentiated body

*Match strength:* same scale as Cluster 1. Why it exists: `cluster-notes.md`.

### Cluster 8 — "Chrome-Generic"
Not a look. A set of micro-decisions that appear whatever the look is,
which is why they survive a territory change that fixed every other
cluster. None is expressive/material, so §4.1 does not apply — score
presence directly:

- A tracked-out ALL-CAPS eyebrow label above every heading, whether or
  not that heading needed a category
- Meta strings joined with middle dots — `A · B · C`
- Labels built as `WORD — fragment`, with a spaced em dash
- A tinted near-black (`#0B0B0B`, `#111`) standing in for a decided
  canvas value
- A monospace face on small labels with no data, code, or fixed-width
  alignment to signal
- `→` appended to link and button text as decoration rather than as
  direction
- One word or phrase of a headline accented — italic, bold, or a
  different colour — to manufacture emphasis the sentence did not earn
- Numbered markers (`01 / 02 / 03`) on content that is not a sequence

*Match strength:* same scale as Cluster 1, with one difference at §6.
This is the single cluster whose fix genuinely is local, and the test
is built into it: strip every member and read the page again. If
nothing about how it reads changed, that is the finding — the chrome
was never carrying information, which is exactly what
`frontend-design`'s "structural devices encode information rather than
decorate it" means and what `04-typography` §8 now names element by
element. If something did change, those members were doing a job and
are not findings. A Cluster 8 hit does **not** on its own route to
§6.2's re-imagine branch; it is the one case where the surface really
was the problem.

**Where the brief pins the direction, the brief wins.** Every member of
Clusters 5-8 is correct for some product: a coffee roaster's site may
genuinely be warm and paper-like, a trading terminal genuinely
monospace-labelled, a process page genuinely numbered `01 / 02 / 03`.
What is scored is a member arriving *as a default* on an axis the brief
left free — never the member itself, and never a member the brief, the
`design-dna.md` row, or the product's own content asked for in its own
words. This is §4.1's logic extended to structural members, and it is
the reason none of these lists is a banned-value list.

Clusters are not exhaustive or mutually exclusive — a design can score
against more than one, and a new cluster may need naming for a
category this list doesn't yet cover (a dashboard-specific or
mobile-specific generic shape, for instance). When that happens, name
it explicitly with its own member list rather than forcing it into an
existing cluster.

### Verdict scale

| Signal | Meaning |
|---|---|
| 0-1 members counted, any cluster | Not a finding. |
| 2-3 members counted, one cluster | Name it, check each counted member's stated reason in `design-dna.md`/`design-territories.md`. If reasons exist and are product-specific, PASS with a note. If not, HIGH. |
| 4+ members counted, one cluster, OR 2-3 counted across 2+ clusters | REJECT. Go to §6. |

For Cluster 1, "counted" already excludes every expressive/material
member §4.1 classified as intentional — this table is never applied to
raw presence.

---

## 5. Section B — Visual Diversity Evaluation

Answer these eight questions with evidence, not impression — each maps
to a concrete comparison, not a gut check:

1. **Is the color strategy distinctive?** Compare against the
   territories that lost in `design-territories.md` — does the shipped
   palette actually differ from the rejected default, or did it drift
   back during implementation?
2. **Is the composition distinctive?** Compare hero/section shapes
   against `design-dna.md`'s Composition Philosophy — and, per §7.3, 
   against other surfaces built this session.
3. **Is the typography distinctive?** Compare against the Typography
   Philosophy field and against genre-comparison sites (§7).
4. **Is the material language distinctive?** Compare against the
   Surface/Material Language field — did "glass" or "flat" enter
   without being in the winning territory's actual language?
5. **Is the hero concept distinctive?** Run `landing-page-design`'s
   Hero Differentiation Test if any other page exists this session.
6. **Is the section rhythm distinctive?** Check `layout-system`'s
   section-variation model — does density/alignment/background
   actually vary section to section, or is every section the same
   shape restated?
7. **Is the motion language distinctive?** Cross-check against Cluster
   3 (§4) and `design-dna.md`'s Motion Philosophy field.
8. **Overall: does this read as "another premium SaaS website"?**
   This is the integrative question the other seven feed — answer it
   last, and answer it against the genre-comparison set (§7), not in
   the abstract.
9. **Does it match the Attractor Declaration?** Read `design-dna.md`'s
   Attractor Declaration (`63-design-territories` §5.5) and score the
   shipped surface against it, dimension by dimension: `N/7`. This is
   the only question here with no complement — the eight before it
   compare against things that can be enumerated, and five cold-start
   runs have already produced one design that cleared all of them
   while matching each other
   (`tests/logs/09-repetition-log-2026-09-05-regression.md`). If no
   declaration exists, write a cold one now from the brief alone —
   before looking further at the surface — and score against that;
   its absence is a §5.5 finding in its own right.
10. **Does it match what this framework already produced?** Score it
    against each entry from `validators/output-ledger.sh query --dna
    design-dna.md` per `agents/genericness-detector.md` §2.1 (in-band
    moves match; a `forced` tag that only permits is open). Report
    `open M/7`. "No prior entries" is NOT VERIFIED.

Any "no" on 3+ of the first seven, a "yes" on Q8, **≥ 4/7 on Q9, or
open ≥ 3/7 on Q10** means: do not proceed. Go to §6. A strong §4
result softens neither.

---

## 6. Section C — Verdict and Re-Imagine Trigger

### 6.1 Combined verdict

```
Attractor match (§5 Q9) ≥ 4/7, OR framework match (§5 Q10) open ≥ 3/7,
OR the Swappable Design Test (`34-design-review` §3, stage 2) survives
all five substitutes?
├─ Yes → REJECT, whatever §4 scored: checks without a complement.
│  Q10 routes to `63` §5.5 step 5, never to a value nudge.
└─ No ↓
Section A (§4) REJECT, OR Section B (§5) fails (3+ "no"s on Q1-7 or
a "yes" on Q8)?
├─ Yes → REJECT. Full genericness verdict — proceed to 6.2.
└─ No → PASS. Record the attractor table, the five swap substitutes
   and survivors, and the cluster scores in design-critique.md as the
   evidence. A PASS whose only evidence is "0/N on every cluster" is
   not a PASS; it is the unchecked case.
```

A verdict is the gate's verdict only when it comes from
`agents/genericness-detector.md`, dispatched blind with the surface
and the product documents — not from the author running this section
on its own work in the same context (§8, first anti-pattern). The
inline run is preparation; it does not record a PASS.

A REJECT carried **only** by Cluster 8 is local, not a re-imagine: read
the exception at the top of `reimagine-tree.md`.

### 6.2 "Is this a patch-able bug, or does it require re-imagining?"
→ moved to `reimagine-tree.md`. Read it when §6.1 returns REJECT.

### 6.3 Recording the outcome

Every run of this skill — pass or reject — gets logged in
`design-critique.md`: what was checked, the cluster scores, the
diversity-question answers, and (if REJECT) which branch of 6.2 was
taken and what changed as a result. This is what lets
`/aesthetic-gate`'s later re-review confirm the fix actually addressed
structure rather than re-asserting the same claim.

---

## 7. Comparative Evidence Sources

Do not evaluate genericness by staring at the design in isolation —
gather actual comparison evidence:

### 7.1 Rejected territories
`design-territories.md`'s non-winning entries (`63-design-territories`
§6.2) — the most specific, product-relevant comparison set available,
because they were built *for this exact product* and explicitly not
chosen.

### 7.2 Genre comparison
Reuse `33-awwwards-judge` §3 (Genre Comparison Test) / `/aesthetic-gate` §24.2's process: review 5-10 current,
genuinely relevant sites. Do not rely on memory alone; if current
references aren't actually available, say so rather than inventing
named competitors.

### 7.3 Session cross-check
→ moved to `session-cross-check.md`. Read it when other surfaces were built this session.

---

## 8. Anti-patterns (this skill's own failure modes)
→ moved to `anti-patterns.md`. Read it before recording a verdict.

---

## 9. Checklists

→ Territory-stage run: `checklist-territory-stage.md`.

→ Post-build run (`/aesthetic-gate` §6): `checklist-post-build.md`.

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Combination discipline | Individual elements flagged in isolation, or expressive techniques flagged for presence | Only combinations scored; expressive/material elements pass through §4.1's execution test before ever counting |
| Evidence | "Feels generic" asserted | Comparison against rejected territories, genre set, and/or session cross-check, cited |
| Verdict granularity | Binary generic/not | Graded signal strength per cluster, per question |
| Fix discipline | Surface-only patch accepted as resolution | Decision Tree 6.2 run; structural findings routed back to territory stage |
| Recording | Findings live only in conversation | `design-critique.md` updated with cluster scores and resolution branch |

---

## 11. References
→ moved to `references.md`. Read it when locating a related skill or command.
