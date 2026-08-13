# Cinematic Composition

Composition techniques for a single frame or section — the Level 2
baseline, independent of whether motion or 3D is involved. Extends
`03-layout-system` and `45-art-director` with vocabulary borrowed
deliberately from cinematography, since a static "cinematic" section
is a composition claim, not a motion claim.

## Required per section

Every section at Level 2+ names:

- **Primary focus** — the one thing the eye should land on first,
  per `08-visual-hierarchy`'s squint test.
- **Secondary focus** — what's noticed second, supporting rather than
  competing with the primary.
- **Background field** — everything else, deliberately subordinate.

Do not allow every element to compete for attention — a section with
three "primary" elements has no primary element, the same failure
`01-design-philosophy` names generally, restated for a single
composed frame.

## Techniques

- **Scale** — deliberate size contrast between elements communicates
  importance directly; uniform sizing communicates nothing.
- **Depth** — foreground/midground/background separation (via blur,
  overlap, or actual z-axis layering — see `spatial-composition.md`)
  gives a flat section spatial read.
- **Negative space** — space around the primary focus is part of the
  composition, not unused area; removing it to fit more content is a
  hierarchy decision, not a neutral layout choice.
- **Foreground/background separation** — depth-of-field-style blur or
  overlap staging (physical or via `postprocessing.md` if on a WebGL
  surface) directs attention the way a camera lens does.
- **Subject isolation** — a single subject on a deliberately quiet
  field reads as more important than the same subject surrounded by
  competing detail.
- **Visual rhythm** — recurring compositional patterns across
  sections (consistent focal placement, consistent scale relationships)
  give a multi-section experience a coherent "camera language,"
  the same way a film maintains a consistent visual grammar.
- **Focal transitions** — where the eye lands should shift
  deliberately from section to section, not stay fixed in the same
  screen position throughout (the *content* changes but the
  *composition* doesn't, which reads as static despite new content).
- **Cinematic framing** — crop and aspect-ratio decisions that
  emphasize scale or intimacy (a tight crop reads as intimate/urgent;
  a wide frame with generous negative space reads as expansive/calm).
- **Asymmetry** — per `03-layout-system`, a centered/symmetric default
  is the flattest possible composition; deliberate asymmetry is what
  most "cinematic" references actually share.
- **Light/dark contrast** — value contrast (not just color contrast)
  is often the single strongest hierarchy tool available, particularly
  on imagery-heavy sections.
- **Typography as visual mass** — large type is a compositional
  element with weight and position, not just a text container — see
  `04-typography`'s hierarchy-from-weight-and-scale model, applied at
  a section-composition level rather than a paragraph level.

## Rule

State the primary/secondary/background assignment before styling a
section, the same way `experience-architecture.md` requires stating
the Experience Map before implementation — composition decided during
implementation, ad hoc, tends to default back to centered/symmetric
per `03-layout-system`'s anti-pattern.
