# Per-Beat Rendering Medium Selection

**Category:** motion
**Source:** Christopher Cherupil (cherupil.com), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the eight canvases and the drawing
contexts created for them in `public/main.js`.
**Evidence type:** DOM-source evidence — the bundle creates
`getContext("2d")` four times and
`getContext("webgl", {powerPreference: "high-performance"})` exactly
once, across eight `<canvas>` elements; the surrounding CSS ships a single
`@keyframes` block against 26 `will-change` declarations.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle, and
a production instance of `58-webgl-3d` §6.1's Medium Ladder.
**Why this works, in one sentence:** The rendering medium is chosen beat
by beat against what that beat needs, so the expensive medium is spent
only where dimensionality is the actual subject.
**Reuse this when:** a page has several animated sections and the reflex
is to adopt one engine for all of them.

## Purpose
Preventing a single technology decision — "this site uses Three.js" —
from being applied to sections that a cheaper medium would render better.

## Why it works
Adopting one engine for a whole site is an architectural convenience that
becomes a design constraint: every beat is then expressed in that engine's
idiom, and beats that wanted flat 2D drawing get a 3D scene with an
orthographic camera, while beats that wanted DOM get imperative drawing
with no text selection or accessibility tree.

The source inverts the decision. Eight canvases, and the medium is chosen
per canvas: Canvas2D for the pixel grid, the motion path, the interactive
game and the hero text background — all of which are fundamentally 2D
compositions — and WebGL exactly once, for `dimensions-tesseracts`, where
the beat's entire subject is dimensionality. CSS keeps one keyframe and
26 `will-change` hints, meaning it holds compositor promotion and layout
while the canvases hold the drawing; the same animation is never split
across both systems.

The saving is not only performance. A Canvas2D beat has no shader
pipeline to maintain, no context-loss handling, no GPU capability matrix,
and degrades to a still image trivially. Spending WebGL once means there
is exactly one place in the codebase where those costs exist.

## When to use
Any multi-beat animated page. The decision is made per beat, in this
order (`58-webgl-3d` §6.1): can DOM/CSS do it → can SVG do it → can
Canvas2D do it → does this beat genuinely need a camera in 3D space, GPU
particle counts, or interactive lighting? Only the last answer justifies
WebGL.

## When NOT to use
Experiences needing one continuous 3D world across beats — a camera
travelling through chained scenes — where per-beat contexts fight each
other and a single persistent canvas is correct instead (see
`patterns/backgrounds/persistent-full-page-canvas.md`, which is this
pattern's direct opposite and is right for that case). Also
over-engineering for a page with one animated section, where there is no
"per-beat" decision to make.

## Failure modes
Multiple simultaneous canvas contexts have a real cost: browsers cap
concurrent WebGL contexts, and many live Canvas2D contexts each running
`requestAnimationFrame` will contend even though none is individually
expensive — the source mitigates this with a single
`IntersectionObserver` gating work to visible sections, which is the
necessary companion and not optional. The second failure mode is
inconsistency: four Canvas2D beats authored independently drift in easing,
frame rate and visual language unless a shared timing and easing layer is
imposed. The third is choosing the medium by familiarity rather than by
need, which produces the same monoculture from the opposite direction.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:**
multi-beat narrative pages, capability demonstrations, portfolios.
**Requires:** visibility-gated animation loops, a shared easing/timing
layer across beats, and a per-beat still fallback. **Does not work well
for:** continuous-camera experiences, single-section pages.
**Why:** the mechanism is a decision procedure, not a technology, so it
survives any stack — but it only has something to decide when there are
several independent beats.

## Confidence
SOURCE-SUPPORTED. The context-creation counts, the eight canvas ids, the
single `IntersectionObserver`, the nine `requestAnimationFrame` sites and
the 72 `scroll` references were read directly from the shipped bundle and
markup. Which canvas receives the WebGL context is a strong inference from
the ids (`dimensions-tesseracts`), not an observation, and no canvas was
seen drawing.

## Retrieval metadata
Product category: portfolios, creative software, immersive marketing,
product launches. Audience: any. Register: cinematic, demonstrative.
Primary UX problem: choosing a rendering technology per section instead of
per site. Surface: multi-section animated page. Interaction type: scroll,
plus per-beat interaction. Complexity: Medium-High — several small
renderers instead of one large one. Motion intensity: high. Keywords:
medium-ladder, canvas2d, webgl, rendering-technology,
intersection-observer, per-section-animation, technology-selection.

## Implementation notes
Decide per beat, and record the decision beside the beat so it can be
reviewed:

```js
// hero-text-background, pixel-grid, motion-path, interactive-game — 2D
const ctx = canvas.getContext("2d");

// dimensions-tesseracts — genuinely 3D, one context on the whole site
const gl = canvas.getContext("webgl", { powerPreference: "high-performance" });
```

Gate every loop on visibility so only the beat on screen is drawing:

```js
new IntersectionObserver(entries => {
  for (const e of entries) e.isIntersecting ? start(e.target) : stop(e.target);
}, { rootMargin: "10%" }).observe(canvas);
```

Share one easing and timing module across all beats regardless of medium,
or the four 2D beats will not feel like one site. Keep CSS to compositor
hints and layout (`will-change`, `contain`, sticky positioning) and never
animate the same property in both CSS and canvas. Handle WebGL context
loss in the one place it can occur.

## Accessibility considerations
Every decorative canvas needs `aria-hidden="true"` regardless of medium —
the source applies it to all eight. Each beat needs a reduced-motion
answer chosen per effect
(`patterns/motion/reduced-motion-decision-model.md`) and a still fallback
(`patterns/backgrounds/authored-still-layer-per-canvas.md`); the WebGL
beat additionally needs a no-WebGL path, since context creation can fail
outright. An interactive canvas beat (the source has one,
`interactive-game`) requires a keyboard path or an explicit statement
that it is optional — otherwise it is content available only to sighted
pointer users.
