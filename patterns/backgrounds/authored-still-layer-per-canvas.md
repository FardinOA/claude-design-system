# Authored Still Layer Per Canvas

**Category:** backgrounds
**Source:** Christopher Cherupil (cherupil.com), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the eight `<canvas>` elements
(`hero-text-background`, `hero-indicator`, `pixel-grid`, `motion-path`,
`interactive-game`, `dimensions-tesseracts`, `adventures-mask`,
`anotherdei-background`) and the `<picture>` blocks that accompany them.
**Evidence type:** DOM-source evidence — the full `<picture>` markup for
`hero-bg`, `pixel-bg`, `animation-bg`, `interactive-bg` and
`dimensions-bg` was read directly, with all six `srcset` entries per
section enumerated, including the `<noscript>` wrapping on the
lazy-loaded ones.

## At a glance
**Classification (A–E):** A — Product-specific mechanism executed with
unusual craft, and B — a category convention (canvas fallbacks) taken far
past its usual execution.
**Why this works, in one sentence:** The still frame of an animated
section is treated as a shipped deliverable — authored at three
breakpoints and two pixel densities per section — so the no-JS,
slow-connection, pre-initialisation and reduced-motion paths all get a
designed frame rather than a blank box.
**Reuse this when:** a canvas, WebGL scene or video carries a section's
visual argument and that argument still has to land when the runtime
does not.

## Purpose
Guaranteeing that every state in which an animated background *cannot*
run still shows something that was designed on purpose.

## Why it works
A canvas has no intrinsic appearance. Before its script runs, while its
assets load, when JavaScript fails, when WebGL is unavailable, and when
the user has asked for reduced motion, it is an empty element. Most
implementations accept that as a transient gap and ship nothing, or ship
one screenshot at one size.

This source treats the still as a design artefact with its own
specification: per animated section, six PNG files —
`images/fallback/<section>-bg-<small|medium|large>--<1|2>x.png` — served
through a `<picture>` with three `media` steps (`max-width: 799px`,
`max-width: 1199px`, `min-width: 1200px`) each at 1x and 2x. The
lazy-loaded sections go further: an empty `<picture data-lazy>`
placeholder is what the JavaScript path sees, and the real `<picture>`
lives inside `<noscript>`, so the still is downloaded *only* by clients
that need it and is never a wasted request for clients that will render
the canvas.

The result is that the site has a complete, art-directed static version
of itself that nobody has to remember to produce.

## When to use
Any canvas-, WebGL- or video-backed section whose visual content carries
part of the page's meaning. Mandatory at Immersion Level 2 and above
(`57-immersive-experience` §3), and the direct implementation of
`66-cinematic-scroll-experience`'s rule that the still layer is a
deliverable.

## When NOT to use
Sections whose canvas is genuinely decorative and can simply be absent —
a still there is a download nobody needed. Also skip it where the canvas
content is a live data visualisation whose still would be misleading
(a frozen chart of stale values is worse than an empty state plus a
loading label).

## Failure modes
The obvious one is asset weight: six PNGs per section across eight
sections is a large static payload if the `<noscript>` scoping is
omitted and every client downloads them. The second is drift — the
stills are authored once and the canvas keeps changing, so six months
later the static version of the site is a different design. The third is
choosing the wrong frame: the still should be the *opening* frame of the
segment, not a mid-animation moment, or the JS-enabled and JS-disabled
versions disagree about where the section starts.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:**
scroll-driven narratives, immersive marketing pages, creative portfolios,
anything with a canvas per beat. **Requires:** a production step that
renders the stills (ideally automated from the canvas itself, so drift is
impossible), and the discipline to scope the download so only clients
that need the still fetch it. **Does not work well for:** live-data
canvases and purely decorative ones. **Why:** the mechanism's value is
proportional to how much meaning the canvas carries — high when the
canvas *is* the section, near zero when it is atmosphere.

## Confidence
SOURCE-SUPPORTED. The `<picture>` markup, all six `srcset` entries per
section, the `<noscript>` wrapping, the eight canvas ids and their
`aria-hidden="true"` attributes were read directly from the shipped HTML.
Nothing was rendered, so what the stills or the canvases actually look
like is `Unknown`, and whether the stills match their canvases' opening
frames could not be verified.

## Retrieval metadata
Product category: creative portfolios, studios, immersive brand
experiences, product launches. Audience: any. Register: cinematic,
motion-led. Primary UX problem: guaranteeing a designed appearance for a
canvas-backed section in every state where the canvas cannot render.
Surface: any canvas/WebGL/video-backed section. Interaction type: passive
background. Complexity: Medium — the CSS/HTML is simple; the production
pipeline is the work. Density: any. Motion intensity: high (this is the
still layer beneath it). Keywords: canvas-fallback, poster-frame,
noscript, picture-srcset, still-layer, reduced-motion-fallback,
progressive-enhancement, webgl-degradation.

## Implementation notes
For an eagerly-rendered section, ship the `<picture>` directly and let
the canvas paint over it:

```html
<section class="hero">
  <picture>
    <source srcset="images/fallback/hero-bg-small--1x.png,
                    images/fallback/hero-bg-small--2x.png 2x"
            media="(max-width: 799px)">
    <source srcset="images/fallback/hero-bg-medium--1x.png,
                    images/fallback/hero-bg-medium--2x.png 2x"
            media="(max-width: 1199px)">
    <source srcset="images/fallback/hero-bg-large--1x.png,
                    images/fallback/hero-bg-large--2x.png 2x"
            media="(min-width: 1200px)">
    <img src="images/fallback/hero-bg-large--1x.png" alt="">
  </picture>
  <canvas id="hero-text-background" aria-hidden="true"></canvas>
</section>
```

For a lazily-initialised section, invert it — an empty placeholder for
the scripted path, the real `<picture>` inside `<noscript>`:

```html
<picture data-lazy="data-lazy"></picture>
<noscript><picture><!-- the six sources --></picture></noscript>
```

Generate the stills from the canvas's own first frame in a build step
(`canvas.toDataURL()` in a headless browser, or the same draw routine run
server-side) so they cannot drift from the animation. Reuse the same
frame as the reduced-motion state and as the poster for any video
variant.

## Accessibility considerations
The stills are decorative duplicates of a decorative canvas, so
`alt=""` on the `<img>` and `aria-hidden="true"` on the `<canvas>` — the
source does both. Critically: if the canvas ever carries *content* rather
than atmosphere, neither the still nor the canvas is an accessible
equivalent, and the content must also exist in the DOM as text. Use the
same still as the `prefers-reduced-motion` state rather than authoring a
separate quieter animation, and pair with
`patterns/motion/reduced-motion-decision-model.md` to decide which
sections get a still and which are simply removed.
