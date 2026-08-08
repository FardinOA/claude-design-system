# Reference

**Product/site:** The "Nodus Agent Template" as listed on Aceternity's
marketplace, studied at `https://ui.aceternity.com/template-preview/
nodus-agent-template` (the listing page) and its live deployment at
`https://notus-agent-marketing-template.vercel.app/` — where the
product is actually branded **"Notus"**, not "Nodus." This spelling
mismatch (the Aceternity marketplace URL slug says `nodus-`, the live
deployment's own domain and every piece of on-page branding say
"Notus") is itself the first concrete finding of this study — see §30.
Reskinned as a fictional "AI-driven agentic workflow" platform — not a
real company. This is a Pro-tier template (its assets are served from
`assets.aceternity.com/pro/`, unlike the three prior, standard-tier
Aceternity templates this library has studied) and shares the exact
same Lemon Squeezy checkout link as the Schedule Marketing Template
study, suggesting these two are sold together as part of a bundle.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Additional scope for this study, per explicit request:** a direct
check of whether this template's hero uses the same rotated-grid-plus-
traveling-beam background technique documented from the Startup
Landing Page Template study
(`patterns/backgrounds/rotated-grid-traveling-beam.md`). **It does
not** — see `analysis.md` §13/§16 for the full comparison and this
template's own, different background/motion techniques (a low-opacity
pixelated-canvas texture on a tabbed section, a Framer-Motion-driven
text-shimmer effect, and CSS-keyframe-driven "orbit" icon animations).

## Observation Capability

- URL / source: `https://ui.aceternity.com/template-preview/nodus-
  agent-template`, `https://notus-agent-marketing-template.vercel.
  app/`, plus its compiled stylesheet
  (`/_next/static/chunks/1n8suje0ouurv.css`), fetched directly to
  check for animation keyframes relevant to the background-technique
  comparison.
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  attribute extraction, identical method to this library's prior
  studies. Like the Startup Landing Page Template, this deployment
  also exposes `data-acebuilder-*` component-metadata attributes,
  used the same way to identify real component names
  (`PixelatedCanvas`, `TextShimmerCore`/`MotionComponent`, `HeroImage`)
  — though at much lower density than the Startup template (this
  template's `data-acebuilder-id` usage is present but sparser,
  OBSERVED, not explained further by available evidence).
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl`.
- Live interaction possible (click / hover / drag / type): **No** —
  including a confirmed cursor-reactive hero image handler
  (`handleMouseMove`/`handleMouseLeave` on `HeroImage`) and a
  confirmed functional theme toggle, neither exercised.
- Scrolling performable: **No.**
- Animation observable in motion: **No.** The compiled stylesheet was
  fetched and checked directly: it contains `@keyframes orbit`,
  `@keyframes counter-orbit`, `@keyframes pulse`, and `@keyframes
  spin` — a genuine, OBSERVED confirmation that at least the "orbit"
  icon animation (tech/integration logos, per `animate-orbit`/
  `animate-counter-orbit` classes in the markup) is CSS-keyframe-
  driven. No shimmer-specific keyframe was found, and the shimmer-text
  component is explicitly named `MotionComponent` in its component
  metadata — STRONG INFERENCE that specific effect is driven by the
  "motion" (Framer Motion) library imperatively, not CSS, the most
  direct evidence this library has found for actual Framer Motion
  usage across any of its four Aceternity studies so far (previously
  only vendor-claimed, never a component literally named
  "MotionComponent").
- Responsive / breakpoint states observable: **No** — Tailwind
  responsive-prefix classes confirmed present in source only.
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: **No.**

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/copy/component-metadata read directly) / SOURCE-DERIVED
(vendor-stated metadata) / INFERRED / `Unknown`, identical scheme to
this library's prior studies. No claim below describes live motion,
hover feel, or rendered responsive/toggle behavior as witnessed.
