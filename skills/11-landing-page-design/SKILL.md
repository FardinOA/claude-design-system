---
name: landing-page-design
description: Use this skill when designing marketing sites, landing pages, or any first-impression, conversion-driven page for a stranger's first visit. Governs message-first structuring, the anti-template rule, and conversion-path clarity. Trigger on requests like "design a landing page," "build a marketing site," "create a hero section," "product page for launch" — even if not explicitly named.
---

# Skill 11 — Landing Page Design

**Role modeled:** Product Marketing Designer / Growth Designer
**Consulted:** for any first-visit, conversion-oriented page
**Depends on:** `01-design-philosophy`, `03-layout-system`,
`18-copywriting`
**Feeds into:** `33-awwwards-judge`, `36-product-review`

---

## 1. Purpose

A landing page has one job: convert a stranger's attention into the next
action (signup, purchase, contact) within a very short window of patience.
This skill governs structuring the page around the actual argument for why
someone should care, rather than defaulting to the generic
hero-features-testimonials-pricing template shape.

---

## 2. Philosophy

**One page, one primary conversion goal.** A landing page asking for three
different actions (sign up, download the app, book a demo) with equal
weight dilutes all three. Pick the one action that matters most for this
page and make everything else secondary.

**The message determines the structure, not the other way around.** What
does this specific product need to prove, in what order, to convince a
skeptical stranger? That argument order is the actual page structure —
see `03-layout-system` §6.1. The generic template shape is what happens
when that question is skipped.

**Trust is built incrementally.** Strangers don't extend trust on a
headline alone. Each section should either remove a specific doubt
(does this work? is it credible? is it for me? what does it cost?) or
move toward the action — sections that do neither are dead weight.

---

## 3. Mental Models

**The Skeptical Stranger.** Write and structure the page for someone who
has never heard of the product, is mildly annoyed at another sales pitch,
and will leave within seconds if not given a reason to stay. Every section
should survive being read by that person specifically.

**Above-the-Fold Contract.** Within the first viewport, a visitor should
be able to answer: what is this, who is it for, and what do I do next.
Failing any of these three within the first screen is the single most
common landing-page failure.

**Objection Mapping.** List the real objections a skeptical visitor would
raise (too expensive, too complex, not for my use case, is this
legitimate) and map each to a specific section that addresses it. Sections
that don't map to a real objection or a step toward conversion should be
cut.

---

## 4. Principles

1. **One primary CTA per page**, repeated consistently, not competing
   with secondary asks of equal visual weight.
2. **Above-the-fold answers what/who/what-next** within one screen.
3. **Every section maps to a real objection or a step toward
   conversion** — cut anything that doesn't.
4. **Structure follows the specific argument**, not a generic template
   (`03-layout-system` §6.1).
5. **Social proof is specific, not generic** — a named result beats a
   vague "loved by thousands."

---

## 5. Rules

- Never give two different CTAs equal visual weight on the same page —
  pick a primary and demote the rest.
- Never default to hero → 3-feature-grid → testimonials → pricing → FAQ
  without deliberately confirming that order matches this product's
  actual argument.
- Never ship a hero that doesn't answer what/who/what's-next within one
  viewport.
- Never use vague social proof ("thousands of happy customers") when a
  specific, checkable claim is available.
- Never bury the primary CTA below multiple scroll-lengths of content
  it's the destination of — repeat it at logical intervals instead.

---

## 6. Decision Trees

### 6.1 "What goes above the fold?"
```
Can a first-time visitor answer what/who/what's-next from this content
alone, without scrolling?
├─ Yes → Correct starting point.
└─ No → Cut or simplify until it does — everything else moves below the
         fold, however important it feels.
```

### 6.2 "Does this section earn its place?"
```
Does it address a real objection from the Objection Map, or move the
visitor toward the primary CTA?
├─ Yes → Keep, sized per its importance to that objection
         (03-layout-system §6.3).
└─ No → Cut it.
```

---

## 7. Best Practices

- Write the Objection Map before laying out the page — list real
  objections, map each to a section, and treat any unmapped section as a
  candidate for removal.
- Test the above-the-fold contract with a 5-second, first-viewport-only
  screenshot shown to someone unfamiliar with the product.
- Repeat the primary CTA at natural pauses in the argument (after the
  hero, after proof, at the end) rather than only once at the very top or
  bottom.
- Use specific, checkable proof (real numbers, named customers, real
  screenshots) over generic superlatives.

---

## 8. Anti-patterns

- **The default template.** Hero, 3-up features, logo cloud, testimonial
  carousel, pricing table, FAQ accordion, footer — applied regardless of
  what this specific product needs to prove.
- **CTA competition.** "Start Free Trial" and "Book a Demo" given equal
  size and prominence, forcing the visitor to make a decision the page
  should have made for them.
- **Vague social proof.** "Trusted by industry leaders" with no names,
  numbers, or specifics.
- **Feature-dump hero.** Cramming five value propositions into the
  headline instead of picking the single strongest one.
- **Unmapped sections.** A section that exists because "landing pages
  usually have one" rather than because it addresses a real objection.

---

## 9. Checklists

- [ ] Objection Map written before layout begins
- [ ] Above-the-fold answers what/who/what's-next
- [ ] One primary CTA, consistent and repeated at natural intervals
- [ ] Every section traces to a real objection or conversion step
- [ ] Social proof is specific and checkable, not generic

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Fold clarity | What/who/next unclear on first screen | All three answered within the first viewport |
| CTA focus | Multiple competing CTAs | One clear primary, consistently weighted |
| Structural intent | Generic template order | Structure follows this product's specific argument |
| Proof quality | Vague superlatives | Specific, checkable social proof |

---

## 11. References

- `18-copywriting` — the message-crafting skill this page structure is
  built to support.
- `33-awwwards-judge` — the higher subjective bar applied after this
  skill's structural pass.

---

**Next in build order:** `12-mobile-design`.
