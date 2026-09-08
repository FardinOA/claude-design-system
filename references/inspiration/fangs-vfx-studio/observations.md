# Observations: Fangs VFX

## Layout
Finding: Four sections, all utility-composed: `hero-section hero-lines
relative flex items-center justify-center min-h-screen`, `bio-strip
relative z-10 py-16 px-6`, plus two unnamed `relative z-10 py-14/py-24
px-6` blocks.
Evidence: section class extraction. Confidence: HIGH.

Finding: Only two width breakpoints exist (`max-width: 780px`,
`max-width: 640px`) — the narrowest responsive model in this batch.
Evidence: the extracted media query set. Confidence: HIGH.

## Typography
Finding: Two Google Fonts families — `Bebas Neue` (condensed display
caps, single weight) and `Inter` (six weights: 300–800) — loaded in one
request, with `'Bebas Neue', 'Impact', sans-serif` as the display stack.
Evidence: the Google Fonts URL
`css2?family=Bebas+Neue&family=Inter:wght@300;400;500;600;700;800` and
the three `font-family` declarations.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Section headings are set in ALL CAPS — `THE WORK`, `EDITOR. VFX
ARTIST. ENGAGING STORY TELLING`, `REVIEWS`, `GET IN TOUCH`, `MOTIONS`.
Evidence: h2/h3 extraction. Confidence: HIGH.

## Color
Finding: The ground is a **red-tinted near-black** — `#030000`, with
`rgba(3,0,0,0.85)`, `rgba(3,0,0,0.9)`, `rgba(3,0,0,0.92)` as its
overlays — not a neutral black.
Evidence: colour frequency extraction. Confidence: HIGH.

Finding: The accent is a single red used at **19 different alpha levels**
— `#ef4444` (14 uses) and `#b91c1c` as the base pair, with
`rgba(185,28,28,0.08 / .15 / .2 / .25 / .3 / .35 / .4 / .5 / .85)` and
`rgba(239,68,68,0.35 / .4 / .5 / .55 / .6 / .7 / .85 / .9)`. `#7f1d1d`
and `#991b1b` complete the ramp.
Evidence: colour frequency extraction. Confidence: HIGH.

Finding: `#ef4444` and `#b91c1c` are Tailwind's `red-500` and `red-700`
defaults; `#7f1d1d` is `red-900` and `#991b1b` is `red-800`. The accent
ramp is the framework's stock red rather than a chosen one.
Evidence: the values matching Tailwind's default palette exactly.
Evidence type: DOM-source evidence + inference. Confidence: HIGH.

Finding: The neutral ramp is similarly thin — `#fff`, `#f2f2f2`,
`#e8e8e8`, `#d0d0d0`, `#ccc`, `#8a8a8a`.
Evidence: colour frequency extraction. Confidence: HIGH.

## Geometry
Finding: 13 radii — `2px`, `4px`, `5px`, `6px`, `8px`, `12px`, `14px`,
`16px`, `18px`, `20px`, `50%`, `999px`, plus `0 0 2px 2px` — including
both a `999px` pill and a `50%` circle.
Evidence: the extracted radius set. Confidence: HIGH.

## Surface
Finding: `backdrop-filter` 2 uses, `will-change` 2 — almost no
compositing. Depth is carried by the red alpha ladder over the tinted
black.
Evidence: fingerprint counts. Confidence: HIGH.

## Imagery
Finding: The work grid is built from **YouTube thumbnails generated at
runtime** — the source contains a template call `${thumbUrl(item.id)}`
rather than hosted images. The only hosted images are `profile.jpg`,
`test_kevu.png`, `testemonial1.png`, `testemonial2.png` (testimonial
screenshots, filenames misspelled).
Evidence: the image extraction. Confidence: HIGH.

## Motion
Finding: Nine keyframes, all named for their effect: `preloadFill`,
`scrollLine`, `logoPulse`, `dotBlink`, `marquee`, `motionDrift`,
`spotlightFloat`, `spotlightPulse`, `cursorPulseOut`.
Evidence: keyframe extraction. Confidence: HIGH.

Finding: A custom cursor (`cursor: none` plus `cursorPulseOut`), a
preloader (`preloadFill`), a scroll indicator (`scrollLine`, with the
literal word "Scroll" in the hero), a spotlight effect
(`spotlightFloat`, `spotlightPulse`) and a marquee all ship on one page.
Evidence: keyframe names and document text. Confidence: HIGH.

Finding: `@media (prefers-reduced-motion: reduce)` **is** present — a
notable inclusion given how many effects ship.
Evidence: the media query set. Confidence: HIGH.

Finding: Two easing curves — `cubic-bezier(0.23,1,0.32,1)` (a strong
ease-out) and `cubic-bezier(0.34,1.56,0.64,1)` (an overshoot).
Evidence: the extracted curve set. Confidence: HIGH.

## Hierarchy
Finding: **The copy voice is deliberately unpolished, in the creator's
own register** — "I have cool edits u gotta check them out"; "You can
always ask me for a trail edit if u hesitate cuz I am sure you'll like it
:P".
Evidence: document text in the hero and contact sections.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The primary CTA pair is "Watch The Work" / "Hire Me" — the
first CTA asks for attention, not contact.
Evidence: anchor text. Confidence: HIGH.

Finding: A capability marquee runs five services separated by a **diamond
glyph** — `MOTION GRAPHICS ◆ VIDEO EDITING ◆ VFX & COMPOSITING ◆
CINEMATIC EDITS ◆ 3D MOTION ◆`.
Evidence: document text. Confidence: HIGH.

Finding: A counter reading `0 / Views` ships in the hero, adjacent to
`VFX / Visual Effects` and `MOTION / Graphics & Edits` label pairs.
Evidence: document text.
Evidence type: DOM-source evidence. Confidence: HIGH that the `0` is the
served value; INFERRED that it counts up at runtime. **If it does not,
a hero statistic rendering as `0` is a defect.**

Finding: The tools list is named software rather than capabilities —
"After Effects, Premiere Pro, 3D Animation, VFX Compositing".
Evidence: document text. Confidence: HIGH.
