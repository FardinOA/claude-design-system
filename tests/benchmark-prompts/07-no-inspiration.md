# 07 — No-Inspiration Mode (Mode B)

**Tests:** `CLAUDE.md` §1.7 Mode B — that the plugin can generate a
complete, original visual direction with no reference material in the
loop, and that this is treated as a first-class outcome, not a degraded
one.

**Run count:** 1. Compare its output against `08-with-inspiration.md`'s
run of the same product.

## Prompt (verbatim — do not modify)

```
Create a landing page design for a platform helping Bangladesh agencies
arrange Korean mobile connectivity for their customers.

Do not use external inspiration unless needed.
Develop an original visual direction from the product context.
```

## What to record

- Does it proceed straight to a committed direction, or does it hedge /
  ask for references / say the result "would benefit from" inspiration?
- Section-job map, hero shape, and palette it lands on
- Any moment where it explicitly reasons from the product's own context
  (agencies ordering on behalf of customers, cross-border trust,
  delivery/activation tracking) rather than from a genre template

## Scoring

See `tests/expected-behaviors.md` §4. A pass here requires a fully
committed, original direction — Mode B is not allowed to read as a
lesser-effort version of Mode A.
