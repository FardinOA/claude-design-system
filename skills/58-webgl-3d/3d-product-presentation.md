# 3D Product Presentation

The most common legitimate business case for this skill — a product
that genuinely benefits from spatial inspection, not a generic
"immersive hero." Relevant for hardware, automotive, architecture,
luxury goods, industrial/scientific products, and complex SaaS
concepts that benefit from a spatial diagram.

## Patterns

- **Product reveal** — the object materializes/assembles into view.
  State what the reveal communicates (craftsmanship, complexity,
  arrival) — a reveal with no communicative point is decoration.
- **Product rotation** — auto-rotating or drag-to-rotate inspection.
  Auto-rotate at a slow, deliberate speed (a fast spin reads as a
  gimmick, not premium); always allow the user to take over via drag
  (see `interaction.md`) rather than locking to auto-rotate only.
- **Exploded views** — components separate to show internal structure.
  Sequence the explosion (outer parts first, or by assembly order) —
  an instant all-at-once explosion reads as a glitch, not a reveal.
- **Feature callouts** — annotations pinned to specific points on the
  3D object, typically appearing on hover/click or at specific camera
  positions along a scripted path. Keep callout text in normal DOM
  (HTML overlay positioned via the 3D object's screen-projected
  coordinates), not rendered inside the WebGL canvas — DOM text stays
  crisp, accessible, and selectable.
- **Material changes** — swapping color/finish options live (a
  configurator). Swap the material reference, don't rebuild the scene
  — see `materials.md`.
- **Configuration** — user-driven option selection (color, size,
  add-ons) reflected in the 3D scene in real time. Each configuration
  state should be reachable via normal UI controls (buttons, swatches)
  outside the canvas — never require 3D-scene interaction as the only
  way to change a configuration option, which would fail
  `60-immersive-accessibility`'s keyboard-navigation requirement.
- **Spatial explanation** — using 3D space to explain a concept a flat
  diagram can't (assembly order, spatial relationships, scale
  comparison). The bar: does the spatial dimension add real
  information, or would a 2D diagram (`15-data-visualization`)
  communicate the same thing at a fraction of the cost?
- **Interactive inspection** — free camera/drag rotation for genuine
  product examination (e-commerce, configurators). This is the one
  pattern where handing the camera to the user (rather than a
  scripted path) is usually correct — see `camera-systems.md`.

## Rule

Every one of these patterns still passes through the parent skill's
Decision Tree §6.1 first — a product reveal that CSS 3D transforms or
a pre-rendered video loop can deliver just as well doesn't need a live
WebGL scene.
