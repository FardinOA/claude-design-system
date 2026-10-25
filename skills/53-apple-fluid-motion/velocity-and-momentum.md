# 53-apple-fluid-motion — §7 Best Practices: velocity handoff, momentum projection, rubber-banding

The spring parameter table stays in `SKILL.md` §7.

## 7. Best Practices

### Velocity handoff

Pass the pointer's release velocity as the spring's initial velocity.
Some spring APIs want *relative* velocity, normalized by the remaining
distance to the target:

```
relativeVelocity = gestureVelocity / (targetValue − currentValue)
```

Example: element at `y=50`, target `y=150` (100px to go), finger moving
50px/s → initial spring velocity = `50 / 100 = 0.5`. Motion/Framer
Motion take absolute px/s velocity directly (`velocity` option), so you
usually hand it the raw value.

### Momentum projection

Apple's exact projection function, from the *Designing Fluid
Interfaces* sample code:

```js
// decelerationRate — 0.998 for normal scroll feel; 0.99 for snappier
function project(initialVelocity /* px/s */, decelerationRate = 0.998) {
  return (initialVelocity / 1000) * decelerationRate / (1 - decelerationRate);
}

const projectedEndpoint = currentPosition + project(releaseVelocity);
const target = nearestSnapPoint(projectedEndpoint);      // choose target from the projection
animateSpringTo(target, { velocity: releaseVelocity });  // then hand off velocity (above)
```

The physics-textbook `v²/(2·decel)` form is *not* what Apple ships —
use the exponential-decay form above. This is the standard behavior in
good bottom-sheets and carousels (Vaul, Embla).

### Rubber-banding

```js
// The further past the bound, the less the element follows — real things slow before they stop
function rubberband(overshoot, dimension, constant = 0.55) {
  return (overshoot * dimension * constant) / (dimension + constant * Math.abs(overshoot));
}
```
