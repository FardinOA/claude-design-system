# Keyboard Navigation (Immersive)

Immersive interactions must remain navigable with Tab, Shift+Tab,
Enter, Space, Escape, and arrow keys where appropriate. No keyboard
traps — ever.

## Required key support

- **Tab / Shift+Tab** — move forward/backward through every focusable
  element, including ones inside a scroll-driven, pinned, or WebGL
  surface. A pinned section must not remove its interior focusable
  elements from tab order just because it's visually "stuck."
- **Enter / Space** — activate whatever a mouse click would activate —
  applies to 3D-object interaction per `58-webgl-3d`'s
  `interaction.md` too (a focused 3D object responds to Enter/Space
  the same as a click).
- **Escape** — exits any modal-like immersive state (a full-screen
  takeover section, a pinned sequence, an expanded configurator view)
  back to normal page flow.
- **Arrow keys** — where the interaction has a natural directional
  analogue (rotating a 3D object, stepping through a horizontal
  sequence, adjusting a configurator value) — see `58-webgl-3d`'s
  `interaction.md` for the 3D-rotation case specifically.

## No keyboard traps

A keyboard user must always be able to Tab past or Escape out of any
immersive section — verify this explicitly for:

- Pinned/scroll-hijacked sequences (`57-immersive-experience`'s
  `scroll-experience.md`)
- Full-screen takeovers or modal-like immersive states
- Custom-scrolling containers (horizontal sequences, nested scroll
  regions)

## Focus visibility through effects

A visible focus indicator must remain visible even when it's on an
element inside a blurred, depth-of-field, or partially-transparent
composition (`contrast.md`) — an effect that visually de-emphasizes an
element must not also de-emphasize its focus ring below a legible
threshold.

## Testing

Walk the entire immersive experience using only the keyboard, start to
finish, including every interactive moment — not just a spot-check of
the primary CTA.

## Rule

If an interaction has no keyboard path, it does not ship — this
carries the same severity `30-accessibility-specialist` gives any
other missing keyboard access, per `58-webgl-3d`'s own explicit
framing of a missing fallback.
