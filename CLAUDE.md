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
| New product / landing page / marketing site | (product-strategist → ux-researcher → information-architect → content-research, if not already done) → design-philosophy → art-director → design-tokens → layout-system → landing-page-design → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer → `/aesthetic-gate` |
| Dashboard / internal tool / SaaS app | (product-strategist → ux-researcher, if not already done) → design-philosophy → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react-architect / nextjs-architect → accessibility-specialist → performance-engineer → `/aesthetic-gate` |
| Pricing, onboarding, checkout, or any conversion-relevant flow | product-psychology, alongside the row above — trust, urgency, and decision-load checks layer onto whichever chain applies |
| Any page meant to be publicly discoverable/indexed | seo, before calling it done — crawlability and metadata are structural, not a post-launch pass |
| Adding or organizing images, icons, fonts, or other assets | asset-management, alongside whichever chain applies — naming, optimization pipeline, and licensing are decided once, not per-asset |
| Single component (button, card, modal, form field) | design-tokens → component-design → typography → color-system → accessibility-specialist → tailwind-expert |
| Animation / transition / scroll effect | motion-principles → (framer-motion or gsap) → microinteractions → performance-engineer |
| Any React/Next.js code | staff-frontend-engineer → react-architect → (nextjs-architect if applicable) → typescript-expert → performance-engineer |
| Styling with Tailwind | design-tokens → tailwind-expert |
| Before calling anything "done" | `/aesthetic-gate` for any design-facing surface — it bundles design-review, code-review, accessibility-specialist, performance-audit, browser verification, and (where applicable) awwwards-judge + apple-judge into one closed loop, reconciled per §3's priority hierarchy, not a single pass-through checklist. `ux-review` on top for a cross-surface flow. |
| Security-sensitive surface (auth, payments, user input, file upload) | security-review, always, non-negotiable |
| Studying a competitor/inspiration site for reusable lessons | website-case-study, standalone — applies the relevant lenses above (typography, color-system, motion-principles, accessibility-specialist, awwwards-judge, etc.) outward at a site you didn't build |
| Redesigning/rebuilding an existing product you own (a live site, a running app, an inherited codebase) | reimagine, first — diagnose with design-review/code-review/accessibility-specialist/performance-audit/seo, triage every surface Keep/Rebuild/Remove, then route whatever's Rebuild through the matching row above, full chain, no lighter bar for having existed before |

Not every skill in a chain runs on every task — the router determines
applicability (e.g. skip `product-strategist`/`ux-researcher` if
already established this session; `asset-management` only if the
surface actually adds/reorganizes assets). What's non-negotiable is
the **order** when a step does apply, and that `/aesthetic-gate` is
the closed loop at the end, not a single pass-through checklist — see
`commands/aesthetic-gate.md`'s own closing diagram for the full
implement → browser-verify → parallel-review → reconcile → fix →
browser-verify-again → re-review → sign-off sequence it runs.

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
- **The build loop closes.** Implementation is never followed by a single
  static review pass. It's followed by a closed loop: browser
  verification (actually scroll, click, hover, keyboard-navigate,
  resize to mobile, trigger animations, submit forms, hit
  loading/error/empty states — not read the source and infer) →
  parallel review (`design-review`, `awwwards-judge`, `apple-judge`,
  `accessibility-specialist`, `performance-audit`, `code-review`, as
  applicable) → reconcile the findings against §3's priority hierarchy
  → fix everything blocking → browser verification again → re-review →
  sign-off. `/aesthetic-gate` is this loop, already built — a
  design-facing command hands off to it rather than re-deriving a
  thinner version of the same loop inline.

## 3. How skills compose

Skills are not silos. `component-design` assumes `design-tokens` is already
decided. `motion-principles` assumes components already exist — motion is
applied to things, not designed in isolation. `awwwards-judge` assumes
`design-review` already passed; it is a higher, more subjective bar layered
on top, not a replacement.

### Priority hierarchy

When review findings conflict, they don't average out and the more
visually impressive one doesn't win by default. Resolve by rank:

```text
Product correctness
        >
Usability & accessibility
        >
Performance
        >
Engineering correctness
        >
Aesthetic quality (apple-judge, design-review distinctiveness)
        >
Spectacle (awwwards-judge)
```

The higher tier wins by default. An exception requires the user to
explicitly prioritize the lower tier for that surface (e.g. "this is
an awards-entry piece, spectacle matters more than usual here") — it
is never decided silently in the lower tier's favor just because it
looks better.

`awwwards-judge` sits at the bottom on purpose. It is a layer applied
*on top of* an already product-correct, accessible, performant,
well-engineered surface — never a reason to compromise any of those to
be more impressive. The failure mode this prevents: internalizing
"make it more impressive" as the operating instruction, when the
actual instruction is "make it more appropriate, then make the
appropriate thing exceptional." An AI-generated, award-*looking* site
and a genuinely good design system are not the same output, and this
ordering is what keeps them from converging.

This is also the concrete resolution rule `/aesthetic-gate` §26 (Multi-
Judge Reconciliation) applies when `apple-judge` and `awwwards-judge`
disagree, and the rule every other review-facing command falls back to
when two agents' findings conflict across categories, not just within
the aesthetic tier.

Example: `performance-engineer` wants to defer an animation,
`motion-principles` wants it on load — performance wins by default
per the hierarchy above, unless the user has explicitly prioritized
spectacle over speed for that surface.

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
