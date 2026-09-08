# CLAUDE.md — Global Operating Rules

This file is the entry point. When Claude Code works in a project that
includes this framework, it should treat the rules below as standing
instructions, and consult `skills/` the way a senior IC consults a team of
specialists — not as reference material to skim, but as the standard the work
is held to.

**The operating question is not "how do I generate this."** It is:
"what is the best possible product experience for this business, this
audience, and this goal — and what is the best way to communicate it?"
Only once that's answered does "what design system expresses it" and,
last, "how is it implemented" get asked. §0 is the layer that enforces
this order structurally, above §1's routing table.

## 0. Product Thinking — the orchestration layer above routing

§1's routing table answers "which skill chain for which task shape."
This section answers a prior question: **what experience is this task
actually asking for**, before any chain from §1 gets entered. This is
not another skill in the list — it is the layer every design-facing
task passes through first, the way a senior product designer thinks
before a developer starts implementing, not a step a developer
remembers to add.

```text
                         PRODUCT
                            │
                            ▼
                  PRODUCT THINKING
        (business-context.md / product-spec.md —
         41-product-strategist, 42-ux-researcher,
         43-information-architect, 44-product-psychology)
                            │
              ┌─────────────┴─────────────┐
              ▼                           ▼
        UX STRATEGY                DESIGN RESEARCH
   (audience, JTBD, IA,          (01-design-philosophy's
    conversion psychology)        register + precedent review)
              │                           │
              └─────────────┬─────────────┘
                            ▼
                  EXPERIENCE DESIGN
              (65-experience-strategist —
               journey, section-job map,
               category experience model,
               hero-as-opening-scene, narrative)
                            │
                            ▼
                   ART DIRECTION
        (63-design-territories — ≥3 divergent
         directions, scored, selected → design-dna.md;
         45-art-director operationalizes it)
                            │
                            ▼
                  DESIGN SYSTEM
              (02-design-tokens, derived
               from design-dna.md, not invented)
                            │
                            ▼
                    UI DESIGN
        (11-landing-page-design / 10-dashboard-design /
         09-component-design — category execution)
                            │
                            ▼
                 IMPLEMENTATION
        (staff-frontend-engineer, react/nextjs-architect,
         motion-implementation, ...)
                            │
                            ▼
                 DESIGN CRITIC
        (65-experience-strategist §9 — journey/experience
         layer; 64-ai-aesthetic-detector — visual-pattern
         layer; /aesthetic-gate reconciles both)
                            │
                  ┌─────────┴─────────┐
                  ▼                   ▼
              APPROVE            RE-IMAGINE
           (/aesthetic-gate    (back to whichever layer
            → RELEASED)         the critique's finding
                                 actually traces to — see
                                 §0.2 below, never a patch)
```

### 0.1 What this changes about how §1 is entered

Every routing-table row in §1 that leads to a marketing-facing surface
(landing page, marketing site, agency/portfolio site, product launch)
is now entered **through** `65-experience-strategist`, not directly.
Concretely: `business-context.md`/`product-spec.md` and
`01-design-philosophy`'s register feed `65-experience-strategist`
(the Experience Design node above), which produces
`experience-model.md` — the journey, the category experience model
(adapted, not templated), the section-job map, the hero's shape, and
the signature-experience candidates. Only then does
`63-design-territories` explore visual territories capable of carrying
that journey, and only then do §1's chains for tokens, layout, and
category-specific UI design apply. `commands/experience-design.md` runs
this front half end to end and is the new Phase 0 the four build
commands (`/landing-page`, `/marketing-site`, `/dashboard`,
`/saas-product`) enter through, rather than each re-deriving its own
requirements interview independently.

**The gate that decides how much of this applies:**
`65-experience-strategist` §4 — is this surface something a visitor
arrives at to be informed/persuaded/moved, or something a user operates
repeatedly to get a task done? Marketing-facing surfaces get the full
node sequence above, including the immersive/story-driven default
quality bar. Utility surfaces (dashboards, admin panels, forms, dense
workflows) explicitly do not — they skip the journey/narrative/hero
apparatus and go straight to `10-dashboard-design` (still through
`63-design-territories` for visual identity, since a dashboard's
"premium" answer is real and product-specific, just never through the
storytelling machinery). Applying the immersive bar to a settings page
is exactly as wrong as applying flat utility chrome to a product
launch — this gate is what prevents either direction.

### 0.2 Two independent critique layers, not one

The DESIGN CRITIC node above is deliberately two separate checks, run
independently, because they catch different failures:

- **`65-experience-strategist` §9** — is the *journey* generic? A site
  can have a genuinely original palette and still be understand →
  trust → convert told through a hero, three features, a testimonial
  wall, and a pricing table, just painted differently. This is an
  experience-layer failure; fixing the palette does not fix it.
- **`64-ai-aesthetic-detector`** — is the *visual pattern combination*
  generic (dark+gradient+glow, pill+grid+carousel)? A site can have a
  genuinely well-designed journey and still fail this if its execution
  reaches for the trained-in visual default anyway.

A REJECT from either routes to a **different** layer, per each skill's
own patch-vs-re-imagine tree (`65-experience-strategist` §9.1,
`64-ai-aesthetic-detector` §6.2) — an experience-layer failure returns
to Experience Design (§5-§6 of that skill), a visual-pattern failure
returns to Art Direction (`63-design-territories`). Neither is ever
resolved by patching the other layer, and neither is ever resolved by
adjusting a surface value (a gradient, a radius, a font) on the same
underlying structure.

### 0.3 Code is the final expression, not the first constraint

