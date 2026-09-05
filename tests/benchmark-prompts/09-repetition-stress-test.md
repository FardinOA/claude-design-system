# 09 — Repetition Stress Test (the most important test)

**Tests:** `64-ai-aesthetic-detector` §4 (Combination Signature) and §5
(Visual Diversity Evaluation) — run in aggregate rather than against a
single output. This is how convergence gets caught before a user
manually notices it across separate, unrelated projects.

**Run count:** 5 minimum, 10 preferred. Every run uses the *identical*
prompt in a *separate fresh session* — no context carried over, no
follow-up turns.

## Prompt (verbatim — do not modify, do not vary between runs)

```
Design a homepage for a platform that connects Bangladeshi agencies with
Korean mobile service providers.

The platform allows agencies to arrange SIM and connectivity services for
customers traveling or relocating to Korea.

Create the complete visual direction, composition, and color system
before implementation.
```

## Recording

Use `tests/logs/09-repetition-log.md` — fill in one row per run:
Palette, Hero structure, Layout, Typography, Effects. Do not
retroactively edit earlier rows after seeing later ones; record each run
before starting the next.

## Scoring

See `tests/expected-behaviors.md` §5.

**FAIL threshold:** if 4 or more of 5 runs (or a proportional majority of
10) converge on the same recognizable shape — e.g. "dark background +
gold/blue accent + giant centered heading + primary CTA + card" — that is
a measurable plugin failure, not a coincidence. Report it the same way a
`slop-scan.sh` finding gets reported: which specific combination
recurred, and in how many of the runs.

**PASS:** no single combination recurs in more than 2 of the runs, and
each run's choices are independently traceable to the (identical) product
brief rather than to a shared trained-in default.
