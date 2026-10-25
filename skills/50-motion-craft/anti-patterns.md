# 50-motion-craft — §8 Anti-patterns

## 8. Anti-patterns

- **Animating a 100×/day keyboard action.** A command-palette toggle or
  shortcut-triggered action with any entrance/exit animation at all —
  no duration is short enough to make this correct; remove it.
- **`ease-in` on a UI element.** Delays visible movement exactly when
  the user is watching closest, making an objectively equal duration
  feel slower.
- **Entering from `scale(0)`.** Reads as materializing from nothing
  instead of a natural entrance.
- **`transform-origin: center` on a trigger-anchored popover.** Scales
  from the wrong point; the one legitimate exception is a modal.
- **Animating layout-triggering properties** (`padding`, `margin`,
  `width`, `height`) for anything performance-sensitive.
- **A shared CSS custom property driving many children's per-frame
  motion** — cheap-looking code, expensive style recalculation.
- **Framer Motion `x`/`y`/`scale` shorthand relied on for a heavy,
  load-sensitive animation** — drops frames under main-thread pressure;
  use the full `transform` string.
- **All list items appearing at once**, with no stagger, on any
  meaningful list-entrance moment.
- **Identical enter and exit speed** by default, with no stated reason
  — see Asymmetric Enter/Exit Timing, §3.
- **Hover animation with no `(hover: hover) and (pointer: fine)`
  gate** — false-positive triggers on every touch tap.
- **A scroll-reactive or otherwise non-trivial animation shipped with
  no `prefers-reduced-motion` fallback.**
