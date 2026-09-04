---
name: design-philosophy
description: Use this skill first, before any other design or UI work, whenever the task involves creating a UI, page, component, product, or visual layout — landing pages, dashboards, apps, marketing sites, design systems. Establishes the mindset and taste filter that all downstream design decisions (tokens, layout, typography, components, motion, code) must pass through. Trigger on requests like "design a landing page," "build a premium-feeling dashboard," "make this look expensive," "create a product," or any front-end/product work where visual and emotional quality matters — even if the user doesn't name this skill directly.
---

# Skill 01 — Design Philosophy

**Role modeled:** Design Director
**Consulted:** first, always, before any token, layout, or component decision
**Depends on:** nothing — this is the root
**Feeds into:** `65-experience-strategist` (the register and moments
established here are what the journey and category experience model
get designed against) and, through it, `63-design-territories` (whose
territory generation and selection are scored against both this
skill's register and `65`'s journey), and through both, every other
skill in `design/`, `motion/`, and the visual half of `engineering/`

---

## 1. Purpose

This skill sets the taste filter every other design decision must pass
through. It does not produce tokens, layouts, or components — it produces
the *reasoning* that later skills apply. If a team skips this skill and goes
straight to component-design, the result is technically correct and
emotionally forgettable: competent, generic, interchangeable with ten
thousand other SaaS products.

A Design Director does not draw pixels. They decide what the product is
*for*, what it should feel like to the people who use it, and where the
handful of moments are that deserve real craft — then they hold every
downstream decision accountable to that.

---

## 2. Philosophy

**Design is an argument, not a preference.** Every visual decision should be
defensible in terms of what it does for the user or the message — not "I
liked it." If you can't say why a decision serves clarity, trust, hierarchy,
or emotion, it's decoration, and decoration is the first thing that should
be cut under pressure.

**Restraint is a skill, not an absence of ideas.** The instinct of a junior
designer is to add: another gradient, another shadow, another animation. The
instinct of a senior designer is to ask what can be removed without losing
meaning. Most interfaces are worse for what they include, not better for
what they lack.

**Not every screen deserves the same investment.** A dashboard's 40th data
table does not need the same craft budget as the landing page hero. Spend
craft where attention naturally concentrates — first five seconds, key
conversion moments, error states, empty states — and be efficiently plain
everywhere else. Spreading effort evenly produces an interface that is
mediocre everywhere instead of excellent somewhere.

**Consistency is a trust signal, not a style rule.** Users don't consciously
notice that your spacing is systematic. They notice, subconsciously, that
the product feels "solid," "considered," "safe to trust with my data." That
feeling is manufactured by hundreds of small consistent decisions, not one
big flashy one.

**Personality lives in constraints, not flourishes.** A product's character
should show up in restrained, specific choices — a particular type pairing,
a particular easing curve, a particular tone of copy — repeated
consistently, not in one-off "creative" moments that don't recur anywhere
else in the product.

---

## 3. Mental Models

**The Attention Budget.** Users arrive with a finite, decaying amount of
attention. Every element competing for it — color, motion, size, contrast —
spends from that budget. Design's job is to spend it on what matters (the
primary action, the key number, the thing that answers "why should I care")
and refuse to spend it on what doesn't (a decorative icon next to a label
that already says the same thing).

**The Emotional Register.** Before any pixel, decide what the product should
*feel* like on a small set of axes: serious ↔ playful, quiet ↔ loud,
understated ↔ expressive, warm ↔ clinical. A fintech dashboard and a kids'
learning app should never converge on the same type scale, motion timing, or
color saturation even if both are "well designed." Write the register down.
Refer back to it when a decision feels arbitrary.

Note what is deliberately *not* an axis here: **premium ↔ accessible**,
which this model used to include. "Premium" is an evaluation someone
makes about finished work, not a direction you can point at — putting
it on an axis meant every product aiming high got pointed at the same
trained-in median (dark, gradient, glass, oversized type) before a
single product fact was consulted. Loudness, warmth, and restraint are
real, choosable feelings; price positioning is a business fact that
belongs in `business-context.md`, and it constrains *material and
content* decisions, never a palette directly.

