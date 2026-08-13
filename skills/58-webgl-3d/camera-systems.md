# Camera Systems

Camera movement must have narrative intent — per the parent skill's
Principle 2, camera behavior is a register decision, not a technical
default.

## Projection

- **Perspective** — the default for anything meant to feel spatial or
  real; FOV is a mood decision as much as a technical one (a wide FOV
  reads as dramatic/immersive, a narrow FOV reads as flat/telephoto,
  closer to product photography).
- **Orthographic** — for isometric/diagrammatic presentations
  (architecture, technical products, data-driven scenes) where
  perspective distortion would undercut the "precise" register.

## Movement models

- **Fixed** — camera never moves. Correct default for a contained
  product-inspection scene where the object rotates instead
  (`3d-product-presentation.md`).
- **Orbit** (user-driven) — hands control to the visitor. Only
  appropriate when inspection is the actual goal, not a default for
  "let users play with it."
- **Dolly / scripted path** — camera moves along an authored path.
  This is the narrative case: the path is planned, not improvised.
- **Scroll-driven** — camera position/rotation is a function of scroll
  progress. Requires a Scroll Storyboard
  (`22-scroll-storytelling` §7.1) before implementation — the same
  "storyboard before code" rule the parent skill's §5 states.
- **Pointer-driven** — subtle camera parallax tied to cursor position.
  Keep the range small (a few degrees) — this is atmosphere, not
  navigation; large pointer-driven camera swings disorient more than
  they impress.

## Interpolation and easing

Camera moves use the same easing discipline `50-motion-craft` applies
to 2D motion — no linear camera moves for anything narrative (they
read as mechanical), and no default easing without checking it against
the scene's register.

## Cinematic framing

- Keep the subject off-center when the composition calls for it — dead
  center is the flattest, least composed default, the 3D-camera
  equivalent of `03-layout-system`'s centered-template anti-pattern.
- Depth of field (`postprocessing.md`) can direct attention the same
  way `08-visual-hierarchy` directs it in 2D — a blurred background
  during a product close-up is hierarchy, not decoration.

## Rule

Never build a scroll- or pointer-driven camera path by trial and error
in the editor. Storyboard the path's key positions/targets first (per
`22-scroll-storytelling` §7.1 for scroll-driven cases), then implement
against that plan.
