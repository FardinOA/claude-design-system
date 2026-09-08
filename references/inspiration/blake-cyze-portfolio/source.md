# Source: Blake Cyze — Product Engineer portfolio

**Type:** URL
**Source:** https://www.cyze.dev/
**Product:** Personal portfolio / index site of Blake Cyze, a product engineer in Ottawa, Canada (leads product engineering at Avatone).
**Captured:** 2026-09-08
**Tier:** bundled
**Added by:** `/inspiration-add` batch run, 2026-09-08 (14 URLs)

## Observation Capability

URL / source: `https://www.cyze.dev/` — homepage HTML fetched directly
  via `curl`. All CSS is inlined in the document head by the Astro
  build, so the site's full stylesheet was inspectable without fetching
  a separate file (282KB of HTML, no external `<link rel=stylesheet>`).
Tool(s) available this session: raw `curl` + `grep`/`python` text and
  string-fingerprint extraction. No renderer.
Screenshots obtainable: **No.**
DOM or page source inspectable: **Yes** — unusually completely, because
  the design tokens, keyframes, and per-item custom properties all ship
  as literal CSS in the document rather than being generated at runtime.
Live interaction (click / hover / scroll): **No.**
Animation observable in motion (not just present in source): **No** —
  18 `@keyframes` blocks and 13 distinct `cubic-bezier` curves were read
  directly, but none was seen running.
Responsive / breakpoint states observable: **No** — 19 `@media` queries
  were read from source; no rendered breakpoint was seen.
Network / performance data available: **No.**

**Classification:** every finding below is OBSERVED (read directly from
the fetched HTML/CSS), INFERRED, or `Unknown`. Nothing about how the
motion actually looks or feels is asserted.
