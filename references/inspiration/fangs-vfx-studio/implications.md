# Design Implications: Fangs VFX

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | The first CTA is "Watch The Work", not a contact action; "Hire Me" is second | When the product is a portfolio of media, the primary CTA should ask for attention rather than commitment — the work does the selling, and a contact CTA placed first asks for a decision the visitor cannot yet make | Products where the work can't be sampled, or where attention is cheap and the bottleneck is contact |
| imagery | The work grid is built from YouTube thumbnails generated at runtime (`thumbUrl(item.id)`) rather than hosted images | When the work already lives on a platform, deriving the grid from that platform's IDs removes an entire asset pipeline and keeps the grid current for free | Any case where the platform's thumbnail crop, branding or availability is unacceptable — you have delegated your key visual to someone else's API, and a deleted video becomes a broken card |
| color | A single accent used at 19 distinct alpha levels over a red-tinted near-black | One accent plus a long alpha ladder can carry an entire depth system without shadow or blur — but the tint of the ground must relate to the accent, or the ground reads as an unmotivated default | Grounds where the tint doesn't relate to the accent; `CLAUDE.md` §4 lists a tinted near-black standing in for a decided canvas value as a Cluster 8 chrome tell |
| hierarchy | The copy voice is the creator's own, unedited ("u gotta check them out", "if u hesitate cuz I am sure you'll like it :P") | For a creator selling to other creators, an unedited voice is a legitimate signal of who you are and who you work with — but it is a *positioning* decision that narrows the audience deliberately, and should be made explicitly rather than by not editing | Any client whose buyer is a brand, agency or procurement function; and any case where the voice was not chosen but simply left as-is |
| motion | `prefers-reduced-motion: reduce` ships alongside a preloader, custom cursor, spotlight, marquee and scroll indicator | When a page is effect-dense, the reduced-motion query is *more* necessary, not less — this site is the smallest in the batch and still includes it, which several much larger ones do not | — |

## Strengths
- **Attention-first CTA ordering.**
- **Runtime-derived work thumbnails** from the platform where the work
  already lives.
- **One accent at 19 alpha levels** carrying depth with almost no
  compositing (`backdrop-filter` ×2, `will-change` ×2).
- **`prefers-reduced-motion` present**, unlike several larger, better-
  resourced sites in this batch.
- **A single-file build** — all CSS inline, three CDN scripts — where the
  entire system is readable in one document.

## Limitations
- **This is the most convention-bound reference in the batch, and it is
  kept as a category-default record rather than as a direction.**
  Measured against `CLAUDE.md` §4: the accent ramp is Tailwind's stock
  `red-500`/`red-700`/`red-800`/`red-900` rather than a chosen one; the
  ground is a tinted near-black standing in for a decided canvas value;
  section headings are ALL-CAPS; the capability marquee joins items with
  a decorative `◆` glyph. That is Cluster 6 plus three Cluster 8 chrome
  tells. Read this entry for its *category evidence* — this is what the
  solo-VFX-creator genre's stock answer looks like — not for its visual
  direction.
- **A hero statistic renders as `0`** in the served HTML ("0 / Views"). If
  the count-up does not run — no JS, slow connection, reduced motion —
  the page's only quantitative proof shows zero. A server-rendered real
  value with animation as an enhancement is the correct construction.
- **Effect density on a four-section page**: preloader, custom cursor,
  spotlight, marquee, scroll indicator and logo pulse all ship.
  `57-immersive-experience` §6.2 requires each of these to trace to a
  stated reason.
- **Two breakpoints only** (780px, 640px) — no tablet or ultrawide
  consideration.
- **Testimonials are screenshots** (`testemonial1.png`,
  `testemonial2.png`) — unreadable to a screen reader, unsearchable, and
  the filenames are misspelled.
- **Tailwind's play CDN in production** (`cdn.tailwindcss.com`) compiles
  the stylesheet in the browser on every load.
- Nothing observed rendered.

## Best used for
- Attention-first CTA ordering for portfolio-of-media products.
- Runtime-derived thumbnails from a hosting platform.
- Building depth from one accent's alpha ladder.
- **Category Default Analysis** (`63-design-territories` §5.3) for
  solo-creator VFX/editing services — the genre's stock answer, named.

## Unsuitable for
- A visual-direction reference — it lands on Cluster 6 plus three
  Cluster 8 tells.
- A performance or build reference (Tailwind play CDN in production).
- An accessibility reference (screenshot testimonials, `0`-rendering
  statistic).
