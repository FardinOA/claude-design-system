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
| Brand new product, before any design work | product-strategist → ux-researcher → information-architect (if multi-page/multi-section) → content-research (if content-heavy) → write `business-context.md` and `product-spec.md` from `templates/` (see §1.2) — then hand off to the row below |
| New product / landing page / marketing site | (product-strategist → ux-researcher → information-architect → content-research, if not already done) → design-philosophy → art-director → design-tokens → layout-system → landing-page-design → scroll-storytelling (if scroll contributes to narrative — see §1.1) → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer → `/aesthetic-gate` |
| Dashboard / internal tool / SaaS app | (product-strategist → ux-researcher, if not already done) → design-philosophy → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react-architect / nextjs-architect → accessibility-specialist → performance-engineer → `/aesthetic-gate` |
| Pricing, onboarding, checkout, or any conversion-relevant flow | product-psychology, alongside the row above — trust, urgency, and decision-load checks layer onto whichever chain applies |
| Any page meant to be publicly discoverable/indexed | seo, before calling it done — crawlability and metadata are structural, not a post-launch pass |
| Adding or organizing images, icons, fonts, or other assets | asset-management, alongside whichever chain applies — naming, optimization pipeline, and licensing are decided once, not per-asset |
| Single component (button, card, modal, form field) | design-tokens → component-design → typography → color-system → accessibility-specialist → tailwind-expert |
| Animation / transition / scroll effect | motion-principles → scroll-storytelling (if scroll drives a sequence/narrative, not just a reveal — see §1.1) → art-director (if visual storytelling, metaphor, or imagery carries the sequence) → motion-craft (duration/easing/spring reference values) → motion-implementation (runs the build sequence and writes the code; routes to framer-motion or gsap for React/complex-timeline cases) → microinteractions → performance-engineer → accessibility-specialist |
| Gesture-driven UI (drag, swipe, sheet, pull-to-refresh — anything grabbable mid-motion) | apple-fluid-motion (springs/interruptibility/velocity handoff/momentum projection replace motion-craft's fixed-duration approach here) → framer-motion (spring implementation) → performance-engineer → accessibility-specialist |
| Auditing an existing UI for missing or excessive animation ("what could be animated here," "does this need more motion") | motion-opportunity-audit, standalone, read-only — gates every candidate against motion-craft's frequency table, reports rejected candidates with equal rigor, hands surviving suggestions to motion-implementation to actually build |
| Auditing an existing codebase's already-shipped animation and motion for correctness/quality issues, with a roadmap to fix them | `/improve-animations` — the deeper, 8-category counterpart to motion-opportunity-audit's gap-finding; writes self-contained plans to `plans/` other agents can execute, rather than reporting findings alone |
| Any React/Next.js code | staff-frontend-engineer → react-architect → (nextjs-architect if applicable) → typescript-expert → performance-engineer |
| Styling with Tailwind | design-tokens → tailwind-expert |
| Before calling anything "done" | `/aesthetic-gate` for any design-facing surface — it bundles design-review, code-review, accessibility-specialist, performance-audit, browser verification, and (where applicable) awwwards-judge + apple-judge into one closed loop, reconciled per §3's priority hierarchy, not a single pass-through checklist. `ux-review` on top for a cross-surface flow. |
| Security-sensitive surface (auth, payments, user input, file upload) | security-review, always, non-negotiable |
| Product declares more than one supported language/region, or a request mentions translation/RTL/international users | localization-stress-test, alongside responsive-design and accessibility-specialist — render real or pseudo-localized content and check it, never answer "does this support RTL" from the code alone; gated on `business-context.md` §2's declared locales |
| Cinematic marketing, scroll-driven storytelling, spatial/interactive experience, or "immersive"/"Awwwards-level" ambition for a surface — before any of it gets built | immersive-experience, first — selects an explicit Immersion Level (0-5, §1.3) and routes conditionally to the rows below; never defaults to Level 5 |
| A camera moving through real 3D space, GPU-driven particles, or interactive lighting/material response is genuinely needed — not "make this feel more premium" | webgl-3d, after art-director establishes the register and immersive-experience's Level selection reaches 5 — first check webgl-3d §6.1's Medium Ladder for whether CSS/SVG/Canvas2D already delivers the effect; only climb to this skill once that's ruled out |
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

### 1.1 Scroll-driven storytelling is routed, not optional

`22-scroll-storytelling` existed in this plugin but wasn't in either
routing row above — motion could be implemented while never being
forced to answer "what is the story being told during this scroll
distance?" That's how a scroll experience ends up as *beautiful
section → whitespace → next text → whitespace* instead of an actual
sequence with visual states that transform. Both rows now route
through it explicitly.

**Trigger.** Does scroll position drive a sequence, reveal a
transformation, or tell a story — not just trigger a single fade/slide
reveal? If yes, `22-scroll-storytelling` is mandatory, not optional,
and it runs *before* `19-motion-principles`' animation-by-animation
rules and before implementation starts — it produces a Scroll
Storyboard (skill §7) that `framer-motion`/`gsap` then implement
against, not the other way around. If the page also uses visual
metaphor, imagery, or illustration to carry that sequence (not just
text and layout), `45-art-director` is mandatory alongside it, for the
same reason — motion requirements can be technically satisfied with
text-fade/image-fade/text-slide without ever becoming actual visual
storytelling (water → fish → net → boat → ice → crate → route → home,
not fade-in → fade-in → fade-in).

**Narrative density, not section count.** When a brief asks for "a lot
of sections" or "a rich experience," that is an instruction about
narrative density, not an instruction to enumerate more sections
(Hero/About/Features/Process/Quality/Testimonials/FAQ/CTA/Footer). A
single story with real transformation at every interval —
catch → boat → handling → cooling → packing → journey → arrival — is
the correct reading, per `22-scroll-storytelling` §7's Section Purpose
Density rule and `11-landing-page-design`'s Scope Challenge. Do not
interpret "more" as "more sections" when the actual gap is "more
story."

### 1.2 The Product Spec is a contract, not a suggestion

The Product Intelligence chain (`product-strategist` →
`ux-researcher` → `information-architect` → `content-research`)
produces real decisions — a positioning sentence, a persona, a
sitemap — but as prose scattered across a conversation, those
decisions are easy for later work to misremember, narrow, or quietly
reinterpret. Two templates turn that output into an artifact instead:
`templates/business-context-template.md` (goals, constraints,
invariants — the facts and hard limits later work is bound by) and
`templates/product-spec-template.md` (frozen scope, page/flow
inventory, decided-vs-open) filled out from it.

**Trigger.** Any "Brand new product" row task, once the Product
Intelligence chain (or whichever steps of it apply) is done. Skip it
for single-component work or a small addition to a product that
already has both documents current — don't regenerate the whole chain
per task.

**Once both documents exist, they're binding**, not reference
material. If `design-philosophy`, `component-design`,
`staff-frontend-engineer`, or any other downstream skill discovers
that what it's building contradicts the spec — a constraint that
doesn't fit the real content, an invariant a requested change would
break — it does not pick a side and continue. It raises
**SPEC CONFLICT** per `product-spec-template.md` §5: state the
contradiction, state both positions, ask the user to resolve it. The
resolution is appended to the spec's Amendment Log (§6) — the spec is
never silently rewritten to match whatever got built instead.

### 1.3 Immersive work is level-selected, then conditionally routed

`57-immersive-experience` is the orchestration layer above
`45-art-director`, `22-scroll-storytelling`, the motion skills, and
`58-webgl-3d` — it decides *whether* and *how much* immersion a
surface warrants before any of those execute. See that skill's §3 for
the full Immersion Level scale (0-5) and §6.1 for the selection
Decision Tree. **Never default to Level 5** — this is restated here
because it's the single most important rule in that skill, not because
it's optional guidance confined to one file.

**Conditional routing, not blanket activation.** Once a level is
selected:

```text
IF conventional business UI (Level 0):
  Use the normal design-system routing (§1's table above). None of
  the immersive skills activate.

IF cinematic marketing (Level 2):
  Add: art-director, immersive-experience, motion (per §1's Animation
  row), storytelling only if scroll genuinely drives a sequence
  (Level 3, not Level 2).

IF scroll-driven (Level 3):
  Add: scroll-storytelling (mandatory), gsap/motion-craft per the
  Animation row's existing fork.

IF spatial/interactive (Level 4):
  Add: spatial-composition.md's technology selection (CSS/SVG/Canvas
  first).

IF 3D is required (Level 5):
  Add: webgl-3d — only once its own §6.1 independently confirms it.

IF international:
  Add: localization-stress-test (§1's existing row).

IF Level 2 or higher, always add:
  immersive-performance, immersive-accessibility (checked throughout,
  not appended after) — these are not optional at any immersive level
  above the baseline.

IF experimental visual direction:
  Add: variant-prototyping, awwwards-judge (both already
  explicit-invocation/standalone per their own skill files).
```

Do not activate every immersive skill blindly regardless of level —
`58-webgl-3d` has no reason to run for a Level 2 surface, and
`22-scroll-storytelling` has no reason to run for a Level 1 surface.
The level selected in `57-immersive-experience` §6.1 is what
determines which of these rows actually apply, per its own Decision
Tree.

**Business Brain.** `business/business-context.md`,
`product-invariants.md`, and `success-metrics.md` are the prose
reference layer behind `templates/business-context-template.md` — read
them when a template field is hard to answer well; the template itself
is still the artifact that actually gets filled out and becomes
binding (§1.2). Every Immersion Level selection traces back to this
same business context — an immersive decision with no traceable
business reason fails `57-immersive-experience` §6.2's gate.

**Entry point.** `commands/immersive-site.md` runs this level
selection and conditional routing end to end for a new surface, then
hands off to `/landing-page`/`/marketing-site`/`/dashboard` for the
underlying build and to `commands/immersive-gate.md` (which itself
runs `/aesthetic-gate` in full) for sign-off at Level 2+.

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
- **The Product Spec is a contract, not a suggestion.** Once
  `templates/product-spec-template.md` is filled out for a product
  (§1.2), design and engineering work that discovers a contradiction
  raises `SPEC CONFLICT` and asks the user — it never silently
  redefines scope, an invariant, or a constraint to make the current
  task easier.
- **Never skip straight to invention.** Before designing any major
  surface, `design-philosophy`'s Design Precedent Review runs first —
  check `patterns/` and `references/inspiration/` for relevant
  precedent, filter it through a Context Transfer Analysis
  (`patterns/README.md`), and transform whatever survives (Originality
  Through Transformation) rather than executing it as found or
  inventing from a blank page. A wrong foundation compounds the same
  way skipping `design-philosophy` entirely does.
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
- **Immersion is never added without purpose, and never defaults to
  Level 5.** `57-immersive-experience` §6.2's gate (does this
  technique improve comprehension, storytelling, product
  demonstration, emotional engagement, brand identity, discovery,
  conversion, or clarity) applies to every individual immersive
  technique, not just the overall level. The full rule set — never
  judge immersive work from code alone, always provide reduced-motion
  and graceful-degradation behavior, never trap a user inside an
  animation, never let visual novelty override product clarity, treat
  performance and accessibility as part of the experience rather than
  a post-processing step — lives in `57-immersive-experience`,
  `59-immersive-performance`, and `60-immersive-accessibility`'s own
  Rules sections; this bullet is the pointer, not a second copy of
  it.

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
- **Beautiful emptiness.** A page can pass every layout/spacing/motion
  check individually and still fail because a large scroll distance
  carries no narrative or visual change — whitespace that isn't
  intentional negative space, atmosphere, or narrative silence, just
  unresolved space with nothing left to say. `22-scroll-storytelling`
  §7's Visual Density classification and Scroll Frame Test exist
  specifically to catch this, and it's checked again at `34-design-review`
  and `/aesthetic-gate` — passing every individual rule is not the same
  as having enough story to fill the distance a scroll experience
  claims.

## 5. Skill index

All 62 skills are built. See `README.md` for the full list grouped by
phase (Product Intelligence, Foundation, Design, Motion, Engineering,
Review, Research) and a one-line description of each.
`.claude-plugin/plugin.json` registers all 62 for plugin installation.