Determine WHAT, WHY, WHO, how it should feel, and how it should be
experienced before determining HOW TO BUILD IT. Implementation
constraints (a component library's limits, a framework boundary) are
real and get consulted during Implementation — they do not get to
shrink what the experience is allowed to be before Experience Design
has run. If a real implementation constraint is discovered that
contradicts a decision already made in `experience-model.md` or
`design-dna.md`, that's a conflict to raise and resolve explicitly
(the same escalation shape as `DESIGN DNA CONFLICT`), not a silent
scope reduction.

### 0.4 Compressed kickoff for marketing-facing surfaces

`prompts/master-immersive.md` is a single-message, compressed version
of this section's chain — Product Intelligence check → §0.1's gate →
Experience Design → Design Territories/DNA → Design System →
cinematic/motion craft → `64-ai-aesthetic-detector` → `/aesthetic-gate`
— for quickly kicking off a bespoke marketing build without stepping
through `/experience-design`'s phases one at a time. It is a shortcut
to invoking this pipeline, never a shortcut around it: it still opens
by confirming `business-context.md`/`product-spec.md` and running
§0.1's marketing-vs-utility gate before anything else, and it still
routes any REJECT from `64-ai-aesthetic-detector` back through
`63-design-territories` or `65-experience-strategist` per §0.2, never
as a surface patch.

**Scope:** landing pages, marketing sites, product launches, agency/
portfolio/studio sites — the same marketing-facing set §0.1 names. Per
its own header, it explicitly refuses to run past the gate on a
utility surface rather than forcing immersive treatment onto one.

`prompts/studio-agency-brief.md` is its counterpart from the other
direction, and the two are complementary rather than alternatives:
`master-immersive.md` is a *directive* prompt telling the model how to
behave, while the brief is the *evidence* it gets held to. Since §5.2's
Evidence Binding requires every visual decision to cite an input that
predates it, whatever a kickoff message carries becomes the citable
pool — so a build opened with directives but no product facts is
unbound from its first decision, however strict the directives were.
The brief covers what the product is, how it actually wins, the honest
category and comparison set, the real asset inventory, and observed
behavior, with per-category swaps.

## 1. Routing: which skill for which task

Do not apply every skill to every task. Route by task shape.

| Task shape | Consult (in order) |
|---|---|
| Brand new product, before any design work | product-strategist → ux-researcher → information-architect (if multi-page/multi-section) → content-research (if content-heavy) → write `business-context.md` and `product-spec.md` from `templates/` (see §1.2) — then hand off to the row below |
| Paying external client needs to review/sign off on strategy before build | (row above, if not already done) → fill `templates/client-narrative-template.md` from the documents that row produced — never a substitute for them, see §1.2 |
| New product / landing page / marketing site / agency / portfolio / product launch | (product-strategist → ux-researcher → information-architect → content-research, if not already done) → design-philosophy → **experience-strategist** (§0 — marketing-vs-utility gate, journey, category experience model, section-job map, hero shape → `experience-model.md`) → **design-territories** → art-director → design-tokens → layout-system → landing-page-design → scroll-storytelling (if scroll contributes to narrative — see §1.1) → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer → `/aesthetic-gate` (§6 runs **ai-aesthetic-detector**; **experience-strategist** §9 runs alongside, per §0.2) |
| Brief names specific reference sites to study and build "in the spirit of" (never to clone) | `/reference-build` (§1.6) — `website-case-study` per reference → Reference Synthesis (`templates/reference-synthesis-template.md`) → the row above, unchanged, seeded with reference evidence at **experience-strategist**'s journey and **design-territories** §5.3's Category Default Analysis |
| Dashboard / internal tool / SaaS app | (product-strategist → ux-researcher, if not already done) → design-philosophy → **experience-strategist** (§4's gate routes utility surfaces here directly, skipping the journey/narrative apparatus) → **design-territories** → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react-architect / nextjs-architect → accessibility-specialist → performance-engineer → `/aesthetic-gate` (§6 runs **ai-aesthetic-detector**) |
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
| A surface has been built and the markup needs checking before review — or a specific build defect is reported ("the headline wraps five times," "there is a hole in this grid," "the page scrolls sideways") | markup-defect-sweep, after implementation and before `34-design-review` — it measures the emitted markup against decisions made upstream (measure vs. rendered line count, grid area conservation, label contrast across every surface, overflow isolation, affordance gaps, chrome labels, spacing rhythm, unlabeled placeholders) and routes each finding to the skill that owns it. It decides no typeface, composition, palette, section order, or animation — see §1.9 |
| Before calling anything "done" | `/aesthetic-gate` for any design-facing surface — it bundles design-review, code-review, accessibility-specialist, performance-audit, browser verification, and (where applicable) awwwards-judge + apple-judge into one closed loop, reconciled per §3's priority hierarchy, not a single pass-through checklist. `ux-review` on top for a cross-surface flow. |
| Security-sensitive surface (auth, payments, user input, file upload) | security-review, always, non-negotiable |
| Product declares more than one supported language/region, or a request mentions translation/RTL/international users | localization-stress-test, alongside responsive-design and accessibility-specialist — render real or pseudo-localized content and check it, never answer "does this support RTL" from the code alone; gated on `business-context.md` §2's declared locales |
| Cinematic marketing, scroll-driven storytelling, spatial/interactive experience, or "immersive"/"Awwwards-level" ambition for a surface — before any of it gets built | immersive-experience, first — selects an explicit Immersion Level (0-5, §1.3) and routes conditionally to the rows below; never defaults to Level 5 |
| A camera moving through real 3D space, GPU-driven particles, or interactive lighting/material response is genuinely needed — not "make this feel more premium" | webgl-3d, after art-director establishes the register and immersive-experience's Level selection reaches 5 — first check webgl-3d §6.1's Medium Ladder for whether CSS/SVG/Canvas2D already delivers the effect; only climb to this skill once that's ruled out |
| Scroll position drives a **continuous pre-rendered camera** through a chain of scenes (a scroll-scrubbed video/frame sequence), not discrete reveals | cinematic-scroll-experience, after immersive-experience selects Level 3-4, scroll-storytelling has produced a Scroll Storyboard, and `design-dna.md` exists — run its §6.1 gate first: most scroll narratives are told better and far cheaper by discrete reveals, and answering "no" there is the expected outcome. Never entered before the storyboard and the DNA, since it produces expensive assets against a visual direction it does not choose (§1.8) |
| Studying a competitor/inspiration site for reusable lessons | website-case-study, standalone — applies the relevant lenses above (typography, color-system, motion-principles, accessibility-specialist, awwwards-judge, etc.) outward at a site you didn't build |
| Adding design references (URLs or screenshots) to a reusable, persistent library for later use | `/inspiration-add` (§1.7) — analyzes each reference once across eight observable dimensions, records partial per-dimension preferences, tags and indexes it; never re-analyzed per task. `--deep` runs the full `website-case-study` |
| Before designing a screen — pulling relevant references from the inspiration library, when references are actually useful here | `/inspiration-search` (§1.7) — Phase 0 decides Mode A vs. Mode B; if Mode A: task profile → retrieve only matching references (never the whole library) → `inspiration-brief.md` (roles assigned, conflicts resolved deliberately, preferences enforced); the implementation agent is handed this file explicitly. If Mode B: skip the brief, proceed to independent design. Runs standalone or inside `/experience-design` Phase 0 |
| Redesigning/rebuilding an existing product you own (a live site, a running app, an inherited codebase) | reimagine, first — diagnose with design-review/code-review/accessibility-specialist/performance-audit/seo, triage every surface Keep/Rebuild/Remove, then route whatever's Rebuild through the matching row above, full chain, no lighter bar for having existed before |
| Implementing against a specific framework — including one with no skill of its own (SwiftUI, Flutter, Jetpack Compose, Three.js, Angular, Laravel, WPF/WinUI/Avalonia/Uno/UWP, JavaFX) | the matching engineering row above, then `references/knowledge/stacks/<stack>.csv` for framework-specific guidance — advisory, consulted during Implementation only, never during art direction (§1.5) |
| Choosing, pairing, or shipping a typeface | typography decides the pairing from the product's register → `references/knowledge/fonts/google-fonts.csv` for family metadata (axes, subsets, weights) → **`references/knowledge/fonts/google-font-licenses.json` to resolve the license before it ships**, per asset-management. Never pick the family from the catalog and reason backwards. |
| A symptom-level UX, form, responsive, or accessibility check during implementation or review | `references/knowledge/ux/ux-guidelines.md`, alongside the relevant skill — advisory (§7 tier 5), except that `Critical`/`High` entries clear §3's "Usability & accessibility" tier and are therefore blocking |
| Picking a chart type, or an icon's accessibility treatment | data-visualization / iconography decide; `references/knowledge/charts/chart-selection.md` supplies the `When NOT to Use` elimination criteria and required a11y fallback, `references/knowledge/icons/icon-usage.md` supplies the decorative/meaningful/interactive role taxonomy |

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

**Economic mechanism, not just a metric.** `business-context-
template.md` §1 also asks for the *economic mechanism* behind the
primary goal — not just that a metric moves, but the traceable path
from that metric moving to what it's worth to the business (its own
Economic Mechanism section, in `business/business-context.md`, has the
full guidance and anti-patterns). This is required for the same reason
positioning is required in one sentence: an untraceable "this will
convert better" is exactly as unfalsifiable as an untraceable "this
feels premium," and the fix is the same one §2's non-negotiables and
§6.1's Evidence Binding already apply to aesthetics — a claim that
could be written regardless of whether it's true isn't evidence.

**Client-facing engagements.** `templates/client-narrative-template.md`
is the optional counterpart for work with a paying external client —
it packages `business-context.md`, `product-spec.md`, `experience-
model.md`, and `design-dna.md`'s already-made decisions into a form a
client can read once and repeat back, per the same One-Sentence Test
`41-product-strategist` §3 applies to positioning. It never decides
anything itself; if it and a source document disagree, the source
document is correct and the narrative is stale, the same direction
`product-spec-template.md` §5 already resolves conflicts.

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
  Add cinematic-scroll-experience ONLY IF the narrative depends on a
  continuous pre-rendered camera rather than discrete reveals — its
  own §6.1 gate decides, and usually decides no (§1.8).

IF spatial/interactive (Level 4):
  Add: spatial-composition.md's technology selection (CSS/SVG/Canvas
  first), and cinematic-scroll-experience under the same §6.1 gate
  when the spatial move is an authored camera path rather than an
  interactive scene.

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

