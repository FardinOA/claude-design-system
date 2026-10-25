# Skill 67 — Markup Defect Sweep: §9 Examples

## 9. Examples

> **ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT.** The numbers below
> demonstrate the arithmetic. They are not target values, recommended
> sizes, or a preferred composition. Two correct surfaces will produce
> entirely different numbers here.

**A measure finding, written as this skill writes findings.**

```text
Finding      Hero heading renders 5 lines at 1280px
Role         "One spoken statement" (11-landing-page-design §3 row 1)
Measured     container 448px inner; face advance ratio ~0.52 measured
             from the rendered face; size 56px at this width
             → CPL ≈ 448 ÷ (56 × 0.52) ≈ 15 characters
             → 71-character headline ÷ 15 ≈ 5 lines
Diagnosis    Container, not size. The section's own content column is
             considerably wider than the box the heading was placed in;
             the heading inherited a narrower prose container.
Repair       Move the heading onto the section's content container
             token; leave the scale step unchanged.
Re-check     Recomputed and re-rendered at all three widths.
Owner        This skill (build-layer); no upstream decision changed.
Evidence     Observed in browser at 3 widths.
```

Note what the finding does *not* do: it does not propose a different
typeface, a smaller scale step, or a rewritten headline, and it does not
name a utility class as the answer. It names the term of the equation
that was wrong.

**The same procedure reaching the opposite conclusion.** A second
surface, same defect class:

```text
Finding      Section heading renders 4 lines at 1440px
Role         Editorial deck, intended to read as a paragraph-scale
             statement (03-layout-system §6.3 records the intent)
Measured     CPL ≈ 52; 190-character deck ÷ 52 ≈ 4 lines
Diagnosis    Not a defect. Measure sits inside 04-typography §6.2's
             reading width; the line count matches the stated role.
Repair       None. Recorded as checked so it is not re-raised.
```

Two runs of one procedure, opposite outcomes, because the role differed —
which is the only reason the procedure is worth having.
