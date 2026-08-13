# Product Invariants — Reference

Deeper guidance for `templates/business-context-template.md` §3. An
invariant is something later design or engineering work must never
change, regardless of how reasonable a specific improvement looks in
isolation, in the moment, to whoever is making it.

## What makes something a real invariant, not just a preference

A real invariant, if violated, breaks something load-bearing — trust,
legal compliance, a safety property, a business-model assumption — not
just "looks worse" or "isn't how we'd currently do it." Test a
candidate invariant with: *if this were violated tomorrow by an
otherwise-reasonable change, what specifically would break, and for
whom?* If the honest answer is vague ("it would feel different"),
it's a style preference, not an invariant — track it in
`business-context.md`'s register work instead
(`01-design-philosophy` §2), not here.

## Cross-domain examples

- **E-commerce:** "Pricing must never be visually ambiguous." A
  redesign that makes a discount badge more prominent than the actual
  final price violates this even if the badge itself tests well.
- **Any product with destructive actions:** "Destructive actions
  require explicit confirmation." A streamlined one-click delete flow
  that removes the confirmation step violates this even if it reduces
  friction, because the friction it removes was the safeguard.
- **Checkout/conversion flows:** "Checkout cannot depend on animation
  completion." A scroll-driven or transition-gated checkout step that
  blocks form submission until an animation finishes violates this —
  see `59-immersive-performance`/`60-immersive-accessibility` for why
  this specifically matters for immersive work.
- **Multi-role products:** "Admins may access X, members may not." Any
  UI simplification that surfaces admin-only data or actions to a
  member role violates this regardless of how it improves the
  member's experience.
- **Regulated products:** A specific disclosure, disclaimer, or
  claim-avoidance rule (from `business-context.md` §2's constraints)
  that must appear or must never appear, regardless of how it affects
  conversion or visual cleanliness.

## Why this matters more for immersive work specifically

`57-immersive-experience`'s whole premise is deliberately reshaping
how information gets revealed, paced, and sequenced. That's exactly
the kind of change most likely to accidentally violate an invariant
that a static UI redesign wouldn't have touched — a pricing invariant
gets violated not by changing the price display itself, but by a
narrative-reveal sequence (`narrative-reveal.md`) that delays showing
price until after building desire, which can cross from legitimate
pacing into the exact ambiguity the invariant exists to prevent.
Check every Experience Map row (`experience-architecture.md`) against
the invariant list explicitly, not just the final static layout.

## Rule

When a downstream skill's recommendation would violate a stated
invariant, that's a `SPEC CONFLICT` per `templates/product-spec-
template.md` §5 — surfaced to the user, not resolved by quietly
picking the invariant or the recommendation.
