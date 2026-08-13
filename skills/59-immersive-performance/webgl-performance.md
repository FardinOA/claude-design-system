# WebGL Performance

This is the coordination layer, not a second source of truth —
`58-webgl-3d` §3 (the GPU Performance Budget mental model) and its
`asset-optimization.md` already own the detailed WebGL-specific
budget. This file states how that budget rolls up into the
whole-experience budget this skill owns, and flags the handful of
concerns that are specifically about WebGL's interaction with the
*rest* of the page rather than the 3D scene in isolation.

## Rollup, not duplication

When `performance-budget.md`'s whole-experience targets are set for a
surface that includes a WebGL scene, that scene's draw-call, particle,
and texture-memory budget (owned by `58-webgl-3d` §3) is a line item
within the total, not a separate, un-reconciled number. If the WebGL
scene's own budget would push the whole-experience target
over, that's resolved by revisiting the Immersion Level
(`57-immersive-experience` §6.1) or the scene's ambition, not by
quietly exceeding the stated whole-experience target.

## Concerns specific to WebGL-in-a-page context

- **Competing with the rest of the page for the main thread** — a
  WebGL scene's JS-side logic (physics, state updates) still runs on
  the main thread unless explicitly offloaded (a Web Worker); profile
  its cost against everything else the page's main thread is doing,
  not in isolation.
- **Multiple canvases** — a page with more than one independent WebGL
  canvas multiplies context and render-loop overhead; per
  `patterns/backgrounds/persistent-full-page-canvas.md`, prefer one
  persistent canvas over several independent ones where the design
  allows it.
- **Context budget across a session** — see `58-webgl-3d`'s
  `scene-architecture.md` Lifecycle discipline: a single-page app that
  mounts/unmounts WebGL scenes across route changes must actually
  dispose contexts, or the browser's per-page context limit gets
  silently exhausted over a session, not just a single page load.

## Rule

Never let a WebGL scene's performance be evaluated as if it were the
only thing running — measure it in the context of the actual page it
ships on, including the rest of that page's JS and animation work.