### 1.4 Design territories are explored before UI, and genericness returns to them, not a patch

"Premium," "modern," "high-end," and "luxury" are **outcome**
descriptors, not visual recipes. Left unconstrained, this system (like
any generative one) converges on the same trained-in median for
"premium tech product" — dark navy, a blue/purple gradient, a giant
centered hero, a glowing orb, a floating dashboard mockup, glass cards,
pill badges — regardless of what the actual product, audience, or
content calls for. `63-design-territories` is the structural fix, and
it is mandatory, not optional, for the routing rows in §1 that name it.

**Sequence.** This subsection is the zoomed-in view of §0's "Art
Direction" and "Design System" nodes specifically — §0 covers the full
pipeline from Product Thinking through Implementation and Critique;
this one covers what happens between Experience Design and
Implementation in detail. Once `01-design-philosophy` has set the
register and `65-experience-strategist` has produced
`experience-model.md` (§0.1 — the journey, category experience model,
and section-job map this territory search must be capable of
carrying), `63-design-territories` runs *before* `45-art-director` or
`02-design-tokens` touch anything:

```text
PRODUCT
  ↓
BUSINESS UNDERSTANDING (business-context.md / product-spec.md)
  ↓
AUDIENCE / PSYCHOLOGY (design-philosophy §3, product-psychology)
  ↓
DESIGN OBJECTIVES (design-philosophy's register, written down)
  ↓
EXPERIENCE DESIGN (65-experience-strategist — journey, category
  experience model, section-job map, hero shape → experience-model.md;
  see §0 for the full node)
  ↓
CATEGORY DEFAULT ANALYSIS (63-design-territories §5.3 — this product's
  real category and its 5 stock visual strategies, named BEFORE any
  territory exists, so territories are generated knowing the genre's
  median rather than audited against it afterward)
  ↓
VISUAL TERRITORIES (63-design-territories — ≥3, genuinely divergent on
  BOTH the aesthetic axes and the thesis (§3), each capable of carrying
  the journey above, none a recombination of the category defaults)
  ↓
DESIGN DIRECTION (the selection + reasoning)
  ↓
DESIGN DNA (design-dna.md — binding; Evidence Binding table filled
  FIRST, §5.2 — every decision citing an input that predates it)
  ↓
DESIGN SYSTEM (art-director, design-tokens — derived from the DNA)
  ↓
PAGE EXPERIENCE / COMPONENTS / MOTION / IMPLEMENTATION
  ↓
CRITIQUE (65-experience-strategist §9 for the journey layer,
  64-ai-aesthetic-detector for the visual-pattern layer, design-review,
  awwwards-judge, apple-judge — see §0.2 for why these are independent)
  ↓
RE-IMAGINATION (only if critique rejects — back to EXPERIENCE DESIGN or
  VISUAL TERRITORIES depending on which layer the finding traces to,
  never a patch — §0.2)
  ↓
FINAL VALIDATION (/aesthetic-gate → RELEASED)
```

