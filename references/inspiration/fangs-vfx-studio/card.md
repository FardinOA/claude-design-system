---
schema: 1
id: fangs-vfx-studio
source_type: url
source: https://fangsvfx.studio/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, media, studio]
screen_type: [landing-page, marketing]
platform: [desktop, responsive]
characteristics: [dark, high-contrast, saturated, motion-led, compact]
components: [hero, navbar, footer, card-grid, testimonial, cta, media-player, badge]
dim_layout: neutral
dim_typography: neutral
dim_color: neutral
dim_geometry: neutral
dim_surface: neutral
dim_imagery: neutral
dim_motion: neutral
dim_hierarchy: neutral
confidence: source-derived
---

# Fangs VFX — video editor & VFX artist

A single-file solo-creator site kept mainly as a **category-default record**: it lands on `CLAUDE.md` §4's Cluster 6 with three Cluster 8 chrome tells, and its accent ramp is Tailwind's stock red. Its three genuinely transferable ideas are an attention-first CTA, a work grid derived from YouTube IDs at runtime, and depth built from one accent at 19 alpha levels.

## Strengths
- **Attention-first CTA ordering**: "Watch The Work" precedes "Hire Me" — the work sells before contact is asked for.
- **Runtime-derived work grid**: the source contains `${thumbUrl(item.id)}` rather than hosted images, so the grid stays current with no asset pipeline.
- **One accent at 19 distinct alpha levels** over a red-tinted near-black (`#030000`), carrying depth with almost no compositing (`backdrop-filter` ×2, `will-change` ×2).
- **`prefers-reduced-motion: reduce` ships** — notable, since several much larger sites in this batch do not include it.
- A genuine single-file build: all CSS inline, three CDN scripts, the whole system readable in one document.
- Nine keyframes all named for their effect (`preloadFill`, `scrollLine`, `logoPulse`, `dotBlink`, `marquee`, `motionDrift`, `spotlightFloat`, `spotlightPulse`, `cursorPulseOut`).

## Limitations
- **Category-default record, not a direction.** The accent ramp is Tailwind's stock `red-500`/`red-700`/`red-800`/`red-900`; the ground is a tinted near-black standing in for a decided canvas value; section headings are ALL-CAPS; the capability marquee joins items with a decorative `◆` glyph. Cluster 6 plus three Cluster 8 tells.
- **A hero statistic renders as `0`** in the served HTML ("0 / Views"). If the count-up doesn't run — no JS, slow connection, reduced motion — the page's only quantitative proof shows zero. Server-render the real value and animate as an enhancement.
- Effect density on a four-section page: preloader, custom cursor, spotlight, marquee, scroll indicator and logo pulse. `57-immersive-experience` §6.2 requires a stated reason for each.
- Two breakpoints only (780px, 640px).
- Testimonials are screenshots (`testemonial1.png`, `testemonial2.png`) — unreadable to a screen reader, unsearchable, filenames misspelled.
- Tailwind's play CDN (`cdn.tailwindcss.com`) in production compiles the stylesheet in the browser on every load.
- The copy voice is deliberately unedited ("I have cool edits u gotta check them out"; "ask me for a trail edit if u hesitate cuz I am sure you'll like it :P") — a real positioning decision that narrows the audience, and one to make explicitly rather than by omission.

## Best used for
- Attention-first CTA ordering for portfolio-of-media products.
- Runtime-derived thumbnails from a hosting platform.
- Building depth from one accent's alpha ladder.
- **Category Default Analysis** (`63-design-territories` §5.3) for solo-creator VFX/editing services.

## Unsuitable for
- A visual-direction reference.
- A performance or build reference.
- An accessibility reference.

## Dimension notes
**layout** — Four utility-composed sections; two breakpoints (780px, 640px).
**typography** — Bebas Neue (condensed display caps, one weight) + Inter (300–800) in one Google Fonts request; ALL-CAPS section headings.
**color** — Red-tinted near-black ground `#030000`; one red accent at 19 alpha levels; thin neutral ramp (`#fff`, `#f2f2f2`, `#e8e8e8`, `#d0d0d0`, `#ccc`, `#8a8a8a`).
**geometry** — 13 radii including both `999px` and `50%`.
**surface** — Almost no compositing; depth from the alpha ladder.
**imagery** — YouTube thumbnails generated at runtime; testimonials as PNG screenshots.
**motion** — Custom cursor, preloader, spotlight, marquee, scroll indicator; two easing curves (a strong ease-out and an overshoot); reduced-motion query present.
**hierarchy** — "Watch The Work" before "Hire Me"; a `0 / Views` counter; software-named tools list; unedited creator voice.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Observations: `observations.md`
- Implications: `implications.md`
- Full case study: not run
- Screenshots: none obtainable this session
- Extracted patterns: `patterns/conversion/attention-first-cta-order.md`
