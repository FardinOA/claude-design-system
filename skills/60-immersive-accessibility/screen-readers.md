# Screen Readers (Immersive)

Scroll-driven and spatial content has no inherent reading order a
screen reader can infer from visual sequencing alone — this file
governs making that content legible independent of the visual
experience.

## The core problem

A Scroll Storyboard's (`22-scroll-storytelling` §7.1) beats are
authored as *visual* states tied to scroll position. A screen reader
doesn't perceive scroll position or visual transformation — it reads
DOM content in document order (modified by ARIA where used). The
narrative structure has to be re-expressed in a form that survives
that difference, not assumed to transfer automatically.

## Practical approach

- Ensure the underlying DOM content — the actual claims, product
  information, narrative beats — exists as real, readable text in a
  sensible document order, independent of when/how it visually reveals
  for a sighted, motion-perceiving visitor.
- Use `aria-live` regions sparingly and only where a genuinely dynamic
  update needs to be announced (e.g. a configurator's state change) —
  not for every scroll-triggered reveal, which would produce
  overwhelming, constant announcements as a screen-reader user
  scrolls.
- For spatial/3D content (`58-webgl-3d`), provide a text equivalent of
  what the scene communicates — a product's key facts, a
  configuration's current state — as real DOM content alongside the
  canvas, not only visible inside the WebGL rendering itself where a
  screen reader has no access at all.
- Elements that are purely decorative (ambient background motion,
  atmosphere with no communicative content) should be hidden from the
  accessibility tree (`aria-hidden="true"`) rather than left for a
  screen reader to encounter as unexplained noise.

## Testing

Navigate the experience with an actual screen reader (VoiceOver,
NVDA, or equivalent), not just automated axe/Lighthouse checks —
automated tools catch missing labels; they don't catch a narrative
that makes no sense in DOM order or a 3D scene with literally nothing
for the screen reader to announce.

## Rule

Every piece of information a sighted visitor gets from the immersive
experience has a screen-reader-accessible equivalent somewhere in the
DOM — per this skill's own `alternative-experience.md` generally,
applied specifically to non-visual access here.
