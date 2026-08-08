# Reference

**Product/site:** Lusion — a real, independent 3D/interactive web
studio (award-winning creative agency), studied at `https://lusion.co/`.
Unlike this library's recent Aceternity template studies, this is a
real company's actual production site, not a template or demo.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Scope requested:** background, storytelling, animations, scroll
animations, graphics, WebGL buttons, header, and footer — the fullest,
most pattern-dense request this library has received for a single
reference. See `analysis.md` for how each of these eight areas was
actually addressed given this session's evidence limits.

## Observation Capability

- URL / source: `https://lusion.co/`, plus its compiled JavaScript
  bundle (`/_astro/hoisted.CUO_IjfL.js`, ~1.25MB) and stylesheet
  (`/_astro/about.CNa9RfUh.css`, ~90KB), both fetched directly.
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  string-fingerprint extraction, identical method to this library's
  prior studies.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl` — but this is
  a fundamentally different kind of site from anything else in this
  library so far: it's built around **Three.js and WebGL**, confirmed
  directly (144 `THREE.` namespace references, `webgl`/`webgl2` context-
  creation strings, and compiled GLSL shader code — `fragmentShader`/
  `vertexShader`/`precision mediump` strings — all found directly in
  the compiled JS bundle). This means the vast majority of what a
  visitor actually *sees* on this site — the 3D scenes, particle/
  geometry systems, shader-driven surface effects, camera movement,
  and any WebGL-rendered interactive elements — is generated
  procedurally at runtime inside a `<canvas>` element, not expressed
  as inspectable DOM/CSS structure the way the Aceternity templates'
  backgrounds were. **This is the most capability-constrained study in
  this library to date for exactly the areas the request asked about
  most** (graphics, WebGL buttons, animations, scroll animations) —
  their *existence and technology* can be confirmed; their actual
  visual content, choreography, and behavior cannot.
- Live interaction possible (click / hover / drag / type): **No.**
- Scrolling performable: **No** — meaning none of the site's
  scroll-triggered 3D/camera choreography, which is very likely the
  site's single most important storytelling mechanism given its own
  positioning copy, could be observed in any form this session.
- Animation observable in motion: **No.** Two small CSS `@keyframes`
  (`arrow-animation`, `text-animation` — simple two-frame vertical
  translates, apparently decorative text/underline reveals) were found
  directly in the compiled stylesheet — genuine, if minor, CSS-driven
  motion. No CSS keyframes relevant to the WebGL canvas content exist,
  because that content isn't CSS-driven at all — it's rendered inside
  the canvas via JavaScript/WebGL, for which this session has no way
  to inspect runtime drawing calls, shader uniforms, or animation
  timing beyond confirming the shader code's raw existence in the
  bundle.
- Responsive / breakpoint states observable: **No** — a small number
  of `@media (max-width: ...)` rules were found in the compiled CSS
  (structural evidence that responsive rules exist for at least some
  DOM-based content), but the canvas/WebGL experience's responsive
  behavior (if any) is `Unknown`.
- Network / performance data available: **No** — notable specifically
  for a WebGL-heavy site, where performance (frame rate, load
  strategy, asset streaming) is often a core part of the craft; this
  session has no measurement of any of it.
- Authenticated / gated areas reachable: N/A — no login/gated area
  identified.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/JS-string/copy read directly via `curl`) / SOURCE-DERIVED /
INFERRED / `Unknown`, identical scheme to this library's prior
studies. Given this site's WebGL-first nature, expect a much higher
proportion of `Unknown` and INFERRED findings than any prior study in
this library, concentrated specifically in the areas (graphics,
animation, WebGL buttons) the request most wanted covered — this is
reported honestly throughout rather than smoothed over, per this
skill's core Observation Capability discipline. Marketing copy quoted
in `analysis.md` is limited to short phrases for direct analytical
reference, not reproduced at length, consistent with this library's
standing practice.
