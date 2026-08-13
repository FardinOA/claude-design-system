# Three.js — Base API Surface

The building blocks every scene under `58-webgl-3d` is assembled from,
in a React codebase via React Three Fiber (R3F) unless the project has
a specific reason to stay imperative (see `55-frontend-library-picks`).

## Core objects

- **Scene** — the root container. One per experience; avoid nesting
  independent scenes inside one canvas.
- **Renderer** — `WebGLRenderer` (R3F: `<Canvas>`). Set
  `powerPreference: "high-performance"` deliberately, and `dpr`
  clamped (`[1, 2]`) — an uncapped device pixel ratio on a high-DPI
  phone is a common, invisible-until-profiled performance cliff.
- **Camera** — see `camera-systems.md` for behavior; this file covers
  only construction (perspective FOV/aspect/near/far, or orthographic
  bounds).
- **Geometry** — primitive (`BoxGeometry`, `SphereGeometry`, …) or
  imported (glTF via `useGLTF`/`GLTFLoader`). State the poly budget
  before importing an asset, not after it's already in the bundle.
- **Material** — see `materials.md`.
- **Lighting** — see `lighting.md`.

## The animation loop

R3F's `useFrame` runs every frame; treat it the same way
`19-motion-principles` treats any per-frame work — cheap per call, no
allocation inside the loop (create objects once, mutate in place).
Avoid `setState` inside `useFrame` — it re-renders the React tree every
frame, defeating the point of a declarative scene graph.

## Controls

`OrbitControls`/`TrackballControls` (via `drei`) for free inspection;
for narrative or product-showcase work, prefer scripted camera paths
(`camera-systems.md`) over handing the camera fully to the user —
unscoped orbit controls are rarely the right default for a marketing
scene.

## Raycasting

Used for hover/click detection on 3D objects — see `interaction.md`.
R3F exposes pointer events (`onPointerOver`, `onClick`, …) directly on
mesh components; reach for manual `Raycaster` only when R3F's built-in
event system doesn't cover the case (e.g. picking against a dynamically
generated point cloud).

## Disposal and memory management

Every geometry, material, and texture holds GPU memory that isn't
freed by garbage collection alone. On unmount:

- Call `.dispose()` on geometries, materials, and textures no longer
  referenced.
- R3F does this automatically for objects it manages when a component
  unmounts — verify this is actually happening (a memory profiler
  showing steady growth across route changes means it isn't) rather
  than assuming the framework handles every case.
- Never leave an animation-loop `requestAnimationFrame` running after
  the component that owns the scene unmounts — see
  `scene-architecture.md`'s Lifecycle discipline.

## Responsive rendering

Resize the renderer and update camera aspect/projection matrix on
container resize (R3F's `<Canvas>` does this automatically) — verify
it on an actual window resize and orientation change, not just at
initial mount.
