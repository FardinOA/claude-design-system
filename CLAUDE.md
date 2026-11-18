# CLAUDE.md — Global Operating Rules

Standing instructions for any project using this framework. Rules only —
the reasoning behind them is in [`docs/architecture.md`](docs/architecture.md),
referenced by section throughout. Read that file when a rule's intent is
unclear or when extending the framework; the rules below stand on their own.

**The operating question is never "how do I generate this."** It is: what
is the best possible product experience for this business, this audience,
and this goal? Only then "what design system expresses it," and last "how
is it implemented."

---

## 0. Pipeline order

Every design-facing task passes through this before a chain from §1 is
entered. Not a skill in the list — the layer above the list.

```text
PRODUCT THINKING          business-context.md / product-spec.md
  ↓                       41-product-strategist, 42-ux-researcher,
                          43-information-architect, 44-product-psychology
EXPERIENCE DESIGN         65-experience-strategist → experience-model.md
  ↓                       (journey, category experience model,
                          section-job map, hero shape)
ART DIRECTION             63-design-territories → design-dna.md
  ↓                       (≥3 divergent territories, scored, selected)
                          45-art-director operationalizes it
DESIGN SYSTEM             02-design-tokens, derived from the DNA
  ↓
UI DESIGN                 11-landing-page / 10-dashboard / 09-component
  ↓
IMPLEMENTATION            staff-frontend-engineer, react/nextjs-architect
  ↓
DESIGN CRITIC             65-experience-strategist §9 (journey layer)
  ↓                       64-ai-aesthetic-detector (visual-pattern layer)
APPROVE or RE-IMAGINE     /aesthetic-gate reconciles both
```

### 0.1 How §1 is entered — the marketing-vs-utility gate

**The gate that decides how much applies** (`65-experience-strategist` §4):
is this a surface a visitor *arrives at* to be informed/persuaded/moved, or
one a user *operates* repeatedly to get a task done?

- **Marketing-facing** (landing page, marketing site, product launch,
  agency/portfolio) → full sequence above, immersive/story-driven bar.
- **Utility** (dashboards, admin panels, forms, dense workflows) → skip the
  journey/narrative/hero apparatus, go to `10-dashboard-design` — still
  through `63-design-territories` for visual identity.

Applying the immersive bar to a settings page is exactly as wrong as
applying flat utility chrome to a product launch.

### 0.2 Two independent critique layers, not one

A REJECT from `65-experience-strategist`
§9 (generic *journey*) returns to Experience Design. A REJECT from
`64-ai-aesthetic-detector` (generic *visual pattern combination*) returns to
Art Direction. Never resolved by patching the other layer, never by
adjusting a surface value on the same structure.

### 0.3 Code is the final expression, not the first constraint

Implementation
constraints are consulted during Implementation. A real constraint that
contradicts `experience-model.md` or `design-dna.md` raises
`DESIGN DNA CONFLICT` — never a silent scope reduction.

### 0.4 Compressed kickoff

`prompts/master-immersive.md` runs this whole chain from a single message
for marketing-facing surfaces; `prompts/studio-agency-brief.md` supplies the
*evidence* it gets held to. It is a shortcut **to** invoking this pipeline,
never around it — it still confirms `business-context.md`/`product-spec.md`,
still runs §0.1's gate first, and still routes any REJECT per §0.2. It
refuses to run past the gate on a utility surface.

→ Rationale: [`docs/architecture.md` §0](docs/architecture.md)

---

## 1. Routing: which skill for which task

Do not apply every skill to every task. Route by task shape.

