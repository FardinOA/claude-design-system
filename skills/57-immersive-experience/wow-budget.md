# Wow Budget

`01-design-philosophy` §3's Attention Budget, restated as an explicit,
mandatory per-section allocation for immersive experiences — the whole-
experience counterpart to `attention-management.md`'s within-a-moment
hierarchy.

## The allocation

State this explicitly per project, before implementation:

```text
Hero:               MAXIMUM
Primary story:      HIGH
Supporting sections: MEDIUM
Utility:             LOW
Footer:              MINIMAL
```

This is an illustrative default shape, not a fixed template — the
actual allocation traces to the Experience Map
(`experience-architecture.md`)'s business-goal column: whichever
section carries the most business-critical communicative weight gets
the highest budget, regardless of its position on the page.

## What this budget prevents

Without an explicit allocation, AI-generated (and, just as often,
human-generated) immersive work tends to converge on applying every
available technique everywhere: animation + particles + gradients +
parallax + blur + 3D + magnetic cursor + text effects + transitions,
uniformly. That isn't immersive — it's visual noise, and it's the
single most common failure mode this whole skill exists to prevent.
Explicitly naming which sections get LOW/MINIMAL budget is what makes
the HIGH/MAXIMUM sections register as such by contrast.

## The required rhythm

```text
QUIET → BUILD → WOW → QUIET → DISCOVERY → CONVERSION
```

Not every section is a peak. A quiet section immediately before a
high-budget one is not a missed opportunity to add more — it's what
makes the high-budget section land. The best immersive sites have
contrast: quiet → anticipation → spectacle → quiet → discovery,
never sustained maximum intensity from top to bottom.

## What's explicitly bounded by a low/minimal budget

At MINIMAL/LOW allocation:

- No constant particle effects, parallax, or ambient motion.
- No stacked postprocessing/blur effects (`58-webgl-3d`'s
  `postprocessing.md` rule applied at the section level).
- No unnecessary cursor effects.
- Text renders and reads immediately — no entrance choreography that
  delays legibility for a utility section (footer links, legal text,
  a settings panel).

## Rule

State the budget per section before implementation, the same way the
Experience Map states business/user goals per section — a section
built without a stated budget tends to default to whatever level of
effort felt satisfying while building it, which is exactly the
uniform-maximum-intensity failure this file exists to prevent.
