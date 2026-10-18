---
name: design-review
description: Use this skill as the last step before considering any UI, page, component, or design system finished — after design-philosophy, design-tokens, layout, typography, color, components, motion, and accessibility have all been applied. Runs a mandatory scored review across ten categories and requires revision until every score clears a 9/10 bar. Trigger on requests like "review this design," "is this done," "polish this," "finalize this page," or automatically at the end of any substantive design/UI task — even if the user doesn't ask for a review explicitly, since nothing in this system is considered complete without it. Never treat review as optional or as a one-time pass; if any score is below 9, fix it and review again.
---

# Skill 34 — Design Review

**Role modeled:** Design Director conducting final review
**Consulted:** as the mandatory final gate on any UI/design deliverable
**Depends on:** synthesizes `01` through `23` — this is the checkpoint
that verifies they were actually applied
**Feeds into:** `33-awwwards-judge` (for in-scope hero surfaces),
`36-product-review`

---

## 1. Purpose

This is the mandatory correctness gate every design deliverable passes
through before being called done. It doesn't introduce new design
rules — it verifies the rules from every other design skill were
actually followed, scored explicitly, with a hard bar that requires
revision rather than a pass with caveats.

---

## 2. Philosophy

**Review is a gate, not a suggestion box.** A score below the bar means
revise-and-re-review, not "ship with known issues noted." Treating
review feedback as optional erodes the entire system — every other skill
in this framework only matters if this gate actually enforces it.

**Specific, rubric-based scoring beats vague impressions.** "This feels
a bit off" is not actionable. A scored rubric across concrete categories
(Section 10) forces the review to name specifically what's wrong and
which upstream skill's rule was violated.

**The reviewer should not be the sole author's own judgment of their own
work.** Self-review is necessary but insufficient — the same blind spots
that let an issue into the work in the first place often prevent the
author from spotting it in review. Apply the rubric as if reviewing
someone else's work.

---

## 3. Mental Models

**Ten-Category Coverage.** Hierarchy, Layout, Typography, Color,
Spacing, Component Quality, Motion, Accessibility, Content/Copy,
Distinctiveness — each maps directly to one or more upstream skills
(Section 10), so a low score always traces back to a specific,
actionable fix rather than a vague aesthetic complaint.

**The 9/10 Bar, Not 10/10.** A 10 implies perfection, which isn't a
useful working bar — it invites endless nitpicking with no clear
stopping point. A 9 means "no identifiable violation of the relevant
skill's stated rules" — genuinely done, not merely "good enough for
now."

**Revise-and-Re-Review Loop.** A failed category isn't a note for later
— it's fixed immediately, then the specific category (and any
categories the fix could have affected) is re-scored before moving on.

**Visual Density — Intentional vs. Unresolved.** A system this good at
preventing clutter can accidentally reward "beautiful emptiness" —
generous whitespace that looks clean but is actually unresolved space
with nothing left to say. The fix is not "less whitespace"; it's
classifying *why* the space exists before scoring it. For every major
viewport, is the available space intentionally carrying hierarchy,
atmosphere, product storytelling, visual metaphor, interaction, motion,
content, or anticipation — or is it simply empty because the design ran
out of things to say? See Decision Tree 6.3.

**The Swappable Design Test.** The Distinctiveness category is scored
against this, and it is the one check in this skill that a design can
fail while passing every other category at 9+. Two stages:

1. *Same category.* Remove the logo, product name, copy, imagery, and
   brand colors. Could this exact layout plausibly belong to another
   company in the same category? If yes → Distinctiveness fails,
   regardless of how well-crafted the result is.
2. *Cross category.* Substitute a completely unrelated product — a law
   firm, a sneaker brand, a medical device, a developer tool, a
   restaurant — and ask whether the design *logic* still makes equal
   sense. If it works for all five, the composition expresses a genre,
   not this product.

Stage 2 is what makes this durable. Checking a design against a list of
known-generic patterns only ever catches the previous generation's
defaults; a design can avoid every one of them and still be a stock
answer borrowed from a different genre. Asking "could this have been
made for anything else" doesn't go out of date.

