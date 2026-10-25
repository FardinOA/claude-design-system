# 53-apple-fluid-motion — §7 Best Practices: direct manipulation, spatial consistency, gesture design, frame smoothness

## 7. Best Practices

### Response and direct manipulation

```css
/* Feedback lives on the press, and it's instant */
.button:active {
  transform: scale(0.97);
  transition: transform 100ms ease-out;
}
```

- Audit every latency on the input path — debounces, artificial
  timers, transition waits, the legacy ~300ms tap delay. Anything not
  essential is a regression against directness.
- Use Pointer Events with `setPointerCapture` so tracking continues
  even once the pointer leaves the element's bounds, and respect the
  offset from *where the user grabbed it* — snapping to the element's
  center on grab breaks the illusion immediately.

```js
el.addEventListener('pointerdown', (e) => {
  el.setPointerCapture(e.pointerId);
  const grabOffset = e.clientY - el.getBoundingClientRect().top; // respect where they grabbed
  // ...track position + timestamp history for velocity
});
```

Track a short velocity/position history (the last few `pointermove`
events), not just the current point — velocity at release is what
feeds §7's Velocity Handoff.

### Spatial consistency and hinting

- Anchor interactions to their source — a menu, popover, or sheet
  should originate from the element that triggered it (`transform-
  origin` bound to the trigger), the same origin-awareness
  `51-motion-implementation`'s recipes apply to popovers generally.
- Mirror the easing on reversible transitions so the outbound path
  matches the return path.
- Intermediate motion should telegraph the outcome, not just
  interpolate blindly toward it — Control Center modules "grow up and
  out toward your finger" rather than simply fading in place.

### Gesture design details

- **Tap:** highlight on touch-down (instant), commit on touch-up. Add
  ~10px of hysteresis/hit padding, and allow cancel-by-dragging-away.
- **Drag/swipe:** require a small movement threshold (~10px hysteresis)
  before committing to a direction, then track 1:1.
- **Detect all plausible gestures in parallel from the first move**,
  then cancel the losers once intent is clear. Avoid recognizers that
  only report a final state (`swipeleft`-type events) — they discard
  the continuous tracking feedback needs.
- **Minimize disambiguation delays** — double-tap detection
  unavoidably delays single-tap response; only pay that cost where
  double-tap genuinely exists.

### Frame-level smoothness

- Keep the per-frame positional change below the perception threshold
  to avoid strobing.
- For very fast motion, a subtle motion blur/stretch encodes speed
  better than a hard, sharp streak.
- Animate only compositor-friendly properties (`transform`, `opacity`)
  and hint with `will-change` where motion is imminent — the same
  discipline `50-motion-craft` §5 enforces for standard UI motion.