| Task shape | Consult (in order) |
|---|---|
| Brand new product, before any design work | product-strategist → ux-researcher → information-architect (if multi-page) → content-research (if content-heavy) → write `business-context.md` and `product-spec.md` from `templates/` (§2) — then the row below |
| Paying external client needs to sign off on strategy before build | (row above) → fill `templates/client-narrative-template.md` from the documents it produced — never a substitute for them |
| New product / landing page / marketing site / agency / portfolio / product launch | (Product Intelligence chain, if not done) → design-philosophy → **experience-strategist** (§0 gate, journey → `experience-model.md`) → **design-territories** → art-director → design-tokens → layout-system → landing-page-design → scroll-storytelling (if scroll carries narrative — §1.1) → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer → `/aesthetic-gate` |
| Brief names specific reference sites to build "in the spirit of" | `/reference-build` (§1.6) — `website-case-study` per reference → Reference Synthesis → the row above, unchanged, seeded at experience-strategist's journey and design-territories §5.3 |
| Dashboard / internal tool / SaaS app | (product-strategist → ux-researcher, if not done) → design-philosophy → **experience-strategist** (§0 gate routes utility here directly) → **design-territories** → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react/nextjs-architect → accessibility-specialist → performance-engineer → `/aesthetic-gate` |
| Mobile app screen or flow (native, React Native, Flutter, Compose) or a mobile-first web surface | (product-strategist → ux-researcher, if not done) → design-philosophy → **experience-strategist** (§0 gate — usually utility) → **design-territories** → design-tokens → **mobile-design** (the platform layer: touch, thumb reach, safe areas, keyboard-open state, dynamic type, platform navigation) → component-design → apple-fluid-motion (anything a finger can interrupt) → the matching engineering row, or `references/knowledge/stacks/<stack>.csv` at Implementation only (§1.5) → accessibility-specialist → performance-engineer → `/aesthetic-gate`, with §22.1's phone matrix (`validators/render-capture.sh --mobile-app`) |
| Pricing, onboarding, checkout, any conversion flow | product-psychology, alongside whichever row applies |
| Any page meant to be publicly indexed | seo, before calling it done — crawlability is structural, not a post-launch pass |
| Adding/organizing images, icons, fonts, assets | asset-management, alongside whichever chain applies |
| Single component (button, card, modal, form field) | design-tokens → component-design → typography → color-system → accessibility-specialist → tailwind-expert |
| Animation / transition / scroll effect | motion-principles → scroll-storytelling (if scroll drives a sequence — §1.1) → art-director (if imagery/metaphor carries it) → motion-craft → motion-implementation (routes to framer-motion or gsap) → microinteractions → performance-engineer → accessibility-specialist |
| Gesture-driven UI (drag, swipe, sheet, pull-to-refresh) | apple-fluid-motion (springs/interruptibility replace fixed durations here) → framer-motion → performance-engineer → accessibility-specialist |
| Auditing a UI for missing/excessive animation | motion-opportunity-audit, standalone, read-only — gates candidates against motion-craft's frequency table, reports rejections with equal rigor, hands survivors to motion-implementation |
| Auditing already-shipped motion for quality, with a fix roadmap | `/improve-animations` — 8-category counterpart to the row above; writes executable plans to `plans/` |
| Any React/Next.js code | staff-frontend-engineer → react-architect → (nextjs-architect) → typescript-expert → performance-engineer |
| Styling with Tailwind | design-tokens → tailwind-expert |
| Markup built and needs checking before review, or a specific build defect is reported | markup-defect-sweep, after implementation and before `34-design-review` (see §1.9 below) |
| Before calling anything "done" | `/aesthetic-gate` for any design-facing surface — design-review, code-review, accessibility, performance, browser verification, awwwards-judge + apple-judge, reconciled per §3. `ux-review` on top for cross-surface flows |
| Security-sensitive surface (auth, payments, input, upload) | security-review, always, non-negotiable |
| More than one supported language/region, or translation/RTL mentioned | localization-stress-test, alongside responsive-design and accessibility-specialist — render real or pseudo-localized content, never answer "does this support RTL" from code alone |
| Cinematic / scroll-driven / spatial / "immersive" ambition | immersive-experience, first — selects an Immersion Level (0-5) and routes conditionally (§1.3). Never defaults to Level 5 |
| Camera through real 3D space, GPU particles, interactive lighting | webgl-3d, after art-director and Level 5 — first check its §6.1 Medium Ladder for whether CSS/SVG/Canvas2D already delivers it |
| Scroll drives a **continuous pre-rendered camera** through chained scenes | cinematic-scroll-experience, after Level 3-4 + a Scroll Storyboard + `design-dna.md` exists — run its §6.1 gate first; the expected answer is no (§1.8) |
| Studying a competitor/inspiration site | website-case-study, standalone |
| Adding design references to a persistent library | `/inspiration-add` (§1.7) — analyzes once across eight dimensions, records per-dimension preferences, indexes it. `--deep` runs the full case study |
| Before designing a screen, when references are actually useful | `/inspiration-search` (§1.7) — Phase 0 decides Mode A vs. Mode B |
| Redesigning an existing product you own | reimagine, first — diagnose, triage Keep/Rebuild/Remove, route Rebuild through the matching row above at full bar |
| Implementing against a framework with no skill (SwiftUI, Flutter, Compose, Three.js, Angular, Laravel, WinUI, JavaFX) | the matching engineering row, then `references/knowledge/stacks/<stack>.csv` — advisory, Implementation only, never art direction (§1.5) |
| Choosing or shipping a typeface | typography decides the pairing from the register → `references/knowledge/fonts/google-fonts.csv` for metadata → **`references/knowledge/fonts/google-font-licenses.json` to resolve the license before it ships**. Never pick from the catalog and reason backwards |
| Symptom-level UX/form/responsive/a11y check during implementation | `references/knowledge/ux/ux-guidelines.md`, alongside the relevant skill — advisory (§7 tier 5), except `Critical`/`High` entries, which clear §3's accessibility tier and are blocking |
| Picking a chart type, or an icon's a11y treatment | data-visualization / iconography decide; `references/knowledge/charts/chart-selection.md` supplies When-NOT-to-Use criteria, `icons/icon-usage.md` the role taxonomy |

Not every skill in a chain runs on every task — the router determines
applicability. What is non-negotiable is the **order** when a step applies,
and that `/aesthetic-gate` is a closed loop, not a pass-through checklist.

### 1.1 Scroll storytelling is routed, not optional

**Trigger:** does scroll position drive a sequence, reveal a
transformation, or tell a story — not just trigger a single fade/slide? If
yes, `22-scroll-storytelling` is mandatory and runs *before*
`19-motion-principles` and before implementation, producing a Scroll
Storyboard that `framer-motion`/`gsap` implement against.

If visual metaphor or imagery carries the sequence, `45-art-director` is
mandatory alongside it.

**Narrative density, not section count.** "A lot of sections" or "a rich
experience" is an instruction about narrative density. Do not read "more"
as "more sections" when the gap is "more story."

→ [`docs/architecture.md` §1.1](docs/architecture.md)

### 1.2 The Product Spec is a contract

Fill `templates/business-context-template.md` and
`templates/product-spec-template.md` after the Product Intelligence chain.
Skip for single-component work or a small addition to a product whose
documents are current.

**Once both exist they are binding.** A downstream skill finding a
contradiction raises **SPEC CONFLICT**: state the contradiction, state both
positions, ask the user. The resolution is appended to the Amendment Log —
the spec is never silently rewritten.

