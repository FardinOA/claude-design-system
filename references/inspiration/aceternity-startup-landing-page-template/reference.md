# Reference

**Product/site:** The "Startup Landing Page Template," a purchasable
Next.js/Tailwind UI template sold by Aceternity UI, studied at two
URLs: `https://ui.aceternity.com/template-preview/startup-landing-
page-template` (Aceternity's own listing page) and
`https://startup-landing-simple-aceternity.vercel.app/` (the live,
rendered template, reskinned as a fictional hosting/deployment
platform, "Startup" — not a real company).

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Same framing note as this library's two prior Aceternity studies**
applies here: this is a template, not a real product. One genuinely
new, concrete finding this study adds: this template's own leftover
`<title>`/meta description ("Startup Landing | Aceternity Template" /
"Startup landing is a simple one page landing page for startups and
agencies. Built with Next.js, Tailwind CSS, TypeScript and Motion.")
is **word-for-word identical** to the unaudited leftover metadata this
library's Schedule Marketing Template study found on *that* template —
directly confirming, rather than just inferring, exactly which
template the Schedule Marketing Template's leftover metadata actually
came from. See `analysis.md` §30.

**Additional scope for this study, per explicit request:** a deeper,
source-level technical reconstruction of the hero section's animated
background — what it's built from and how it's structured — beyond
this library's normal case-study depth on any one component. See
`analysis.md` §13/§16 and the promoted pattern,
`patterns/backgrounds/rotated-grid-traveling-beam.md`.

## Observation Capability

- URL / source: `https://ui.aceternity.com/template-preview/startup-
  landing-page-template`, `https://startup-landing-simple-aceternity.
  vercel.app/`, plus its compiled stylesheet
  (`/_next/static/chunks/2hce7_eyk0pm2.css`), fetched directly to check
  for `@keyframes`/animation definitions relevant to the hero
  background deep-dive.
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  attribute extraction, same method as this library's prior studies.
  This template's live deployment happens to expose an unusual,
  high-value evidence source: every rendered DOM node carries a
  `data-acebuilder-id`/`data-acebuilder-name` attribute pair (Aceternity's
  own internal visual-builder/editor tooling metadata, left active on
  this deployment), which directly exposes the real component file
  path and prop/ref names (e.g. `components/hero.tsx@BackgroundGrids`,
  `@GridLineVertical`, `@beamRef`) — a meaningfully stronger, more
  precise evidence source than this library's prior studies had access
  to, still read directly from source (OBSERVED), not inferred.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl`, including the
  `data-acebuilder-*` component-structure metadata above.
- Live interaction possible (click / hover / drag / type): **No** —
  including this template's theme toggle ("Toggle theme" confirmed
  present in nav, and a next-themes-style bootstrap script confirmed in
  source), not exercised.
- Scrolling performable: **No.**
- Animation observable in motion: **No.** For the hero background
  specifically: the compiled CSS stylesheet was checked directly for
  `@keyframes` and `animate-*` utility-class definitions relevant to
  the "beam" elements — **none were found** — which is itself a
  meaningful, OBSERVED negative finding (not an absence of evidence,
  an actual absence in the compiled stylesheet), supporting a STRONG
  INFERENCE that the beam elements' motion (if any) is driven by
  JavaScript directly manipulating the DOM via the `beamRef` reference,
  not by CSS. Whether it actually moves, and how it looks doing so, is
  still `Unknown` — this session confirms the *mechanism family*
  (JS-driven, not CSS-keyframe-driven), not the *live behavior*.
- Responsive / breakpoint states observable: **No** — Tailwind
  responsive-prefix classes (`md:`) confirmed present in source only
  (e.g. the background grid's column count itself changes from 2 to 4
  columns at the `md:` breakpoint — a real, source-confirmed
  responsive *structural* change to the background pattern itself, not
  just a resize).
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: **No.**

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/copy/component-metadata read directly via `curl`) /
SOURCE-DERIVED (vendor-stated metadata) / INFERRED / `Unknown`,
identical scheme to this library's prior studies. No claim below
describes live motion, hover feel, or rendered responsive/toggle
behavior as witnessed — including, specifically, no claim about how
the hero background's beam elements actually look or feel in motion.
