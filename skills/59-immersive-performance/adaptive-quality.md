# Adaptive Quality

The experience adjusts based on device capability, viewport, reduced-
motion preference, connection quality, and GPU capability — a
continuous scale, not a binary "full experience or nothing."

## Tiers

```text
HIGH-END      → full effects (all particles, full postprocessing,
                 highest asset resolution)
MID-RANGE     → reduced particles, simplified postprocessing
LOW-END       → simplified animation, minimal/no postprocessing,
                 reduced or no WebGL
REDUCED MOTION → transition-only experience (state changes communicated
                 via opacity/color, not large movement — see
                 57-immersive-experience's graceful-degradation.md)
```

## Detecting capability

- **Device/GPU tier** — a lightweight capability probe (rendering a
  cheap test scene and measuring frame time, or checking `navigator`
  hints where available) rather than a full benchmark that itself
  costs time and battery to run.
- **Viewport** — mobile/tablet/desktop breakpoints, coordinated with
  `13-responsive-design`.
- **`prefers-reduced-motion`** — always respected regardless of device
  tier; a high-end device with reduced motion set still gets the
  reduced-motion tier, not the high-end visual tier with motion
  stripped out inconsistently.
- **Connection quality** (`navigator.connection` where available, or a
  simple initial-load-time heuristic) — informs `asset-loading.md`'s
  loading strategy more than the animation tier itself.
- **Available memory** where the platform exposes it — relevant
  particularly for WebGL texture budgets (`58-webgl-3d`'s
  `asset-optimization.md`).

## What scales per tier

- Particle count (`58-webgl-3d`'s `particles.md`)
- Shadow quality (`58-webgl-3d`'s `lighting.md`)
- Postprocessing effect count and resolution (`58-webgl-3d`'s
  `postprocessing.md`)
- Concurrently-animated element count
  (`animation-performance.md`)
- Asset resolution (`asset-loading.md`)

## Rule

Detect once, near mount, and apply the resulting tier consistently
across the experience — re-probing continuously adds its own
performance cost, and a tier that flickers between levels reads as a
bug, not adaptive quality.