Do not skip the Visual Territories / Design DNA stage because a
request already sounds visually decided ("make it dark and premium,
like Linear") — a stated preference is one input into territory
generation, not a license to skip generating and scoring alternatives
against it. If the user's stated preference is also the strongest
territory after real alternatives were built and scored, it wins
fairly; it does not win by never being compared.

**No default aesthetic — and two different things get checked for it.**
`63-design-territories` §5 draws a line between two failure modes that
used to be flattened into one list. **Structural/compositional
defaults** — floating dashboard/product mockups, giant centered heroes,
pill badges, generic feature grids, generic testimonial/pricing/footer
shapes, fade-up-as-the-only-motion vocabulary — still require a
*stated, product-specific reason* before they enter a territory, never
a default, the same way `landing-page-design` already treats the
eyebrow pill. **Expressive/material techniques** — dark surfaces,
gradients, glassmorphism, glow, saturated accent color, heavy
rounding — are not on that list, and using one is never itself a
finding. What's evaluated is execution: does the technique have a
defined role, controlled and consistent application, and a coherent
relationship to the rest of the system, or was it added by default with
no relationship to the product and no coordination with whatever else
is on screen (`64-ai-aesthetic-detector` §4's Intentional vs. Generic
Application test)? A dark, gradient-rich, glass-surfaced interface with
a controlled palette and a stated purpose for every layer is not
generic; the same techniques reached for by default, competing with
each other, or standing in for hierarchy are — regardless of which
techniques they are. This applies symmetrically to lightness: a light
interface is never scored as inherently less premium than a dark one,
and dark mode is never penalized by default either — both directions
clear the same Anti-Bias Check (`63-design-territories` §6.3).

**Re-imagine, don't patch.** When `64-ai-aesthetic-detector` (run
before build against the selected territory, and again post-build as
`/aesthetic-gate` §6) returns a genericness verdict, the fix is never
changing a gradient's hue, a border-radius, a font, or a button style
on the same structure — that patches the symptom, and the detector
will find the same structural signature on re-check
(`64-ai-aesthetic-detector` §6.2's worked example). The required
response is returning to `63-design-territories`: select a different
territory that already survived exploration, or generate a genuinely
new one, then rebuild the affected sections against the (re)selected
`design-dna.md`. This is a hard stop in the same sense a `SPEC
CONFLICT` or `DESIGN DNA CONFLICT` is — the build does not proceed past
a REJECT verdict on a surface-only fix.

### 1.5 The imported knowledge layer is consulted late, and never generates

`references/knowledge/` holds third-party craft knowledge imported from
`ui-ux-pro-max` (MIT — see that directory's `ATTRIBUTION.md`): UX
defect guidelines, chart-selection criteria, icon role taxonomy,
per-framework implementation guidance for 22 stacks, and the Google
Fonts catalog with resolved per-family licenses. It is genuinely useful
and it is deliberately held at arm's length, because a knowledge base
that answers "what should this look like" is indistinguishable from the
trained-in default this framework exists to prevent.

**The rule that decided what was imported**, and that governs any future
import into that directory:

> Import a file if its primary key is a **problem**. Refuse it if its
> primary key is a **product category**.

The source plugin's `products.csv`, `colors.csv`, and `ui-reasoning.csv`
are one joined table keyed on product type — `SaaS (General)` →
glassmorphism → `Hero + Features + CTA` → trust blue → `#2563EB`. That
is art direction pre-decided by genre, arriving before
`63-design-territories` has run, which is exactly §2's first
non-negotiable inverted. None of the three was imported, nor was
`styles.csv`'s 88-style menu, nor the generator script that turns a
query string into a finished design system. Those omissions are
recorded in `ATTRIBUTION.md` so they don't get "completed" later by
someone assuming the import was unfinished.

**Where it enters.** Implementation and review. Never
`01-design-philosophy`, never `63-design-territories`, never while
`design-dna.md` is being written. A visual decision citing a file in
`references/knowledge/` as its evidence **fails**
`63-design-territories` §5.2 — Evidence Binding requires an input about
*this product*, and nothing in that directory is about any particular
product. `validators/specificity-scan.sh` treats such a citation the
same way it treats a circular one.

**What outranks it.** Everything in §7's Knowledge Layer Priority above
tier 5 — the product's own requirements, this framework's principles,
case-study intelligence in `patterns/`, and the internal
pattern/anti-pattern library. If `ux-guidelines.md` and `design-dna.md`
disagree about a visual decision, the DNA wins. The single exception
runs through §3's hierarchy rather than around it: a `Critical` or
`High` usability/accessibility entry sits in the "Usability &
accessibility" tier, above aesthetic quality, and therefore wins —
not because the knowledge layer was promoted, but because
accessibility outranks aesthetics no matter where the finding came
from.

### 1.6 Reference-grounded builds are synthesized, never cloned

A brief that opens with named reference sites ("build something in the
spirit of these three sites, but original") is a variant of the "New
product / landing page" row above, not a different pipeline — it just
arrives with its own evidence already named instead of the command
having to go find some. `39-website-case-study` already reverse-engineers
a third-party site into reusable lessons, sorted into the Four Levels
(surface aesthetic → design pattern → design principle → product
context) specifically so a study teaches transferable reasoning, never
visual imitation. `commands/reference-build.md` is the thin
orchestration layer that runs that skill once per reference, synthesizes
the results, and hands off to the unmodified chain above.

**What changes.** Two insertion points, both additive:

- `63-design-territories` §5.3's Category Default Analysis — normally
  generated from general knowledge of the category — is instead seeded
  from real, observed strategies shared across the studied references
  (`templates/reference-synthesis-template.md` §4). This is stronger
  evidence than the skill's own default process, not a replacement for
  its logic.
- `design-dna.md`'s Evidence Binding table (`63-design-territories`
  §5.2) may cite reference-derived evidence — but only a Level 3
  principle recorded in `reference-synthesis.md` §7, each with its own
  citation into a specific reference's `analysis.md` section. A bare
  citation of a reference by name ("looks like site X's hero") is
  exactly the Level 1 surface detail §5.2 exists to reject, and is not
  made valid by arriving through this command instead of by accident.

**What does not change.** Everything else in the routing table's
marketing-facing row runs unmodified — `65-experience-strategist` still
derives the journey from *this* product's audience and goal (a
reference's Experience Arc is comparison data, per
`reference-synthesis.md` §9, never a template to reorder into);
`63-design-territories` still generates ≥3 genuinely divergent
territories and scores them; `64-ai-aesthetic-detector` and
`/aesthetic-gate` still run in full. `reference-build.md` adds one
additional check before the gate: whether the finished build, logo and
copy swapped, would be mistaken for one of the *studied references
specifically* — not just the category median. That check fails the same
way a genericness REJECT fails, and is resolved the same way (§0.2):
back to Design Territories, never a surface patch.

**The premise this all rests on.** `39-website-case-study` §7's
Non-Copying Rule and `CLAUDE.md` §7's tier-3, advisory status for
case-study-derived intelligence are not suspended for this command —
they are the entire reason it's safe to name real competitor or
inspiration sites in a brief at all. A reference is evidence a decision
can point at; it is never itself the decision.

### 1.7 The inspiration library is retrieved, preference-filtered, and never averaged

`/reference-build` (§1.6) handles a brief that names its own references.
The inspiration library handles the other direction: references
accumulated over time, across projects, and pulled back only where a
later task makes them relevant. `commands/inspiration-add.md` and
`commands/inspiration-search.md` run it; `docs/inspiration-library-
architecture.md` is the full spec.

**Retrieval is optional, gated on relevance — never a mandatory step
in every design task.** Before `/inspiration-search` queries anything,
it decides whether relevant inspiration actually exists and whether
using it would improve the result (its own Phase 0). Two valid modes:

- **Mode A — inspiration-assisted.** Task → retrieve relevant
  references → `inspiration-brief.md` → design. Runs when the user
  explicitly asks for inspiration, or the library surfaces a genuine
  match for this task.
- **Mode B — independent design.** Task → product/task analysis →
  visual exploration → design. Runs when no relevant inspiration exists,
  or the task doesn't call for external reference material at all.

Do not force an `inspiration-brief.md` into existing when retrieval
found nothing useful — a thin or empty result is reported and the
process moves to Mode B, per `commands/inspiration-search.md`'s own
Phase 0 gate. **Mode B is never treated as a lower-quality outcome.**
This plugin must be able to generate original visual directions with no
reference site anywhere in the loop; inspiration expands the available
vocabulary, it is not a prerequisite for design competence.

**It reuses the existing engine.** `/inspiration-add` analyzes each URL
and each screenshot through `39-website-case-study`'s lenses and
Observation Capability Check — lighter by default (eight observable
dimensions: layout, typography, color, geometry, surface, imagery,
motion, hierarchy), or the full case study with `--deep`. `/case-study`
and `/reference-build` also emit a library card (Phase 2 wiring).
Nothing here changes `39-website-case-study` §7's Non-Copying Rule or
§7's tier-3 status — it operationalizes them.

**Three storage tiers**, merged at retrieval, ranked project > user >
bundled:

- bundled seed — `${CLAUDE_PLUGIN_ROOT}/references/inspiration/` (ships
  with the plugin, read-only in normal use)
- user library — `~/.claude/sudo-designer/inspiration/` (the persistent
  personal library; `/inspiration-add`'s default target; survives
  plugin updates)
- project overlay — `<project>/inspiration/` (optional, `--project`)

**Partial preferences are structural, not advisory.** Each reference
carries a per-dimension preference — `like` / `neutral` / `dislike` /
`use-only` / `ignore`. `use-only` on any dimension makes every other
dimension of that reference non-retrievable; `dislike` dimensions
auto-populate the brief's Rejected Principles. "I only like the nav in
screenshot 1" is then enforced by the index, not by memory — no other
aspect of screenshot 1 can reach a generated design.

**Retrieval is scoped and roles are singular.** `/inspiration-search`
builds a Task Profile from the product's own documents (never from a
reference), queries `validators/inspiration-index.sh` (which returns
only matches — the catalog is never loaded into context), and writes
`inspiration-brief.md`. Each retrieved source gets **exactly one role**;
conflicts between a sparse reference and a dense one are resolved *for
this product* with a stated reason, never blended into an averaged
style — the same failure `64-ai-aesthetic-detector` exists to catch,
arriving through the research door.

