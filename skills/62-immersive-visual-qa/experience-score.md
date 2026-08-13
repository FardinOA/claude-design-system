# Experience Score

The multi-dimension scoring model for a completed immersive
experience, and its non-negotiable floor rules.

## The dimensions

```text
Narrative:           /10
Art Direction:       /10
Composition:         /10
Motion:              /10
Interaction:         /10
Spatiality:          /10
Originality:         /10
Usability:           /10
Accessibility:       /10
Performance:         /10
Business Alignment:  /10
```

- **Narrative, Art Direction, Composition, Motion, Interaction,
  Spatiality, Originality** — the ceiling dimensions. These
  differentiate a passing experience from an exceptional one, and
  overlap substantially with `33-awwwards-judge`'s own rubric
  (Narrative Craft, Spatiality) — this skill's score and that judge's
  verdict should agree; if they diverge significantly, that's a signal
  one of the two evaluations missed something, worth reconciling
  explicitly rather than averaging away.
- **Usability, Accessibility, Performance** — the floor dimensions.
- **Business Alignment** — traces directly to the Experience Map's
  business-goal column (`57-immersive-experience`'s
  `experience-architecture.md`); a technically excellent experience
  that doesn't serve its stated business objective scores low here
  regardless of its other dimensions.

## The floor rule — non-negotiable

**A high ceiling-dimension score never compensates for a floor-
dimension failure.** If Usability, Accessibility, or Performance score
below a passing threshold, the overall verdict is capped at that
floor, regardless of how high Narrative/Art Direction/Motion/
Spatiality/Originality score. This is `CLAUDE.md` §3's priority
hierarchy (product correctness/usability/accessibility > performance >
aesthetic quality > spectacle) expressed as an explicit scoring rule
rather than left implicit.

## Computing the score

1. Score each dimension against its own referenced skill's rubric —
   don't invent new criteria here; Motion traces to `50-motion-craft`/
   `53-apple-fluid-motion`, Accessibility to `60-immersive-
   accessibility`, Performance to `59-immersive-performance`, and so
   on.
2. Check the floor dimensions first. If any floor dimension fails,
   report the overall verdict as blocked by that failure — do not
   average it into an overall number that could read as "mostly
   passing."
3. Only once the floor passes does the ceiling-dimension average
   become the meaningful differentiator between "solid" and
   "exceptional."

## Rule

Report floor and ceiling dimensions separately in any final verdict,
never collapsed into one blended number — a single average score is
exactly the mechanism that would let a stunning Art Direction score
quietly offset a real Accessibility failure, which is the specific
outcome this file's floor rule exists to prevent.
