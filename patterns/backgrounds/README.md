# Background Patterns

Populated by `39-website-case-study` and `/inspiration-add`.
See `patterns/README.md` for the file format.

Cross-reference `45-art-director`, `57-immersive-experience`,
`58-webgl-3d` and `59-immersive-performance`.

This category is for the layer *behind* content — canvas and WebGL
architecture, generative and procedural grounds, gradient and blend
constructions, texture, and the still/fallback layer that has to exist
whenever the background is generated at runtime.

A pattern here should explain:

1. What the background is doing for the page — atmosphere, chapter
   signalling, spatial continuity, or demonstration — because "it looks
   good" is not a background's job description.
2. Which medium it uses and why that one (`58-webgl-3d` §6.1's Medium
   Ladder: DOM/CSS → SVG → Canvas2D → WebGL), including what the
   cheaper medium could not have done.
3. Its cost: GPU/CPU budget, context count, asset weight, battery.
4. Its degradation path — reduced motion, no JS, WebGL unavailable,
   context loss, slow connection. A background pattern with no stated
   still layer is incomplete, not merely undocumented.