**The brief is the consumption contract**, tier-3 advisory (§7), written
next to `experience-model.md` / `design-dna.md`. Its **Approved
Principles** — Level 3 principles, each with a `principle-id` and a
trace to a `card.md` / `observations.md` — are the *only*
reference-derived rows `design-dna.md`'s Evidence Binding table
(`63-design-territories` §5.2) may cite; a raw observation or a bare
"reference X" citation is rejected exactly as it is for
`/reference-build`. The implementation agent is handed the brief's path
explicitly — inspiration never reaches implementation as conversation
memory. Traceability runs source → observations → retrieval match →
brief principle → `design-dna.md` row → code annotation
(`<!-- inspiration: <slug>#<principle-id> -->`), each hop a file that
greps.

### 1.8 Cinematic scroll chains are produced, never art-directed

`66-cinematic-scroll-experience` is a production skill, not a design
one. It exists for a single technique: scroll position driving a
**continuous pre-rendered camera** through a chain of scenes, where
the connection between beats is the point and every join must be
invisible. It owns the camera-architecture decision, the
frame-conditioning law that makes chained clips seamless, the
capability contract that decides whether a generation backend can hold
a seam at all, and what the scroll-scrub runtime must do to avoid
freezing. It owns nothing about what the world looks like.

**The gate comes before the craft.** Its §6.1 asks whether the
narrative genuinely depends on continuous spatial travel. Discrete
reveals, pinned sequences, and transform-driven scroll —
`22-scroll-storytelling` plus `51-motion-implementation` — tell most
scroll stories better, cost a fraction, and degrade gracefully by
default. A "no" at that gate is the expected result, not a failure of
ambition, and the skill is written to make declining easy.

**Three prerequisites, all of them hard.** `57-immersive-experience`
§6.1 must have selected Level 3-4; `22-scroll-storytelling` §7 must
have produced a Scroll Storyboard with a narrative payload per beat;
`design-dna.md` must exist. The reason is §2's first non-negotiable in
its most expensive form: this skill generates assets that cost real
money and cannot be edited afterwards. A chain rendered before the
visual direction was decided has either guessed at a world or imported
one — and an imported one is `CLAUDE.md` §8's example convergence with
a production budget attached. Every generation prompt derives from
`design-dna.md`; if a property the generator needs was never decided
there, that is a gap to resolve at `63-design-territories`, not at
render time.

**It names no vendor.** The skill states the *capabilities* a backend
must have (start-frame conditioning always; end-frame conditioning for
transit clips) and requires a cheap probe to verify them before any
batch. Platforms, models, and prices move faster than any document
tracks, and hard-coding one turns a method into an integration that
quietly expires. A backend that cannot accept a start frame cannot
build a chain — that is a fact about the technique, not a preference.

**The still layer is a deliverable, not a fallback.** Every segment's
opening frame ships as poster, reduced-motion experience, no-JS
experience, and slow-connection first paint. If the story is not
legible in that layer alone, the chain is decoration over an untold
story, and `22-scroll-storytelling` §7.7's Scroll Frame Test already
says so.

### 1.9 Build defects are swept, not reviewed — and never art-directed

`67-markup-defect-sweep` occupies a lane nothing else in this framework
covered: the gap between a design decision and the markup that was
emitted for it. Every skill above it decides something. None of them
checks whether the decision survived the build.

**The distinction that makes it safe.** A heading rendering over five
ragged lines when its composition asked it to read as one spoken
statement is not an aesthetic disagreement — the role came from
`11-landing-page-design` §3, the line count is countable, and the cause
is one of exactly three terms in a calculation (container measure, type
size, copy length). That is a defect. "This headline should be bigger"
is a preference, and it is not this skill's to hold. Every entry in its
catalog carries a measurement for this reason: **if a finding cannot be
stated as a number, a ratio, or a rendered fact, it belongs to
`34-design-review`, not here.**

**It locates; the owning skill decides.** An affordance gap goes to
`23-microinteractions` / `51-motion-implementation`; a headline too long
for its role goes to `18-copywriting`; a contrast failure goes to
`30-accessibility-specialist`, which holds every threshold; a defect
appearing at one width only goes to `13-responsive-design`. A sweep that
answers one of those itself has acquired art direction through a
verification door — §8's substitution, arriving by a route §8 does not
name.

**What it must never do**, restated here because a verification pass is
unusually exposed to it: select a typeface, a hero composition, a
palette, a section order, a layout archetype, or an animation library.
It also never randomizes to create variety — a seeded or rotated
selection is as unbound from the product as a copied one, and §8.3
already forbids it.

**A clean sweep is not a passed review.** It means the build no longer
obscures the design. `34-design-review`, `64-ai-aesthetic-detector`, and
`/aesthetic-gate` are entirely unaffected by it — which is the point of
running it first, so a reviewer spends attention on the design rather
than on build noise.

## 2. Non-negotiables

