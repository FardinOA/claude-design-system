# Reference

**Product/site:** Huly — an open-source, all-in-one team-productivity
platform ("Everything App for your teams"), positioned as a combined
replacement for Linear, Jira, Slack, and Notion. Company: Huly Labs.
Studied at `https://huly.io/` (marketing site) and
`https://huly.io/pricing`.

**Provided:** 2026-08-08, studied live via this session's available
tools (no screenshot or file was supplied by the user).

## Observation Capability

- URL / source: `https://huly.io/`, `https://huly.io/pricing`
- Tool(s) available this session: `WebFetch` (fetches a page, converts
  HTML→markdown, summarizes it through a secondary model against a
  prompt) and `curl` via Bash against the raw HTML response, grepped
  directly for structural/source evidence (classes, meta tags, script
  bundles).
- Screenshots obtainable: **No** — no visual-rendering or screenshot
  tool was available this session; nothing in this study is based on
  having actually seen the page rendered.
- DOM / page source inspectable: **Yes**, via raw `curl`-fetched HTML —
  Tailwind utility classes, `<meta>` tags, script bundle names, and
  literal class strings were readable and grepped directly (not passed
  through a summarizing model), which is a stronger evidence tier than
  the `WebFetch` markdown-conversion pass.
- Live interaction possible (click / hover / drag / type): **No.**
- Scrolling performable: **No.**
- Animation observable in motion (not just present in source): **No** —
  nothing in this study describes how any animation actually looks or
  feels playing; only what's implemented in source is reported.
- Responsive / breakpoint states observable: **No** — Tailwind
  responsive-prefix classes (`lg:`, `md:`, `sm:`, `xs:`) are visible in
  source and are reported as implementation evidence that responsive
  rules exist; actual rendered mobile/tablet layouts were not seen.
- Network / performance data available: **No** — no Lighthouse, timing,
  or bundle-size measurement was run; script chunk *names* (Next.js
  code-split bundles) are the only performance-adjacent signal, and are
  reported only as evidence of a code-split Next.js build, not as a
  performance claim.
- Authenticated / gated areas reachable: **No** — the product itself
  (`front.hc.engineering`, linked from the "See in Action" CTA) and the
  `/login` sign-up flow were not entered; this is a marketing-site-only
  study.

**Classification of every finding in `analysis.md`:** OBSERVED (in this
study, functionally equivalent to "read directly from the raw HTML/CSS
via `curl`+`grep`" — the closest this session gets to direct
observation, since no renderer was available) / SOURCE-DERIVED (the
`WebFetch` markdown pass, or a raw-HTML detail establishing that
something is implemented) / INFERRED / UNKNOWN, per
`39-website-case-study` §3 and §7 Phase 0. **No claim in this study
describes live motion, hover feel, scroll choreography, transition
timing, or actual responsive reflow as witnessed** — every such claim
is explicitly stated as source-implemented-but-unverified, or marked
`Unknown`, never smoothed into an observation it isn't.

**Archival note:** No binary/image asset was saved — this session has
no rendering or screenshot capability to produce one. `analysis.md` in
this directory, plus the raw HTML fetched via `curl` (`/tmp/huly_home.
html`, not persisted in this repo), are the durable record of what was
actually established.
