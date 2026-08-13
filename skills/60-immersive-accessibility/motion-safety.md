# Motion Safety

Vestibular-disorder-safe motion design — a concern immersive work
introduces at a scale and intensity typical UI motion usually doesn't
reach, since parallax, camera movement, and continuous rotation are
exactly the kinds of motion known to trigger vestibular symptoms
(dizziness, nausea) in susceptible users.

## What specifically carries risk

- **Parallax** — especially large-amplitude, full-viewport parallax
  during scroll.
- **Camera movement** (`58-webgl-3d`'s `camera-systems.md`) —
  particularly continuous rotation, rapid movement, or movement with
  no clear directional logic the visitor's body can anticipate.
- **Zoom** — rapid or large-magnitude zoom, especially combined with
  other motion.
- **Full-viewport rotation or spin** — a scene or large visual element
  rotating continuously, even at moderate speed.
- **Flashing/strobing** — covered by WCAG's Three Flashes threshold
  (2.3.1) directly; relevant here because shader-driven effects
  (`58-webgl-3d`'s `shaders.md`) can inadvertently produce
  flash-like patterns that a standard UI review wouldn't think to
  check for.

## Guidance

- Respect `prefers-reduced-motion` as the primary control — per
  `reduced-motion.md`, the vestibular-risk techniques above are
  specifically what that setting should remove or replace.
- Even without reduced-motion set, keep parallax amplitude, camera
  movement speed, and zoom rate within a moderate range by default —
  vestibular risk isn't only a reduced-motion-user concern; more
  intense versions of these effects carry some risk for a broader
  population than the `prefers-reduced-motion` flag alone captures.
- Avoid combining multiple vestibular-risk techniques simultaneously
  (parallax + rotation + zoom at once) — per
  `attention-management.md`'s general "not everything moves at once"
  rule, applied here specifically for safety, not just legibility.
- Check any shader or particle effect (`58-webgl-3d`'s `shaders.md`,
  `particles.md`) against the Three Flashes threshold if it produces
  rapid, high-contrast flickering.

## Rule

Any section using parallax, continuous rotation, or aggressive zoom
gets an explicit vestibular-safety check before shipping — not
assumed safe because it "felt fine" to whoever built it, since
vestibular sensitivity varies by individual and isn't something the
builder's own tolerance is a reliable proxy for.