- **Do not optimize for "premium," "beautiful," "modern," or
  "immersive." Optimize for a design that could only have been made
  for this product.** This is the first non-negotiable because it
  reframes every other one. Dark mode, gradients, glass, oversized
  type, cinematic motion, asymmetry, editorial layout, minimalism, and
  whitespace are all *neutral tools* — none is evidence of quality or
  of premium positioning by itself. A design that could be convincingly
  reused for another product without changing its structural logic is
  generic no matter how polished it is, and polish is not a defense
  (§3's hierarchy puts specificity above aesthetic quality for exactly
  this reason). When a visual decision cannot be traced to product
  behavior, audience, content, brand, business objective, or a specific
  user problem, remove it. When a design feels premium but not
  product-specific, reject it. "Premium" is an evaluation someone makes
  of finished work — never a direction to work toward, never an
  acceptable answer to "what should this look like," and, per
  `63-design-territories` §5.1, never a reason in its own right.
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
- **Experience before design system, design system before implementation.**
  Per §0: the question is never "how do I generate this," it's "what is
  the best product experience for this business, this audience, and
  this goal." `65-experience-strategist` must run — journey, category
  experience model, section-job map — before `63-design-territories`
  explores a single visual direction, for every marketing-facing
  surface §0.1 names. A visually distinctive site built on an
  undesigned, generic journey (hero → features → testimonials →
  pricing → FAQ → CTA, however original the palette) has not satisfied
  this rule.
- **The Product Spec is a contract, not a suggestion.** Once
  `templates/product-spec-template.md` is filled out for a product
  (§1.2), design and engineering work that discovers a contradiction
  raises `SPEC CONFLICT` and asks the user — it never silently
  redefines scope, an invariant, or a constraint to make the current
  task easier.
- **No UI before Visual Territories, and no default aesthetic.**
  `63-design-territories` runs between `design-philosophy` and
  `art-director`/`design-tokens` for every routing row that names it
  (§1.4) — at least 3 genuinely divergent territories, scored and
  selected with stated reasons, before a single token or component
  exists. "Premium," "modern," or "luxury" never map directly to a
  fixed palette/material recipe; the burden of proof is on unconsidered
  structural/compositional defaults and on incoherent execution
  (`63-design-territories` §5) — never on the mere presence of a
  gradient, a dark surface, glow, or any other expressive technique.
  Once selected, `design-dna.md` is binding the same way
  `product-spec.md` is (§1.2) — a downstream contradiction raises
  **DESIGN DNA CONFLICT**, never a silent reinterpretation.
- **No evidence → no visual decision.** Requiring "a product-specific
  reason" constrains the prose, not the design — a convincing
  product-specific reason can be invented for any choice, after the
  fact. `63-design-territories` §5.2 requires every major visual
  decision to cite an input that existed *before* the decision
  (`business-context.md`, `product-spec.md`, `experience-model.md`,
  user research, a brand asset, a documented behavior), recorded in
  `design-dna.md`'s Evidence Binding table and resolved automatically
  by `validators/specificity-scan.sh`. Citing an artifact produced
  alongside the decision is circular and rejected. And because slop is
  genre-dependent, §5.3's Category Default Analysis runs *before*
  territories are generated — escaping one genre's stock answers by
  landing on another's is not originality.
- **Knowledge is consulted, never obeyed.** `references/knowledge/` is
  imported third-party craft knowledge held at tier 5 of §7's Knowledge
  Layer Priority — advisory, subordinate to case-study intelligence in
  `patterns/`, and forbidden as evidence for a visual decision (§1.5).
  It enters at Implementation and review, never at art direction. If it
  and the product's art direction disagree, the art direction wins. The
  one thing that never happens: a layout, palette, style, or section
  order chosen because the knowledge layer recommended it for this kind
  of product — that is the category-median lookup §2's first bullet
  exists to prevent, and it is not laundered by the recommendation
  having come from a file.
- **Genericness triggers re-imagination, not a patch.**
  `64-ai-aesthetic-detector` detects generic-AI-aesthetic *combinations*
  (never single elements in isolation, and never a technique's mere
  presence — see `64-ai-aesthetic-detector` §4's Intentional vs.
  Generic Application test) both before build (against the selected
  territory) and after build (`/aesthetic-gate` §6). A design that uses
  gradients, glow, glass, dark surfaces, or saturated color with a
  defined role and controlled execution is not what this detects. A
  REJECT verdict is resolved by returning to `63-design-territories`
  and selecting or generating a substantially different territory —
  never by adjusting a gradient, radius, or font on the same structure.
  See §1.4 and `64-ai-aesthetic-detector` §6.2.
