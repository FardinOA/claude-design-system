# Fallback Strategy

Every WebGL experience under this skill ships a fallback — per the
parent skill's Rules, this is treated with the same severity
`30-accessibility-specialist` treats a missing focus state, not
optional error handling.

## The degradation ladder

```text
WebGL
  ↓
Canvas2D (simplified, non-3D version of the same idea)
  ↓
Static image / video (a poster frame or a pre-rendered loop)
  ↓
HTML/CSS (the underlying content, unstyled by the effect, still fully present)
```

The fallback must preserve the *meaning* of the experience, not just
avoid a blank screen — a product-reveal scene's fallback should still
show the product and its key claim, not a generic placeholder.

## Triggers for falling back

- **`prefers-reduced-motion`** — skip straight to the static-image
  tier; don't render a static single frame of the WebGL scene itself
  unless that frame alone communicates the point.
- **WebGL unavailable** (`WebGL2RenderingContext` unsupported, or a
  capability probe fails) — detect once at mount, not per-frame, and
  render the fallback tier immediately rather than attempting to mount
  the scene and catching a runtime failure.
- **Context loss** (`webglcontextlost` event — GPU driver
  reset, another tab claiming GPU resources, thermal throttling) —
  handle this explicitly: pause the render loop, show a
  "restoring…"/fallback state, and attempt `webglcontextrestored`
  recovery where feasible; never leave the canvas frozen or blank with
  no explanation.
- **Low-tier device** (per `59-immersive-performance`'s capability
  detection) — this is usually an *adaptive-quality* case (reduce
  particle count, disable postprocessing) rather than a full fallback,
  but a genuinely low-end device may warrant skipping WebGL entirely
  in favor of the Canvas2D or static tier.

## Building the fallback first

Build the poster-frame/static-image fallback before the WebGL scene
exists, not after — per the parent skill's Best Practices. This
guarantees the page works and communicates its point even if the 3D
work is delayed, deprioritized, or fails in production, and it forces
the actual communicative content (not just the effect) to be decided
early.

## Testing

Explicitly test all three trigger cases (§ above) before shipping —
toggling `prefers-reduced-motion` in devtools, disabling WebGL via
browser flags, and simulating context loss via the
`WEBGL_lose_context` extension — rather than assuming the fallback
code path works because it compiles.