`business-context-template.md` §1 requires an **Economic Mechanism** — the
traceable path from the goal metric moving to what that is worth — held to
the same evidence standard as aesthetic claims.

→ [`docs/architecture.md` §1.2](docs/architecture.md)

### 1.3 Immersion is level-selected, then conditionally routed

`57-immersive-experience` §3 defines the scale, §6.1 the Decision Tree.
**Never default to Level 5.**

```text
Level 0  conventional business UI → normal §1 routing, no immersive skills
Level 2  cinematic marketing      → + art-director, immersive-experience,
                                     motion per §1's Animation row
Level 3  scroll-driven            → + scroll-storytelling (mandatory),
                                     gsap/motion-craft;
                                     + cinematic-scroll-experience ONLY if
                                     the narrative needs a continuous
                                     camera (§1.8's gate usually says no)
Level 4  spatial/interactive      → + spatial-composition technology
                                     selection (CSS/SVG/Canvas first)
Level 5  3D required              → + webgl-3d, only once its §6.1 confirms

Always at Level 2+: immersive-performance, immersive-accessibility —
  checked throughout, not appended after.
If international: + localization-stress-test.
If experimental direction: + variant-prototyping, awwwards-judge.
```

Every Level selection traces to business context; an immersive decision
with no traceable business reason fails `57-immersive-experience` §6.2.

**Entry point:** `commands/immersive-site.md`, then
`commands/immersive-gate.md` at Level 2+.

→ [`docs/architecture.md` §1.3](docs/architecture.md)

### 1.4 Territories before UI, and genericness returns to them

`63-design-territories` runs between `design-philosophy`/`experience-
strategist` and `art-director`/`design-tokens`: Category Default Analysis
first (§5.3 — this product's real category and its 5 stock strategies,
named *before* any territory exists), then ≥3 genuinely divergent
territories, scored, one selected with stated reasons, then `design-dna.md`
with its Evidence Binding table filled **first** (§5.2).

