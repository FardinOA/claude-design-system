# 50-motion-craft — §7 Best Practices: gestures and springs

## 7. Best Practices

### Gesture and drag interactions

- **Momentum, not just distance, triggers dismissal.** Compute
  `velocity = Math.abs(dragDistance) / elapsedTime`; dismiss if
  velocity exceeds roughly `0.11`, regardless of whether the distance
  threshold was crossed — a quick flick should be enough on its own.
- **Damping at boundaries, not a hard stop.** Dragging past a natural
  boundary (a drawer already at its top) should move less the further
  it's pulled, not stop dead — friction reads as physical, a hard wall
  doesn't.
- **Pointer capture once dragging starts**, so the drag continues even
  if the pointer leaves the element's bounds.
- **Ignore additional touch points after the drag begins** — without
  this, switching fingers mid-drag makes the element jump to the new
  touch's position.

### Spring configuration

```js
// Apple's approach — easier to reason about
{ type: "spring", duration: 0.5, bounce: 0.2 }

// Traditional physics — more control
{ type: "spring", mass: 1, stiffness: 100, damping: 10 }
```

Keep `bounce` subtle (0.1–0.3) when used at all; avoid bounce in most
UI contexts, reserve it for drag-to-dismiss and explicitly playful
interactions. Spring-based mouse-tracking (`useSpring` interpolating
raw pointer position) is legitimate specifically because it's
decorative — never apply the same technique to a functional data
visualization, where no animation beats an artificially-smoothed one.
