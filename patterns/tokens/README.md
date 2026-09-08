# Token Patterns

Populated by `39-website-case-study` and `/inspiration-add`.
See `patterns/README.md` for the file format.

Cross-reference `02-design-tokens`, `05-color-system` and `14-dark-mode`.

This category is for techniques about **how a token layer is authored** —
naming schemes, storage form, derivation, per-theme pairing, alpha
composition — as distinct from *which* values a product should choose
(`05-color-system` decides that from the design DNA, never from here) and
distinct from how tokens are consumed in a component (`09-component-
design`).

A pattern here should explain:

1. What authoring or maintenance problem the technique solves.
2. Why it holds up as a system — what a later contributor can and cannot
   do once the scheme is in place.
3. What it costs: indirection, tooling support, browser support,
   theme scalability.
4. Where it breaks — most of these techniques are load-bearing for two
   themes and stop scaling at four.

**These files never carry a recommended palette.** A token pattern that
ends in specific hues would make its own method decorative — the same
rule as `CLAUDE.md` §8.1's "a lookup table must not end in the answer."
Values appear only as quoted evidence from the studied source, marked as
such.
