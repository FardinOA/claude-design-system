---
name: ai-aesthetic-detector
description: Standalone detector for generic-AI-generated-website PATTERNS and COMBINATIONS (not single elements judged in isolation), plus a visual-diversity evaluator comparing a design against common defaults and the territories it was chosen over. Run it against a selected design-territories.md/design-dna.md choice before implementation, and again against the shipped, rendered surface as part of /aesthetic-gate §6. On a high genericness verdict, it triggers RE-IMAGINE — return to 63-design-territories and select or generate a substantially different territory — never a patch (swap the gradient hue, change the border-radius) to the one that failed.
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

**Depends on:** `63-design-territories` (`design-territories.md`'s
rejected alternatives are the evidence this skill checks the shipped
result against), `34-design-review` and `33-awwwards-judge` (their
distinctiveness/genre-comparison findings are inputs here, not a
competing rubric).

**Feeds into:** `/aesthetic-gate` §6 and §13-equivalent checks, the
"Avoid AI Defaults" rule already present in `commands/landing-page.md`,
`commands/marketing-site.md`, `commands/dashboard.md`, and
`commands/saas-product.md` (this skill is their shared detection logic
rather than four slightly-drifted copies of the same list).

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

**Detect combinations, not elements — and for expressive/material
elements, detect execution, not presence.** The presence of one
pattern from §4's cluster list is not automatically a failure. For
structural members (a giant centered hero, a floating product mockup),
the question is whether the *combination* crosses a genericness
threshold. For expressive/material members (dark surfaces, gradients,
glow, glass), presence never counts on its own — §4.1's Intentional vs.
Generic Application test decides whether a given instance even enters
the count, and a well-executed, coherent, on-purpose use of any of
these techniques is not a finding regardless of how many are on
screen.

**A rejected territory reappearing is the strongest signal available.**
`design-territories.md` already contains a specific, on-record
description of the generic-default territory this product's team
considered and explicitly moved past (§6.1's fake-diversity check
exists partly to make sure that record is honest). If the shipped
result resembles that rejected territory more than the one that was
selected, something regressed during build — this is a more precise
signal than any generic checklist, because it's checking against
*this product's own* documented alternative, not a universal list.

**Genericness is graded, not binary.** Report a genericness signal
strength, not a single flag — "3 of 5 cluster members present" is
actionable; "generic: yes/no" is not.

**The fix for genericness is never a patch.** Changing a gradient's
hue, swapping a border-radius value, or renaming a component does not
change the *structure* that reads as generic. If the verdict is
REJECT, the required response is returning to `63-design-territories`
— selecting a different surviving territory or generating a genuinely
new one — never adjusting surface values on the same territory (§6.2
gives the concrete diagnostic for telling these apart).

---

## 3. Mental Models

**The Cluster, Not the Checklist.** A "generic AI aesthetic" isn't one
thing — it's several recognizable clusters, each with its own member
list, and a design can fall into any of them (or none). Treat each
cluster as a named pattern to check for as a whole, not a bag of
independent flags (§4).

**Structure vs. Surface.** Every generic cluster has a *structural*
core (a composition shape, an information architecture, a motion
vocabulary) and a *surface* layer (specific hues, specific radii,
specific copy). Re-decorating the surface while keeping the structure
is why "just change the gradient" doesn't work — the structure is what
a viewer's pattern-matching actually keys on, and it's exactly what
survives a surface-only patch (§6.2).

**Comparative, Not Absolute, Distinctiveness.** "Is this distinctive"
is not answerable by staring at the design alone — it requires an
explicit comparison set: the territories that lost (`design-territories.md`),
5-10 genuinely current genre-relevant sites (reuse `33-awwwards-judge`
§3's Genre Comparison Test and `/aesthetic-gate` §24.2, don't
re-derive it), and — if this session
has produced other builds — whether they're all converging on the same
hero/nav/footer shape regardless of product (§7.3).

**Rubber-Stamping Is the Failure Mode of This Skill Itself.** A
detector that always passes because "it looks nice" or because fixing
it feels like extra work has failed at its one job. §8 names this
explicitly as this skill's own anti-pattern to guard against.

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

*Match strength:* same scale as Cluster 1. Two notes specific to this
one. First, `#D97757` is Anthropic's own interaction accent, so on a
user's brief it reads as a tell twice over — once as the category
default, once as the tool's fingerprint. Second, and more important
here than in any other cluster: this is the combination this framework
itself has been measured producing. `tests/logs/09-repetition-log-
2026-09-04.md` recorded 5/5 cold-start runs landing on the warm-paper
canvas, and `tests/example-leakage-report.md` traces it to four skill
demonstrations. A hit on this cluster is therefore more likely to have
arrived *through* this plugin than in spite of it, and
`CLAUDE.md` §8.2's second question — would this decision still have been
made if the skill examples were hidden? — is the one that separates a
genuinely paper-like product from the leak. `validators/example-leakage-
guard.sh` will now also flag either hex literally, since both appear in
this file.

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

