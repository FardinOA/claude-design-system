# 50-motion-craft — §7 Best Practices: performance, stagger, accessibility

## 7. Best Practices

### Performance

- **Only `transform` and `opacity` skip layout and paint** — everything
  else costs a rendering step animating `padding`/`margin`/`height`/
  `width` doesn't.
- **A CSS custom property set on a parent recalculates every child** —
  in a list with many items, updating a shared `--offset` variable on
  the container is expensive; set `transform` directly on the one
  element that's actually moving.
- **Framer Motion's `x`/`y`/`scale` shorthand is not hardware-
  accelerated** — it runs via `requestAnimationFrame` on the main
  thread and drops frames when that thread is busy (page load,
  script execution). Use the full `transform: "translateX(100px)"`
  string for GPU compositing.
- **CSS animations survive main-thread load better than JS-driven
  ones** — use CSS for predetermined animations, reserve JS-driven
  motion for genuinely dynamic/interruptible cases.
- **WAAPI gives JS control with CSS performance** when programmatic
  control is actually needed:
  ```js
  element.animate(
    [{ clipPath: 'inset(0 0 100% 0)' }, { clipPath: 'inset(0 0 0 0)' }],
    { duration: 1000, fill: 'forwards', easing: 'cubic-bezier(0.77,0,0.175,1)' }
  );
  ```

### Stagger

```css
.item:nth-child(1) { animation-delay: 0ms; }
.item:nth-child(2) { animation-delay: 50ms; }
.item:nth-child(3) { animation-delay: 100ms; }
```

Keep delays short (30–80ms between items) — longer reads as slow, not
elegant. Stagger is decorative: never block interaction while it plays.

### Accessibility

```css
@media (prefers-reduced-motion: reduce) {
  .element {
    animation: fade 0.2s ease; /* comprehension-aiding transitions stay */
    /* no transform-based movement */
  }
}
```
```jsx
const shouldReduceMotion = useReducedMotion();
const closedX = shouldReduceMotion ? 0 : '-100%';
```

Gate hover-only motion behind `@media (hover: hover) and (pointer:
fine)` — touch devices fire hover-on-tap and produce false positives
without it.