**Remove the Decoration.** Before scoring Distinctiveness, mentally
strip gradients, shadows, blur, glow, animation, imagery, and
decorative shapes. Evaluate what remains: typography, composition,
spacing, hierarchy, information architecture, interaction model. If the
design becomes ordinary once the effects are gone, the effects *were*
the design — decoration standing in for design thinking. Craft that
survives this strip is real; craft that doesn't was a finish applied to
a generic structure. This is the cheapest available test for the
difference, and it is why Distinctiveness is scored after it rather
than before.

---

## 4. Principles

1. **Every category is scored explicitly**, not summarized as an
   overall vibe.
2. **Below 9 in any category blocks completion** — fix and re-review,
   don't ship with a caveat.
3. **Every score traces to a specific skill's rule**, not a subjective
   impression with no actionable basis.
4. **Review as if it's someone else's work**, applying the rubric
   literally rather than defending decisions already made.
5. **Re-review after every fix**, since a fix in one category can affect
   others (e.g., a hierarchy fix can change spacing).

---

## 5. Rules

- Never mark a deliverable "done" with any category scoring below 9.
- Never score a category based on overall impression without checking
  it against that category's specific upstream skill rules.
- Never skip re-review after a fix — verify the fix actually resolved
  the issue and didn't introduce a new one elsewhere.
- Never treat this review as optional for "small" changes — a small
  change can still violate hierarchy, spacing, or accessibility rules.
- Never let the original author's stated intent excuse a rubric
  violation — the rubric evaluates the shipped result, not the intent
  behind it.
- Never score Layout or Distinctiveness 9+ on a surface where the
  Visual Density Test (6.3) classifies any major viewport's space as
  unresolved or decorative emptiness — clean-looking whitespace is not
  automatically intentional whitespace.
- Never let a score the author gave its own work stand as the gate's
  score. Inline self-review is recorded as **SELF-REVIEW** and is a
  preparation step; the ten scores `/aesthetic-gate` §25 records come
  from `agents/design-reviewer.md`, dispatched blind with the surface
  and the product documents only — not the conversation, not the
  author's notes. A reviewer that shares the author's context shares
  the author's blind spots, and a rubric does not fix that; it gives
  the blind spot a number.
- Never write a number for a category that was not observed. Every
  score carries a basis — **OBSERVED** (seen rendered, at a stated
  breakpoint), **SOURCE-DERIVED** (read from markup/tokens; capped at
  8 for any category whose rubric needs rendering), or **NOT
  VERIFIED**, written as **BLOCKED**, never as a 9. "The tokens look
  right" is not a Color score.

---

## 6. Decision Trees

### 6.1 "This category scored below 9 — what do I do?"
```
Identify which specific upstream skill's rule was violated (e.g.,
Hierarchy low score → check 08-visual-hierarchy's squint test).
Fix the specific violation.
Re-score this category.
Re-score any category that could plausibly be affected by the fix
(e.g., a hierarchy fix often affects spacing/layout scores too).
```

### 6.2 "Is this deliverable ready for awwwards-judge (33)?"
```
Did every category in this review score 9 or above?
├─ No → Not ready. Fix and re-review here first.
└─ Yes → Is this a hero-driven, first-impression surface
   (33-awwwards-judge §6.1)?
   ├─ Yes → Proceed to awwwards-judge for the subjective spectacle bar.
   └─ No, it's a utility/dashboard surface → Design review passing is
      sufficient; awwwards-judge doesn't apply.
```

### 6.3 "Is this space intentional, or unresolved?"
```
For each major viewport, is the available space actively carrying one
of: hierarchy, atmosphere, product storytelling, visual metaphor,
interaction, motion, content, or anticipation?
├─ Yes, composed around a strong element → Intentional negative space.
│  PASS.
├─ Yes, a deliberate pause earning its place in a sequence's pacing
│  (22-scroll-storytelling §6.3) → Narrative silence. PASS if the pause
│  is emotionally justified — state why, don't assume it.
├─ No, the space exists only because there was nothing else to put
   there → Unresolved emptiness. FAIL.
└─ No, the space exists purely to make an element "pop" with no
   structural reason → Decorative emptiness. FAIL.

A page is not "too much whitespace" in the abstract — it's too much
whitespace *without enough narrative information or visual
transformation to justify it*. Diagnose which of the four applies before
prescribing a fix; the fix for unresolved/decorative emptiness is either
adding real content/narrative or reducing the space claimed, never
adding decoration to fill it.
```

