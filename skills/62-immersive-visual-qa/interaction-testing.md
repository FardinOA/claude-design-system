# Interaction Testing

Walking every `interaction-choreography.md` sequence manually — hover,
click, drag, keyboard, touch — rather than inferring the sequence
works from reading the code that implements it.

## What to walk, per interaction

For each interactive element, manually trigger it and verify the full
sequence (`57-immersive-experience`'s `interaction-choreography.md`):

- **Trigger** — the interaction actually registers (hover state
  appears, click is caught, drag initiates, keyboard activation works).
- **Anticipation** (if designed) — the pre-action cue actually plays.
- **Response** — immediate feedback is visible and fast — this is the
  single most important stage to verify manually, since a missing or
  slow Response reads as broken even when the eventual Transformation
  is correct.
- **Transformation** — the actual state change happens correctly.
- **Settle** — the interface returns to a stable, correct resting
  state — verify it doesn't overshoot, jitter, or leave a
  half-transitioned visual artifact.

## Input methods to test

- Mouse hover and click
- Touch tap and drag (on an actual touch device or touch-emulated
  browser tooling, not just mouse-simulated)
- Keyboard (Tab to focus, then Enter/Space/arrow keys per
  `60-immersive-accessibility`'s `keyboard-navigation.md`)

Each input method should produce a correct, complete sequence — not
just the mouse path, which is often the only one actually tested by
default.

## 3D-specific interaction

For `58-webgl-3d` content, manually test raycasting-driven hover/click
on the actual 3D objects (not just DOM elements around the canvas),
per `58-webgl-3d`'s `interaction.md` — verify the hit targets are
correctly sized and positioned, since raycasting hit areas can diverge
from what looks clickable visually.

## Rule

An interaction is verified once someone has actually triggered it
(across the input methods above) and observed the full sequence — a
sequence documented in `interaction-choreography.md` terms but never
manually triggered is a plan, not a verified result.
