# 53-apple-fluid-motion — §9 Examples

## 9. Examples

**Weak (fixed-duration, non-interruptible):**
```css
.sheet {
  transition: transform 300ms ease-out;
}
.sheet.open { transform: translateY(0); }
.sheet.closed { transform: translateY(100%); }
```
Grabbing the sheet mid-close and dragging it back up either fights the
running CSS transition or requires manually canceling and restarting
it from the wrong value — there's no live velocity to hand off.

**Strong (interruptible spring, presentation-value aware):**
```js
import { animate, useMotionValue } from 'motion';

const y = useMotionValue(0); // presentation value — always the live, current position

function onDragEnd(releaseVelocity) {
  const target = nearestSnapPoint(y.get() + project(releaseVelocity));
  animate(y, target, { type: 'spring', damping: 0.8, duration: 0.3, velocity: releaseVelocity });
}
// A subsequent pointerdown mid-animation reads y.get() — the live value — and starts the
// next spring from there, never from whatever the previous target was.
```