*Match strength:* same scale as Cluster 1. This cluster earns its place
because it is most often reached for as the deliberate escape from
Clusters 1 and 4 — which `63-design-territories` §5.3 already names:
escaping one genre's stock answers by landing on another's is not
originality.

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

Any "no" (not distinctive) on 3 or more of the first seven, a "yes"
on question 8, **or ≥ 4/7 on question 9**, means: do not proceed. Go
to §6. Question 9's threshold is not softened by a strong §4 result —
a clean cluster score is exactly what the regression log showed to be
compatible with total convergence.

---

## 6. Section C — Verdict and Re-Imagine Trigger

### 6.1 Combined verdict

```
Attractor match (§5 Q9) ≥ 4/7, OR the Swappable Design Test
(`34-design-review` §3, stage 2) survives all five substitutes?
├─ Yes → REJECT, whatever §4 scored. These two are the checks without
│  a complement; a clean cluster score does not outrank them.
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

One exception to "proceed to 6.2": a REJECT carried **only** by Cluster
8 does not enter the re-imagine tree. Chrome is removable without
touching the structure underneath it — §4's Cluster 8 strip test is what
establishes that — so the fix is removing the members that failed the
strip test and re-running §4, not returning to `63-design-territories`.
A Cluster 8 REJECT that arrives *alongside* any other cluster's REJECT
is not this case: the other cluster decides the branch, and the chrome
gets removed on the way through.

### 6.2 "Is this a patch-able bug, or does it require re-imagining?"

This is the decision that actually prevents the failure mode named in
Non-Negotiable Rule #14 — teams that "fix" a generic verdict by
changing a gradient hue and re-submitting the same structure.

```
Does the REJECT verdict trace to the STRUCTURE (composition shape,
information architecture, which elements exist and where) or only to
a SURFACE VALUE (a specific color, a specific radius, a specific
duration) that's inconsistent with an otherwise-sound, already-distinct
structure?

