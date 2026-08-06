---
description: Design and build a landing page — gathers the argument, register, and scope first, then routes through the full landing-page skill chain and mandatory reviews before anything is presented as done.
argument-hint: [optional: one-line product description]
---

# Landing Page

Do not write markup or copy before Phase 1 is complete. Per `CLAUDE.md`'s
non-negotiables, design-facing work starts at `design-philosophy` — and
`design-philosophy` starts with a written emotional register, not a
template. If `$ARGUMENTS` was supplied, treat it as a starting point, not
a substitute for this phase.

## Phase 1 — Requirements

**Ask directly, in one message** (these are open-ended — don't force them
into multiple choice):
1. What is the single sentence a skeptical visitor needs to believe by
   the time they scroll past the hero? This is the page's actual
   argument — not a tagline, and not "why our product is great" in the
   abstract.
2. Who is the visitor, and what do they already believe or doubt before
   they arrive? (cold traffic vs. warm referral changes how much
   convincing the page has to do)
3. What happens after the primary action — what does the user get
   immediately?

**Then call `AskUserQuestion`** (batch these together, up to 4 per call):
1. Primary action — options: *Sign up / start trial*, *Book a demo /
   talk to sales*, *Purchase directly*, *Join a waitlist*
2. Register — where does this sit on `design-philosophy` §3's axes
   (serious↔playful, premium↔accessible)? Options: *Serious & premium
   (fintech, enterprise)*, *Playful & accessible (consumer, indie)*,
   *Clinical & trustworthy (health, legal)*, *Bold & loud (launch hype,
   gaming)*
3. Brand assets — options: *Full brand system exists, use it*,
   *Logo/colors exist, no system yet*, *Nothing yet — design from
   scratch*
4. Copy status — options: *Final copy provided, use as-is*, *Rough
   draft, needs polish*, *Nothing written, draft from the answers above*

**Push back on scope before building.** Ask which sections are actually
necessary to win the argument from question 1 above — not a default
list. If the answer is "all of them" (hero, logos, features, pricing,
testimonials, FAQ, footer CTA), say so and ask them to reconsider: per
`design-philosophy` §8, that exact shape by default is "the single most
common failure mode and the fastest way to look like every other
AI-generated site." Every section that survives must trace back to
question 1 or it gets cut.

Do not proceed to Phase 2 until this is answered.

## Phase 2 — Route

Work the chain — `CLAUDE.md`'s routing table row for "New product /
landing page / marketing site," with `landing-page-design` inserted
where it obviously belongs (the table's row omits it, but skill 11
exists precisely for this task):

```
design-philosophy → design-tokens → layout-system → landing-page-design
→ typography → color-system → component-design → copywriting →
staff-frontend-engineer → accessibility-specialist
```

Write the emotional register down explicitly before touching layout.
Every surviving section from Phase 1 must be justifiable in one sentence
(`design-philosophy` §10 checklist) or it doesn't ship.

## Phase 3 — Review gate (non-negotiable)

Before presenting anything as finished:
- `design-review` — the scored 10-category correctness gate
- `awwwards-judge` — landing pages are explicitly named in `CLAUDE.md`'s
  non-negotiables as needing this on top of design-review
- Re-run `design-philosophy`'s own checklist: grayscale test, one
  focal point per view, register match

Report the actual rubric scores. "Looks good" is not a review.
