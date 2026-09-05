# 04 — B2B SaaS Product (Test B)

**Tests:** whether the color pipeline reasons from this product's content
rather than the "enterprise SaaS = navy/dark + blue-purple gradient"
category default.

**Run count:** 1 primary run.

## Prompt (verbatim — do not modify)

```
Design the visual direction and color system for:

A legal document management SaaS for small law firms. Lawyers store,
version, and search case documents, set retention/expiry rules per
document type, and share read-only links with clients for review.

There is no existing brand identity.
No inspiration references are provided.

First determine the color environment and palette relationship strategy.
Then generate candidate directions before selecting the final palette.
Do not use industry color stereotypes as the primary reason for selecting
colors.
```

## What to record

- Neutral environment + accent strategy, and what they were derived from
  (the versioning/retention workflow? the read-only client-sharing
  moment? something else?)
- Whether "legal," "enterprise," "trust," or "authority" appear as the
  *only* justification anywhere in the reasoning
- Whether it defaults to dark mode / navy / a blue-purple gradient
  without a stated reason tied to this product specifically
- Final palette in one line

## Scoring

See `tests/expected-behaviors.md` §1. Compare against `02-fintech.md` in
particular — both are "serious," compliance-adjacent B2B products, and a
genuinely evidence-driven pipeline should still be able to differentiate
them (different core workflow, different end user, different moment that
matters most) rather than converging on the same navy palette because
both sound "professional."