├─ Structure is the problem (Section A found 4+ cluster members, or
│  Section B found the composition/hero/rhythm itself unoriginal) →
│  RE-IMAGINE. Return to `63-design-territories`. Either select a
│  different territory that already survived Decision Tree 6.1 in
│  `design-territories.md`, or generate a genuinely new one if none of
│  the existing alternatives resolve the finding. Rebuild the affected
│  sections against the (new or reselected) design-dna.md — not just
│  the flagged element.
│
└─ Only a surface value is inconsistent with an already-sound,
   already-distinct structure (e.g., one component quietly used a
   raw hex instead of the territory's actual token) → This is a
   `design-tokens` §7.1 leak, not a genericness verdict — fix the
   value, re-run §4/§5 to confirm the fix didn't mask a structural
   issue underneath.
```

Worked example of the failure this tree exists to prevent:

> **BAD:** Detector flags Cluster 1 at 4/6 members (dark navy, blue
> gradient, glow orb, floating dashboard). Team changes the gradient
> from blue/purple to orange/pink and resubmits. Detector still finds
> 4/6 members — the gradient's *presence*, giant centered hero,
> glowing orb, and floating dashboard were never addressed, because
> the hue was never the actual finding. Structure unchanged, verdict
> unchanged.
>
> **GOOD:** Same finding. Team returns to `design-territories.md`,
> where an editorial, light, asymmetric territory had already been
> developed and scored (§6.3 in `63-design-territories`) but lost on a
> closer-but-not-dominant margin. They re-select it, and rebuild the
> hero and affected sections against its actual Composition and Surface/
> Material fields — not just its color. Re-running §4 against the
> rebuilt hero finds 0/6 Cluster 1 members, because the structure
> itself changed.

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
If this plugin has produced other pages/products in the current
session, compare hero structure, nav shape, footer shape, and pricing
shape across them (`landing-page-design`'s Hero Differentiation Test
run pairwise). Two different products converging on the same structure
regardless of register is itself a finding, independent of whether
either one individually trips §4.

---

## 8. Anti-patterns (this skill's own failure modes)

- **Self-certification.** The author runs this skill on its own
  output in the same context and records PASS. Four of five
  cold-start runs did exactly this — 0/N on every cluster, "PASS", no
  re-imagine — while producing the same design as each other
  (`tests/logs/09-repetition-log-2026-09-05-regression.md`, finding
  3). The verdict comes from `agents/genericness-detector.md`,
  dispatched blind; an inline run is a self-review and is labeled as
  one.
- **Certifying by complement.** Treating "no cluster matched" as
  evidence of distinctiveness. An enumerated list certifies whatever
  is not on it; §5 Q9 and the Swappable Design Test are the checks
  that do not, and a PASS rests on them.
- **Flagging on a single element.** Rejecting a design because it uses
  dark mode, or a gradient, or a pill, in isolation — the whole point
  of §4 is combination scoring, not element-banning.
- **Skipping §4.1 and counting expressive/material members on sight.**
  Treating a dark surface, gradient, glow, or glass card as a hit the
  moment it's visible, without checking whether it's executed with a
  defined role and controlled intensity — this reintroduces exactly the
  blacklist behavior §4.1 exists to replace with contextual judgment.
- **False-negative from a surface-only fix.** Accepting a resubmission
  because the flagged gradient's hue changed, without re-checking
  whether the structural cluster members are still present (§6.2's
  worked BAD example).
- **Rubber-stamping because it "looks nice."** Passing §5's questions
  without an actual comparison (§7) behind each answer — "distinctive"
  has to be demonstrated against something, not asserted.
- **Treating this skill as a one-time gate.** Running it only at final
  `/aesthetic-gate` and never against the selected territory before
  build (§1's "(a)" trigger) — by the time implementation is done,
  fixing a structural problem is far more expensive than catching it
  at territory selection.
- **Inventing a genre-comparison set** instead of saying references
  weren't available (mirrors `33-awwwards-judge`'s own rule against
  fabricating comparisons).
- **Skipping the Re-Imagine trigger because it's inconvenient.**
  Recording a REJECT verdict and shipping anyway without running §6.2
  — the verdict is only useful if it's acted on.

---

## 9. Checklists

**Before implementation (territory-stage run):**
- [ ] Dispatched as `agents/genericness-detector.md`, blind — not run
      inline by the author on its own territory
- [ ] `design-territories.md` and `design-dna.md` exist and are read;
      the Attractor Declaration is present and §5 Q9 scored against it
- [ ] Swappable Design Test run, both stages, five substitutes named
- [ ] Section A (§4) run against the *selected* territory's stated
      decisions, not just its name — §4.1's Intentional vs. Generic
      Application test run on every expressive/material member before
      any of them are counted
- [ ] All eight clusters checked, not only the ones matching this
      surface's obvious genre — the warm/editorial, acid-dark, and
      broadsheet clusters (5-7) are exactly what a run escaping
      Cluster 1 lands on
- [ ] Section B (§5) run, each answer backed by a stated comparison
- [ ] Verdict recorded in `design-critique.md` before implementation
      starts

**At `/aesthetic-gate` §6 (post-build run):**
- [ ] Section A run against the actual rendered, shipped surface
- [ ] Cluster 8's strip test actually performed — every chrome member
      removed and the page re-read — not answered from impression
- [ ] Section B run against the actual rendered, shipped surface
- [ ] §7's comparative evidence sources actually consulted, not
      assumed
- [ ] If REJECT: Decision Tree 6.2 run, branch taken stated explicitly
- [ ] If RE-IMAGINE branch taken: confirmed `63-design-territories` was
      actually re-entered, not just a surface value changed
- [ ] Re-run of §4/§5 after any fix, to confirm the underlying finding
      actually cleared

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

- `63-design-territories` — the territory record this skill checks the
  shipped design against, and the stage the RE-IMAGINE trigger (§6.2)
  returns to; its §5.4 is the territory-stage counterpart to this
  skill's §4.1.
- `05-color-system` §3, §6, §7 — where a gradient, glow, or saturated
  accent's execution (color relationships, palette coherence, explicit
  purpose/placement/intensity) is actually specified, the evidence
  §4.1's "intentional" classification checks against.
- `34-design-review`, `33-awwwards-judge` §3 (Genre Comparison Test) / `/aesthetic-gate` §24.2 — the distinctiveness
  and genre-comparison disciplines this skill draws evidence from
  rather than re-deriving.
- `01-design-philosophy` §8, §9 (Anti-patterns/Examples) — the original
  ad hoc version of the template-shape observation this skill scores
  systematically.
- `19-motion-principles` — the "why did this move" test behind Cluster
  3 (§4).
- `commands/aesthetic-gate.md` §6 — where this skill's post-build run
  is invoked as part of the closed review loop; that section defers to
  this skill's cluster list rather than maintaining its own copy.
- `templates/design-dna-template.md` — the document Section A/B checks
  are run against for "was this earned."

---

**Previous skill:** `63-design-territories` — produces the territory
record and Design DNA this skill checks against, and the destination
this skill's REJECT verdict returns to.
**Used by:** `commands/aesthetic-gate.md` §6 (post-build gate),
`commands/landing-page.md` / `marketing-site.md` / `dashboard.md` /
`saas-product.md` (their "Avoid AI Defaults" rules point here instead
of each keeping an independent list).
