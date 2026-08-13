---
name: webgl-3d
description: Use this skill only when an experience genuinely needs real 3D space — a camera moving through a scene, GPU-driven particle counts, or interactive lighting/material response — not for "make this feel more premium." Governs Three.js/React Three Fiber scene anatomy (camera, lighting, materials, post-processing), a GPU performance budget stated before building, and a mandatory graceful-degradation path for reduced-motion, WebGL-unavailable, and context-loss cases. Trigger on requests like "add a 3D hero," "build a WebGL scene," "make this immersive with particles/shaders," "camera-driven product showcase" — but first check `45-art-director`'s Depth & Materiality and this skill's own Medium Ladder (§3) for whether CSS/SVG/Canvas2D already delivers the effect without the engineering and performance cost of WebGL.
---

# Skill 58 — WebGL / 3D

This `SKILL.md` is the orchestrator: it holds the judgment calls (when
to use this medium at all, what register it must match, what the
performance/fallback contract is). Twelve satellite files hold the
per-topic technical depth — read the relevant one once this skill's own
Decision Trees (§6) confirm the work is in scope:

| File | Covers |
|---|---|
| `threejs.md` | Scene/renderer/camera/geometry/material/lighting/animation-loop/controls/raycasting/disposal — the base Three.js API surface |
| `scene-architecture.md` | The Experience → Scene → Interaction → Lifecycle tree; explicit cleanup, no abandoned contexts |
| `camera-systems.md` | Perspective/orthographic, interpolation, path, easing, scroll- and pointer-driven movement |
| `lighting.md` | Key/fill/rim, ambient vs. directional, HDRI/environment lighting, shadow-quality tradeoffs |
| `materials.md` | PBR roughness/metalness, normal maps, emissive, transparency/transmission, texture optimization |
| `shaders.md` | Vertex/fragment shaders, uniforms, time-based effects, noise, distortion, procedural textures |
| `particles.md` | Particle fields, instancing, GPU-friendly techniques, density, adaptive quality |
| `postprocessing.md` | Bloom, depth of field, vignette, chromatic aberration, film grain, color grading |
| `3d-product-presentation.md` | Product reveal/rotation/exploded views/configuration — hardware, automotive, luxury, industrial use cases |
| `interaction.md` | Raycasting-driven hover/click/drag on 3D objects |
| `asset-optimization.md` | Texture/model compression, LOD, instancing, draw-call reduction, device-capability detection |
| `fallback-strategy.md` | The WebGL → Canvas → static-image → HTML/CSS degradation ladder |

**Role modeled:** Creative technologist / WebGL experience engineer
**Consulted:** after `45-art-director` (mood/atmosphere/register already
established), only once this skill's own Medium Ladder (§3) and
Decision Tree §6.1 confirm true 3D is warranted over a lighter medium;
alongside `22-scroll-storytelling` if the camera or scene is
scroll-driven
**Depends on:** `45-art-director` (Depth & Materiality, Imagery
Decision Stack — the register this skill's camera/lighting/material
choices trace back to), `01-design-philosophy` §3 (the Attention
Budget that gates whether a moment is stakes-worthy enough for this
medium), `29-performance-engineer` (the measure-don't-assume
discipline this skill's GPU budget extends)
**Feeds into:** `55-frontend-library-picks` (the concrete React Three
Fiber/drei pick), `33-awwwards-judge` (Spatiality dimension),
`30-accessibility-specialist` and `38-performance-audit` (the
reduced-motion/fallback and measured-performance requirements this
skill implements for the 3D-specific case)

---

## 1. Purpose

Most requests for an "immersive" or "premium" experience are better
served by CSS, SVG, or Canvas2D with genuinely good motion
choreography (`22-scroll-storytelling`) than by WebGL — real 3D adds
engineering complexity, GPU cost, bundle size, and accessibility risk
that only pays for itself when the experience needs actual spatial
depth. This skill's job is twofold: give the plugin explicit,
actionable knowledge of building a real 3D/WebGL scene when one is
genuinely warranted, and supply the discipline to *not* reach for it
by default.

---

## 2. Philosophy

**WebGL is a medium choice, not a spectacle upgrade.** Per
`design-philosophy`'s Attention Budget, this is maximum-craft-budget
territory — reserved for a product's highest-stakes moment (usually
one, rarely more than two), not applied because "3D" sounds premium.

**Climb the medium ladder only as far as necessary.** CSS → SVG →
Canvas2D → WebGL/Three.js — each step up costs real engineering
complexity, GPU budget, bundle size, and accessibility risk. The jump
gets justified before it gets built, not assumed.

