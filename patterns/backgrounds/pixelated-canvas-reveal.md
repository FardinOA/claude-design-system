# Pixelated-Canvas Reveal with Auto-Advancing Explainer

**Category:** backgrounds
**Source:** Aceternity "Nodus Agent Template" (branded "Notus" on its
live deployment), case study dated 2026-08-08
**Page/section studied:** live template
(`notus-agent-marketing-template.vercel.app`) — the "How it works"
3-tab explainer section, reconstructed via the deployment's exposed
`data-acebuilder-*` component-metadata attributes
(`components/pixelated-canvas.tsx@PixelatedCanvas`) plus the compiled
CSS stylesheet (checked directly for relevant `@keyframes`).
**Evidence type:** DOM-source evidence + CSS-source evidence (raw
markup, inline styles, and the compiled stylesheet, all read directly
via `curl`).

## Purpose
Gives a multi-step process explainer (a "how it works" section) a
subtle, generated visual texture and a legible auto-advance pacing
mechanism, without requiring a real product screenshot per step or a
full video.

## Why it works
This is a concrete implementation of `45-art-director` §3's Reveal
layer — "a product screenshot/UI fragment surfaced at low opacity...
signals there's a real product behind this marketing section" — except
built from an abstract, canvas-rendered pixelated texture instead of
literal product imagery. That substitution works specifically because
this section's actual communicative job is explaining a *sequence*
(design → connect → deploy), not proving the product's literal
appearance — the texture adds visual interest and a sense of
generated/technical depth appropriate to the register, at a fraction
of the production and maintenance cost of a real, per-step screenshot
that would need updating every time the real product's UI changes. The
paired progress-bar loader makes the auto-advance's pacing legible, so
a visitor isn't left wondering how long the current step will stay on
screen.

## When to use
A multi-step process or "how it works" explainer, for a technical or
structured-register product, where the goal is communicating a
sequence rather than proving a specific feature's literal on-screen
appearance.

## When NOT to use
A feature-highlight or proof section whose actual job is demonstrating
that the product is real and functional — there, a real screenshot or
a mock-data product-preview widget (see `patterns/hero/widget-style-
product-preview.md`) does more credibility work than an abstract
texture can. Also avoid in a warm, playful, or consumer register where
a pixelated/technical texture doesn't fit.

## Failure modes
Used for a section that actually needs to prove product legitimacy
rather than explain a process, this technique under-delivers relative
to real product imagery — see the source case study's False Friend
entry for the full reasoning. An auto-advance mechanism with no
manual-override or pause control also risks a pacing/control
usability issue, per `19-motion-principles`' general guidance on
giving users control over automatically-advancing content.

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for: any SaaS
explaining a multi-step process, especially in a technical or
structured register. Requires: a genuine sequence to explain (not
retrofitted onto content that isn't actually sequential), and — not
confirmed present in the source template — a manual pacing
override for accessibility/usability. Does not work well for: sections
needing to prove product legitimacy specifically, or non-technical/
warm registers where the pixelated texture doesn't fit. Why: the
technique's value is specifically in process communication at low
production cost — remove that specific job and a real screenshot (or
no texture at all) serves the section better.

## Confidence
OBSERVED for the canvas element's structure, styling, and masking
(read directly via `curl`). STRONG INFERENCE (not fully OBSERVED) that
the progress bar drives an auto-advance — the `Loader` element's
animating `width` style strongly suggests this, but the exact trigger/
interval mechanism is `Unknown`. Live rendered appearance and timing
are `Unknown` — no renderer was available this session.

## Retrieval metadata
Product category: any SaaS with a multi-step process to explain,
especially AI/developer tooling. Audience: any. Business model: any.
Register: technical, structured, confident. Primary UX problem:
explaining a sequence concretely and with legible pacing, without a
full video or per-step screenshot maintenance burden. Surface: "how it
works" / process-explainer section. Pattern category: backgrounds /
storytelling. Interaction type: passive (auto-advance), possibly with
an unconfirmed manual override. Complexity: Medium (a canvas-rendering
component plus a masked-fade overlay plus a progress-bar/auto-advance
mechanism). Motion intensity: Low (subtle background texture) plus a
Medium-visibility progress-bar animation. Keywords: pixelated-canvas,
process-explainer, auto-advancing-tabs, reveal-layer,
generated-texture-background.

## Implementation notes
Render the canvas at low opacity (roughly 15-25%) with
`image-rendering: pixelated` to force crisp, blocky pixel scaling
rather than smooth interpolation — this is what makes the texture read
as deliberately generated/technical rather than a blurry mistake.
Fade the canvas into the section's solid background using a top-edge
mask (e.g. a `mask-image` gradient, or a solid-color overlay div with
a gradient mask) so it doesn't create a hard visual seam. Pair with a
thin, full-width progress-bar element whose `width` animates from 0%
to 100% per active tab/step, reset on each tab change, to make
auto-advance pacing visible.

## Accessibility considerations
Provide a manual way to pause or advance the sequence independently of
the auto-advance timer — not confirmed present in the source
implementation, and a real requirement to add, not an assumption that
it's already handled, per `19-motion-principles`' pacing/control
guidance for any automatically-advancing content. The canvas element
itself is decorative; ensure it (and its wrapping elements) don't
interfere with keyboard focus order for the actual tab buttons.
