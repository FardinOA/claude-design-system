# Persistent Full-Page Canvas Architecture

**Category:** backgrounds
**Source:** Lusion (lusion.co), case study dated 2026-08-08
**Page/section studied:** homepage — a single `<canvas id="canvas">`
element positioned as the first child of `<body>`, confirmed via raw
`curl`-fetched HTML; Three.js/WebGL2/compiled-shader usage confirmed
directly in the compiled JavaScript bundle (144 `THREE.` namespace
references, `webgl`/`webgl2` context-creation strings, and
`fragmentShader`/`vertexShader`/`precision mediump` shader-compilation
strings).
**Evidence type:** DOM-source evidence + inference (technology stack
confirmed directly; the canvas's actual rendered content and behavior
were not observed — no rendering was available this session).

## Purpose
Gives 3D/graphics content continuity across scroll and page
navigation, by rendering it into one persistent WebGL context rather
than initializing a new canvas (and a new WebGL context) per section
or per page.

## Why it works
A single, page-level canvas can carry scene state — camera position,
loaded geometry/textures, particle systems — across a scroll or route
change without a re-initialization cost or a visual reset. This is an
architectural choice, not a visual one: it doesn't by itself determine
what's rendered, but it determines whether transitions between
sections/pages *can* feel continuous (the same 3D world persisting
underneath changing content) rather than each section owning an
isolated, independently-initialized graphics context.

## When to use
Any product where 3D/WebGL content needs to feel like one continuous
environment across scroll or navigation — creative-studio portfolios,
immersive brand experiences, or any product-led site where a 3D scene
is meant to persist as the visitor moves through the page or between
routes.

## When NOT to use
Content-dense, task-focused products (dashboards, SaaS tools, forms)
where a persistent WebGL layer would compete with legibility and add
unnecessary rendering overhead. Also unnecessary for a product using
3D/graphics in only one isolated section (a single hero, say) with no
need for that content to persist elsewhere — a scoped, section-local
canvas is simpler and lower-risk there.

## Failure modes
Without a confirmed mobile/low-power fallback strategy, a persistent
full-page WebGL canvas risks poor performance or battery drain on
lower-powered devices — this source template's own mobile-adaptation
strategy for its canvas content could not be confirmed this session
(flagged as `Unknown`, not assumed handled). Without a
`prefers-reduced-motion` fallback, it also risks excluding motion-
sensitive users from the site's core visual experience entirely — a
gap this study's source reference could not confirm was addressed.

## Transferability
★★☆☆☆ Mostly product-specific — Works especially well for: creative/
3D-forward studios, immersive brand-experience sites, any product
where a persistent 3D environment is core to the pitch. Requires:
real investment in WebGL/Three.js engineering (this is not a drop-in
CSS technique), a confirmed reduced-motion fallback, and a deliberate
mobile/low-power degradation strategy. Does not work well for:
content-dense, task-focused products, or any team without the
engineering capacity to build and maintain custom WebGL/shader work.
Why: the architectural benefit (continuity) only matters when a
product genuinely needs persistent 3D content across multiple views —
applied without that need, it's pure engineering and performance cost
with no corresponding benefit.

## Confidence
OBSERVED for the canvas's DOM position and the Three.js/WebGL/shader
technology stack (read directly from source). `Unknown` for the
canvas's actual rendered content, animation behavior, performance
characteristics, and mobile-adaptation strategy — no renderer was
available this session, and none of that behavior is asserted here.

## Retrieval metadata
Product category: creative/design agencies, 3D-forward portfolios,
immersive brand experiences. Audience: any (typically premium/
high-consideration buyers evaluating craft). Business model: agency
services, premium consumer/brand products. Register: spectacle-
forward, technically substantiated. Primary UX problem: giving 3D/
graphics content visual and state continuity across scroll and
navigation. Surface: full-page, persistent across the site. Pattern
category: backgrounds / graphics architecture. Interaction type: varies
(the canvas itself may or may not be directly interactive — not
confirmed for this source). Complexity: High (requires real WebGL/
Three.js/shader engineering, not a CSS-level technique). Keywords:
persistent-canvas, webgl-architecture, three-js, full-page-graphics,
continuous-3d-scene.

## Implementation notes
Initialize the WebGL context once, at the application root, rather
than per-route or per-section, so scene state survives navigation.
Pair with a clear strategy for what happens on unsupported devices/
browsers (a WebGL-unavailable fallback) and on `prefers-reduced-
motion` — neither was confirmed present in the source reference, and
both are real requirements to build in deliberately rather than treat
as handled by default.

## Accessibility considerations
Verify and implement a `prefers-reduced-motion` fallback — this
source reference's own compiled CSS and JavaScript were checked
directly and no such handling was found, a genuine, specific gap
flagged in the source case study (not confirmed fixed, not assumed
absent from some other part of the codebase this session didn't
reach). Also ensure any content essential to the page's purpose isn't
rendered exclusively inside the canvas with no DOM-accessible
equivalent, so screen-reader and non-WebGL-capable visitors aren't
excluded from core content.
