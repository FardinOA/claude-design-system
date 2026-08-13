# Asset Optimization

Extends `29-performance-engineer`/`38-performance-audit`'s
measure-don't-assume discipline to GPU-bound assets specifically.
Coordinates with the sibling skill `59-immersive-performance` for the
runtime/adaptive side of this same concern.

## Texture compression

- Use GPU-compressed texture formats (Basis Universal/KTX2) over raw
  PNG/JPEG decoded to a GPU texture where the pipeline supports it —
  smaller download, smaller GPU memory footprint, faster upload.
- Size textures to their actual on-screen footprint (`materials.md`) —
  a 4K texture rendered at 200px is waste in both download size and
  GPU memory.

## Model compression

- Use glTF with Draco or Meshopt compression for imported geometry —
  typically a large reduction in both file size and parse time versus
  an uncompressed glTF/OBJ.
- Strip unused data from exported models (unused UV channels, vertex
  colors, animation tracks) before shipping.

## Level of detail (LOD)

Swap a lower-poly version of a model at distance or on lower-tier
devices — Three.js's `LOD` object automates the distance-based switch.
State the poly budget per LOD tier explicitly rather than letting it
emerge from whatever the export happened to produce.

## Loading strategy

- **Lazy loading** — don't load 3D assets until the surface that needs
  them is actually about to render (route-based or viewport-proximity
  code-splitting for the WebGL bundle itself, not just the assets).
- **Progressive loading** — show a low-fidelity placeholder (a poster
  image, per `fallback-strategy.md`) immediately, swap to the full
  scene once assets are ready, rather than blocking on a full asset
  load before rendering anything.

## Draw-call reduction

- Instance repeated geometry (`InstancedMesh`) rather than creating
  separate mesh objects per repeated element — see `particles.md` for
  the particle-specific case.
- Merge static geometry where objects never move independently and
  merging doesn't block a needed interaction (e.g. per-object
  raycasting).

## Device capability detection

Check for WebGL2 support, estimate GPU tier (a lightweight
capability probe, not a full benchmark), and available memory where
the platform exposes it, before deciding scene complexity — see
`59-immersive-performance`'s `adaptive-quality.md` for how that
decision then scales particle count, shadow quality, and postprocessing.

## Rule

Set explicit targets before building: total WebGL-related download
weight, texture memory ceiling, and target frame budget (16.6ms for
60fps) — then profile against them on real mid-tier hardware, per the
parent skill's GPU Performance Budget mental model.