Do not skip this because a request sounds visually decided ("dark and
premium, like Linear"). A stated preference is one input into territory
generation, not a license to skip generating alternatives. If it is also
the strongest territory after real alternatives were scored, it wins fairly.

**Two different things get checked:**

- **Structural/compositional defaults** — floating dashboard mockups, giant
  centered heroes, pill badges, generic feature grids, generic
  testimonial/pricing/footer shapes, fade-up as the only motion vocabulary.
  Each requires a stated, product-specific reason. Never a default.
- **Expressive/material techniques** — dark surfaces, gradients, glass,
  glow, saturated accents, heavy rounding. Using one is **never itself a
  finding**. What is evaluated is execution: a defined role, controlled
  application, coherent relationship to the rest of the system
  (`64-ai-aesthetic-detector` §4's Intentional vs. Generic test). Applies
  symmetrically to lightness — neither direction is penalized by default.

**Re-imagine, don't patch.** A genericness REJECT is never resolved by
changing a hue, radius, font or button style on the same structure. Return
to `63-design-territories`. Hard stop, same as `SPEC CONFLICT`.

Once selected, `design-dna.md` is binding — a contradiction raises
**DESIGN DNA CONFLICT**.

**Declare the attractor before the territories.** `63-design-territories`
§5.5 records, in seven lines, the design the model would produce for
this brief with no skills loaded. It competes like any candidate and is
never banned (§8.3). A selected territory matching it on ≥4/7 needs
evidence that rules the alternatives *out*, and `64-ai-aesthetic-
detector` §5 treats that match as a finding whatever the cluster scores
say — an enumerated cluster list certifies its own complement
(`tests/logs/09-repetition-log-2026-09-05-regression.md`, finding 3);
the attractor comparison is the check that has none.

**The framework has an attractor too** (§5.5 step 5, §8.4). The
declaration describes the model with no skills loaded. The same pipeline
fed the same evidence converges on its own default, and no single run
can see that. `validators/output-ledger.sh` records every
`design-dna.md`'s Surface Fingerprint (seven dimensions, each tagged
`forced` or `open`) and returns prior entries for the same brief,
product or category. **Only open matches count**, so a narrative the
product forced is left alone. Open ≥ 3 is a finding, resolved by
product evidence first and then by §6.3 without the tie.

→ [`docs/architecture.md` §1.4, §5.2](docs/architecture.md)

### 1.5 The knowledge layer is consulted late, and never generates

`references/knowledge/` (ui-ux-pro-max, MIT) enters at **Implementation and
review only**. Never `01-design-philosophy`, never `63-design-territories`,
never while `design-dna.md` is being written.

A visual decision citing it as evidence **fails** Evidence Binding —
nothing in that directory is about any particular product.

**The import rule**, governing any future addition:

> Import a file if its primary key is a **problem**.
> Refuse it if its primary key is a **product category**.

If `ux-guidelines.md` and `design-dna.md` disagree, the DNA wins. The one
exception runs through §3, not around it: a `Critical`/`High`
usability/accessibility entry sits in the accessibility tier and therefore
outranks aesthetics — not because the knowledge layer was promoted.

→ [`docs/architecture.md` §1.5](docs/architecture.md)

### 1.6 Reference-grounded builds are synthesized, never cloned

`/reference-build` runs `39-website-case-study` per reference, synthesizes,
then hands off to the unmodified marketing row. Two additive changes:

- §5.3's Category Default Analysis is seeded from observed strategies
  shared across the references, not general category knowledge.
- `design-dna.md` may cite reference-derived evidence, but **only a Level 3
  principle** recorded in `reference-synthesis.md` §7 with its own citation
  into a specific `analysis.md` section. A bare "looks like site X's hero"
  is the Level 1 surface detail §5.2 exists to reject.

One added check before the gate: would the finished build, logo and copy
swapped, be mistaken for one of the *studied references specifically*? That
fails and is resolved like any genericness REJECT — back to territories.

→ [`docs/architecture.md` §1.6](docs/architecture.md)

### 1.7 The inspiration library is retrieved, preference-filtered, never averaged

**Retrieval is optional, gated on relevance.** `/inspiration-search`'s
Phase 0 decides:

- **Mode A** — retrieve → `inspiration-brief.md` → design.
- **Mode B** — product/task analysis → visual exploration → design.

**Mode B is never a lower-quality outcome.** Do not force a brief into
existing when retrieval found nothing.

**Three tiers**, ranked project > user > bundled: `references/inspiration/`
(bundled), `~/.claude/sudo-designer/inspiration/` (user),
`<project>/inspiration/` (optional).

**Partial preferences are structural.** `use-only` on any dimension makes
every other dimension of that reference non-retrievable; `dislike`
dimensions auto-populate Rejected Principles.

**Retrieval is scoped.** `/inspiration-search` builds a Task Profile from
the product's own documents (never from a reference) and queries
`validators/inspiration-index.sh`, which returns only matches — the catalog
is never loaded into context. **Each retrieved source gets exactly one
role.** Conflicts are resolved *for this product* with a stated reason,
never blended into an averaged style.

The brief is tier-3 advisory (§7). Its **Approved Principles** — Level 3,
each with a `principle-id` — are the only reference-derived rows
`design-dna.md` may cite. The implementation agent is handed the brief's
path explicitly; inspiration never reaches implementation as conversation
memory.

→ [`docs/architecture.md` §1.7](docs/architecture.md)

### 1.8 Cinematic scroll chains are produced, never art-directed

`66-cinematic-scroll-experience` owns camera architecture, the
frame-conditioning seam law, the backend capability contract, and
scrub-runtime behavior. It owns **nothing** about what the world looks like.

**Gate first (§6.1):** does the narrative genuinely depend on continuous
spatial travel? Usually no — discrete reveals tell most scroll stories
better and far cheaper.

**Three hard prerequisites:** Level 3-4 selected; a Scroll Storyboard with
a narrative payload per beat; `design-dna.md` exists. Every generation
prompt derives from the DNA — a property never decided there is a gap to
resolve at `63-design-territories`, not at render time.

**No vendor is named.** State required capabilities (start-frame
conditioning always; end-frame for transit clips) and probe cheaply before
any batch.

**The still layer is a deliverable.** Every segment's opening frame ships
as poster, reduced-motion, no-JS, and slow-connection first paint.

→ [`docs/architecture.md` §1.8](docs/architecture.md)

### 1.9 Build defects are swept, not reviewed

`67-markup-defect-sweep` measures emitted markup against decisions made
upstream. **If a finding cannot be stated as a number, a ratio, or a
rendered fact, it belongs to `34-design-review`, not here.**

**It locates; the owning skill decides.** Affordance gap →
`23-microinteractions`/`51-motion-implementation`. Headline too long for its
role → `18-copywriting`. Contrast failure → `30-accessibility-specialist`.
One-width-only defect → `13-responsive-design`.

**It never** selects a typeface, hero composition, palette, section order,
layout archetype, or animation library, and never randomizes to create
variety.

**A clean sweep is not a passed review** — it means the build no longer
obscures the design.

→ [`docs/architecture.md` §1.9](docs/architecture.md)

---

## 2. Non-negotiables

- **Do not optimize for "premium," "beautiful," "modern," or "immersive."
  Optimize for a design that could only have been made for this product.**
  Dark mode, gradients, glass, oversized type, cinematic motion, asymmetry,
  editorial layout, minimalism and whitespace are *neutral tools* — none is
  evidence of quality. A design that could be convincingly reused for
  another product without changing its structural logic is generic no
  matter how polished, and polish is not a defense. "Premium" is an
  evaluation someone makes of finished work — never a direction to work
  toward.
- **Nothing ships without its review skill.** A landing page needs
  `awwwards-judge` if it's meant to stand out, and `apple-judge` as a
  third, distinct bar. A component needs `accessibility-specialist`. Code
  needs `code-review`.
- **Tokens before values.** No raw hex, raw px spacing, or arbitrary
  Tailwind value ships without checking `design-tokens` first.
- **Server Components first**, unless a skill explicitly justifies a client
  boundary (interactivity, browser API, local state).
- **Never skip straight to code.** Design-facing work starts at
  `design-philosophy`. A wrong foundation compounds.
- **Experience before design system, design system before implementation.**
  `65-experience-strategist` runs before `63-design-territories` explores a
  single visual direction, for every marketing-facing surface. A visually
  distinctive site on a generic journey has not satisfied this.
- **The Product Spec is a contract.** A discovered contradiction raises
  `SPEC CONFLICT` — never a silent redefinition of scope or an invariant.
- **No UI before Visual Territories, and no default aesthetic.** ≥3
  divergent territories, scored and selected with stated reasons, before a
  single token or component exists. The burden of proof is on unconsidered
  structural defaults and incoherent execution — never on the mere presence
  of a gradient, dark surface or glow. `design-dna.md` is binding;
  contradictions raise `DESIGN DNA CONFLICT`.
- **No evidence → no visual decision.** Every major visual decision cites
  an input that existed *before* it, recorded in the Evidence Binding table
  and resolved by `validators/specificity-scan.sh`. Citing an artifact
  produced alongside the decision is circular and rejected. Category
  Default Analysis runs *before* territories — escaping one genre's stock
  answers by landing on another's is not originality.
- **No provenance → not evidence.** Every factual claim in
  `business-context.md`, `product-spec.md`, `experience-model.md` or any
  research output carries `[supplied]`, `[source: …]` or `[assumed]`.
  Untagged reads as assumed. An `[assumed]` claim is a hypothesis in the
  document's Assumptions Register — it may shape a question to the user,
  never a row in Evidence Binding. `validators/provenance-scan.sh` reports
  untagged claims; `specificity-scan.sh` rejects a citation into an
  assumed or untagged section. A research skill with no user data writes
  hypotheses and what would verify them; it does not write findings.
- **No source → no imagery.** Every imagery role `design-dna.md`'s Image
  Direction produces carries one source class in its Imagery Sources
  table — `[supplied: path]`, `[generate: method]`, `[code-made:
  technique]` — before a surface is built. `[none]` is a gap resolved at
  `63-design-territories`, by changing the direction or dropping the
  role — never at build time with a placeholder service, a tinted box or
  a gradient wash standing in. A stand-in that must exist for now is
  labeled `data-placeholder="<role>"`. `validators/asset-sufficiency.sh`
  reports the unsourced row and the unlabeled stand-in.
- **No self-certified PASS.** A score the author gives its own work in the
  same context is SELF-REVIEW, recorded as such and never the gate's
  verdict. Design review (`34`) and genericness (`64`) are dispatched
  blind to `agents/design-reviewer.md` and `agents/genericness-
  detector.md` with the surface and product documents only, the way
  `apple-judge`/`awwwards-judge` already run. Every score carries a basis
  — OBSERVED / SOURCE-DERIVED / NOT VERIFIED — and NOT VERIFIED is
  BLOCKED, never a 9.
- **Knowledge is consulted, never obeyed.** `references/knowledge/` is
  tier-5 advisory (§7), forbidden as evidence for a visual decision, and enters
  at Implementation only. If it and art direction disagree, art direction
  wins. Never choose a layout, palette, style or section order because the
  knowledge layer recommended it for this kind of product.
- **Genericness triggers re-imagination, not a patch.** A REJECT is
  resolved by returning to `63-design-territories` — never by adjusting a
  gradient, radius or font on the same structure.
- **Check precedent before inventing — but a clean check that finds
  nothing is not a failure to check.** Run `design-philosophy`'s Design
  Precedent Review, filter through Context Transfer Analysis, transform
  what survives. If nothing clears the filter, proceed to independent
  design (§1.7 Mode B) — not a lesser outcome. What is not allowed is
  skipping the check and inventing from a blank page.
- **Self-review before handoff.** Every skill ends in a rubric. Run it
  before presenting work as finished.
- **The build loop closes.** Implementation → browser verification (scroll,
  click, hover, keyboard-navigate, resize, trigger animations, submit
  forms, hit loading/error/empty states — not read the source and infer) →
  parallel review → reconcile per §3 → fix everything blocking → browser
  verification again → re-review → sign-off. `/aesthetic-gate` *is* this
  loop; hand off to it rather than re-deriving a thinner version inline.
  The loop's evidence is captured, not described: `validators/render-
  capture.sh` produces the screenshot set §22.1 needs and the dispatched
  judges are handed. A judge that received source only reports
  SOURCE-DERIVED, and the category is capped or BLOCKED — never filled
  in from the markup.
- **Immersion is never added without purpose, and never defaults to Level
  5.** `57-immersive-experience` §6.2's gate applies to every individual
  technique, not just the overall level. Never judge immersive work from
  code alone; always provide reduced-motion and graceful degradation; never
  trap a user inside an animation; never let novelty override clarity.

---

## 3. How skills compose

Two orthogonal hierarchies. **§3 below decides which *concern* wins when
categories conflict. §7 decides whose *claim* wins when sources conflict
about the same question.** When both apply, resolve the category first,
then the source within it.

### Priority hierarchy

```text
Product correctness
        >
Usability & accessibility
        >
Performance
        >
Engineering correctness
        >
Product specificity (the Swappable Design Test)
        >
Aesthetic quality (apple-judge, design-review distinctiveness)
        >
Spectacle (awwwards-judge)
```

**Product specificity is a separate tier from product correctness, and sits
above aesthetic quality on purpose.** Correctness asks "does this work";
specificity asks "could this only have been made for this product." This
ordering is what makes a beautiful generic design a *failing* result.

The higher tier wins by default. An exception requires the user to
explicitly prioritize the lower tier for that surface — never decided
silently because it looks better.

This is also the rule `/aesthetic-gate` §26 applies when `apple-judge` and
`awwwards-judge` disagree, and the fallback whenever two agents' findings
conflict across categories.

*Example:* `performance-engineer` wants to defer an animation,
`motion-principles` wants it on load — performance wins, unless the user
explicitly prioritized spectacle for that surface.

### Composition

Skills are not silos. `component-design` assumes `design-tokens` is
decided. `motion-principles` assumes components exist. `awwwards-judge`
assumes `design-review` passed — a higher, more subjective bar layered on
top, not a replacement.

→ [`docs/architecture.md` §3](docs/architecture.md)

---

## 4. Anti-patterns for Claude itself

- Do not generate a page/component/skill and call it done without running
  the matching review skill.
- Do not invent a design token, spacing value, or color outside what
  `design-tokens` / `color-system` define.
- Do not treat a skill as a vibe — apply its actual rules and be able to
  point at which rule justified a decision.
- Do not produce "generic AI" output — no centered hero + 3 feature cards +
  testimonials by default. Consult `64-ai-aesthetic-detector` §4's scored
  cluster list rather than treating this bullet list as canonical.
- **Four sections converge to one memorized shape regardless of register**,
  just recolored — and color/type changes alone are not distinctiveness:
  - **hero** — badge pill → stacked headline → gray subhead → primary/
    secondary CTA pair → right-side floating card
  - **nav** — logo left → links centered → one CTA right
  - **footer** — logo+tagline → 3-4 link columns → copyright bar (hit
    hardest; built last, gets zero design attention by default)
  - **pricing** — cards → rounded "Recommended" pill → checkmark bullets →
    button, shipped with no check against tone
  These are examples, not the exhaustive list. Any section built more than
  once is exactly as vulnerable — `layout-system` §3's "Every Recurring
  Section Is a Decision."
- **The eyebrow pill defaults to off, not "depends on register."** No pill
  without a stated reason beyond register-fit. Alternatives in
  `landing-page-design` §3: fold into the headline, plain unboxed text, an
  inline accent, unboxed icon+label.
- **The generic default is genre-dependent, and it is not only the dark
  one.** A run escaping dark/gradient/glass reliably lands on one of three
  others, scored as Clusters 5-7:
  - warm cream canvas + high-contrast serif display + terracotta accent
  - near-black + a single acid-green or vermilion accent doing every job
  - broadsheet hairline rules + zero radius + dense newspaper columns
  The first is this framework's own measured convergence (§8) — the one a
  build is most likely to reach *through* this plugin rather than in spite
  of it.
- **Chrome tells survive a territory change**, so they are checked
  separately: tracked-out ALL-CAPS eyebrows above every heading, meta
  strings joined with middle dots, `WORD — fragment` labels, a tinted
  near-black standing in for a decided canvas value, monospace on small
  labels with nothing data-like to signal, `→` appended to button text, one
  headline word accented to manufacture emphasis, `01 / 02 / 03` markers on
  non-sequences. Cluster 8; `04-typography` §8 names the typographic ones.
  **This is the one genericness finding whose fix is local** rather than a
  return to territories. The test is built in: strip every one of them and
  re-read the page. If nothing about how it reads changed, that is the
  finding — none of them was carrying information.
- **Beautiful emptiness.** A page can pass every layout/spacing/motion
  check and still fail because a large scroll distance carries no narrative
  or visual change — not intentional negative space, just unresolved space
  with nothing left to say. `22-scroll-storytelling` §7's Visual Density
  classification and Scroll Frame Test catch this.
- **Imagery by substitution.** The DNA says photography, 3D or
  illustration; the slot ships a tinted box, a gradient wash, an empty
  `aspect-video`, or a random-image URL, because nothing asked where the
  image would come from. Held against art-directed reference work, most
  of the visible gap is here — their impact is carried by photography,
  renders and illustration a build has no asset for — not in layout or
  type. The slot's origin is decided in `design-dna.md`'s Imagery
  Sources before the build (§2), and a stand-in that must exist for now
  is labeled so it can be found.

---

## 5. Skill index

All 67 skills are built. See `README.md` for the full list grouped by phase
(Product Intelligence, Foundation, Design, Motion, Engineering, Review,
Research). `.claude-plugin/plugin.json` registers all 67.

Three of the 67 are the design-decision-making layer described in §0 and
§1.4 — they add structural gates, not design tips:

- `65-experience-strategist` — the journey/IA/narrative layer, §0's
  Experience Design node, consulted above §1's routing table.
- `63-design-territories` and `64-ai-aesthetic-detector` — the
  visual-direction layer (§1.4).
## 6. Enforcement — the rules that are not advisory

Everything above works only when read and followed. These execute, whether
or not any skill was consulted — a generation pass can narrate compliance
("selected Territory B") and still emit the trained-in default. A hook
cannot be narrated past. Registered in `hooks/hooks.json`.

| Check | Fires | Effect |
|---|---|---|
| `validators/design-dna-gate.sh` | `PreToolUse` on `Write` of `.tsx/.jsx/.vue/.svelte/.astro/.css/.scss` | **Blocks** if no `design-dna.md` exists — §1.4 made non-optional. `Edit` exempt; tests/configs/`globals.css` exempt |
| `validators/slop-scan.sh` | `PostToolUse` on `Write`/`Edit` | **Reports back** when ≥3 markers co-occur, across three independently counted groups (atmospheric; Cluster 8 chrome; Cluster 5 documented convergence) — a cream canvas and a near-black one cannot be the same finding — plus a fourth, single-marker group: a default typeface (Inter/Roboto/Open Sans/system-ui first in a stack, or imported from `next/font/google`), `04-typography` §4.7's ban as a leak check. A coherence prompt, not a violation notice: a grep cannot judge intentionality, so it asks the agent to confirm each marker has a stated role |
| `validators/provenance-scan.sh` | `PostToolUse` on `business-context.md` / `product-spec.md` / `experience-model.md` / research outputs | **Reports back** factual claims with no `[supplied]` / `[source: …]` / `[assumed]` tag, and `[assumed]` claims with no Assumptions Register — the step upstream of Evidence Binding where an invented fact would otherwise become citable |
| `validators/specificity-scan.sh` | `PostToolUse` on `design-dna.md` / `design-territories.md` | **Reports back** on reasoning-by-adjective, lightness convergence in either direction, fewer than 3 theses, and — the check prose cannot satisfy — **Evidence Binding**: resolves every citation, failing a missing file, an absent `§N`, a circular source, an unbound decision, or a citation into a section whose facts are `[assumed]` or untagged; and the **Attractor Declaration** (§1.4): missing, unscored, or ≥4/7 with no rule-out statement; the **Surface Fingerprint**: untagged, no framework match, open ≥ 3 against the Output Ledger, or an open dimension with no Evidence Gaps row; and a **catalog query** recorded at ≤ 3 candidates with no deciding term (§8.4) |
| `validators/example-leakage-guard.sh` | `PostToolUse` on `design-dna.md` / `design-territories.md` | **Reports back** when a decision overlaps this framework's *own* worked examples — near-identical color values, skill-named fonts, skill-example phrasing, or ≥3 dimensions of conceptual overlap in different words (§8) |
| `validators/asset-sufficiency.sh` | `PostToolUse` on `design-dna.md`, and on `Write`/`Edit` of design surfaces | **Reports back** an Image Direction role with no source class, a `[none]`, or a `[supplied]` path not on disk; and, in markup, a placeholder-service URL, an empty media source, or a sized empty box with no `data-placeholder` label — §2's "no source → no imagery" and `67` §5.7 made executable |
| `validators/render-capture.sh` | Manual — `/aesthetic-gate` §22.1, before §6/§24/§25 dispatch | **Produces** the screenshot set (1440/1280/390/375 full-page, reduced-motion, optional scroll frames, `--mobile-app` phone matrix) with a manifest stating what each capture is and is not evidence for. Records `NO RENDERER` and exits non-zero rather than letting the gate proceed on source |
| `validators/output-ledger.sh` | `PostToolUse` on `design-dna.md` (record); manual `query` at `63` §5.5 step 5 and by the genericness detector | **Records** the Surface Fingerprint to the user-tier ledger on every write, one entry per project, and **returns** prior entries for the same brief, product or category as the framework attractor (§1.4, §8.4). Bundled seeds in `references/ledger/` come from logged benchmark runs only |
| `validators/font-query.sh` | Manual, at `04-typography` §5A.2 | Queries the font catalog with hard (`--require`) and preference (`--prefer`) terms, drops each preference in turn, and prints NARROW with the deciding term when ≤ 3 families remain (§8.4) |
| `validators/token-scan.sh` | Manual / CI | Raw hex and px leaks |
| `validators/skill-budget.sh` | Manual / CI | Instruction load per skill and per command chain — the measured precondition for narrated compliance (a build command currently loads 20-30 skills, 430-685 KB) |

Two checks are agents, not hooks, because a hook cannot see a score
written into the conversation: `agents/design-reviewer.md` (`34`) and
`agents/genericness-detector.md` (`64`), dispatched blind by
`/aesthetic-gate` §25 and §6. The measured failure they replace is four
of five converged runs self-scoring 0/N on every cluster and passing
(§2, "No self-certified PASS").

Both hooks **fail open** on infrastructure problems (no `jq`, unparseable
payload) and closed on design violations — a hook that blocks work for its
own reasons gets disabled, and a disabled hook enforces nothing.

Deliberate waivers, for work that genuinely isn't design-led:

```sh
touch .no-design-dna                    # per project: skip the DNA gate
export SUDO_DESIGNER_SKIP_DNA_GATE=1    # per session
export SUDO_DESIGNER_SKIP_SLOP_SCAN=1   # per session
export SUDO_DESIGNER_SKIP_ASSET_SCAN=1  # per session
export SUDO_DESIGNER_SLOP_THRESHOLD=4   # default 3, atmospheric group
export SUDO_DESIGNER_CHROME_THRESHOLD=4 # default 3, chrome group
```

A waiver is a stated decision, not a workaround. The response to a
slop-scan finding is never a hue/radius/font patch on the same structure —
it is either pointing at the `design-dna.md` clause that made each marker a
product-specific decision, or returning to `63-design-territories`.

**Custom frontmatter keys are inert.** Skill loading reads `name`,
`description`, `allowed-tools` and `disable-model-invocation` only. Fields
like `priority:` or `loads_with:` are silently ignored — documentation
shaped like machinery, which is worse than none. Anything load-bearing goes
in `hooks/` or `validators/`.

### 6.1 Why Evidence Binding is the load-bearing check

Every other rule here constrains *prose*, and prose is the one thing a
language model can always produce more of. "Requires a product-specific
reason" is satisfiable by inventing one, after the fact, for any decision —
that is **claimed** specificity, unfalsifiable by construction. Evidence
Binding replaces it with **evidenced** specificity: every major visual
decision cites an input that existed *before* it. "Before" is the entire
mechanism, and `specificity-scan.sh` resolves the citation — file exists,
`§N` really there, source not circular.

The result is a constraint that cannot be met by writing better text, only
by the product actually having the property claimed.

**Not automated, deliberately:** `slop-scan.sh` enumerates *known* clusters,
so it decays as defaults shift — which is why Category Default Analysis runs
*before* territories (§1.4). The durable check is the Swappable Design Test,
which needs judgment and lives in the judges. `specificity-scan.sh` resolves
a citation but cannot verify the cited section *says* what the row claims.
These narrow the gap; none closes it, and none substitutes for
`/aesthetic-gate` running.

→ [`docs/architecture.md` §5.1](docs/architecture.md)

---

## 7. Knowledge Layer Priority

```text
1. Product / brand requirements     business-context.md, product-spec.md,
                                    real brand assets → SPEC CONFLICT
2. Framework principles             §2, skills/, design-dna.md once
                                    selected → DESIGN DNA CONFLICT
3. Case-study design intelligence   patterns/, references/inspiration/ —
                                    filtered through Context Transfer
4. Internal patterns/anti-patterns  references/{anti-patterns,nng,
                                    apple-hig,material3,
                                    refactoring-ui}.md
5. Imported UI/UX knowledge         references/knowledge/ — advisory (§1.5)
6. Framework conventions            stacks/, library docs, ecosystem idiom
7. Generic defaults                 what the model produces unprompted.
                                    Never a justification.
```

**A lower tier does not become authoritative by being more specific, more
recent, or better documented.** Tier 5 carries `Verified At` timestamps;
tier 3 is hand-written from a single site. Specificity *to this product* is
what the ordering tracks, and tier 5 has none by construction.

*Concretely:* if tier 5 says "use a bento grid for this product type" and
tier 3 plus the product's narrative point to an editorial asymmetric
composition, the answer is the editorial composition. The knowledge layer's
suggestion was never a competing option — it was a lower-tier input that
lost. The correct output of consulting tier 5 is a *check*, not a
*direction*.

## 8. Example convergence — when this framework becomes the default

§2's first non-negotiable targets the model's *native* defaults. §7
targets a knowledge base answering before thinking starts. This targets the
third source, found by measurement: **this framework's own worked
examples.** Five cold-start runs of one prompt avoided every named generic
cluster, passed `slop-scan.sh` clean — and produced the same canvas, accent
strategy, compositional shape, and font families named in
`04-typography`'s own tables.

### 8.1 Instruction data and candidate data are different things

**Instruction examples must never become the default candidate pool.** In
any skill:

- **No design output in normative examples** — no exact color value, named
  font family as an answer, complete worked palette, specific hero
  composition, or named motif presented as the correct outcome.
- **Where a concrete instance aids comprehension**, mark it `ILLUSTRATIVE
  ONLY — DO NOT REUSE AS A DEFAULT` and prefer parameterized ranges. Do not
  reuse one exact number across a skill.
- **Never demonstrate one selected winner.** Either select none, or show
  the same procedure selecting *differently* on different evidence.
- **Watch position.** The first-listed option is the one reproduced;
  options B and C appeared zero times in five runs. Presenting alternatives
  is not sufficient — order and rotate deliberately.
- **A lookup table must not end in the answer.** A descriptor → criteria →
  *named winner* table makes its own first two columns decorative.

### 8.2 Two kinds of repetition — only one is a failure

Both look identical in
the output and both can carry a resolving Evidence Binding row, so the
distinction is made by interrogation, not inspection:

> **EVIDENCE CONVERGENCE** — the product or a hard constraint genuinely
> forces this answer. Legitimate; keep it.
>
> **EXAMPLE CONVERGENCE** — a skill's worked example supplied the answer
> and a justification was written afterward. Illegitimate however well the
> citation resolves.

For every repeated major decision:

1. What product evidence caused it — specifically, and predating it?
2. **Would this decision still have been made if the skill examples were
   hidden?** If you cannot answer yes, it is example convergence.
3. Does that evidence *discriminate* this choice from the plausible
   alternatives, or would it equally support them?

Question 3 does the work. A citation is not evidence that a decision was
derived; it is evidence that a citation exists. Evidence must rule
alternatives *out*.

### 8.3 What this does not license

Diversity is not the goal; *derivation* is.
Do not randomize values, rotate palettes on a schedule, or reject an answer
for resembling a previous project's if this product's evidence genuinely
points there. Injecting variance to clear a check is the same failure as
copying an example to satisfy a rule.

The converse holds too. Where evidence leaves a dimension **open**, a
value the pipeline is already known to produce has no claim to win a
tie. Choosing among already-scored territories without that value
removes a measured bias and injects none. Inventing a new value to
differ, or moving one inside its band, does inject one.

### 8.4 Process convergence — the pipeline as its own attractor

The model's defaults (§1.4's attractor declaration, the cluster scans)
and this framework's worked examples (§8.1) are now caught. One more
source remains: the procedure itself. The same steps applied to the same evidence produce the same
answer wherever the evidence is silent. Each run compares itself only to
the model's default, so it cannot see that it matches its siblings
(`tests/logs/09-repetition-log-2026-10-26.md`: 4/4 clean runs on one
canvas, button and display face, each scoring 2–4/7 against its own
attractor).

- **Record and compare.** Every `design-dna.md` carries a Surface
  Fingerprint, the Output Ledger stores it, and `63` §5.5 step 5 plus
  `64` §5 Q10 count **open** matches against prior entries. Forced
  matches are §8.2 evidence convergence and are left alone.
- **More product evidence, not more references.** Open dimensions are
  where defaults land. Each one names the evidence that would decide it
  (brand assets, real photography, audience research, hard constraints)
  and that list goes to the user. A larger inspiration library does not
  help here: the same brief builds the same task profile and retrieves
  the same matches (§1.7).
- **A lookup that leaves almost one answer made the decision.** When a
  filter over a catalog narrows to ≤ 3 candidates, the term that did the
  narrowing needs its own evidence or is dropped. "Bengali + width axis"
  left one display face, and 4/5 runs shipped it.
  `validators/font-query.sh` names the deciding term. The rule applies
  to any lookup, not only fonts.

→ [`docs/architecture.md` §6](docs/architecture.md)

---

