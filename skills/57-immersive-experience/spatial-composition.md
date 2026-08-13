# Spatial Composition

Depth as a structural technique, not a decorative one — and, at
Level 4, the decision point for which implementation technology
actually delivers it.

## Depth models

- **2D depth** — shadow, blur, and overlap simulate depth without any
  actual z-axis movement. Sufficient for most Level 2 work; this is
  `45-art-director`'s Depth & Materiality territory.
- **Layered depth** — distinct z-index planes that move at different
  rates (parallax) or respond independently to interaction. Level 4's
  baseline technique.
- **True z-axis / camera-driven depth** — an actual camera moving
  through 3D space. This is `58-webgl-3d` territory, reached only once
  its own Decision Tree §6.1 confirms layered CSS/SVG/Canvas depth
  genuinely isn't enough.

## Perspective and camera framing (non-WebGL)

CSS `perspective` and 3D transforms deliver real perspective distortion
without a 3D engine — a card that tilts toward the cursor, a layered
scene where near elements move faster than far ones on scroll. This
covers a large fraction of what reads as "spatial" without paying
WebGL's engineering and performance cost.

## Spatial continuity and object permanence

An element that appears to occupy consistent spatial position across a
transition (rather than simply appearing/disappearing) reads as
persistent — the visitor tracks it as the same object moving through
space, not a cut. This is `immersive-principles.md`'s "spatial
continuity" applied concretely: define which elements persist across a
transition and which are replaced, and treat that as a deliberate
staging decision.

## Environmental transitions and spatial anchoring

When a sequence implies moving *through* a space (not just past
sections), anchor recurring elements at consistent relative positions
across states — a navigation element or a recurring motif that jumps
to a different screen position each time breaks the spatial metaphor
the rest of the sequence is building.

## Depth-based hierarchy

Nearer = more important is the default reading; use it deliberately
(the primary focus per `cinematic-composition.md` sits nearest) rather
than letting depth staging happen incidentally to whatever layout
order the markup ended up in.

## Technology selection

```text
CSS (perspective, 3D transforms, layered z-index):
  covers simple depth, parallax, tilt-on-hover — the default first
  choice, per 58-webgl-3d's Medium Ladder §3

SVG:
  vector scenes, path-based motion, illustration-driven depth

Canvas:
  custom 2D rendering, particle counts CSS/SVG can't sustain

WebGL/Three.js (58-webgl-3d):
  real 3D space, camera movement, interactive lighting/material
  response — only once the above are confirmed insufficient
```

The implementation technology is selected based on actual need, per
`58-webgl-3d` §6.1 — never chosen because it's the most technically
impressive option available for the effect in question.