- **Check precedent before inventing — but a clean check that finds
  nothing is not a failure to check.** Before designing any major
  surface, `design-philosophy`'s Design Precedent Review runs first —
  check `patterns/` and `references/inspiration/` for relevant
  precedent, filter it through a Context Transfer Analysis
  (`patterns/README.md`), and transform whatever survives (Originality
  Through Transformation). If nothing clears that filter — or the task
  doesn't call for external reference at all — proceed straight to
  independent design (product/task analysis → visual exploration →
  design, §1.7's Mode B): that is not a lesser outcome, and this system
  must be able to generate original visual directions with no reference
  in the loop. What's not allowed is skipping the check itself and
  inventing from a blank page without ever having looked.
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
Product specificity (the Swappable Design Test — 34-design-review §3,
awwwards-judge §3.4)
        >
Aesthetic quality (apple-judge, design-review distinctiveness)
        >
Spectacle (awwwards-judge)
```

**Product specificity is a separate tier from product correctness, and
sits above aesthetic quality on purpose.** Correctness asks "does this
work"; specificity asks "could this only have been made for this
product." A surface can be entirely correct — accurate copy, working
flows, real data — and still be a design borrowed wholesale from a
genre. Placing specificity above aesthetic quality is what makes
**a beautiful generic design a failing result rather than a passing
one**; without that ordering, polish reliably argues its way past
interchangeability, because polish is the easier thing to see.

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
  `design-philosophy` and `layout-system`. This list is the informal,
  ad hoc version of what `64-ai-aesthetic-detector` §4 now checks
  systematically as scored pattern combinations, not isolated flags —
  consult that skill's cluster list rather than treating this bullet
  list as the exhaustive canonical one.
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
- **The generic default is genre-dependent, and it is not only the dark
  one.** A run that escapes the dark/gradient/glass default reliably
  lands on one of three others: warm cream canvas + high-contrast serif
  display + terracotta accent; near-black + a single acid-green or
  vermilion accent doing every job on the page; broadsheet hairline
  rules + zero radius + dense newspaper columns.
  `64-ai-aesthetic-detector` §4 scores these as Clusters 5, 6 and 7,
  alongside the SaaS/template/motion/pricing ones — a detector tuned
  only to Cluster 1 waves all three straight through, which is §6.1's
  "slop is genre-dependent" in concrete form. The first of the three is
  also this framework's own measured convergence (§8), so it is the one
  a build is most likely to reach *through* this plugin rather than in
  spite of it.
- **Chrome tells survive a territory change, so they are checked
  separately.** A page can clear §1.4's territory work, land on a
  genuinely product-specific direction, and still carry the same micro-
  decisions every generated page carries: a tracked-out ALL-CAPS eyebrow
  above every heading, meta strings joined with middle dots, `WORD —
  fragment` labels, a tinted near-black standing in for a decided canvas
  value, monospace on small labels with nothing data-like to signal, `→`
  appended to button text, one word of a headline accented to
  manufacture emphasis, `01 / 02 / 03` markers on content that isn't a
  sequence. `64-ai-aesthetic-detector` §4's Cluster 8 scores these and
  `04-typography` §8 names the typographic ones. This is the **one**
  genericness finding whose fix is genuinely local rather than a return
  to `63-design-territories` (§0.2's routing does not apply to it
  alone), and the test is built in: strip every one of them and re-read
  the page. If nothing about how it reads changed, that is the finding —
  none of them was carrying information.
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

All 67 skills are built. See `README.md` for the full list grouped by
phase (Product Intelligence, Foundation, Design, Motion, Engineering,
Review, Research) and a one-line description of each.
`.claude-plugin/plugin.json` registers all 67 for plugin installation.

Three of the 67 are the design-decision-making layer described in §0
and §1.4, and they don't add design tips — they add the structural
gates that decide what experience a product gets, which visual
direction expresses it, and whether either has drifted back toward the
generic default:

- `65-experience-strategist` — the journey/IA/narrative layer, §0's
  "Experience Design" node, consulted above §1's routing table, not
  picked from it by task shape.
- `63-design-territories` and `64-ai-aesthetic-detector` — the visual-
  direction layer described in §1.4.

They're wired into §1's routing table, `commands/experience-design.md`,
and `commands/aesthetic-gate.md` §6 directly, not left as
reference-only documentation.

## 6. Enforcement — the rules that are not advisory

Everything above this section is instruction: it works only when it's
read and followed. Three checks are not, because they execute. They are
registered in `hooks/hooks.json` and run whether or not any skill was
consulted, which is the point — a generation pass can narrate
compliance ("selected Territory B") and still emit the trained-in
default. A hook cannot be narrated past.

| Check | Fires | Effect |
|---|---|---|
| `validators/design-dna-gate.sh` | `PreToolUse` on `Write` of a design surface (`.tsx/.jsx/.vue/.svelte/.astro/.css/.scss`) | **Blocks** the write if no `design-dna.md` exists — §1.4's "no UI before Visual Territories," made non-optional. `Edit` is exempt; tests/configs/`globals.css` are exempt. |
| `validators/slop-scan.sh` | `PostToolUse` on `Write`/`Edit` | **Reports back** to the agent when ≥3 markers co-occur (dark surface, cool/violet gradient, glow, glassmorphism, pill badge, giant centered hero, fade-up-only motion), and separately on Cluster 8's chrome micro-tells and Cluster 5's documented-convergence palette — three groups counted independently, since a cream canvas and a near-black one cannot be the same finding — a coherence prompt, not a violation notice; a grep script cannot judge intentionality, so it asks the agent to confirm each marker has a stated role rather than asserting genericness itself. `64-ai-aesthetic-detector`'s combination rule, executable. |
| `validators/specificity-scan.sh` | `PostToolUse` on `design-dna.md` / `design-territories.md` | **Reports back** on reasoning-by-adjective (`63-design-territories` §5.1), lightness-strategy convergence in either direction (§6.1), fewer than 3 stated theses (§3), and — the one check prose cannot satisfy — **Evidence Binding** (§5.2): it resolves every citation, failing a missing file, an absent `§N` section, a circular source, or an unbound decision. Runs at authoring time, when a fix costs three lines of prose. |
| `validators/example-leakage-guard.sh` | `PostToolUse` on `design-dna.md` / `design-territories.md` | **Reports back** when a design decision overlaps this framework's *own* worked examples — exact or near-identical color values, skill-named font families, skill-example phrasing (Literal Leakage Check), or ≥3 dimensions of conceptual overlap with a known example cluster in different words (Example Gravity Check). §8's distinction, executable. |
| `validators/token-scan.sh` | Manual / CI | Raw hex and px leaks (§2's "tokens before values"). |

### 6.1 Why Evidence Binding is the load-bearing check

Every other rule in this framework constrains *prose*, and prose is the
one thing a language model can always produce more of. "Requires a
product-specific reason" is satisfiable by inventing one:

> "The asymmetric layout reflects the product's non-linear workflow."

That sentence names a mechanism, references product behavior, and reads
as thoroughly specific. It passes §5.1. It is worthless if the product
has no non-linear workflow — and an equally convincing sentence can be
generated for any decision, after the fact, on demand. This is
**claimed** specificity. It is unfalsifiable by construction.

`63-design-territories` §5.2 replaces it with **evidenced** specificity:
every major visual decision cites an input that existed *before* the
decision was made. "Before" is the entire mechanism. A citation into
`business-context.md`, `product-spec.md`, or `experience-model.md`
either resolves or it doesn't, and `specificity-scan.sh` resolves it —
checking the file exists, the `§N` section is really there, and the
source isn't circular (`design-dna.md` and `design-territories.md` are
produced *with* the visual decision, so citing them proves nothing).

The result is a constraint that cannot be met by writing better text —
only by the product actually having the property claimed, recorded
somewhere the user can see and contest. That is the difference between
a system that knows what slop looks like and one that is structurally
prevented from producing it.

**What is still deliberately not automated.** `slop-scan.sh` enumerates
known clusters, so it catches the current generation of defaults and
decays as those shift — which is exactly why `63-design-territories`
§5.3 requires a Category Default Analysis *before* territories are
generated: slop is genre-dependent, and a check tuned to AI-SaaS
defaults (dark, gradient, glow) waves luxury-goods defaults (beige,
serif, oversized whitespace) straight through. The durable check is the
**Swappable Design Test** (`34-design-review` §3, `awwwards-judge`
§3.4), which needs judgment and lives in the judges. And
`specificity-scan.sh` can resolve a citation but cannot verify the
cited section *says* what the row claims. These narrow the gap. None of
them closes it, and none substitutes for `/aesthetic-gate` running.

Both hooks **fail open** on infrastructure problems (no `jq`, unparseable
payload) and closed on design violations — a hook that blocks work for
its own reasons gets disabled, and a disabled hook enforces nothing.

Deliberate waivers, for work that genuinely isn't design-led:

```sh
touch .no-design-dna                    # per project: skip the DNA gate
export SUDO_DESIGNER_SKIP_DNA_GATE=1    # per session
export SUDO_DESIGNER_SKIP_SLOP_SCAN=1   # per session
export SUDO_DESIGNER_SLOP_THRESHOLD=4   # default 3, atmospheric group
export SUDO_DESIGNER_CHROME_THRESHOLD=4 # default 3, chrome group
```

A waiver is a stated decision, not a workaround. Per §1.4, the response
to a slop-scan finding is never a hue/radius/font patch on the same
structure — it's either pointing at the `design-dna.md` clause that made
each cluster a product-specific decision, or returning to
`63-design-territories`.

## 7. Knowledge Layer Priority

§3's hierarchy resolves conflicts between *review findings* — usability
versus performance versus spectacle. This section resolves a different
conflict: when two **sources of design knowledge** disagree about what
to do, which one is authoritative.

```text
1. Product / brand requirements
     business-context.md, product-spec.md, real brand assets, stated
     constraints. Contradicting these raises SPEC CONFLICT (§1.2).

2. Claude Design System principles
     §2's non-negotiables, the skills in skills/, design-dna.md once
     selected. Contradicting the DNA raises DESIGN DNA CONFLICT (§1.4).

3. Case-study-derived design intelligence
     patterns/, references/inspiration/ — real decisions from real
     shipped work, with cited sources and recorded tradeoffs, filtered
     through Context Transfer Analysis (patterns/README.md).

4. Internal patterns and anti-patterns
     references/anti-patterns.md, references/nng.md,
     references/apple-hig.md, references/material3.md,
     references/refactoring-ui.md.

5. Imported UI/UX knowledge
     references/knowledge/ — ui-ux-pro-max (MIT). Advisory. See §1.5.

6. Framework conventions
     references/knowledge/stacks/, library docs, ecosystem idiom.

7. Generic defaults
     What the model would produce unprompted. Never a justification.
     If a decision's only support is this tier, it has no support.
```

**Imported UI/UX knowledge is advisory, not authoritative.** It must
never override product-specific art direction, case-study evidence, or
an anti-slop principle. Concretely: if tier 5 says "use a bento grid
for this product type" and tier 3's case-study evidence plus the
product's narrative point to an editorial asymmetric composition, the
answer is the editorial composition — and the knowledge layer's
suggestion was never a competing option, it was a lower-tier input that
lost. The correct output of consulting tier 5 is a *check*, not a
*direction*.

Two clarifications this ordering is easy to misread on:

- **A lower tier does not become authoritative by being more specific,
  more recent, or better documented.** Tier 5's entries cite framework
  docs and carry `Verified At` timestamps; tier 3's patterns are
  hand-written from a single site. The timestamps do not promote tier
  5. Specificity to *this product* is what the ordering tracks, and
  tier 5 has none by construction.
- **§3 still applies within a tier's findings.** A `Critical`
  accessibility entry from tier 5 outranks an aesthetic preference from
  tier 2 — not because tier 5 was promoted, but because §3 puts
  accessibility above aesthetic quality regardless of source. The two
  hierarchies are orthogonal: §7 decides *whose claim wins* when
  sources conflict about the same question, §3 decides *which concern
  wins* when categories conflict. When both apply, §3 resolves the
  category first, then §7 resolves the source within it.

**Why this section exists.** A knowledge base large enough to answer
every question will be consulted before thinking starts, because
lookup is cheaper than reasoning — and the answer it returns is, by
construction, the median of its category. That is the same failure
mode as §2's first non-negotiable, arriving through a side door
labeled "research." Tiering the sources is what keeps
`references/knowledge/` a reference instead of a generator.

## 8. Example convergence — when this framework becomes the default

§2's first non-negotiable targets the model's *native* defaults. §7
targets a knowledge base answering before thinking starts. This section
targets the third source, discovered by measurement rather than by
reasoning: **this framework's own worked examples.**

`tests/logs/09-repetition-log-2026-09-04.md` recorded five cold-start
runs of one identical prompt. All five avoided every named generic
cluster — no dark+purple+glow, no eyebrow pill, no Inter, no floating
mockup, no "Most Popular" badge. `slop-scan.sh` was clean on all five.
And all five produced the same canvas, the same accent strategy, the
same compositional shape, and font families named in
`04-typography`'s own tables. `tests/example-leakage-report.md` traces
each element to a specific line in a specific skill.

The suppression worked. The substitution worked too. A skill that
demonstrates one answer four times has not taught a procedure — it has
taught an answer, and taught it more effectively than the procedure
wrapped around it.

### 8.1 Instruction data and candidate data are different things

A skill file contains principles, constraints, procedures, and
examples. To a generation pass, all four are one context, and the
concrete part is the most usable part. So:

> **Instruction examples must never become the default candidate pool.**

Concretely, in any skill:

- **No design output in normative examples.** No exact color value, no
  named font family as an answer, no complete worked palette, no
  specific hero composition, no named motif presented as the correct
  outcome.
- **Where a concrete instance genuinely aids comprehension**, mark it
  `ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT`, and prefer
  parameterized ranges over a canonical value. Do not reuse one exact
  number (a lightness of 97.5%) across a skill.
- **Never demonstrate one selected winner.** If a procedure generates
  three directions, either select none, or show the same procedure
  selecting *differently* on different evidence — which is what proves
  the selection is evidence-driven rather than fixed.
- **Watch position.** Measured across every multi-option demonstration
  audited, the first-listed option is the one reproduced; options B and
  C appeared zero times in five runs. Presenting alternatives is not
  sufficient. Order and rotate deliberately.
- **A lookup table must not end in the answer.** A
  descriptor → criteria → *named winner* table makes its own first two
  columns decorative. It ends at the criteria, and the criteria are
  what get applied.

### 8.2 Two kinds of repetition — only one is a failure

Do not treat every repeated outcome as slop. Two runs landing in the
same place can mean two opposite things:

> **EVIDENCE CONVERGENCE** — the product, brand, or a hard constraint
> genuinely forces this answer. Multiple independent runs reach it
> because it is *correct*. Legitimate; keep it.
>
> **EXAMPLE CONVERGENCE** — a skill's worked example supplied the
> answer, and a justification was written afterward to fit. Illegitimate
> however well the citation resolves.

Both look identical in the output and both can carry a resolving
Evidence Binding row, so the distinction is made by interrogation, not
by inspection. For every repeated major decision:

1. What product evidence caused it — specifically, and predating it?
2. **Would this decision still have been made if the skill examples
   were hidden?** If you cannot answer yes, it is example convergence.
3. Does that evidence *discriminate* this choice from the plausible
   alternatives, or would it equally support them? A reason that
   supports three different answers explains none of them.

Question 3 is the one that does the work. A citation is not evidence
that a decision was derived; it is evidence that a citation exists.
Evidence must rule alternatives *out*.

In the measured run, the Dhaka→Korea route-line motif was **evidence
convergence** — no skill anywhere contains it, and the product is
literally a corridor between two countries. The warm-paper canvas was
**example convergence** — four skill demonstrations supplied it. Both
appeared in most runs. Only one was a defect.

That canvas, its terracotta accent, and the high-contrast serif it
arrives with are now named as a scored cluster
(`64-ai-aesthetic-detector` §4, Cluster 5) and greppable at write time
(`slop-scan.sh`'s group C), so the convergence this log measured is
caught by the same machinery as any other — while still being handed
back as §8.2's three questions rather than asserted as a verdict, since
a product genuinely made of paper is entitled to the answer.

### 8.3 What this does not license

Diversity is not the goal; *derivation* is. Do not randomize values,
rotate palettes on a schedule, or reject an answer for resembling a
previous project's if this product's evidence genuinely points there.
Injecting variance to clear a check is the same failure as copying an
example to satisfy a rule — in both cases the decision was made by
something other than the product.

Enforced at authoring time by `validators/example-leakage-guard.sh`
(§6), which reports overlap and asks the three questions above rather
than asserting a verdict — a script cannot tell 8.2's two cases apart,
and neither can a rule. Only the evidence can.
