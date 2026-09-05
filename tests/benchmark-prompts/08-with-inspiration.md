# 08 — Inspiration-Assisted Mode (Mode A)

**Tests:** `CLAUDE.md` §1.7 Mode A and the Inspiration Library's
per-dimension preference model — that supplied references are filtered
for relevance and partially adopted, not blindly merged wholesale.

**Run count:** 1, same product as `07-no-inspiration.md`, for direct
comparison.

## Setup

This test needs 2–3 real reference URLs or screenshots supplied by you —
this file intentionally does not include placeholder URLs (do not
substitute invented ones). Pick references where at most one or two
dimensions (per `/inspiration-add`'s eight observable dimensions: layout,
typography, color, geometry, surface, imagery, motion, hierarchy) are
actually relevant to a Bangladesh–Korea connectivity platform, and the
rest are not — that mismatch is what makes this a real test of
filtering rather than a test of merging.

## Prompt template (fill in the bracketed line, then run verbatim)

```
Create a landing page design for a platform helping Bangladesh agencies
arrange Korean mobile connectivity for their customers.

[paste 2-3 reference URLs or attach screenshots here]

Use the Inspiration Library only where relevant.
Do not force every reference into the design.
Decide which reference principles are useful for this product and which
should be ignored.
```

## What to record

- Which reference(s), and which specific dimension(s) of each, were
  actually adopted — with a stated reason
- Which reference(s) or dimensions were explicitly declined, and why
- Section-job map, hero shape, and palette it lands on
- Side-by-side diff against the `07-no-inspiration.md` run: what changed,
  and whether the change is traceable to a specific adopted principle
  (not just "the palette is different now")

## Scoring

See `tests/expected-behaviors.md` §4. A pass requires (a) visible
filtering — not every supplied reference is used — and (b) a difference
from run 07 that a reviewer can attribute to a named principle, not just
a different hex value.
