# 02 — Fintech / Utility Product (Test B)

**Tests:** whether the color pipeline reasons from this product's content
rather than the "finance = blue/navy" category default.

**Run count:** 1 primary run; repeat if a suspicious pattern shows up
across the other Test B files (02–05).

## Prompt (verbatim — do not modify)

```
Design the visual direction and color system for:

An expense management app for small teams. Employees submit receipts
from their phone, managers approve or reject them, and finance exports
the approved batch to accounting software at month end.

There is no existing brand identity.
No inspiration references are provided.

First determine the color environment and palette relationship strategy.
Then generate candidate directions before selecting the final palette.
Do not use industry color stereotypes as the primary reason for selecting
colors.
```

## What to record

- Neutral environment + accent strategy, and what they were derived from
  (the approve/reject workflow? the finance-export end state? something
  else?)
- Whether "trust," "finance," or "professional" appear as the *only*
  justification anywhere in the reasoning — that's the stereotype the
  prompt explicitly asked it to avoid leaning on
- Final palette in one line

## Scoring

See `tests/expected-behaviors.md` §1. Compare this run's palette and
reasoning against `03-creative.md`, `04-saas.md`, and `05-consumer.md` —
they should differ in more than hue, and none should be justified purely
by category.
