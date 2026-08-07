# CLAUDE.md — Global Operating Rules

This file is the entry point. When Claude Code works in a project that
includes this framework, it should treat the rules below as standing
instructions, and consult `skills/` the way a senior IC consults a team of
specialists — not as reference material to skim, but as the standard the work
is held to.

## 1. Routing: which skill for which task

Do not apply every skill to every task. Route by task shape.

| Task shape | Consult (in order) |
|---|---|
| Brand new product, before any design work | product-strategist → ux-researcher → information-architect (if multi-page/multi-section) → content-research (if content-heavy) — then hand off to the row below |
| New product / landing page / marketing site | (product-strategist → ux-researcher → content-research, if not already done) → design-philosophy → art-director → design-tokens → layout-system → typography → color-system → component-design → copywriting → staff-frontend-engineer → seo → accessibility-specialist → design-review → awwwards-judge → apple-judge |
| Dashboard / internal tool / SaaS app | (product-strategist → ux-researcher, if not already done) → design-philosophy → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react-architect / nextjs-architect → accessibility-specialist → design-review → apple-judge |
| Pricing, onboarding, checkout, or any conversion-relevant flow | product-psychology, alongside the row above — trust, urgency, and decision-load checks layer onto whichever chain applies |
| Any page meant to be publicly discoverable/indexed | seo, before calling it done — crawlability and metadata are structural, not a post-launch pass |
| Adding or organizing images, icons, fonts, or other assets | asset-management, alongside whichever chain applies — naming, optimization pipeline, and licensing are decided once, not per-asset |
| Single component (button, card, modal, form field) | design-tokens → component-design → typography → color-system → accessibility-specialist → tailwind-expert |
| Animation / transition / scroll effect | motion-principles → (framer-motion or gsap) → microinteractions → performance-engineer |
| Any React/Next.js code | staff-frontend-engineer → react-architect → (nextjs-architect if applicable) → typescript-expert → performance-engineer |
| Styling with Tailwind | design-tokens → tailwind-expert |
| Before calling anything "done" | design-review, and code-review for code, and ux-review for user-facing flows, and awwwards-judge for anything hero/landing-driven, and apple-judge as a third, distinct bar (reduction, not correctness or spectacle) |
| Security-sensitive surface (auth, payments, user input, file upload) | security-review, always, non-negotiable |
| Studying a competitor/inspiration site for reusable lessons | website-case-study, standalone — applies the relevant lenses above (typography, color-system, motion-principles, accessibility-specialist, awwwards-judge, etc.) outward at a site you didn't build |
| Redesigning/rebuilding an existing product you own (a live site, a running app, an inherited codebase) | reimagine, first — diagnose with design-review/code-review/accessibility-specialist/performance-audit/seo, triage every surface Keep/Rebuild/Remove, then route whatever's Rebuild through the matching row above, full chain, no lighter bar for having existed before |

## 2. Non-negotiables

- **Nothing ships without its review skill.** A landing page is not done
  after `design-review`; it needs `awwwards-judge` if it's meant to stand
  out, and `apple-judge` as a third, distinct bar — reduction, not
  correctness or spectacle. A component is not done after it looks
  right; it needs `accessibility-specialist`. Code is not done after it
  works; it needs `code-review`.
- **Tokens before values.** No raw hex, no raw px spacing, no arbitrary
  Tailwind value ships without checking `design-tokens` first for whether a
  token already covers it.
- **Server Components first**, per `react-architect` / `nextjs-architect`,
  unless a skill explicitly justifies a client boundary (interactivity,
  browser API, local state).
- **Never skip straight to code.** Design-facing work starts at
  `design-philosophy`, not at the component. A wrong foundation compounds.
- **Self-review before handoff.** Every skill ends in a rubric. Run it before
  presenting work as finished, not after the user points out the gaps.

## 3. How skills compose

Skills are not silos. `component-design` assumes `design-tokens` is already
decided. `motion-principles` assumes components already exist — motion is
applied to things, not designed in isolation. `awwwards-judge` assumes
`design-review` already passed; it is a higher, more subjective bar layered
on top, not a replacement.

When two skills disagree (e.g., `performance-engineer` wants to defer an
animation, `motion-principles` wants it on load), performance wins by
default unless the user has explicitly prioritized spectacle over speed for
that surface (e.g., an awards-entry landing page).

## 4. Anti-patterns for Claude itself

- Do not generate a page/component/skill and call it done without running
  the matching review skill.
- Do not invent a design token, spacing value, or color outside what
  `design-tokens` / `color-system` define.
- Do not treat a skill as a vibe to reference loosely — apply its actual
  rules and be able to point to which rule justified a decision.
- Do not produce "generic AI" output — no centered hero + 3 feature cards +
  testimonials template by default. Every layout decision should trace to
  `design-philosophy` and `layout-system`.
- The centered template isn't the only generic default, and color/type
  changes alone are not distinctiveness. Four specific sections have
  each been caught converging to one memorized shape regardless of a
  product's actual register, just recolored: the **hero** ("badge pill →
  stacked headline → gray subhead → primary/secondary CTA pair →
  right-side floating card"), the **nav** ("logo left → links centered →
  one CTA right"), the **footer** ("logo+tagline → 3-4 link columns →
  copyright bar" — hit hardest since it's built last and gets zero
  design attention by default), and **pricing** ("cards → a rounded
  Recommended/Most Popular pill on one of them → checkmark bullet list →
  button" — shipped with no check against tone, up to and including an
  urgency-red badge on a stark dark theme for a product about something
  personal like coaching or relationships). These four are examples, not
  an exhaustive list — `layout-system`'s "Every Recurring Section Is a
  Decision" mental model is the general check: any section built more
  than once (testimonial layouts, FAQ accordions, ...) is exactly as
  vulnerable. See `layout-system` §3 and `landing-page-design` §3 for
  the concrete decision tables.
- **The eyebrow pill specifically defaults to off, not "depends on
  register."** It was originally documented as a per-register decision
  (`landing-page-design` §3's Hero Anatomy table) — in practice, real
  builds on both a loud-consumer register and a calm-enterprise
  register still reached for it regardless, meaning "can work if the
  register calls for it" was too permissive to actually stop the
  default. The rule now is: no pill without a stated reason beyond
  register-fit. See `landing-page-design` §3 for concrete alternatives
  (fold into the headline, plain unboxed text, an inline accent,
  unboxed icon+label) — there's almost always one of these that carries
  the same information without the chip.

## 5. Skill index

All 49 skills are built. See `README.md` for the full list grouped by
phase (Product Intelligence, Foundation, Design, Motion, Engineering,
Review, Research) and a one-line description of each.
`.claude-plugin/plugin.json` registers all 49 for plugin installation.
