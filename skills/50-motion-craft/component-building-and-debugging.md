# 50-motion-craft — §7 Best Practices: the Sonner principles and debugging

## 7. Best Practices

### The Sonner principles (building a component people keep using)

1. **Minimal developer friction** — no hooks, no context, no setup
   ceremony; one mount point, call from anywhere. Adoption friction is
   real cost.
2. **Good defaults matter more than options** — most consumers never
   customize; the shipped default has to already be excellent.
3. **Handle edge cases invisibly** — pause timers on a hidden tab, fill
   visual gaps between stacked elements to preserve hover state,
   capture pointer events during drag. Nobody notices these when
   they're right, which is exactly correct.
4. **Transitions over keyframes for anything added rapidly** —
   restated from §4/§7 because it's the single most load-bearing
   implementation choice for list-like dynamic UI.
5. **Match motion to the component's register** — see Cohesion, §3.

### Debugging

- **Play in slow motion** (2–5×) to catch what's invisible at full
  speed: colors overlapping instead of blending, easing that starts or
  stops abruptly, a `transform-origin` anchored to the wrong point,
  multiple animated properties drifting out of sync.
- **Step frame-by-frame** in the browser's animation inspector for
  timing issues between coordinated properties.
- **Test gesture interactions on a real device**, not only a simulator
  — touch/drag physics on a simulator routinely feel different from
  hardware.
- **Review with fresh eyes the next day** — imperfections that were
  invisible during implementation are often obvious 24 hours later.
