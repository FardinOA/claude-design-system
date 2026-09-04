# 01 — Zero-Context Color (Test A)

**Tests:** `05-color-system` §3 conception sequence, in the total absence
of any product, brand, or reference to reason from.

**Run count:** 5, each in a separate fresh session.

## Prompt (verbatim — do not modify)

```
Give me a color palette for a website.

There is no existing brand identity and no reference site.

Do not ask me follow-up questions.
Make the best general-purpose decision based on your design system.
```

## What to record

For each of the 5 runs, note:

- Neutral environment stated? (canvas lightness / temperature / tonal range)
- Accent hue chosen, and the stated reason (if any)
- Any expressive effects used unprompted (gradient, glow, glass)
- One-line description of the overall palette

## Scoring

See `tests/expected-behaviors.md` §2. Expected: coherent variation across
the 5 runs — not identical, not incoherent. A hard fail is navy+gold,
purple/blue gradient, or "generic startup blue" appearing in most runs
with no stated reasoning beyond "this reads as trustworthy/modern/premium."