**The Product Argument.** Register says how it should feel. This says
what it has to *prove*, and it is the more load-bearing of the two —
a design can hit the right feeling and still be interchangeable with
any competitor's. Name what the product actually wins on: **evidence**
(proof, data, track record), **instrument** (its own behavior, watched
working), **expertise** (judgment only this team has), **craft** (how
it's made — materials, process, provenance), or something else
specific to it. This is what `63-design-territories` diverges on;
territories that share an argument are one territory with a palette
slider, however different they look.

**Signal vs. Noise.** Every pixel is either signal (communicates something
the user needs) or noise (everything else, including most decoration).
Increasing signal-to-noise ratio is usually a bigger win than any single
"delightful" flourish. When in doubt, the fix is subtraction.

**The First Five Seconds.** Users decide whether to trust and continue
within seconds of first paint, largely on gut feel driven by typography,
spacing, and color discipline — before they've read a word. Treat those
seconds as the highest-leverage design surface in the product.

**Craft is Distributed, Not Uniform.** Think of a product as a set of
"moments" (onboarding, empty state, primary conversion flow, error
recovery, settings) each with its own craft budget. Rank them. Spend
accordingly. A beautifully designed 404 page next to a broken checkout flow
is a craft-allocation failure, not a design win.

**Design Precedent Before Invention.** Before designing a major surface
from a blank page, search accumulated evidence first —
`patterns/<category>/` and `references/inspiration/` (built by
`39-website-case-study`) — rather than inventing from taste alone.
Concretely: find 3-7 patterns plausibly relevant to the surface, name
the specific problem each one actually solved (not just what it looked
like), sort them into appropriate and inappropriate for *this* product
using Decision Tree 6.4, decide explicitly what gets borrowed and what
must be original, and be able to state why in one sentence per
decision. A design produced without this step isn't wrong for lacking
precedent — it's wrong for not knowing whether precedent existed and
skipping the check anyway. This is not "look at inspiration for a
vibe" — inspiration-browsing produces mood boards; this produces a
reasoned decision about what to reuse and what to reject, per pattern.
**If the check runs and nothing clears Decision Tree 6.4 — or nothing
relevant exists to check in the first place — proceed straight to
independent design (product/task analysis → visual exploration →
design).** That is a complete, valid outcome of this step, not a
fallback: quality is judged on the finished design, not on whether a
reference was in the loop. What's not allowed is skipping the check and
inventing from a blank page without ever having looked (`CLAUDE.md`
§1.7's Mode A/Mode B distinction is this same rule, applied to the
inspiration library specifically).

**Originality Through Transformation.** A reference is evidence of a
*principle*, never a template to reskin. When a precedent from the
review above is genuinely relevant, don't copy its execution — trace it
down to the underlying principle, then re-derive a new execution from
that principle against *this* product's actual problem:

```
REFERENCE (a specific pattern that worked somewhere else)
  ↓
UNDERLYING PRINCIPLE (why it worked — the mechanism, not the pixels)
  ↓
USER PROBLEM (what this product's user actually needs solved)
  ↓
NEW PRODUCT CONTEXT (this product's register, constraints, content)
  ↓
TRANSFORMED SOLUTION (a new execution of the principle, not the
  reference's execution with the logo swapped)
```

Run the result through `11-landing-page-design` §6.3's swapped-logo
test as the check: if the transformed solution would look just as at
home on the original reference's product, the transformation didn't
actually happen — only the surface was redecorated. A transformed
solution should be traceable back to the principle it came from, and
unrecognizable as the reference's specific execution.

---

## 4. Principles

1. **Clarity beats cleverness.** If a user has to think about the interface
   instead of their task, the interface has failed, regardless of how
   original it looks.
2. **Hierarchy is the whole job.** Good design is mostly the correct answer
   to "what should the eye see first, second, third." Everything else —
   color, type, motion — exists to serve that ordering.
3. **Constraints produce identity.** A limited, deliberate palette and type
   scale, used with discipline, reads as more premium than an unlimited one
   used loosely. Scarcity of choices, well made, looks intentional.
4. **Function first, then character.** Solve the usability problem
   correctly. Only then layer in the character that makes it feel like
   *this* product and not a template.
5. **Nothing ships without a reason.** Every shadow, every animation, every
   extra color has to answer "what does this do for the user" or it gets
   cut.
6. **Match effort to attention.** Invest craft proportional to how much
   attention a surface actually receives, not evenly across the whole
   product.
7. **Design for the return visit, not just the first one.** First
   impressions matter, but daily-use products are judged more on how little
   friction they create over the 200th use than how impressive the 1st use
   was.

---

## 5. Rules

- Never add a visual element (icon, divider, shadow, gradient, badge)
  without being able to state, in one sentence, what user problem it
  solves.
- Never let more than one element on a screen compete for "most important"
  visual weight. Pick one hierarchy per view.
- Never default to a centered, symmetric, generic template shape ("hero +
  3 cards + testimonials + CTA") without deliberately deciding that shape is
  correct for this product's message. See `layout-system` for the layout
  consequences of this rule.
- Never let two products with genuinely different emotional registers
  (§3) end up with the same hero *structure* — same badge-or-not, same
  headline line count, same CTA pairing, same visual type and position.
  If only the color palette changed between them, the register work
  didn't actually reach the structure — it stopped at the surface. See
  `landing-page-design`'s Hero Anatomy Is Not Fixed section.
- Never introduce a new color, weight, radius, or shadow value that isn't
  already in the token set (see `design-tokens`) without a documented
  reason and a token update — one-off values are how systems rot.
- Never ship a "delightful" flourish (confetti, bounce, mascot) that
  appears exactly once in the product and nowhere else. If it's worth
  doing, it's worth being a repeated part of the product's voice.
- Never treat accessibility, performance, or empty/error states as
  afterthoughts to "real" design — they are real design, arguably the part
  that separates professional from amateur work.
- Never let brand/marketing polish stop at the landing page while the
  actual product experience is left generic — the product *is* the brand
  for retained users.
- Never design a major surface from a blank page when relevant precedent
  exists in `patterns/` or `references/inspiration/`. Run Design
  Precedent Review (§3) first — inventing without checking what's
  already been extracted and rated is how the system re-discovers
  problems it already has documented answers for.

---

## 6. Decision Trees

### 6.1 "Should this element exist?"

```
Does removing it change what the user understands or can do?
├─ Yes → Keep it. Now: does it compete with something more important
│        for attention?
│        ├─ Yes → Demote its visual weight (size, color, contrast) until
│        │        it supports rather than competes.
│        └─ No  → Ship it.
└─ No  → Cut it. "It looks nice" is not a yes.
```

### 6.2 "How much craft does this surface deserve?"

```
How often / how early do users see this surface?
├─ First 5 seconds of first use (hero, onboarding step 1) → High craft.
│  Custom detail expected.
├─ Core loop, used daily/weekly (main dashboard view, primary action) →
│  High craft, but favor speed and consistency over novelty — this is
│  where "boring and fast" beats "impressive and slow."
├─ Occasional but high-stakes (checkout, delete confirmation, error
│  recovery) → High craft on clarity and trust signals specifically;
│  novelty is actively undesirable here.
└─ Rare / edge case (empty search results, settings sub-page) →
   Systematic craft only — use the design system correctly, don't
   custom-design it, but don't leave it broken or unstyled either.
```

A footer doesn't map cleanly onto any single branch above — it's seen by
nearly everyone but focused on by almost no one, which is exactly why it
tends to get **zero** craft by default rather than the *systematic*
craft the "rare/edge case" branch actually calls for. Systematic still
means on-register: a footer under a spectacle-register hero shouldn't
revert to generic chrome just because it isn't a high-craft moment — see
`11-landing-page-design` §3's footer table for the concrete decisions.

### 6.3 "Is this decoration or signal?"

```
Does it communicate state, hierarchy, or affordance
(e.g. a color that means "error," a size that means "primary")?
├─ Yes → It's signal. Keep, and make sure it's the *only* thing that
│        signals that particular meaning (don't have two different visual
│        languages both meaning "important").
└─ No  → It's decoration. Ask: does the emotional register (Section 3)
         call for some decoration here, deliberately? If yes, keep it
         minimal and consistent with the rest of the product's decoration
         vocabulary. If no clear answer, cut it.
```

### 6.4 "Is this reference precedent appropriate to borrow from?"

Run every candidate pattern found during Design Precedent Review (§3)
through this before deciding to borrow from it. Check the candidate
against this product on all ten axes — product category, user intent,
emotional register, information density, business model, conversion
goal, surface type, interaction model, brand personality, technical
constraints (the full checklist, with worked examples, lives in
`patterns/README.md`'s Context Transfer Analysis section, which this
tree is the design-time entry point for):

```
How many of the ten axes above genuinely match this product, not just
superficially resemble it?
├─ Most axes match, especially register and information density →
│  HIGH transferability. Borrow the underlying mechanism directly, then
│  still run it through Originality Through Transformation (§3) before
│  execution — high transferability licenses reusing the *reasoning*,
│  never the pixels.
├─ Some axes match, but at least one major one (register, business
│  model, or conversion goal) diverges → MEDIUM transferability. The
│  principle may still apply, but the execution needs real adaptation,
│  not a light reskin — treat the mismatch as the specific thing
│  Originality Through Transformation has to resolve.
├─ Only surface-level similarity (it "looks like" this product's
│  category but the underlying job is different) → LOW transferability.
│  Note it as a candidate that's easy to reach for wrongly; borrow
│  the general idea at most, and say explicitly what's being left
│  behind and why.
└─ The pattern's transferability rating is already ★★☆☆☆ or lower in
   its own `patterns/` file, or a core axis (business model, register)
   is directly contradictory → DO NOT TRANSFER. Record why it was
   rejected — that's real design reasoning, not wasted research.
```

Never skip straight from "I found a pattern that looks relevant" to
using it — the whole point of Design Precedent Review is that the
search surfaces candidates, and this tree is what actually decides
which ones earn a place in the new design.

---

## 7. Best Practices

- Write the product's emotional register down explicitly (see Mental
  Models §3) before any visual work starts, and reference it in design
  reviews — "this shadow is too loud for our register" is a real, usable
  critique.
- Rank the product's key "moments" by attention and stakes before starting,
  so craft budget is allocated on purpose, not by whoever designed that
  screen last.
- Run Design Precedent Review (§3) before designing any major surface:
  pull 3-7 candidates from `patterns/<category>/` and
  `references/inspiration/`, filter them through Decision Tree 6.4, then
  transform whatever survives through Originality Through Transformation
  (§3) rather than executing it as found. Prefer editing an existing,
  appropriately-transferable pattern to inventing a new one from
  scratch — a new pattern has to earn its place; reuse of a *principle*
  (never a reused execution) is free trust.
- Look at the product with color and imagery temporarily stripped
  (grayscale, no icons). If the hierarchy still reads clearly from type
  size/weight and spacing alone, the structure is sound. If it collapses,
  fix structure before adding color back — color should reinforce
  hierarchy, not create it.
- Sit with a design for a day before calling it final. Flourishes that felt
  necessary in the moment often reveal themselves as noise on a second
  look.
- When stuck between two directions, ask which one is easier to explain in
  one sentence to a new team member. Simplicity of explanation usually
  correlates with simplicity of experience.

---

## 8. Anti-patterns

- **Template shape by default.** Centered hero, three feature cards,
  logo cloud, testimonial carousel, pricing table, FAQ accordion, footer —
  in that order, on every project, regardless of what the product actually
  needs to communicate. This is the single most common failure mode and the
  fastest way to look like every other AI-generated site.
- **The other template shape.** Badge pill above the headline, a big
  bold headline stacked across 3-5 lines, a gray one-paragraph subhead,
  a solid-brand-color primary button next to an outline/dark secondary
  button, and a floating card or abstract diagram on the right — applied
  to a loud consumer utility app and a calm enterprise SaaS platform
  alike, with only the palette swapped. This is just as generic as the
  centered template; it just doesn't feel that way because it isn't
  centered. Two products with different registers producing this same
  anatomy is the signal, not the color difference between them.
- **Decoration as a substitute for hierarchy.** Adding a gradient or a
  glow to make something "pop" instead of fixing its size, weight, or
  position in the actual hierarchy.
- **Uniform craft.** Spending equal polish on the settings page and the
  landing hero, which either wastes effort or under-serves the moment that
  actually matters.
- **One-off delight.** A single animated mascot or confetti burst that
  never recurs — reads as a demo trick, not a product trait.
- **Copying without understanding why.** Lifting a pattern from a popular
  product (e.g., a glassmorphic card) without understanding what problem it
  solved there, then applying it somewhere the underlying problem doesn't
  exist.
- **Inventing without checking precedent.** The mirror image of copying
  without understanding: designing a surface from scratch without first
  running Design Precedent Review (§3), and so re-solving a problem
  `patterns/` already has a rated answer for — or worse, landing on the
  same generic template shape (§8, "Template shape by default") that
  precedent review would have surfaced and ruled out on purpose.
- **Treating polish as the last 10%.** Leaving accessibility, empty states,
  loading states, and error states unstyled until "later," which
  communicates — accurately — that they were an afterthought.
- **Confusing busy with rich.** Filling whitespace because it "feels
  empty" rather than trusting that whitespace is doing hierarchy work.

---

## 9. Examples

**Generic (template-driven) hero:**
> Centered headline, centered subhead, centered CTA button, centered
> illustration below. Same shape as ten thousand other SaaS landing pages.
> No decision was made — a default was accepted.

**Deliberate hero (same content, philosophy applied):**
> Headline left-aligned and oversized to dominate the attention budget
> immediately (Mental Model: Attention Budget). Subhead reduced to a single
> clarifying sentence — cut from three to one because two were redundant
> with the headline (Principle: nothing ships without a reason). CTA is the
> only saturated color on the screen so it's unambiguous what to do next
> (Principle: hierarchy is the whole job). Supporting visual placed
> asymmetrically right, sized to *not* compete with the headline for first
> glance (Decision Tree 6.1).

**Craft allocation in practice:**
> An analytics dashboard spends its craft budget on the primary chart
> (custom empty state, custom loading skeleton, careful number formatting)
> and deliberately uses plain, systematic, unremarkable styling for the
> 12 secondary settings pages nobody visits in their first month. This is
> not laziness — it's the correct allocation per Decision Tree 6.2.

---

## 10. Checklists

**Before any visual work starts:**
- [ ] Emotional register written down (serious↔playful,
      quiet↔loud, understated↔expressive, warm↔clinical)
- [ ] Key "moments" ranked by attention and stakes
- [ ] One sentence written describing what the product should feel like
      compared to its closest competitor
- [ ] Design Precedent Review run: 3-7 candidates pulled from
      `patterns/` and `references/inspiration/`, each filtered through
      Decision Tree 6.4, before any original design work begins

**Before calling a screen/component done:**
- [ ] Every element on screen can be justified in one sentence
- [ ] Only one thing reads as "most important" at first glance
- [ ] Grayscale test passed — hierarchy survives without color
- [ ] No new one-off token, color, or flourish introduced without
      updating the system
- [ ] Craft level matches the surface's actual attention/stakes ranking
- [ ] Empty, loading, and error states have received real design
      attention, not just "we'll add a spinner"

---

## 11. Self-Review Rubric

Score each 1–5. Anything below 4 needs another pass before handoff to
`design-tokens` / `layout-system` / `component-design`.

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Hierarchy clarity | Multiple competing focal points | One unmistakable focal point per view |
| Justification | Elements exist because they "look nice" | Every element traces to a stated user need |
| Restraint | Decoration outnumbers signal | Decoration is minimal, consistent, and register-appropriate |
| Craft allocation | Effort spread evenly regardless of stakes | Effort concentrated on high-attention, high-stakes moments |
| Distinctiveness | Indistinguishable from a generic template | Recognizably *this* product from structure alone, grayscale |
| Consistency | One-off flourishes with no recurrence | Character expressed through repeated, systematic choices |
| Precedent grounding | Designed from scratch with no check against `patterns/` or `references/inspiration/` | Precedent reviewed (§3), transferability rated (Decision Tree 6.4), and any borrowed principle transformed, not copied |

---

## 12. References

- Dieter Rams, *Ten Principles for Good Design* — the restraint argument in
  its original, strongest form.
- Refactoring UI (Wathan & Schoger) — practical hierarchy and contrast
  techniques; see `references/refactoring-ui.md` for condensed notes.
- Apple Human Interface Guidelines — clarity, deference, depth as design
  values; see `references/apple-hig.md`.
- Material Design 3 — systematic token-driven design at scale; see
  `references/material3.md`.
- Nielsen Norman Group — usability and hierarchy research backing the
  "clarity beats cleverness" principle; see `references/nng.md`.

---

**Next skill in build order:** `65-experience-strategist` — takes the
register and hierarchy decisions made here and turns them into a user
journey, a category-aware experience model, and a section-job map
(`experience-model.md`) *before* `63-design-territories` generates and
scores at least 3 genuinely divergent visual directions capable of
carrying that journey. That territory's output (`design-dna.md`) is
what `02-design-tokens` then translates into the concrete, closed set
of values (color, type, spacing, radius, shadow, motion) every later
skill must draw from. See `CLAUDE.md` §0 for the full sequence.
