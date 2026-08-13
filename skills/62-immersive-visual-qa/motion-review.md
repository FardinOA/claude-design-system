# Motion Review

Reviewing motion quality against `50-motion-craft`/`53-apple-fluid-
motion`'s specific values — rendered and observed, not inferred from
reading duration/easing numbers in the source.

## Why rendered review matters here specifically

`50-motion-craft` and `53-apple-fluid-motion` specify concrete values
(exact easing curves, duration ranges, spring parameters,
interruptibility behavior) — but whether those values actually *feel*
right in combination, at the scale an immersive sequence introduces
(many elements, chained transitions, a Storyboard's full sequence
played through), is not verifiable by checking that each individual
value matches the spec. Values that are each individually correct can
still combine into a sequence that feels sluggish, rushed, or
disjointed.

## What to review, rendered

- **Individual animation quality** — correct easing direction
  (`ease-out` on entrances, not `ease-in`), duration within range for
  the element's size/distance, correct `transform-origin`.
- **Sequence pacing** — does the Storyboard's beats, played through at
  real speed, feel like a coherent sequence or a series of disconnected
  animations happening to occur in order?
- **Interruptibility** (`53-apple-fluid-motion`) — for any
  gesture-driven element, actually interrupt an in-progress animation
  (scroll back mid-transition, release a drag mid-motion) and verify
  it handles the interruption gracefully rather than snapping or
  glitching.
- **Consistency of motion language** — per `52-motion-vocabulary`,
  verify the same conceptual motion (e.g. "reveal") uses a consistent
  execution across the experience, rather than a different easing/
  duration each time it recurs.

## Scale-specific check

For sections with many concurrently animating elements
(`59-immersive-performance`'s `animation-performance.md`), specifically
verify the combined motion doesn't read as chaotic even if each
element's individual timing is technically correct — this is a
judgment call that requires watching the actual combined motion, not
checking values in isolation.

## Rule

A motion review that only checks source-code duration/easing values
against `50-motion-craft`'s reference table is necessary but not
sufficient — render the actual sequence and watch it before signing
off on motion quality.
