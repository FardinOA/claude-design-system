# Animation Performance

Extends `50-motion-craft`'s transform/opacity-only discipline to the
scale immersive experiences introduce — many concurrently animated
elements, not the single-component case that skill's rules were
originally sized for.

## The core rule, at scale

`50-motion-craft` already requires animating only compositor-friendly
properties (`transform`, `opacity`) rather than properties that
trigger layout/paint. At immersive scale — a scroll sequence
animating a dozen elements simultaneously, per
`57-immersive-experience`'s `attention-management.md` — a single
layout-triggering property on even one element can cascade into a
frame-budget failure that a one-off animation elsewhere in the product
would never surface.

## Frame budget math

60fps allows roughly 16.6ms per frame for all layout, paint, and
compositing work combined. At immersive scale, budget this explicitly
per concurrently-animating group of elements — profiling one element
in isolation and assuming linear scaling to a dozen elements is a
common, wrong assumption; measure the actual combined cost.

## Techniques specific to many-element scenes

- **Batch reads and writes** — avoid interleaving DOM reads (layout
  queries) and writes (style changes) across many elements in the same
  frame, which forces repeated layout recalculation (layout
  thrashing).
- **`will-change` used deliberately, not broadly** — hinting the
  browser to promote an element to its own compositor layer helps for
  elements that are actually about to animate, but applied to every
  element in a large scene can itself become a memory/performance
  cost (excessive layer creation) — scope it to what's actually
  animating soon, not the whole section preemptively.
- **`useFrame`/rAF-driven work stays cheap per call** — see
  `58-webgl-3d`'s `threejs.md`; the same discipline applies to any
  large-scale JS-driven (non-WebGL) animation loop.

## Measuring

Use the browser's performance profiler on the actual scroll/interaction
sequence under real load (real asset weight, real element count), not
a synthetic single-element benchmark — per `runtime-monitoring.md` for
catching this live rather than only at build time.

## Rule

Profile the full concurrently-animating scene, not each element in
isolation — an immersive sequence's frame-budget failure is almost
always a compounding problem across many individually-fine elements,
not one obviously expensive one.
