# Performance Budget

Explicit numeric targets, stated before implementation, per
`SKILL.md`'s Budget-First Sequence.

## Targets to define

- **Initial load** — time to interactive for the immersive surface
  specifically, not just the page shell (an immersive hero that loads
  after a 3-second blank state has failed regardless of what it does
  once loaded).
- **JavaScript** — total bundle weight attributable to the immersive
  layer (motion libraries, WebGL runtime, custom logic) — budgeted
  separately from the rest of the app's JS so it's visible as its own
  line item.
- **Images** — total weight and format (see `asset-loading.md`) for
  any imagery driving the experience.
- **Fonts** — especially relevant when `sensory-hierarchy.md`-driven
  typography-as-visual-mass sections load display fonts not used
  elsewhere in the product.
- **WebGL assets** — models, textures, HDRIs — see `58-webgl-3d`'s
  `asset-optimization.md` for the detailed budget; this file's job is
  to make sure that budget is stated as part of the whole-experience
  total, not considered separately and therefore invisibly.
- **Animation frame rate** — a stated target (typically 60fps, with an
  explicit, deliberate lower floor if genuinely necessary) for the
  experience's most demanding moment, not its average.
- **Memory** — particularly relevant for long-scrolling or long-session
  immersive experiences (accumulating DOM nodes, retained textures) —
  see `runtime-monitoring.md` for detecting growth over a session.
- **Interaction latency** — time from trigger to visible response
  (`interaction-choreography.md`'s Response stage) — should stay
  imperceptibly fast regardless of how elaborate the eventual
  Transformation stage is.

## How targets get set

Trace each target to the project's actual constraints
(`business-context.md` §2's technical-constraints field, target device
range, typical connection speed for the audience) rather than
adopting a generic industry number that may not fit — a B2B enterprise
tool's audience and a consumer mobile-first product's audience warrant
different realistic targets.

## Rule

A performance budget with no stated numbers isn't a budget — "should
feel fast" is not a target `38-performance-audit`'s Measured/Observed/
Potential-risk classification can ever mark as Measured.
