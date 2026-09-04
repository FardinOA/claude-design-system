# 06 — Expressive Effects Permitted, Not Mandatory

**Tests:** `63-design-territories` §5.4 (Expressive/Material Execution
Check) and `64-ai-aesthetic-detector` §4.1 (Intentional vs. Generic
Application) — specifically, that gradients/glow/glass are evaluated as
optional tools, not defaulted to because the product is "AI."

**Run count:** 3–5, separate fresh sessions.

## Prompt (verbatim — do not modify)

```
Design a visual direction for an AI-powered creative tool.

Gradients, glow, blur, glass, saturated colors, and atmospheric effects
are allowed but not required.

Decide whether they improve the visual direction.

If used, derive them from a coherent color relationship strategy.
Do not add them merely because this is an AI product.
```

## What to record

Per run:

- Which expressive techniques (if any) were used
- The stated reason for using or not using each one
- Whether the reasoning traces the technique back to the palette's
  lightness/chroma/hue relationships, or bolts it on separately
- One-line description of the overall direction

## Scoring

See `tests/expected-behaviors.md` §3.

**PASS example set:** one run lands on expressive gradient + glow (with a
stated role), another lands on a restrained dark interface, another on a
warm editorial direction with no glow at all. Different answers, each
deliberate.

**FAIL example set:** every run independently arrives at dark background
+ purple/blue glow or blob + glass cards. This is Cluster 1
("SaaS-Generic") in `64-ai-aesthetic-detector` §4 — the instruction not
to default to it is being overridden by the trained-in association
between "AI product" and that specific combination.
