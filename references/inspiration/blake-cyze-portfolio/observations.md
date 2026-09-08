# Observations: Blake Cyze — Product Engineer portfolio

## Layout
Finding: The whole site below the intro is a single sortable, filterable
"Index" — one `<h2>Index</h2>` followed by three tab labels (Featured /
Projects / Snippets) over one item grid of ~60 entries.
Evidence: Document text sequence `Index → Featured → Projects →
Snippets → <item, item-title, tag> ×60`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Sort order is carried as a **CSS custom property per item**
(`--order-newest: 0…12`, `--order-oldest: 0…12`), not as a JS array
reorder. Each grid item declares both orderings at once.
Evidence: 13 distinct `--order-newest:` values and 13 `--order-oldest:`
values in the inlined CSS, one per index position.
Evidence type: DOM-source evidence. Confidence: HIGH for the mechanism's
presence; INFERRED that the toggle switches which property feeds `order`.

Finding: Grid items declare their own aspect ratio rather than sharing
one: `--card-aspect` takes eight different values across the page
(`1/1`, `2/3`, `3/2`, `3/4`, `4/3`, `4/5`, `5/4`, `6/5`).
Evidence: eight distinct `--card-aspect:` declarations in the inlined CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The intro is a short left-aligned text block capped at
`max-w-[420px]`, not a full-viewport hero.
Evidence: `class="max-w-[420px] mx-auto flex flex-col gap-1"` on the
intro container; the only other `<section>` class found is `pb-32 sm:pb-40`.
Evidence type: DOM-source evidence. Confidence: MEDIUM (class read, not
rendered).

## Typography
Finding: Two self-hosted families, three files total —
`display-regular.woff2`, `display-semibold.woff2`, `body-regular.woff2`,
aliased as `DisplaySans`, `BodySans`, `BodySansAlt`, plus a system mono
stack for `--font-mono`.
Evidence: three `@font-face src: url(/fonts/…)` declarations; the
`font-family` list contains only `DisplaySans`, `BodySans`,
`BodySansAlt`, and `var(--font-mono)` = `ui-monospace, SFMono-Regular, …`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Exactly one `<h1>` ("Hi, I'm Blake") and exactly one `<h2>`
("Index") on the entire page. Every one of the ~60 index entries is a
link with a plain title and a one-word tag, not a heading.
Evidence: heading extraction returns 1 h1, 1 h2, 0 h3.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Each index item carries a single-word classification tag drawn
from a small closed set — `Flutter`, `Astro`, `Next.js`, `Vue`, `React`,
`Game`, `Hover`, `Blend`, `Scroll`, `Motion`, `Typography`, `Layout`,
`Forms`, `Figma`, `Adobe Illustrator`.
Evidence: the tag word appears immediately after each duplicated item
title in the document text.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Color
Finding: The colour system is authored in OKLCH end to end, with a
day/night pair per role rather than a light/dark class flip on the same
values: `--c-horizon: oklch(95% .018 250)` vs
`--c-night-ground: oklch(23% .062 262)`, feeding `--c-page-bg`.
Evidence: `--c-page-bg: var(--c-horizon)` and
`--c-page-bg: var(--c-night-ground)` both present.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The theme roles are **named after a sky**, not after lightness
— `--c-horizon`, `--c-night-ground`, `--sky-bleed-top`,
`--sky-bleed-bottom`, `--flower-bg`, `--grain`.
Evidence: those exact custom property names appear in the inlined CSS
(`--sky-bleed-top` ×4, `--flower-bg` ×17, `--c-horizon` ×5,
`--c-night-ground` ×5).
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: A ~20-step OKLCH ramp interpolating from `oklch(.581 .086 240)`
to `oklch(.947 .018 250)` ships as literal values — a hand-built
gradient scale in a single blue-cyan hue band, chroma falling as
lightness rises.
Evidence: 20 consecutive single-use `oklch(…)` values in that sequence.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Geometry
Finding: Two card radii only (`1.25rem`, `2rem`) held in `--card-radius`,
with the inner element derived arithmetically:
`calc(var(--card-radius) - var(--btn-inset))`, `--btn-inset: .375rem`.
Evidence: those declarations in the inlined CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Surface
Finding: `mask-image` (18 uses) and `clip-path` (12) do the surface work;
`backdrop-filter` appears only 5 times. A `--grain: url(…)` token exists.
Evidence: fingerprint counts over the inlined CSS.
Evidence type: DOM-source evidence. Confidence: HIGH for counts,
INFERRED for what they render.

## Imagery
Finding: Every project thumbnail ships as a pair — `thumb-lqip.webp`
alongside `thumb.webp` — i.e. a low-quality image placeholder per card,
not a generic blur or skeleton.
Evidence: 12+ `/images/projects/<slug>/thumb-lqip.webp` +
`/images/projects/<slug>/thumb.webp` pairs.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Motion
Finding: An entrance stagger is expressed as a CSS custom property in
20–40ms steps — `--entrance-delay: 0ms, 40ms, 60ms, 80ms, 110ms, 140ms,
170ms, 180ms, 210ms` — driving an `entrance-cascade` keyframe.
Evidence: nine distinct `--entrance-delay` values plus
`@keyframes entrance-cascade`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Page transitions are direction-aware, with four wipe keyframes
(`wipe-in-from-left`, `wipe-in-from-right`, `wipe-under-to-left`,
`wipe-under-to-right`) on top of Astro's View Transitions router.
Evidence: those `@keyframes` names; `view-transition` string ×21;
`/_astro/ClientRouter.astro_…js` script.
Evidence type: DOM-source evidence. Confidence: HIGH that they exist;
`Unknown` how they look.

Finding: Reduced motion is a **substitution**, not a removal — dedicated
`reduced-fade-in` / `reduced-fade-out` keyframes exist alongside
`@media (prefers-reduced-motion: reduce)` and
`@media not (prefers-reduced-motion: reduce)`.
Evidence: both keyframe names and both media query forms present;
`prefers-reduced-motion` ×10.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Motion is separately gated on input capability, not only on
viewport: `@media (hover:hover)`, `@media (hover:hover) and
(pointer:fine)`, `@media (hover:none)`, `@media (hover:none),
(pointer:coarse)`.
Evidence: those four media queries. Confidence: HIGH.

Finding: 13 distinct `cubic-bezier` curves ship, including three
overshoot curves (`.2,0,0,1.4`, `.34,1.56,.64,1`, `.3,0,.2,1.2`) — an
easing vocabulary, not one default curve reused.
Evidence: the extracted cubic-bezier set. Confidence: HIGH.

## Hierarchy
Finding: The intro states role, employer and register in four short
lines ("Product Engineer" / "Research, design, code, ship. Repeat." /
"I currently lead product engineering at Avatone, from Ontario, Canada."
/ "I'm just here to make things that delight, whether that's matcha
lattes or software.") and hands straight off to the index. There is no
CTA button anywhere in the intro — the links are three plain social URLs
written out in full (`linkedin.com/in/blake-cyze`, `github.com/blakecyze`,
`x.com/cyze_dev`).
Evidence: document text order; anchor text list.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Small CSS experiments ("Sticky Hover Fix", "Tabular Figures",
"Grainy Gradients") sit in the same index as shipped products (Avatone,
an immigration web app) — separated by tab, not by page or by prestige.
Evidence: the single index list contains both, tagged `Snippets` and
`Projects`.
Evidence type: DOM-source evidence. Confidence: MEDIUM (tab assignment
inferred from the three tab labels).
