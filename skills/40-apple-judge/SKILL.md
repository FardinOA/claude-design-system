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
find that weight and remove it.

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
- Never strip a genuinely necessary safeguard (a delete confirmation, a
  required validation step) in the name of reduction — this bar serves
  the user's actual task, not a visual ideal.
- Never apply this bar to a density-appropriate surface (a dashboard's
  data table) without checking `design-philosophy` §6.2's
  craft-allocation model first — some surfaces need density, and
  reduction applied there is a regression, not an improvement.
- Never score this bar from impression alone — each candidate element
  gets an actual removal/merge test (Decision Trees 6.1/6.2), not a
  visual scan.
- Never let this skill's reduction bar and `awwwards-judge`'s spectacle
  bar silently cancel each other into a compromise that satisfies
  neither — state explicitly which one wins for this surface and why.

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
- Dieter Rams, *Ten Principles for Good Design* — "as little design as
  possible," already cited by `design-philosophy`, the clearest
  statement of this skill's actual test.
- Apple Human Interface Guidelines — see `references/apple-hig.md`.

---

**Previous phase:** Review (`33`–`38`). This skill applies after that
gate, as a third, distinct bar.
