# Reference

**Product/site:** The "Productized Agency Template," studied at
`https://ui.aceternity.com/template-preview/productized-agency-
template` (the listing page) and its live deployment at
`https://productized-agency-template-acetern.vercel.app/`.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Important framing note — this study differs from this library's
prior four Aceternity studies in a load-bearing way.** The other four
(Schedule, Proactiv, Startup, Nodus/Notus) were all clearly *fictional*
demo products with invented brand names. This template is different:
its "The Founder's Desk" section is written in first person as "Manu"
— Aceternity's actual, real founder — describing his real 8-year
career and stating "I started Aceternity to help businesses build
their web presence." The footer reads "2025 Aceternity Labs - All
Rights Reserved," the contact email is `contact@aceternity.com` (the
vendor's real domain, not a fictional one), and the "Aceternity VS
Traditional Service Providers" comparison table names "Aceternity
Labs" directly, not a placeholder brand. **This session cannot verify
whether the testimonials naming real companies (Cal.com, Google,
Raycast, Microsoft, Adobe) are genuine — but the founder-bio content
is strong, direct evidence this is Aceternity's own real
agency-services marketing page**, repurposed and sold as a template
for others to buy and reskin, not an invented demo product. This
study treats it accordingly throughout — see `analysis.md` §3 for the
full reasoning and its downstream effects on how several findings are
read.

**Additional scope for this study, per explicit request:** particular
depth on the hero and its background — reconstructed as fully as this
session's evidence allows, and explicitly compared against the two
prior Aceternity hero-background techniques this library has already
documented (`patterns/backgrounds/rotated-grid-traveling-beam.md` and
`patterns/backgrounds/pixelated-canvas-reveal.md`). See `analysis.md`
§13.

## Observation Capability

- URL / source: `https://ui.aceternity.com/template-preview/
  productized-agency-template`, `https://productized-agency-template-
  acetern.vercel.app/`, plus its compiled stylesheet
  (`/_next/static/chunks/1rswty869w2v9.css`), fetched directly to
  check for animation keyframes relevant to the hero-background
  investigation.
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  attribute extraction, identical method to this library's prior
  studies. **Unlike the Startup and Nodus/Notus studies, this
  deployment does not expose `data-acebuilder-*` component-metadata
  attributes** (zero found) — a direct, OBSERVED confirmation that
  this debug-tooling artifact is deployment-specific, not present on
  every Aceternity template, resolving the "`Unknown` whether
  intentional" note left open in the Startup Landing Page Template
  study. Evidence for this study's hero-background reconstruction
  therefore comes from raw markup/inline-SVG/CSS structure alone, one
  tier below the component-name-level precision the two prior
  background studies had access to.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl`.
- Live interaction possible (click / hover / drag / type): **No.**
- Scrolling performable: **No.**
- Animation observable in motion: **No.** The compiled stylesheet was
  fetched and checked directly: it contains only `@keyframes
  accordion-down`/`accordion-up` (standard shadcn/ui accordion
  animations, almost certainly the FAQ section, not background-
  related) — **no keyframes relevant to the hero's blurred SVG blob
  shapes or the two bento-card canvas elements found elsewhere on the
  page**. Combined with an `opacity:0` inline style on the hero's
  SVG-glow wrapper (an SSR-captured "before" state), this is a STRONG
  INFERENCE — consistent with this library's established methodology
  — that the hero glow's fade-in, if any, is JS-driven rather than
  CSS-driven. What it looks like doing so is `Unknown`.
- Responsive / breakpoint states observable: **No.**
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: **No.**

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/SVG/copy read directly) / SOURCE-DERIVED (vendor-stated
metadata) / INFERRED / `Unknown`, identical scheme to this library's
prior studies. No claim below describes live motion, hover feel, or
rendered responsive behavior as witnessed.
