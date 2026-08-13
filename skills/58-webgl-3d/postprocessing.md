# Postprocessing

Postprocessing must be used sparingly — per the parent skill's Rules,
never stack bloom + depth-of-field + chromatic aberration + film grain
by default because `@react-three/postprocessing` makes it trivial to
add all of them in one `<EffectComposer>`.

## Each effect, and its actual reason

- **Bloom** — makes emissive/bright areas glow. Reason: a genuinely
  self-lit element (screen, light source) needs to read as lit,
  not "add glow because it looks premium."
- **Depth of field** — blurs outside a focal range. Reason: direct
  attention to a subject the same way `08-visual-hierarchy` directs it
  in 2D (see `camera-systems.md`'s framing notes) — not a default
  "cinematic" look applied regardless of composition.
- **Vignette** — darkens edges. Reason: frame attention toward center,
  a subtle finishing touch — the most defensible "just because it
  looks good" effect on this list, but still a deliberate choice, not
  a default on every scene.
- **Chromatic aberration** — color-fringes at edges. Reason: usually a
  specific stylistic choice (retro, glitch, lens-simulation) tied to a
  stated art direction, not a general-purpose polish effect.
- **Film grain** — adds noise. Reason: similarly stylistic — ties to a
  specific analog/cinematic register, not a default texture layer.
- **Color grading** (LUT-based or manual tone curve) — the actual
  register-defining tool of this list; often does more for the
  scene's mood than any of the effects above, and is the one most
  worth prioritizing when only one postprocessing budget is available.

## Rule

For each effect added, state the one-sentence reason in the same
"why" format `19-motion-principles` requires of any animation. If the
reason is "it looks more premium," that's not a reason — it's the
parent skill's "3D as decoration" anti-pattern applied to
postprocessing specifically.

## Performance note

`EffectComposer` passes are full-screen shader passes — each one costs
a full-resolution render pass. Two or three composited effects is
usually fine; five or six stacked, especially at full resolution on a
device without headroom, is a common, easy-to-miss frame-budget cost.
Render at a reduced resolution for the effects pass on lower-tier
devices per `59-immersive-performance`'s adaptive-quality pattern.
