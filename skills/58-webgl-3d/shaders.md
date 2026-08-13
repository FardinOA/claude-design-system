# Shaders

Custom shaders are the deepest rung of the parent skill's Medium
Ladder within WebGL itself — reach for a standard material
(`materials.md`) first; write a custom shader only when the effect
genuinely can't be achieved with one.

## When a custom shader is actually warranted

- A procedural effect standard materials can't express (noise-driven
  displacement, a custom gradient tied to a uniform, a
  scroll-progress-driven distortion).
- A transition effect between two visual states that needs per-pixel
  control (a dissolve, a wipe with a custom mask).
- A performance win over an equivalent effect built from many
  standard-material objects (e.g. thousands of particles are cheaper
  as one shader-driven point cloud than as thousands of mesh
  instances — see `particles.md`).

If the effect is achievable with a standard material and a texture,
use that instead — every custom shader is a maintenance and
onboarding cost the rest of the codebase doesn't otherwise pay.

## Vertex vs. fragment

- **Vertex shaders** — displace or transform geometry per-vertex
  (waves, noise-driven distortion, morphing between shapes).
- **Fragment shaders** — compute per-pixel color (gradients,
  procedural textures, noise patterns, custom lighting response).

## Uniforms and time-based effects

Pass `uTime` (elapsed time) and `uProgress` (e.g. scroll or hover
progress, 0–1) as uniforms rather than hardcoding animation inside the
shader — this is what lets `interaction-choreography`-style
trigger/response patterns drive shader-based effects the same way they
drive any other animation.

## Common techniques

- **Noise** (Perlin/simplex) — organic distortion, procedural texture
  variation. Precompute a noise texture where possible rather than
  computing noise per-fragment every frame if the effect doesn't need
  to be dynamic.
- **Distortion** — UV offset driven by noise or a uniform, for liquid/
  glass/heat-haze effects.
- **Gradients** — procedural gradients are cheaper than a gradient
  texture and scale losslessly, but are less art-directable than a
  hand-authored texture — choose per the specific need.
- **Procedural textures** — patterns generated in-shader rather than
  sampled from an image; saves texture memory, costs GPU cycles per
  frame — the same tradeoff `asset-optimization.md` frames generally.
- **Transitions** — a shader-driven wipe/dissolve between two states
  (e.g. two textures blended by a mask uniform) is a common,
  performant way to implement `transition-design`-style scene
  transitions in 3D.

## Rule

Every shader effect answers the same "why" `19-motion-principles`
requires of any animation. A shader added because it's technically
interesting, with no stated communicative purpose, is scope creep —
see the parent skill's "3D as decoration" anti-pattern.
