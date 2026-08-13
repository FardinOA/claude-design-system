# Scene Architecture

The structural tree every WebGL experience under this skill is
organized as, so cleanup and responsibility stay explicit rather than
scattered across whatever component happened to create a Three.js
object:

```text
Experience
 ├── Scene
 │   ├── Camera
 │   ├── Lights
 │   ├── Environment
 │   ├── Objects
 │   └── Effects (postprocessing.md)
 ├── Interaction (interaction.md)
 └── Lifecycle
```

## Why this shape

- **Experience** is the top-level component a page actually mounts —
  it owns the fallback decision (`fallback-strategy.md`): render the
  real `Scene`, or render the degraded path.
- **Scene** owns everything Three.js-specific. Nothing outside it
  should import `three` directly — that keeps the fallback boundary
  clean and testable.
- **Interaction** is deliberately separate from Scene — pointer/hover/
  drag state lives here, not scattered across individual mesh
  components, so it's auditable in one place against
  `interaction.md`'s rules.
- **Lifecycle** is not implicit. Mount/unmount, visibility-change
  (tab backgrounded), and route-change teardown are each handled
  explicitly, not assumed to "just work" because R3F is declarative.

## Lifecycle discipline

- Pause the render loop when the canvas isn't visible (
  `IntersectionObserver` on the container, or the Page Visibility API)
  — an off-screen or backgrounded WebGL scene still burning GPU cycles
  is a common, invisible battery/performance cost.
- On unmount, verify no `requestAnimationFrame`, event listener, or
  GPU resource outlives the component. No abandoned WebGL contexts —
  a page that mounts and unmounts the scene repeatedly (e.g. a
  single-page app route change) must not accumulate contexts, since
  most browsers cap the number of live WebGL contexts per page and
  will silently start failing new ones once exhausted.
- Handle `webglcontextlost`/`webglcontextrestored` explicitly — see
  `fallback-strategy.md`.

## Anti-pattern

A scene built as one large component with Three.js calls scattered
through render logic, no clear ownership boundary for cleanup — the
first sign is not being able to answer "what exactly gets disposed
when this unmounts?" without reading the whole file.
