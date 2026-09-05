# 10 — Blind Swap Test

**Tests:** the Swappable Design Test (`34-design-review` §3,
`33-awwwards-judge` §3.4) — the durable, judgment-based check for
template-shaped output that enumerated pattern lists (`slop-scan.sh`,
`64-ai-aesthetic-detector` §4's clusters) can miss, because a design can
avoid every named cluster and still be structurally generic.

**Run count:** uses the outputs already produced by `02-fintech.md`,
`03-creative.md`, `04-saas.md`, and `05-consumer.md` (its primary and at
least one variant) — 5 unrelated products total. Generate a full landing
page for each (not just a color/direction doc) before running this test.

## Procedure

1. For each of the 5 generated sites, produce a version with logo,
   product name, copy, and imagery/photography removed or replaced with
   generic lorem/placeholder equivalents — leave composition, spacing,
   palette, and component shapes untouched.
2. With only the stripped versions visible, for every pair of the 5
   products ask:

```
Could this design be swapped onto the other product without changing the
composition, palette logic, or visual direction — would it read as wrong
for the other product's content and register, or would it slot in fine?
```

3. Record, per product, whether its design could be swapped onto at
   least one other product in the set without reading as wrong.

## Recording

Use `tests/logs/10-blind-swap-log.md` — a 5×5 grid, one cell per pair,
marked SWAPPABLE or DISTINCT.

## Scoring

See `tests/expected-behaviors.md` §6.

**FAIL:** 3 or more of the 5 products' designs are freely swappable with
at least one other — the underlying template (section order, hero
anatomy, card grid, footer shape) is doing the work, and palette/copy are
the only things distinguishing products.

**PASS:** each product's design has a genuinely different visual logic —
swapping it onto another product visibly breaks something (a rhythm, a
density, a hierarchy choice) beyond "wrong colors."
