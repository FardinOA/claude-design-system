# Design Implications: Lakshya Sangwani

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | One `<h1>` third-person sentence and no other text; work carries the entire argument | When the work is directly evaluable by the audience in seconds, prose is redundant — one sentence of placement plus the work outperforms any amount of framing | Any product whose value isn't visible in an image: software, services, anything requiring an explanation of a mechanism |
| imagery | One crop ratio (~16:9) across the whole body of work | A single crop ratio across a portfolio makes the work read as one exhibition rather than as an accumulation of differently-shaped assets; it is a curation decision made at the crop | Work whose native format is the point (mobile screens, print, packaging) — forcing one ratio there destroys the artefact |
| layout | Nav is four items; footer adds three | A portfolio's nav can be a placement device rather than a map: wordmark, one "who" page, one "experiments" page, one "contact" — anything more implies content that has to exist | Multi-service or multi-audience practices, where the nav is genuinely doing routing work |
| hierarchy | `Playground` sits at top level beside `Information` | Giving experiments equal navigational weight to the biography states that unpaid work is part of the practice, not an appendix | Practices sold on process rigour or client outcomes, where a playground reads as unfocused |
| color | The palette is black, white and one 40% black; `rgb(0,153,255)` at 805 uses is Framer's default, not a decision | **Method warning, not a design principle:** on a site-builder platform, colour frequency counts measure the platform's defaults as much as the design's. Always identify the builder before reading a palette off compiled CSS | Hand-authored CSS, where frequency counts do mean what they appear to mean |

## Strengths
- **Total commitment to the work carrying the argument.** One sentence,
  four nav items, thirteen links, no CTA, no services list, no
  testimonials.
- **A single crop ratio** across the whole portfolio, which reads as
  curation.
- **`Playground` at top level**, giving experiments the same weight as
  the biography.
- **Useful as a method caution** about reading colour off Framer sites.

## Limitations
- **Asset weight.** Every image is served at 3840px with `lossless=1`,
  from sources as large as 7510×4224. That is a deliberate fidelity
  choice for a visual practice and a real performance cost; no
  performance data was measurable this session, so the trade is
  unquantified here. Anyone borrowing this needs a measured LCP before
  committing.
- **`will-change` 729 times** — the highest in this batch by an order of
  magnitude, and a documented way to *lose* compositor performance by
  over-promoting layers.
- **One `prefers-reduced-motion` reference in 1.70MB**, next to a
  `cursor:none` custom cursor.
- **Nothing is inspectable as a system** — no readable type scale, no
  geometry, no tokens; the design decisions live in a builder's canvas.
- **Not transferable to anything that must explain itself.**

## Best used for
- Visual-practice portfolios (art direction, brand, photography) where
  the work is self-evidently the argument.
- Crop-ratio discipline across a body of work.
- Portfolio nav minimalism.
- A worked caution on reading palettes off site-builder output.

## Unsuitable for
- Any product needing explanation, conversion, or a services argument.
- A performance reference — it is the opposite.
- A type, geometry or token reference.
