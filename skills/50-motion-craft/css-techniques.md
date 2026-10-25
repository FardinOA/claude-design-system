# 50-motion-craft — §7 Best Practices: CSS techniques

The custom easing curves stay in `SKILL.md` §7.

## 7. Best Practices

### Buttons must feel responsive

```css
.button {
  transition: transform 160ms ease-out;
}
.button:active {
  transform: scale(0.97); /* keep the range subtle: 0.95–0.98 */
}
```

Applies to any pressable element, not just `<button>`.

### Popovers are origin-aware; modals are not

```css
.popover {
  transform-origin: var(--transform-origin); /* set to the trigger */
}
```

`transform-origin: center` is wrong for almost every trigger-anchored
popover — but correct, and the explicit exception, for modals, which
aren't anchored to a specific trigger.

### Tooltips skip delay after the first is open

Delay before the *first* tooltip's appearance prevents accidental
activation. Once one tooltip is open, adjacent tooltips should open
instantly, no animation, no delay — it reads as faster without
defeating the original delay's purpose.

```css
.tooltip {
  transition: transform 125ms ease-out, opacity 125ms ease-out;
  transform-origin: var(--transform-origin);
}
.tooltip[data-starting-style],
.tooltip[data-ending-style] {
  opacity: 0;
  transform: scale(0.97);
}
.tooltip[data-instant] {
  transition-duration: 0ms; /* subsequent tooltips */
}
```

### Transitions over keyframes for anything interruptible

```css
/* Interruptible — retargets smoothly, good for UI */
.toast {
  transition: transform 400ms ease;
}

/* Not interruptible — restarts from zero, avoid for dynamic UI */
@keyframes slideIn {
  from { transform: translateY(100%); }
  to { transform: translateY(0); }
}
```

### Use blur to mask an imperfect crossfade

When two states crossfade and no combination of easing/duration makes
it feel clean, add `filter: blur(2px)` during the transition — it
blends the two overlapping states into one perceived transformation
instead of two objects visibly swapping. Keep blur under ~20px; it's
expensive, especially in Safari.

```css
.button-content {
  transition: filter 200ms ease, opacity 200ms ease;
}
.button-content.transitioning {
  filter: blur(2px);
  opacity: 0.7;
}
```

### `@starting-style` for entry animation without JS

```css
.toast {
  opacity: 1;
  transform: translateY(0);
  transition: opacity 400ms ease, transform 400ms ease;

  @starting-style {
    opacity: 0;
    transform: translateY(100%);
  }
}
```

Replaces the `useEffect(() => setMounted(true), [])` + `data-mounted`
pattern where browser support allows; fall back to that pattern
otherwise.

### CSS transform mastery

- **Percentage `translate()` is relative to the element's own size** —
  `translateY(100%)` moves an element by its own height regardless of
  actual pixel dimensions (how Sonner positions toasts, how Vaul hides
  a drawer pre-entrance). Prefer this over hardcoded pixel offsets.
- **`scale()` scales children too** — unlike `width`/`height`, scaling
  a button on press proportionally scales its icon and label content.
  This is a feature: it reinforces that the whole element responded.
- **3D transforms create real depth** — `rotateX()`/`rotateY()` with
  `transform-style: preserve-3d` produce genuine 3D effects (orbiting,
  coin-flips) without JavaScript or a canvas library.

### `clip-path` as an animation tool, not just a shape tool

`clip-path: inset(top right bottom left)` defines a rectangular
clipping region; each value "eats" into the element from that side.

```css
.overlay {
  clip-path: inset(0 100% 0 0); /* fully hidden from the right */
  transition: clip-path 200ms ease-out;
}
.button:active .overlay {
  clip-path: inset(0 0 0 0); /* fully revealed */
  transition: clip-path 2s linear; /* slow, deliberate hold */
}
```

Reusable techniques built on this primitive:

- **Perfect-color tab transitions** — duplicate the tab list, style the
  copy as "active" (different background/text color), clip the copy so
  only the active tab shows, animate the clip on tab change. Produces a
  seamless color transition timing individual color transitions can't
  match.
- **Hold-to-delete** — `inset(0 100% 0 0)` → `inset(0 0 0 0)` over 2s
  `linear` on `:active`; snap back with 200ms `ease-out` on release
  (the Asymmetric Enter/Exit Timing model, §3). Pair with
  `scale(0.97)` on the button itself.
- **Scroll-triggered image reveals** — start `inset(0 0 100% 0)`
  (hidden from bottom), animate to `inset(0 0 0 0)` on viewport entry
  via `IntersectionObserver` or `useInView({ once: true, margin:
  "-100px" })`.
- **Comparison sliders** — overlay two images, clip the top one with
  `inset(0 50% 0 0)`, drive the right-inset value from drag position.
  No extra DOM elements, fully hardware-accelerated.
