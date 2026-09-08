# Source: Christopher Cherupil — Creative Developer portfolio

**Type:** URL
**Source:** https://cherupil.com/
**Product:** Personal portfolio of Christopher Cherupil, a creative
developer (senior front-end developer at Apple since 2022; previously
Centretek, Groove Commerce; author of two of his own libraries, "Sandbox"
— a minimal WebGL library — and "Director" — a custom animation library).
**Captured:** 2026-09-08
**Tier:** bundled
**Added by:** `/inspiration-add` batch run, 2026-09-08 (14 URLs). Flagged
by the user as "this is immersive" — it is the immersive reference of the
batch.

## Observation Capability

URL / source: `https://cherupil.com/` (18KB HTML),
  `https://cherupil.com/public/styles.css` (45KB), and
  `https://cherupil.com/public/main.js` (117KB) — all three fetched
  directly via `curl`.
Tool(s) available this session: raw `curl` + `grep`/`python` string
  extraction. No renderer.
Screenshots obtainable: **No** — but see below: this site ships its own
  still frames as production assets, so the *intended* static appearance
  of every animated section is enumerable from source even though it was
  not rendered.
DOM or page source inspectable: **Yes.**
Live interaction (click / hover / scroll): **No** — and this matters
  more here than on any other reference in this batch: one canvas is
  named `interactive-game`, and whatever it does was not observed.
Animation observable in motion: **No.** Eight `<canvas>` elements were
  confirmed in the DOM and their drawing contexts confirmed in the
  bundle; none was seen drawing.
Responsive / breakpoint states observable: **No** — 8 `@media` queries
  read from source, none rendered.
Network / performance data available: **No** — notable for a site
  running eight canvases.

**Classification:** OBSERVED (read directly from HTML/CSS/JS) /
INFERRED / `Unknown`. The architecture is unusually well evidenced here;
the visual content of the canvases is entirely `Unknown`.
