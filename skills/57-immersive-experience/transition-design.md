# Transition Design

Every transition communicates continuity or change — per
`immersive-principles.md`'s spatial-continuity model. This file
catalogs transition types between pages, sections, scenes, and
content/product states, and the specific thing each one communicates.

## Transition vocabulary

- **Continuity** — the transitioning element visibly persists (moves,
  scales, morphs) rather than disappearing and reappearing. Signals:
  this is the same thing, in a new state.
- **Contrast** — an abrupt visual break (a hard color/register shift)
  between two states. Signals: something genuinely different is
  starting.
- **Morphing** — one shape/element visually becomes another. Signals:
  these two things are related or equivalent, not just adjacent.
- **Spatial travel** — the transition implies movement through space
  (a camera push, a zoom-through) rather than a flat cut. Signals:
  we're moving deeper into the same world, not leaving it.
- **Fade** — the lowest-commitment transition; signals a soft,
  low-stakes handoff between unrelated or loosely related content.
- **Cut** — an instant change with no transition animation at all.
  Signals: this is intentionally abrupt, or the content genuinely
  doesn't need continuity signaling (most default page-load states).
- **Wipe** — a directional reveal. Signals: forward progress along a
  specific axis (often paired with a sequence that has an implied
  direction, like a process or timeline).
- **Parallax** — layered elements move at different rates during the
  transition. Signals: depth — this is `spatial-composition.md`'s
  layered-depth technique applied specifically at a transition moment.
- **Camera transition** — for Level 4+/`58-webgl-3d` work, an actual
  camera move between states. Signals: spatial travel, at the highest
  commitment level — see `58-webgl-3d`'s `camera-systems.md`.

## Choosing a transition

Ask what the transition needs to communicate (per the "signals" column
above) before choosing the technique — do not use a transition merely
because it is technically possible or because the animation library
makes it easy. A morph applied where the two states aren't actually
related misleads the visitor into inferring a relationship that isn't
real.

## Consistency across an experience

Once a transition vocabulary is chosen for a given kind of handoff
(e.g. "section-to-section within one narrative uses continuity;
narrative-to-utility, like reaching the footer, uses contrast"), apply
it consistently — inconsistent transition logic (sometimes continuity,
sometimes an unexplained cut, for the same kind of handoff) reads as
arbitrary rather than intentional, the transition equivalent of
`cinematic-composition.md`'s visual-rhythm requirement.

## Rule

Every transition names, in one sentence, what it communicates
(continuity, change, depth, progress) before it gets built — a
transition with no answer to "what does this tell the visitor" is
`immersive-principles.md`'s decoration failure, applied specifically
to the moment between two states rather than to a single state.
