# Reference

**Product/site:** MANA Yerba Maté — a real, Quebec-based (bilingual
French/English) energizing yerba maté beverage brand, studied at
`https://en.manayerbamate.com/`. A real, live e-commerce/storytelling
site, built on Shopify.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Scope requested:** the full storytelling/scroll experience, with
specific focus on scroll animation and card hover behavior.

## Observation Capability

- URL / source: `https://en.manayerbamate.com/`, plus its Shopify
  theme's compiled stylesheet (`app.css`, ~65KB) and main JavaScript
  bundle (`global.js`, ~1.16MB), both fetched directly via `curl`.
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  string-fingerprint extraction, identical method to this library's
  prior studies.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl` — and unlike
  the Lusion study, this site's animation/interaction layer is
  substantially CSS- and library-driven rather than WebGL/canvas-
  driven (zero `<canvas>` elements found), which puts meaningfully
  more of its actual technique within reach of static analysis. Real
  library fingerprints were found directly in the compiled JS:
  **GSAP** (322 occurrences of `gsap`), **ScrollTrigger** (58
  occurrences), and **Lenis** (31 occurrences, a smooth-scroll
  library) — a confirmed, standard "premium scroll storytelling" stack,
  not inferred from vendor marketing copy the way this library had to
  do for prior studies.
- Live interaction possible (click / hover / drag / type): **No** —
  including a confirmed, playful footer Easter egg (`class="...
  startGame"`, button copy "Press Space to jump" / "Jump key"),
  product-card hover reveals, and a "jump" interaction, none of which
  were triggered or observed in motion.
- Scrolling performable: **No** — meaning the confirmed GSAP
  ScrollTrigger-driven sequences (including a horizontal-scroll "steps"
  section, `.scrollHoriHome .etape`, found directly in the compiled
  CSS) could not be observed playing.
- Animation observable in motion: **No.** Two custom CSS `@keyframes`
  (`bounceSpe`, `bounceSpe2` — squash/overshoot scale animations) and
  several `:hover`-triggered `transition`/`transform` rules were found
  directly in the compiled stylesheet — genuine, precisely-reconstructible
  CSS-driven micro-interactions (see `analysis.md` §13, §16). The
  larger scroll-driven sequences are GSAP/JS-driven (confirmed via
  library fingerprint, not CSS keyframes), consistent with this
  library's established "check the compiled CSS for the relevant
  keyframes" method — here, unusually, the method also turned up a
  positive, direct confirmation of the JS animation library itself,
  not just an absence-based inference.
- Responsive / breakpoint states observable: **No** — `@media
  (max-width: 767px)` rules confirmed present in the compiled CSS for
  several of the components studied (structural evidence only).
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: N/A — no login/gated area
  identified; a standard Shopify cart/checkout flow was observed only
  in its static markup, not exercised.

**A specific technical/localization finding worth flagging up front:**
the storefront's own JSON configuration (embedded in the page source)
declares `"locale":"fr"` even on the `en.` subdomain, and the page
loads Weglot (a third-party site-translation widget,
`cdn.weglot.com`) — strong, direct evidence that the site's native
build is French, and the English version is served through a
translation-proxy layer rather than as a fully native Shopify locale.
This is treated as OBSERVED, source-confirmed fact, not a stylistic
judgment.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/JS-string/copy read directly via `curl`) / SOURCE-DERIVED /
INFERRED / `Unknown`, identical scheme to this library's prior
studies. No claim below describes live scroll choreography, hover
feel, or the footer mini-game's actual behavior as witnessed. Site
copy is paraphrased or quoted only in short phrases, consistent with
this library's standing practice.