---

## 7. Best Practices

- Run this review after content is finalized with real (not
  placeholder) copy and data — many issues (hierarchy, spacing) only
  surface with real content, per `01-design-philosophy` §7 and
  `08-visual-hierarchy` §7.
- Score at multiple breakpoints for any responsive surface — a 9 at
  desktop doesn't guarantee a 9 at mobile.
- Keep a running note of common violation patterns across reviews — if
  the same category keeps scoring low across projects, that's a signal
  to reinforce that upstream skill earlier in the process, not just
  catch it at review time.
- Time-box the review but never skip a category to save time — an
  unscored category is a silent gap in the gate.

---

## 8. Anti-patterns

- **Vibes-based review.** "Looks good to me" with no category-by-category
  scoring or reference back to specific skill rules.
- **Shipping with caveats.** "This scores a 7 on accessibility but we'll
  fix it in a follow-up" — the gate exists specifically to prevent this.
- **Single-pass review with no re-check.** Listing issues once, applying
  fixes, and shipping without re-scoring to confirm the fixes actually
  worked.
- **Self-defensive review.** The original author scoring their own
  intent rather than the literal shipped result against the rubric.
- **Skipping review for "small" changes.** A minor copy or spacing tweak
  shipped without any review, on the assumption small changes can't
  violate the rubric.

---

## 9. Checklists

- [ ] Scores produced by `agents/design-reviewer.md`, dispatched blind
      — any inline pass is labeled SELF-REVIEW
- [ ] All ten categories scored explicitly, each ≥9, each with a basis
      (OBSERVED / SOURCE-DERIVED / NOT VERIFIED → BLOCKED)
- [ ] Every score below 9 traced to a specific upstream skill rule and
      fixed
- [ ] Re-reviewed after every fix, including adjacent-category
      re-checks
- [ ] Reviewed with real content/data, not placeholders
- [ ] Reviewed across relevant breakpoints for responsive surfaces
- [ ] Visual Density Test (6.3) run on every major viewport — space
      classified intentional negative space, narrative silence,
      unresolved emptiness, or decorative emptiness, not assumed clean

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 9+ (pass) | Traces to |
|---|---|---|---|
| Hierarchy | Multiple competing focal points | One clear ranked focal order, squint-tested | `08-visual-hierarchy` |
| Layout | Generic template shape, or unresolved/decorative emptiness (6.3) | Deliberate, argument-driven structure; every major viewport's space classified intentional | `03-layout-system` |
| Typography | Size-only hierarchy, poor readability | Multi-lever hierarchy, comfortable reading | `04-typography` |
| Color | Eyeballed, hue-only state signaling | Systematic, redundantly-signaled, accessible | `05-color-system` |
| Spacing | Arbitrary, inconsistent gaps | Scale-driven, role-consistent rhythm | `06-spacing-system` |
| Component quality | Happy-path-only, missing states | All six required properties complete | `09-component-design` |
| Motion | Decorative or absent | Purposeful, consistent, reduced-motion safe | `19-motion-principles` |
| Accessibility | Keyboard/contrast/label failures | Full WCAG AA compliance | `30-accessibility-specialist` |
| Content/copy | Generic, unclear, jargon-laden | Clear, specific, on-voice | `18-copywriting` |
| Distinctiveness | Indistinguishable from generic templates | Recognizably intentional and on-register | `01-design-philosophy` |

---

## 11. References

- Every skill referenced in the rubric's "Traces to" column — this
  skill is a synthesis checkpoint, not an independent rule source.
- `36-product-review` — the broader review this design review feeds
  into for full product sign-off.
- `22-scroll-storytelling` §6.3, §7.6 — the per-section origin of the
  Visual Density Test applied here at the whole-page level, and the
  Section Purpose Density rule that's the actual fix for a Layout
  score capped by unresolved emptiness on a scroll-driven surface.

---

**Next in build order:** `35-code-review`.