**A scene needs the same register discipline as the rest of the
page.** Camera behavior, lighting mood, and material finish trace back
to the product's emotional register (`design-philosophy` §3) the same
way typography and color do — a playful consumer product's 3D scene
shouldn't feel like a sci-fi HUD, and a serious enterprise product's
shouldn't feel like a toy.

---

## 3. Mental Models

**The Medium Ladder.** Climb only as far as the effect genuinely
requires:
1. **CSS** (3D transforms, `perspective`, layered z-axis) — covers most
   "depth" and parallax requests.
2. **SVG** — covers vector scenes, path-based motion, most icon/
   illustration-driven sequences.
3. **Canvas2D** — covers particle counts and custom rendering CSS/SVG
   can't sustain at 60fps, without a 3D engine's overhead.
4. **WebGL/Three.js** — reserved for a camera moving through real 3D
   space, GPU-driven particle counts beyond what Canvas2D sustains, or
   interactive lighting/material response.

Each rung is a real cost increase. Don't climb past what the effect
requires.

**Scene Anatomy.** Five decisions, each deliberate, not defaulted:
**Camera** (position, FOV, movement — fixed, orbit, dolly, or
scroll-driven), **Lighting** (key/fill/rim, ambient vs. directional,
mood via color temperature), **Materials** (PBR roughness/metalness vs.
a custom shader), **Geometry/Assets** (primitive vs. imported model —
poly budget stated up front), **Post-processing** (bloom,
depth-of-field, chromatic aberration, film grain — each with a stated
reason, the same "why" gate `19-motion-principles` requires of
animation).

**The GPU Performance Budget.** Draw calls, texture memory, particle
count, and shader complexity each get a stated budget before scene
work starts — per `29-performance-engineer`'s "measure, don't assume"
discipline extended to GPU-bound work — profiled on real mid-tier
hardware, not a dev machine with a discrete GPU.

**The Graceful Degradation Path.** Every WebGL scene ships with a
defined fallback — a static poster image, a simplified CSS/SVG-only
version, or an outright skip — for `prefers-reduced-motion`, low-end
devices, and WebGL-unavailable/context-loss cases. This is a designed
second experience, not error handling bolted on afterward.

---

## 4. Principles

1. **Climb the Medium Ladder only as far as genuinely needed** —
   CSS/SVG/Canvas2D first, WebGL last.
2. **Camera, lighting, and material choices trace to the product's
   register**, the same discipline `05-color-system`/`04-typography`
   already require of their own decisions.
3. **A GPU performance budget is stated before scene-building starts**,
   not discovered after profiling in production.
4. **Every WebGL surface ships a graceful-degradation path** — never a
   surface that goes blank or breaks when WebGL is missing, disabled,
   or GPU-throttled.
5. **Post-processing effects each answer a "why"** — never stacked
   because the library makes it easy.

---

## 5. Rules

- Never reach for Three.js/WebGL before checking whether CSS 3D
  transforms, SVG, or Canvas2D already deliver the effect (§6.1).
- Never ship a WebGL scene without a tested fallback for
  `prefers-reduced-motion`, WebGL-unavailable, and context-loss —
  treat a missing fallback with the same severity
  `30-accessibility-specialist` treats a missing focus state.
- Never let particle count, draw calls, or texture resolution scale
  unbounded — state a budget and profile it on real mid-tier hardware,
  the same discipline `38-performance-audit` requires of Core Web
  Vitals.
- Never stack post-processing effects (bloom + depth-of-field +
  chromatic aberration + film grain) by default — each needs its own
  stated reason.
- Never let a scene's camera/lighting/material register contradict the
  rest of the page's `design-philosophy` register.
- Never build a scroll-driven camera sequence without a Scroll
  Storyboard (`22-scroll-storytelling` §7.1) first — the same
  "storyboard before code" discipline that governs a 2D scroll
  sequence applies to a camera path.

---

## 6. Decision Trees

### 6.1 "Does this need WebGL, or does a lighter medium already do it?"
```
Does the effect need a camera moving through real 3D space, GPU-driven
particle counts beyond roughly 500-1000 sustained at 60fps, or
interactive lighting/material response?
├─ No → CSS 3D transforms / SVG / Canvas2D already covers it. Stop
│  here — see 45-art-director's Background/Imagery Decision Stacks for
│  the lighter-medium version of the same effect.
└─ Yes → continue to 6.2
```

### 6.2 "Is this stakes-worthy per the Attention Budget?"
```
Is this one of the page's highest-ranked moments
(01-design-philosophy §3)?
├─ No → this is over-scoped for the moment it's attached to.
│  Reconsider the medium or the moment.
└─ Yes → proceed. State the GPU budget (§3) before building.
```

---

## 7. Best Practices

- Prototype camera/lighting/material direction with primitive
  geometry before importing or authoring final assets — far cheaper to
  iterate on.
