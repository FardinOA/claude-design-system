# Contrast (Under Motion and Effects)

`30-accessibility-specialist` already requires WCAG AA contrast for
static text/background pairs. This file covers the immersive-specific
case: contrast verified only in a static screenshot can still fail
once blur, depth-of-field, motion, or a moving background is active.

## What changes contrast at runtime

- **Depth of field / blur** (`postprocessing.md`, `45-art-director`'s
  Background Decision Stack) — text or UI positioned over a blurred
  region needs contrast verified against the *blurred* background, not
  the sharp source image; blur can shift effective luminance/color in
  ways that pass a static, unblurred contrast check and fail once the
  effect is live.
- **Moving/animated backgrounds** (ambient gradients, particle fields,
  scroll-reactive elements) — contrast needs to hold across the
  background's full range of motion, not just its resting state; a
  background that occasionally shifts to a lighter value can drop text
  below AA at that moment even if the average appears fine.
- **Transitions** — during a crossfade or transition between two
  backgrounds, there's often a mid-transition state with different
  contrast characteristics than either endpoint — verify the
  transition doesn't pass through an illegible moment, particularly
  for any text that stays on screen throughout it.
- **WebGL scenes with dynamic lighting** — text or UI overlaid on a
  3D scene (per `58-webgl-3d`'s `3d-product-presentation.md` callout
  pattern) needs contrast checked against the scene's actual range of
  lighting states, not a single rendered frame.

## Practical approach

- Prefer keeping critical text (headlines, CTAs, form labels) on a
  stable, high-contrast surface (a solid or near-solid background
  layer) rather than directly over dynamic effects — reserve dynamic
  backgrounds for decorative or secondary content per
  `attention-management.md`'s hierarchy.
- Where text must sit over a dynamic background, add a scrim/overlay
  with enough opacity to guarantee contrast across the background's
  full range, rather than tuning contrast against one observed
  moment.

## Testing

Check contrast at multiple points during any active motion/transition,
not just a single static screenshot — the same "render, don't just
read the code" discipline `61-localization-stress-test` applies to
RTL claims, applied here to contrast claims under motion.

## Rule

A contrast pass performed only against a static mockup or a single
frame is not verified for any element that sits over motion, blur, or
a dynamic background — verify across the actual range of runtime
states.
