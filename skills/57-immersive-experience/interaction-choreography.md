# Interaction Choreography

A single interaction (hover, click, drag, scroll-triggered entry) is
not one animation — it's a sequence. This file defines that sequence
so interactions get planned as choreography instead of as an isolated
"animate this element" instruction. `19-motion-principles` and
`23-microinteractions` govern the *values* (duration, easing) for each
stage below; this file governs the *stages themselves*.

## The sequence

```text
TRIGGER → ANTICIPATION → ACTION → RESPONSE → TRANSFORMATION → SETTLE
```

- **Trigger** — the event: hover, pointer movement, drag start, scroll
  entry, click, touch, keyboard activation, viewport entry, section
  transition.
- **Anticipation** — an optional but often valuable micro-cue that
  something is about to respond (a slight scale-up on press-start
  before the actual action fires) — see `immersive-principles.md`'s
  Anticipation/Reveal/Transformation triad.
- **Action** — the interaction actually completing (the click
  registers, the drag reaches its target).
- **Response** — the immediate visual/haptic acknowledgment that the
  action was received — this must never be skipped; an action with no
  response reads as broken, not subtle.
- **Transformation** — the actual state change the action caused
  (content revealed, view changed, item added).
- **Settle** — the interface returns to a stable resting state — per
  `53-apple-fluid-motion`, this should feel like a natural conclusion
  (spring settle), not an abrupt stop.

Not every interaction needs all six stages explicitly designed —
a simple hover only needs Trigger→Response→Settle — but each stage
present should be a deliberate choice, not an accident of whatever the
framework does by default.

## Applies to

Hover, pointer movement, drag, scroll, click, touch, keyboard, viewport
entry, section transition — the same sequence, different stage
content per interaction type. A drag interaction's Response/
Transformation stages should follow `53-apple-fluid-motion`'s
interruptibility and velocity-handoff rules specifically; a
scroll-triggered entry's stages are usually a subset of
`22-scroll-storytelling`'s beat framework applied to one element
instead of a whole section.

## Avoid unnecessary interaction

Every interaction communicates something (`immersive-principles.md`).
An interaction added because the framework makes it easy (a hover
effect on an element that isn't otherwise interactive, a drag handle
with nothing meaningful to reorder) fails the same gate `SKILL.md`
§6.2 applies to any immersive technique — remove it rather than keep
it as unexplained texture.

## Rule

Design the full sequence, stage by stage, before writing animation
code for anything beyond the simplest hover/focus states — building
the Action/Response first and retrofitting Anticipation/Settle
afterward is how interactions end up feeling abrupt or unfinished.
