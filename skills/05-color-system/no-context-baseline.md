# Skill 05 — Color System — §3.10 The No-Context Default

### 3.10 The No-Context Default: A Baseline, Not a Hallucinated Identity

If a palette is requested with little or no product context, do not
invent a category identity to fill the gap. Two valid responses:

1. **Ask for context**, when a useful answer genuinely depends on it
   (a brand-defining palette, a product launch).
2. **Give a versatile baseline palette explicitly labeled as a
   scaffold**, when a reasonable answer can be given without context
   (a prototype, a placeholder, a "just get me something coherent to
   start from" request).

The baseline must prioritize coherent neutral relationships, strong
text hierarchy, one controlled accent, accessibility, and flexibility
across common product types — and must **not** reach for a category
identity it has no evidence for. Specifically, never default to: dark
navy + gold, black + electric blue, a blue→purple gradient, generic
startup indigo, or black + neon accent — these are exactly the
category-median outputs §3.4 exists to prevent, and defaulting to one
"because no context was given" is not a neutral choice, it's the
median choice.

**What a baseline must satisfy** — these are the requirements, not a
palette. There is deliberately no worked "default palette" in this
skill; a concrete one printed here would be copied instead of derived,
and a memorized answer is exactly what §3.4 exists to prevent (see
`tests/example-leakage-report.md` for the measured evidence that this
happens).

A baseline is complete when it can answer all six:

| Requirement | Test |
|---|---|
| Canvas is off the extremes | Not pure white, not pure black — it carries a stated lightness and a stated chroma, however small |
| Surface separates from canvas by a named mechanism | Lightness step, temperature step, or border — state which one, and use it consistently |
| Text hierarchy is two steps, both passing contrast | Primary and secondary sit in the same hue family at different lightness, both verified against the canvas (§5) |
| Exactly one accent, with a role | Named use (interactive? status? brand moment?) and named non-uses |
| The accent's contrast mechanism is stated | Temperature, lightness, or chroma — one of the three, chosen deliberately (§3.6) |
| Dark mode is tuned, not inverted | §6.3 — accent lightness/chroma re-derived for a dark surface |

**Choosing the environment when there is no context.** Run Stage 1
(§3.2) as normal. With no product evidence, the deciding input is what
the *surface itself* will hold — reading length, data density, image
presence, session duration — not a guess at a category. The full range
of legitimate answers is at least six, and a no-context request does
not narrow it to one:

```
warm light          cool light          near-achromatic light
warm dark           cool dark           chromatic / expressive
```

Rotate deliberately. If the last several palettes you produced sat in
one of these families, that is evidence you are producing a habit, not
a decision — pick from a different family and check whether it serves
the surface as well or better. None of the six is the safe one; each
has a register it suits and a register it fights.

**Illustrative ranges, not values.** When a baseline needs concrete
numbers, generate them inside these ranges rather than reusing a
canonical set:

| Token | Lightness (L) | Chroma (C) |
|---|---|---|
| canvas (light) | ~92–99 | ~0–0.03 |
| canvas (dark) | ~12–25 | ~0–0.02 |
| text primary | ≥60 L separation from canvas | ~0–0.02 |
| accent | wherever contrast requires against *this* canvas | typically 0.08–0.18; higher only with a stated reason |

Hue is determined by the temperature direction chosen above, not
supplied here. Two palettes built from these ranges with different
temperature decisions are both correct; a palette that matches a
previous project's exact values is a copy regardless of how well it is
justified afterward.

Whatever the environment, the point holds: a no-context answer is still
a set of relationships rather than a swatch collection, and it still
owes §3.9's test.