- Use React Three Fiber + drei for React codebases (a declarative
  scene graph matches component-tree thinking) rather than raw
  imperative Three.js, unless the codebase has a specific reason not
  to — see `55-frontend-library-picks`.
- Bake lighting where the scene is static; reserve real-time lighting
  for where interactivity actually requires it.
- Profile on real mid-tier mobile hardware, not just a dev laptop with
  a discrete GPU — the gap between the two is usually the whole story.
- Build the poster-frame/static fallback image first, not as an
  afterthought once the scene already works.

---

## 8. Anti-patterns

- **3D as decoration.** A rotating product model or particle field
  added because "3D looks premium," with no stated reason tied to the
  product's register or a design-philosophy-ranked moment.
- **Unbounded particle/geometry growth.** A particle count or polygon
  budget that scales with content or data with no upper bound, found
  as a performance problem only in production.
- **No fallback path.** A blank area or broken layout for
  reduced-motion users, WebGL-unavailable browsers, or a lost GPU
  context.
- **Post-processing stack-up.** Bloom, depth-of-field, chromatic
  aberration, and film grain all applied because the library makes it
  trivial, without each earning its place.
- **Camera choreography without a storyboard.** A scroll-driven camera
  path built by trial and error instead of planned per
  `22-scroll-storytelling` §7.1 first.
- **Register mismatch.** A cold, sci-fi-lit 3D scene bolted onto a
  warm, approachable consumer product, or the reverse.

---

## 9. Examples

**Fails (no fallback, unconditional WebGL mount):**
```jsx
function Hero() {
  return (
    <Canvas>
      <Scene />
    </Canvas>
  );
}
```
Renders a blank area on WebGL-unavailable browsers, ignores
`prefers-reduced-motion`, and has no stated particle/draw-call budget.

**Passes (graceful degradation, budgeted, reduced-motion aware):**
```jsx
function Hero() {
  const prefersReducedMotion = useReducedMotion();
  const webglSupported = useWebGLSupport();

  if (prefersReducedMotion || !webglSupported) {
    return <img src="/hero-poster.jpg" alt="" />;
  }

  return (
    <Suspense fallback={<img src="/hero-poster.jpg" alt="" />}>
      <Canvas dpr={[1, 2]} gl={{ powerPreference: "high-performance" }}>
        <Scene particleCount={800} />
      </Canvas>
    </Suspense>
  );
}
```

---

## 10. Checklists

- [ ] Medium Ladder climbed deliberately — CSS/SVG/Canvas2D ruled out
      first, not skipped (§6.1)
- [ ] This moment is ranked high enough on the Attention Budget
      (`design-philosophy` §3) to justify the medium (§6.2)
- [ ] Camera, lighting, and material direction traced to the product's
      register
- [ ] GPU budget (draw calls, particle count, texture memory) stated
      before building, profiled on real mid-tier hardware
- [ ] Scroll-driven camera work has a Scroll Storyboard
      (`22-scroll-storytelling` §7.1) before implementation
- [ ] Fallback path built and tested: `prefers-reduced-motion`,
      WebGL-unavailable, context-loss
- [ ] Every post-processing effect has a stated reason, not stacked by
      default

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Medium justification | WebGL reached for by default | Medium Ladder climbed deliberately, lighter options ruled out first |
| Register fit | Camera/lighting/material contradicts the page's register | Every scene decision traces to `design-philosophy`'s register |
| Performance discipline | Unbounded particle/draw-call growth, untested on real hardware | GPU budget stated and profiled on mid-tier hardware |
| Graceful degradation | Blank/broken on reduced-motion, no-WebGL, or context-loss | Tested fallback path for all three cases |
| Choreography | Camera path built by trial and error | Scroll Storyboard planned before implementation (if scroll-driven) |

---

## 12. References

- `45-art-director` — Depth & Materiality and the Imagery Decision
  Stack this skill's medium and register choices extend into true 3D.
- `01-design-philosophy` §3 — the Attention Budget that gates whether
  a moment is stakes-worthy enough for this medium.
- `22-scroll-storytelling` §7.1 — the Scroll Storyboard discipline
  scroll-driven camera work must follow.
- `29-performance-engineer`, `38-performance-audit` — the
  measure-don't-assume performance discipline this skill's GPU budget
  extends to GPU-bound work.
- `30-accessibility-specialist` — the reduced-motion and fallback-path
  requirements this skill implements for the 3D-specific case.
- `55-frontend-library-picks` — where the concrete React Three
  Fiber/drei pick lives.
- React Three Fiber, drei, Three.js documentation — the libraries and
  APIs this skill's Scene Anatomy model maps onto.
