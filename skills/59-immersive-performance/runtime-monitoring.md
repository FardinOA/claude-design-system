# Runtime Monitoring

Performance budgets (`performance-budget.md`) are verified at build/QA
time, but immersive experiences can also degrade *during* a live
session — thermal throttling (`mobile-performance.md`), memory growth
over a long scroll, or a background tab reclaiming GPU resources. This
file governs detecting and responding to that live, not just catching
it in pre-release testing.

## What to monitor at runtime

- **Frame rate** — a rolling measurement (e.g. via
  `requestAnimationFrame` delta timing) that can trigger a step-down
  in `adaptive-quality.md`'s tier if sustained frame time exceeds
  budget, rather than continuing to render at a quality level the
  device can no longer sustain.
- **Memory growth** — particularly relevant for long-session or
  long-scroll experiences accumulating retained DOM nodes, textures,
  or event listeners; a steadily climbing memory profile over a
  session is a leak, not normal usage.
- **Visibility state** — pause expensive rendering when the tab is
  backgrounded (Page Visibility API) — see `58-webgl-3d`'s
  `scene-architecture.md` Lifecycle discipline for the WebGL-specific
  case; this applies to any continuous animation loop, not just
  WebGL.
- **Context loss** — for WebGL specifically, see `58-webgl-3d`'s
  `fallback-strategy.md`.

## Responding to a detected degradation

Step down the `adaptive-quality.md` tier automatically rather than
letting the experience continue rendering at a quality level it can no
longer sustain — a session that starts at HIGH-END and silently drops
to 15fps for the rest of its duration has failed worse than one that
detected the drop and stepped down to MID-RANGE gracefully partway
through.

## What this is not

This is not user-facing performance telemetry/analytics (that's a
product-analytics concern, out of scope here) — it's a live signal the
experience itself uses to adapt its own rendering, scoped narrowly to
that purpose.

## Rule

An immersive experience that only verifies performance at build time
and never adapts during a live session is one bad thermal/memory
event away from a degraded experience for a real visitor that no
amount of pre-release testing would have caught, since it's a
session-duration failure mode, not a load-time one.
