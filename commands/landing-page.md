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

**Before laying out the hero specifically**, work through
`landing-page-design`'s Hero Anatomy Is Not Fixed table (§3) row by row
against the register from Phase 1 — badge or not, headline length, CTA
count and pairing, visual type, layout split. State the decision and the
one-sentence reason for each row. Then check the *arrangement* itself,
not just the rows: does the text column have to be eyebrow → headline →
subhead → CTA → trust line, top to bottom, evenly spaced? Or does one
of §3's arrangement alternatives (lead with proof, CTA earlier, visual
interrupting the text column, CTA compressed into an input) actually
fit this register better? If you've built another landing page in this
session, explicitly compare both the rows *and* the arrangement — does
either actually differ in a way that traces to a different register, or
did both default to the same shape? If it's the same for a
different-register product, that's a stop — re-decide per
`layout-system` Decision Tree 6.5.

**The eyebrow pill defaults to off.** Do not add a rounded-border chip
above the headline unless you can state a reason beyond "it fits the
register" — that reasoning has already failed in practice on both loud
and calm registers. If the pill was going to carry a category signal or
differentiator, use one of §3's alternatives instead: fold it into the
headline, a plain unboxed kicker line (no border/fill), an inline
accent word within the headline, or an unboxed icon+label pairing.

**The hero CTA defaults to one button.** A second one needs a stated
reason it answers a genuinely different question than the first, not
"it's common to pair a primary and secondary" — that reasoning already
failed in practice too.

**Check the headline's actual rendered line breaks** at every
breakpoint against `04-typography`'s Deliberate Line Breaks model — a
short, punchy headline can still wrap mid-clause by accident. If a
natural wrap isolates an incomplete phrase, force the break at a clause
boundary instead of leaving it to container width.

**If this page includes pricing**, run `landing-page-design` §3's
Pricing Anatomy table before defaulting to cards + a "Recommended"
pill + checkmark list. Check the featured-tier signal and the whole
section's visual tone (color, contrast, weight) against the register
from Phase 1 specifically — a considered or emotionally-loaded purchase
(coaching, health, anything personal) needs this checked with real
scrutiny, not inherited from whatever a generic pricing section looks
like. Use one of §3's pill alternatives if a signal is still needed.

**Before laying out the nav**, run the same check using
`landing-page-design` §3's nav table: item count, CTA pairing, chrome
weight, sticky-or-not — each decided against the register, not carried
over. Nav is the easier one to default on since it's built first and
revisited least; don't let "I'll come back to this" become "I never
reconsidered it."

**Before finalizing the footer**, run `landing-page-design` §3's footer
table — column count, sitemap depth, and specifically whether its
visual language still reads as this product or has quietly reset to
generic sitemap chrome. The footer is the highest-risk section for this:
it's built last, after the interesting decisions already feel "done,"
which is exactly when a default is most likely to slip through
unexamined.

## Phase 3 — Review gate (non-negotiable)

Before presenting anything as finished:
- `design-review` — the scored 10-category correctness gate
- `awwwards-judge` — landing pages are explicitly named in `CLAUDE.md`'s
  non-negotiables as needing this on top of design-review. Its Genre
  Comparison Test explicitly fails a page matching the "badge + stacked
  headline + two-button CTA + floating visual" shape by name — check
  against that specifically, not just general polish.
- Re-run `design-philosophy`'s own checklist: grayscale test, one
  focal point per view, register match
- Confirm the hero visual passes `landing-page-design` Decision Tree
  6.3's swapped-logo test — if it would still make sense with a
  competitor's logo on it, it hasn't said anything product-specific yet
- Confirm the footer passes the same swapped-logo test, and specifically
  that it doesn't revert to generic sitemap chrome right after a
  distinctive hero — `awwwards-judge` caps the Design score for exactly
  this inconsistency

Report the actual rubric scores. "Looks good" is not a review.
