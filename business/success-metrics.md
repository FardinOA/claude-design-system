# Success Metrics — Reference

Deeper guidance for `templates/business-context-template.md` §1 and
`41-product-strategist` §10's success-metrics checklist item. A metric
chosen after something ships tends to be whichever one the shipped
thing happens to be good at, which measures nothing. This file governs
choosing metrics that actually validate the work, before it's built.

## The test for a real metric

Specific and measurable, stated before design starts: "40% of signups
complete onboarding within 24 hours," not "users love the onboarding
experience." If a metric can't be checked against an actual number
after launch, it isn't a metric yet — it's a hope.

## Anti-patterns specific to metric selection

- **Easy metrics.** A metric chosen because it's easy to hit, not
  because it actually measures whether the strategy worked (per
  `41-product-strategist` §8) — page views instead of activation, for
  instance, when activation is the thing that actually matters.
- **Vanity metrics for immersive work specifically.** "Time on page"
  or "scroll depth" presented as success metrics for an immersive
  experience, when neither necessarily correlates with the actual
  business goal — a visitor spending longer because a sequence is
  confusing scores identically to one spending longer because it's
  genuinely engaging. Pair any engagement metric with an outcome
  metric (conversion, comprehension-check completion, task success)
  that distinguishes the two.
- **Retrofitted metrics.** Written after the product is built, to
  match whatever happened to ship, rather than guiding what got built
  — the same anti-pattern `41-product-strategist` §8 names generally.
- **Competing north stars.** Different sections or different team
  members implicitly optimizing for different metrics because only
  one was ever written down and agreed on.

## Primary vs. secondary

Per `templates/business-context-template.md` §1 — name one primary
metric (the one that, if it moved, would mean the work succeeded) and
list secondary metrics with a stated reason each is secondary, not
primary. An immersive-specific example: for a product-demonstration
experience, "comprehension" (measured via a follow-up survey or a
task-completion proxy) might be primary, while "time spent" and
"social shares" are secondary — real signals, but not the thing that
actually validates the work.

## Metrics and the Wow Budget

`57-immersive-experience`'s `wow-budget.md` allocates intensity per
section based on business goal. The metric tied to each
high-allocation section should be checkable independently — if the
Hero gets MAXIMUM budget because it's meant to drive comprehension of
a hard-to-explain product benefit, the metric for that section is a
comprehension proxy, not a generic engagement number that would look
the same whether or not comprehension actually improved.

## Rule

Write the primary metric down, specific and measurable, before
`57-immersive-experience`'s Immersion Level gets selected — the level
decision (§6.1) explicitly requires a stated business reason, and an
unmeasurable metric can't actually validate that the selected level
was the right call after the fact.
