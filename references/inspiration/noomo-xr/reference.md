# Reference

**Product/site:** "The Future of Extended Reality" — a standalone
scroll-storytelling microsite created by Noomo, a real digital design
agency, studied at `https://xr.noomoagency.com/`. Per its own footer
credit, it's a self-initiated agency showcase piece (paraphrased:
"created by Noomo agency") rather than a client-commissioned product
site — closer in kind to this library's Lusion study (agency-made,
craft-as-marketing) than to the Aceternity templates or MANA Yerba
Maté's commerce site.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Framing note:** this is a conceptual, editorial scroll-narrative
piece imagining a near-future shaped by extended reality (a mix of
short explanatory sections on MR/VR/AR and a sequence of speculative
future-day vignettes), not a commerce or SaaS product site. Its copy
is paraphrased throughout `analysis.md` rather than quoted at length.

## Observation Capability

- URL / source: `https://xr.noomoagency.com/`, plus its Webflow-hosted
  compiled stylesheet (`future-of-xr.webflow.shared.61db04e35.css`,
  ~147KB), fetched directly via `curl`.
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  string-fingerprint extraction, identical method to this library's
  prior studies.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes** — and this site provided an
  unusually strong evidence source: it's built on **Webflow**, whose
  native Interactions system (IX2) embeds a large inline `<style>`
  block containing the *exact pre-animation state* (opacity, transform,
  width, display) of every animated element, as a graceful-degradation
  fallback for browsers without JavaScript. This session read that
  block directly — 434 distinct `data-w-id` interaction targets were
  found, and their fallback CSS was parsed to characterize the site's
  animation vocabulary precisely (see `analysis.md` §13, §16). This is
  functionally equivalent in value to source-level component metadata
  this library has used in prior studies (comparable to the Aceternity
  `data-acebuilder-*` attributes), though it describes animation
  *starting states*, not final rendered behavior.
- Additionally, several **inline, human-written (non-minified)
  JavaScript blocks** were found directly in the page source —
  including bespoke functions for dynamically syncing a CSS `mask-size`
  /`mask-position` to a reference element's bounding box, an
  `IntersectionObserver`-triggered mobile animation sequence, and a
  `grained()` film-grain texture library call with its exact tuning
  parameters. This is genuine, first-party implementation code, read
  directly, not inferred.
- Live interaction possible (click / hover / drag / type): **No.**
- Scrolling performable: **No** — meaning the site's confirmed,
  scroll-driven "seconds" narrative sequence (§13) could not be
  observed playing, only reconstructed from its structural/CSS
  evidence.
- Animation observable in motion: **No.** The Webflow IX2 fallback CSS
  and the inline scripts (above) together give this session unusually
  precise, direct evidence of *what* animates and its *starting state*
  — opacity fades, horizontal slide-ins, width-reveals, and
  mask-synced reveal effects were all confirmed this way. What none of
  this confirms is *live timing, easing, or trigger sequencing* — those
  values live in Webflow's compiled JS interaction definitions, which
  were not decoded from the minified bundle this session (a deliberate
  scope decision, not a failed attempt) — so trigger timing/easing is
  reported as `Unknown`, not guessed at.
- Responsive / breakpoint states observable: **No** — extensive
  `@media` rules and a parallel set of `mob-`-prefixed classes/scripts
  were confirmed present in source (structural evidence of deliberate
  mobile-specific handling, including a separate mobile-only
  IntersectionObserver-triggered animation).
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: N/A — a contact form was
  observed only in its static markup, not submitted.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/inline-JS/copy read directly via `curl`) / SOURCE-DERIVED /
INFERRED / `Unknown`, identical scheme to this library's prior
studies. No claim below describes live scroll choreography, hover
feel, or animation timing/easing as witnessed — only confirmed
starting states, structure, and first-party implementation code. Site
copy is paraphrased throughout, not quoted at length.
