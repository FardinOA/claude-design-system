# Interaction (3D)

Pointer interaction with 3D objects — hover, click, drag — built on
raycasting (`threejs.md`). Governed by the same choreography model
`57-immersive-experience`'s `interaction-choreography.md` defines for
2D: every interaction still has a Trigger → Anticipation → Action →
Response → Transformation → Settle sequence, just with the Response/
Transformation stages expressed in 3D (material change, rotation,
camera move) instead of CSS.

## Hover

- Provide a clear affordance before the user commits to interacting —
  a subtle scale, emissive, or outline change on hover, the 3D
  equivalent of a CSS `:hover` state. An interactive 3D object with no
  hover feedback reads as non-interactive.
- Keep hover response fast (near-instant) — hover is a low-commitment
  gesture; a slow hover response reads as lag, not intentional easing.

## Click / tap

- Confirm the action happened (a settle animation, a state change) —
  see the Response/Settle stages of the choreography model. A click on
  a 3D object with no visible confirmation is indistinguishable from a
  missed click.

## Drag

- Follow `53-apple-fluid-motion`'s interruptibility and velocity-
  handoff principles for drag-to-rotate interactions — the object
  should track the pointer directly during drag (no lag), and release
  with momentum proportional to release velocity, not snap to a fixed
  end state.

## Keyboard equivalent

Every pointer-driven 3D interaction needs a keyboard path — see
`60-immersive-accessibility`'s `keyboard-navigation.md`. A
drag-to-rotate product view, for example, should also respond to
arrow keys when focused, at a fixed rotation increment per keypress.

## Rule

Never make an interaction's *only* affordance a hover state — a touch
device has no hover, so hover-only interaction discovery is invisible
on mobile. Pair it with a visible static cue (a subtle indicator icon,
label, or motion loop) that doesn't depend on pointer presence.
