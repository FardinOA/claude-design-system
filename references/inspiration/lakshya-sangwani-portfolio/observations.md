# Observations: Lakshya Sangwani

## Layout
Finding: The page has one `<h1>`, no other headings, 13 links, and one
readable section class (`framer-49kv1t`). Everything between the headline
and the footer is imagery.
Evidence: heading, anchor and section extraction over 1.70MB of HTML.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The navigation is four items — the wordmark, `Information`,
`Playground`, `Contact` — with the footer adding only Twitter, LinkedIn
and `Imprint`.
Evidence: anchor text extraction. Confidence: HIGH.

## Typography
Finding: One named non-default family — `'Fragment Mono'` (6 refs) —
against Framer's `Inter` fallback chain. There is no display family
declared by name.
Evidence: `font-family` extraction. Confidence: MEDIUM (a display face
may load through Framer's hashed woff2 set).

Finding: The `<h1>` is a complete third-person sentence: "Lakshya
Sangwani is a designer and creative director working across brand, web,
and visual culture."
Evidence: h1 extraction. Confidence: HIGH.

## Color
Finding: The palette is black, white, and one 40%-black
(`rgba(0, 0, 0, 0.4)`, 640 uses). `rgb(0, 153, 255)` appears 805 times
but is Framer's own default `#09f` (also `--framer-...` link/selection
colour), so it is **platform default, not a design decision** — an
important caution for anyone reading colour frequency off a Framer site.
Evidence: colour frequency extraction: `rgb(0,153,255)` ×805,
`rgb(0,0,0)` ×721, `rgba(0,0,0,0.4)` ×640, `rgb(255,255,255)` ×164,
`#000` ×42, `#09f` ×1.
Evidence type: DOM-source evidence + inference. Confidence: HIGH for the
counts; MEDIUM-HIGH for the platform-default reading.

## Geometry
Finding: Not readable — Framer emits hashed per-node variables
(`--167tvrq`, `--extracted-r6o4lv`).
Evidence: the custom-property extraction.
Evidence type: Not observable this session. Confidence: HIGH.

## Surface
Finding: `will-change` appears **729 times** in 1.70MB — the highest
count in this batch by an order of magnitude — with `position:sticky` ×1,
`perspective` ×2 and one `prefers-reduced-motion` reference.
Evidence: fingerprint counts.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Imagery
Finding: Every image is served at **3840px wide with `lossless=1`** —
`?lossless=1&width=3840&height=2151` (and 2152, 2157, 2160) — with
several source assets far larger: `width=7510&height=4224`,
`width=6173&height=3458`, `width=4096&height=2294`.
Evidence: the `framerusercontent.com/images/…` URL list, 25 sampled.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The image set is consistently `~16:9` (3840×2151–2160), i.e. a
single crop ratio across the whole body of work.
Evidence: the width/height pairs. Confidence: HIGH.

## Motion
Finding: Not observable. One `cursor:none` reference suggests a custom
cursor; one `prefers-reduced-motion` reference in 1.70MB.
Evidence: fingerprint counts. Confidence: MEDIUM.

## Hierarchy
Finding: The entire textual argument is the one `<h1>` sentence. No
services list, no client logos, no case-study titles, no testimonials, no
CTA button — `Contact` is a nav item.
Evidence: the full heading and anchor extraction. Confidence: HIGH.

Finding: `Playground` is a separate top-level destination alongside
`Information` — experiments are given navigation weight equal to the
biography.
Evidence: anchor text. Confidence: HIGH.
