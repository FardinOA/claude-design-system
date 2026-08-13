---
name: apple-judge
description: Use this skill after design-review (and awwwards-judge, if in scope) as a third, different bar — reduction, not correctness or spectacle. Interrogates whether every remaining element, screen, step, and word actually needs to exist, whether two things could become one, and whether the result feels inevitable rather than accumulated. Trigger on requests like "make this simpler," "would Apple ship this," "what can be removed here," "does this feel over-designed" — even if the user doesn't name this skill directly. A visually sparse UI hiding a complicated flow underneath fails this bar just as hard as a cluttered one.
---

# Skill 40 — Apple Judge

**Role modeled:** Reduction-obsessed Design Director — "would Jony Ive
approve" applied as an actual test, not a style reference
**Consulted:** after `34-design-review` has passed, and after
`33-awwwards-judge` for hero-driven surfaces — a third bar, not a
replacement for either
**Depends on:** `01-design-philosophy` (restraint, "nothing ships
without a reason"), `08-visual-hierarchy`, `09-component-design` §6.1
(the variant-vs-new-component judgment, reused here for merge decisions)
**Feeds into:** `36-product-review`

---

## 1. Purpose

`design-review` checks correctness. `awwwards-judge` checks whether a
page stands out. Neither checks whether the product is carrying weight
it doesn't need — extra screens, extra steps, extra words, extra
elements that each individually seem justified but collectively make
the thing feel assembled instead of inevitable. This skill exists to
find that weight — not to remove it.

**Diagnosis, not surgery.** This skill produces evidence-backed
recommendations for the caller to route through the normal skill chain.
It does not itself edit source, redesign the interface, generate
replacement components, rewrite copy, or otherwise implement any
recommendation it makes — a recommendation to "remove X" means X passed
the removal test (6.1), not that this skill removed it. It works
read-only, inspecting source code, markup, component structure, routes,
interaction flows, accessibility attributes, and relevant configuration
to build that evidence — never by modifying files or git state. See §5
for the full constraint.

---

## 2. Philosophy

**Simplicity is subtraction, applied until it breaks something.** It is
not a visual style — white background, generous padding, a sans-serif
font — that can be imitated without actually reducing anything. It's an
operation: keep removing, merging, and defaulting away until the next
removal would cost real function. A visually sparse interface hiding a
genuinely complicated flow underneath has not passed this bar; it has
hidden the failure.

**Inevitability is the target feeling, not minimalism.** The result
should feel like there was no other reasonable way to build it — not
like a designer made twelve individually-defensible decisions that
happen to sit next to each other. That feeling is produced by actually
testing each element's necessity, not by aesthetic restraint alone.

**Every remaining element must justify its survival, not just its
existence.** `design-philosophy`'s existing rule asks whether an
element solves a real problem once, at creation time. This skill asks
it again, adversarially, after the fact: does it still need to be its
own element, or could its function be absorbed, merged, or removed
entirely now that the rest of the product exists around it?

**Apple-inspired means principles, not imitation.** On a
`57-immersive-experience` Level 2+ surface, this skill's job is not to
check whether the result looks like an Apple product — it's to apply
the same reduction discipline (§3's Reduction Interrogation) to
motion and interaction complexity specifically: does every choreographed
step (`interaction-choreography.md`), transition
(`transition-design.md`), and camera move (`58-webgl-3d`'s
`camera-systems.md`) still need to exist, or could two collapse into
one? Clarity, hierarchy, restraint, interaction quality, motion
quality, continuity, responsiveness, and accessibility are evaluated
the same way any other element is — adversarially, after the fact, not
assumed correct because it's polished.

---

## 3. Mental Models

**The Reduction Interrogation.** For any candidate — an element, a
screen, a step, a word, a whole feature — ask directly: can this
disappear? Can it become obvious instead of explained? Can two
interactions become one? Is every animation on it necessary? Does the
product still work with one fewer of it?

**Visual Silence.** Negative space isn't leftover room — in the
strongest reduced interfaces, large areas of genuine quiet are a
deliberate choice, not a byproduct of not having filled them yet. This
extends `layout-system`'s whitespace-as-structural principle further:
silence itself can be the loudest element on a screen if everything
around it has been reduced correctly.

**The One-Fewer Test.** For any set of N things — buttons, screens,
onboarding steps, words in a sentence — ask whether N-1 would still
work, and if so, why the Nth exists. Repeat until removing one more
would actually break something.

**Obviousness Over Cleverness.** If a UI requires an explanation to be
understood, it isn't reduced enough yet — this sharpens
`design-philosophy`'s "clarity beats cleverness" from "not confusing"
to a stricter bar: requiring *zero* explanation, not just avoiding
active confusion.

---

## 4. Principles

1. **Simplicity is an operation performed on the work, not a style
   applied to it** — subtraction until removal costs real function.
2. **Every remaining element is interrogated for removal, merge, or
   default-away** — not justified once at creation and left alone
   forever.
3. **Inevitability, not minimalism, is the target** — the test is
   whether the result feels like the only possible design, not whether
   it looks sparse.
4. **This bar can conflict with `awwwards-judge`'s spectacle bar** —
   when it does, resolve explicitly (Decision Tree 6.3), don't split
   the difference into something that clears neither.
5. **Reduction has a floor** — a dashboard's necessary density, or a
   genuinely required safeguard (a destructive-action confirmation),
   is not weight to cut; forcing reduction there breaks the product.

---

## 5. Rules

- Never accept "it looks minimal" as passing this bar — visual sparseness
  and actual reduction (fewer decisions, fewer screens, fewer steps) are
  different things, and only the latter counts.
- Never strip a genuinely necessary safeguard in the name of reduction —
  this bar serves the user's actual task, not a visual ideal. Before
  recommending removal, explicitly check whether the element is one of:
  - a destructive-action confirmation
  - validation
  - a permission boundary
  - a security control
  - an accessibility requirement
  - a legal/compliance requirement
  - error recovery
  - user feedback necessary to understand system state

  If it's any of these, it is not weight to cut — do not recommend
  removing it for simplicity.
- Never apply this bar to a density-appropriate surface (a dashboard's
  data table) without checking `design-philosophy` §6.2's
  craft-allocation model first — some surfaces need density, and
  reduction applied there is a regression, not an improvement. On such
  surfaces, reduce unnecessary *decisions*, not necessary *information*.
- Never score this bar from impression alone — each candidate element
  gets an actual removal/merge test (Decision Trees 6.1/6.2), not a
  visual scan. Trace where the element is used, whether the task still
  works without it, and whether another feature depends on it before
  concluding anything.
- Never let this skill's reduction bar and `awwwards-judge`'s spectacle
  bar silently cancel each other into a compromise that satisfies
  neither — state explicitly which one wins for this surface and why,
  per Decision Tree 6.3, and never let this bar override
  `awwwards-judge` unilaterally.
- Never recommend in vague terms. "Simplify the UI," "remove unnecessary
  elements," "make it cleaner," "reduce clutter," and "make it more
  Apple-like" are not findings — every recommendation names the specific
  element or decision and the evidence-based reason it passed 6.1 or 6.2.
- Never implement a recommendation, silently or otherwise — this skill
  diagnoses; the caller routes approved changes through the normal skill
  chain. A finding is a report, not an edit.

---

## 6. Decision Trees

### 6.1 "Can this element be removed?"
```
Does the product still accomplish the user's actual task with this
element gone?
├─ Yes → Remove it, or at minimum flag it as failing this bar.
└─ No → Before accepting it as necessary, check 6.2 — can its function
   be merged into something that already exists instead of standing
   alone?
```

**Verification procedure — run every step before reporting a finding,
don't stop at the first "yes":**
1. Identify the element, step, screen, or decision precisely enough
   that someone else could locate it without guessing.
2. Trace where it's actually used — read the markup/flow, don't infer
   from its name or position.
3. Apply the tree above.
4. Determine whether the user's task still works without it.
5. Check whether another feature depends on it (a prop other
   components read, a step another flow branches from).
6. Check whether it's a required safeguard (§5's checklist) — a
   safeguard is not removable regardless of how step 4 answers.
7. Report the evidence for steps 2, 4, 5, and 6 together — a bare
   "this can be removed" without the trace is not a finding.

### 6.2 "Can two things become one?"
```
Do these two elements/screens/steps serve overlapping purposes that a
user experiences as two separate decisions?
├─ Yes → Merge them — two decisions where one would do is friction,
   not thoroughness. Apply component-design §6.1's same judgment:
   is this really a second thing, or a variant of the first?
└─ No, each serves a genuinely distinct purpose → Keep both, but each
   must still independently pass 6.1.
```

**Verification procedure — run every step before reporting a finding:**
1. Identify both elements/steps precisely.
2. Explain each one's individual purpose — what decision or action it
   exists to support.
3. Determine whether those purposes actually overlap from the user's
   point of view, not just structurally.
4. Apply the tree above.
5. Explain concretely what happens if they're merged — what the
   resulting single decision looks like, and what (if anything) is
   lost.
6. Report the evidence for steps 2, 3, and 5 together.

### 6.3 "Does this conflict with the Awwwards spectacle bar?"
```
Is this a hero-driven, first-impression surface (33-awwwards-judge
§6.1 in scope)?
├─ Yes → Both bars apply and can pull in different directions. Resolve
│  per CLAUDE.md §3's conflict rule: favor whichever the product's
│  actual register (design-philosophy §3) calls for, and state
│  explicitly which bar won and why — don't quietly split the
│  difference.
└─ No, it's a utility/dashboard surface → Awwwards doesn't apply here;
   this skill's reduction bar still does — dense UI can still carry
   more decisions than its own necessary density requires.
```

### 6.4 "Is this surface density-appropriate?"
```
Is this a dashboard, admin tool, analytics view, data table, or other
surface where dashboard-design §2 calls for more information visible
at once, not less?
├─ Yes → Classify as density-appropriate. Reduction still applies to
│  decision count and interaction complexity — do not flag row/column
│  count or information density itself as a finding.
└─ No → Classify as normal-density. The full reduction test (6.1/6.2)
   applies without this caveat.
```
State the classification first, before any findings — it scopes
everything that follows.

---

## 7. Best Practices

- Literally attempt the removal or merge of each candidate element
  before scoring it — test, don't estimate.
- Count decisions, not screens — a single screen presenting eight
  simultaneous choices can be less reduced than three screens each
  presenting one.
- Read every label and button copy and ask whether a shorter version
  loses anything real — apply this to microcopy, not only body text.
- Look for two components solving adjacent problems that could be one
  component with a variant (`component-design` §6.1), rather than two
  components that happen to sit near each other.
- Re-run this interrogation after every "add one more thing" request
  during a project — scope creep is exactly what this bar exists to
  catch before it compounds.

---

## 8. Anti-patterns

- **Minimalism theater.** A visually sparse interface hiding a
  genuinely complicated flow underneath — fewer visible elements, same
  number of actual decisions.
- **Reduction that removes safeguards.** Stripping a delete-confirmation
  step or a required field "to reduce clicks," trading real user
  protection for a lower step count.
- **Style, not test.** Treating this bar as "use a plain background and
  more padding" instead of literally testing each element's necessity.
- **Applying it where density is correct.** Pushing a dashboard's
  data-dense view toward visual sparseness, breaking the scanability
  its expert users actually need (`dashboard-design` §2).
- **Silently splitting the difference with Awwwards.** Landing
  somewhere between "reduced" and "spectacular" that fully satisfies
  neither bar, instead of explicitly choosing one per Decision Tree 6.3.
- **Vague recommendation.** "Simplify the UI," "remove unnecessary
  elements," "reduce clutter," "make it cleaner," "make it more
  Apple-like" — none of these name a specific element or the test it
  failed, so none of them are findings.
- **Recommending without the trace.** Concluding "this can be removed"
  or "these should merge" without having actually walked the
  verification steps under 6.1/6.2 — the conclusion may be right, but
  it isn't a finding until the evidence is shown.
- **Implementing the recommendation.** Editing the source, redesigning
  the flow, or rewriting copy to match a finding instead of reporting
  it — this skill diagnoses only; implementation is the caller's job,
  after reconciling this report with the other applicable judges.

---

## 9. Examples

**Weak (style, not test):**
> This looks clean and minimal — Apple would approve.

**Strong (actual reduction test performed):**
> The onboarding flow had four screens: welcome, plan selection, payment,
> confirmation. Applying the One-Fewer Test: welcome contained no
> decision and no information the plan-selection screen didn't already
> need to show — removed, saving one full screen with zero function
> lost. Plan selection and payment were tested for merging (6.2): both
> require the user's attention once, sequentially, with no dependency
> between them that requires a separate screen — merged into one scroll,
> price visible while selecting. Confirmation was tested for removal
> (6.1): the product breaks without it (the user needs proof the charge
> succeeded) — kept. Result: two screens instead of four, same
> information, same safeguards, one fewer decision point.

---

## 10. Checklists

- [ ] Every element was tested for removability (6.1), not just
      visually judged
- [ ] Every pair of adjacent-purpose elements was tested for merge
      potential (6.2)
- [ ] No necessary safeguard was stripped in the name of reduction
- [ ] This bar wasn't applied to a density-appropriate surface without
      checking `design-philosophy` §6.2 first
- [ ] Where this bar conflicts with `awwwards-judge`, the resolution
      and its reasoning are stated explicitly, not left implicit
- [ ] The surface was classified density-appropriate or normal-density
      (6.4) before any findings were written
- [ ] Every removal finding names the element, the trace, and the
      safeguard check — not a bare conclusion
- [ ] No recommendation uses a banned vague phrase (§5)
- [ ] Nothing was modified — no source file, no git state, no
      implementation of any finding

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Reduction rigor | Visual impression only ("looks minimal") | Each element actually tested for removal or merge |
| Inevitability | Feels like an accumulation of decisions | Feels like the only possible design |
| Safeguard preservation | Necessary steps stripped for reduction's sake | Reduction never removes a genuinely necessary safeguard |
| Density judgment | Applied uniformly regardless of surface | Correctly withheld from surfaces that need density |
| Conflict resolution | Awwwards/Apple tension unaddressed or split | Explicit, register-grounded resolution stated |

---

## 12. References

- `01-design-philosophy` — the restraint and nothing-ships-without-a-
  reason principles this skill re-applies adversarially, after the fact.
- `09-component-design` §6.1 — the variant-vs-new-component judgment,
  reused here for the merge decision (6.2).
- `33-awwwards-judge` — the bar this skill can conflict with; see
  Decision Tree 6.3 for resolution.
- `57-immersive-experience`, `58-webgl-3d` — where this skill's
  reduction discipline applies to choreography, transitions, and
  camera work specifically, on Level 2+ surfaces.
- Dieter Rams, *Ten Principles for Good Design* — "as little design as
  possible," already cited by `design-philosophy`, the clearest
  statement of this skill's actual test.
- Apple Human Interface Guidelines — see `references/apple-hig.md`.

---

## 13. Output Format

First line states scope, from Decision Tree 6.4:

```
Scope: full reduction test
```
or
```
Scope: density-adjusted — <surface type>
```

Then:

```markdown
# Apple Judge

## Score

| Category | Score (1-5) | Evidence |
|---|---:|---|
| Reduction rigor | | |
| Inevitability | | |
| Safeguard preservation | | |
| Density judgment | | |

## Removable Elements

For every finding:
- Element:
- Location:
- Decision Tree: 6.1
- What it currently does:
- What happens if removed:
- Evidence:
- Safeguard check:
- Recommendation:
- Confidence:

## Mergeable Pairs

For every finding:
- Element A:
- Element B:
- Location:
- Decision Tree: 6.2
- Why their purposes overlap:
- Current decision count:
- Proposed conceptual merge:
- Evidence:
- Confidence:

## Inevitability Problems

The specific parts that make the experience feel accumulated rather
than inevitable, named individually — not a general impression.

## Safeguards

Every safeguard identified during the audit that must remain, and why
(§5's checklist).

## Awwwards Conflict

If applicable (6.3):
- Apple recommendation:
- Awwwards consideration:
- Conflict: yes/no
- Left unresolved for `/aesthetic-gate` reconciliation.

## Final Verdict

1. What should be removed.
2. What should be merged.
3. What must remain, and why (safeguards, density).
4. What should not be changed.
5. The single highest-impact simplification.
```

A score below 4 requires at least one concrete finding explaining what
prevents a stronger score. A score of 5 requires evidence that removal
and merging opportunities were actively tested, not merely that nothing
objectionable was found.

---

**Previous phase:** Review (`33`–`38`). This skill applies after that
gate, as a third, distinct bar.
