# CLAUDE.md — Global Operating Rules

Rules only. Each rule's reasoning and the measurements behind it are in
[`docs/architecture.md`](docs/architecture.md), under the same section
number. Read it when a rule's intent is unclear or when extending the
framework. Detailed procedure lives in the owning skill; this file names
the rule and where it is enforced.

**The operating question is never "how do I generate this."** It is: what
is the best product experience for this business, this audience and this
goal? Then what design system expresses it, and last how it is built.

---

## 0. Pipeline order

Every design-facing task passes through this before a §1 chain is entered.

```text
PRODUCT THINKING      business-context.md / product-spec.md
  ↓                   41-product-strategist, 42-ux-researcher,
                      43-information-architect, 44-product-psychology
EXPERIENCE DESIGN     65-experience-strategist → experience-model.md
  ↓
ART DIRECTION         63-design-territories → design-dna.md
  ↓                   (≥3 divergent territories, scored, one selected)
                      45-art-director operationalizes it
DESIGN SYSTEM         02-design-tokens, derived from the DNA
  ↓
UI DESIGN             11-landing-page / 10-dashboard / 09-component
  ↓
IMPLEMENTATION        staff-frontend-engineer, react/nextjs-architect
  ↓
DESIGN CRITIC         65 §9 (journey) + 64-ai-aesthetic-detector (visual)
  ↓
APPROVE or RE-IMAGINE /aesthetic-gate reconciles both
```

### 0.1 How §1 is entered — the marketing-vs-utility gate

`65-experience-strategist` §4: does a visitor *arrive at* this surface to
be informed or persuaded, or *operate* it repeatedly to get a task done?

- **Marketing-facing** (landing, marketing site, launch, agency,
  portfolio) → the full sequence above.
- **Utility** (dashboard, admin, forms, dense workflow) → skip the
  journey/narrative/hero apparatus, go to `10-dashboard-design`, still
  through `63-design-territories` for visual identity.

### 0.2 Two independent critique layers

A REJECT from `65` §9 (generic journey) returns to Experience Design. A
REJECT from `64` (generic visual combination) returns to Art Direction.
Never resolved by patching the other layer or a surface value.

### 0.3 Code is the final expression, not the first constraint

Implementation constraints are consulted at Implementation. One that
contradicts `experience-model.md` or `design-dna.md` raises
`DESIGN DNA CONFLICT`, never a silent scope reduction.

### 0.4 Compressed kickoff

`prompts/master-immersive.md` runs this chain from one message for
marketing surfaces. It still confirms the product documents, runs §0.1
first, and routes REJECTs per §0.2. It refuses utility surfaces.

---

## 1. Routing: which skill for which task

Route by task shape. The **order** is non-negotiable when a step applies.

| Task shape | Consult (in order) |
|---|---|
| Brand new product, before design | product-strategist → ux-researcher → information-architect (multi-page) → content-research (content-heavy) → fill `business-context.md` + `product-spec.md` from `templates/` (§1.2) → next row |
| Client must sign off strategy | (row above) → `templates/client-narrative-template.md`, filled from those documents, never instead of them |
| Hand the system to another AI tool or team | `templates/brand-rules-template.md`, derived from `design-dna.md` + tokens, never edited on its own |
| Quick human look at a rendered page | `checklists/60-second-slop-check.md`; a hit routes to `/aesthetic-gate`, a clean look is not a PASS |
| Landing / marketing / agency / portfolio / launch | design-philosophy → **experience-strategist** → **design-territories** → art-director → design-tokens → layout-system → landing-page-design → scroll-storytelling (§1.1) → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer → `/aesthetic-gate` |
| Brief names reference sites | `/reference-build` (§1.6) |
| Dashboard / internal tool / SaaS app | design-philosophy → **experience-strategist** → **design-territories** → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react/nextjs-architect → accessibility-specialist → performance-engineer → `/aesthetic-gate` |
| Mobile screen/flow or mobile-first web | design-philosophy → experience-strategist → design-territories → design-tokens → **mobile-design** → component-design → apple-fluid-motion → engineering row or `references/knowledge/stacks/<stack>.csv` (§1.5) → accessibility → performance → `/aesthetic-gate` with `render-capture.sh --mobile-app` |
| Pricing, onboarding, checkout, conversion | product-psychology, alongside the matching row |
| Publicly indexed page | seo, before done |
| Images, icons, fonts, assets | asset-management, alongside |
| Single component | design-tokens → component-design → typography → color-system → accessibility-specialist → tailwind-expert |
| Animation / transition / scroll effect | motion-principles → scroll-storytelling (§1.1) → art-director (if imagery carries it) → motion-craft → motion-implementation → microinteractions → performance → accessibility |
| Gesture UI (drag, swipe, sheet) | apple-fluid-motion → framer-motion → performance → accessibility |
| Audit for missing/excess motion | motion-opportunity-audit (read-only) |
| Audit shipped motion quality | `/improve-animations` |
| React/Next.js code | staff-frontend-engineer → react-architect → (nextjs-architect) → typescript-expert → performance-engineer |
| Tailwind | design-tokens → tailwind-expert |
| Markup built, before review | markup-defect-sweep (§1.9), then design-review |
| Before calling anything done | `/aesthetic-gate`; `ux-review` on top for cross-surface flows |
| Will real people reach the goal? | `crowd-check` skill if installed: simulated usability run on the rendered page. Its results are predictions, reported as hypotheses, never as measured behaviour |
| Auth, payments, input, upload | security-review, always |
| More than one language/region, RTL | localization-stress-test, rendering real or pseudo-localized content |
| "Immersive" / cinematic / spatial | immersive-experience first (§1.3) |
| Real 3D space, GPU particles | webgl-3d, only after its §6.1 Medium Ladder |
| Continuous pre-rendered scroll camera | cinematic-scroll-experience, after its §6.1 gate (§1.8) |
| Study a competitor/inspiration site | website-case-study |
| Add to inspiration library | `/inspiration-add` (§1.7) |
| References useful before designing | `/inspiration-search` (§1.7) |
| Redesign a product you own | reimagine first |
| Framework with no skill (SwiftUI, Flutter, Three.js…) | engineering row, then `references/knowledge/stacks/<stack>.csv` (§1.5) |
| Choosing a typeface | typography decides from the register → `google-fonts.csv` for metadata → `google-font-licenses.json` for the license before it ships |
| UX/form/a11y symptom check | `references/knowledge/ux/ux-guidelines.md` (advisory; `Critical`/`High` entries are blocking) |
| Chart type, icon a11y | data-visualization / iconography decide; `references/knowledge/charts/` and `icons/` supply criteria |

### 1.1 Scroll storytelling is routed, not optional

If scroll position drives a sequence or a transformation (not a single
fade), `22-scroll-storytelling` runs before `19-motion-principles` and
produces the Scroll Storyboard that implementation follows. If imagery
carries the sequence, `45-art-director` runs alongside. "A rich
experience" means more story, not more sections.

### 1.2 The Product Spec is a contract

Fill both templates after the Product Intelligence chain (skip for a
single component). Once they exist they are binding: a contradiction
raises **SPEC CONFLICT** — state both positions, ask the user, append the
answer to the Amendment Log. `business-context.md` §1 requires an
Economic Mechanism under the same evidence standard.

### 1.3 Immersion is level-selected, then conditionally routed

`57-immersive-experience` §3 and §6.1. **Never default to Level 5.**
Level 0 normal routing · 2 + art-director, motion · 3 + scroll-storytelling
(cinematic-scroll only if §1.8's gate passes) · 4 + spatial technology,
CSS/SVG/Canvas first · 5 + webgl-3d after its §6.1. At Level 2+,
immersive-performance and immersive-accessibility run throughout. Every
level traces to business context (`57` §6.2). Entry: `/immersive-site`,
then `/immersive-gate`.

### 1.4 Territories before UI, and genericness returns to them

`63-design-territories`: Category Default Analysis (§5.3) and the
Attractor Declaration (§5.5) first, then ≥3 divergent territories, scored,
one selected with reasons, then `design-dna.md` with Evidence Binding
filled first. A stated preference ("dark, like Linear") is one input, not
a skip.

- **Structural defaults** (floating mockups, giant centered hero, pill
  badges, stock feature/testimonial/pricing/footer shapes, fade-up as
  the only motion) each need a product-specific reason.
- **Material techniques** (dark, gradient, glass, glow, saturated accent,
  heavy rounding, and lightness too) are never a finding by themselves.
  Execution is judged (`64` §4).
- **Re-imagine, don't patch.** A genericness REJECT returns to `63`,
  never to a hue/radius/font change on the same structure.
- **Framework attractor.** `validators/output-ledger.sh` records each
  DNA's Surface Fingerprint. Only `open` matches with prior entries
  count; open ≥ 3 is resolved per `63` §5.5 step 5. A query that ran and
  returned no entries is a verified 0/7.
- **Every shipped theme is scored.** A site that follows the system
  theme ships both. Each is scored separately against the Attractor
  Declaration and the ledger; the worse score is the verdict.

Once selected, `design-dna.md` is binding: **DESIGN DNA CONFLICT**.

### 1.5 The knowledge layer is consulted late, and never generates

`references/knowledge/` enters at Implementation and review only, never
in `01`, `63`, or while writing `design-dna.md`, and is never evidence in
Evidence Binding. Import a file only if its primary key is a **problem**,
never a **product category**. If it disagrees with the DNA, the DNA wins,
except `Critical`/`High` accessibility entries (§3's tier).

### 1.6 Reference-grounded builds are synthesized, never cloned

`/reference-build`: `39-website-case-study` per reference → synthesis →
the marketing row. The DNA may cite only Level 3 principles from
`reference-synthesis.md` §7. A build mistakable for one of the studied
references (logo and copy swapped) fails like a genericness REJECT.

### 1.7 The inspiration library is retrieved, never averaged

`/inspiration-search` Phase 0 picks Mode A (retrieve → brief → design) or
Mode B (analysis → exploration → design). Mode B is not a lesser outcome.
Tiers: project > user > bundled. `use-only` makes a reference's other
dimensions non-retrievable; `dislike` feeds Rejected Principles. Each
source gets one role; conflicts are resolved with a reason, never
blended. Only the brief's Approved Principles may be cited by the DNA, and
the brief's path is handed to implementation explicitly.

### 1.8 Cinematic scroll chains are produced, never art-directed

`66-cinematic-scroll-experience` owns camera, seams, backend contract and
scrub runtime, nothing about how the world looks. Gate (§6.1): does the
story need continuous spatial travel? Usually no. Requires Level 3-4, a
Scroll Storyboard and `design-dna.md`. No vendor named; probe before any
batch. Every segment's first frame ships as the still layer.

### 1.9 Build defects are swept, not reviewed

`67-markup-defect-sweep` reports only what can be stated as a number, a
ratio or a rendered fact; everything else is `34-design-review`'s. It
locates; the owning skill decides. It never picks type, palette, layout or
library. A clean sweep is not a passed review.

---

## 2. Non-negotiables

**Design**

- **Optimize for a design that could only have been made for this
  product**, never for "premium," "modern" or "immersive." Techniques are
  neutral. A design reusable for another product with its structure
  unchanged is generic however polished.
- **Experience before design system, design system before
  implementation.** Design work starts at `design-philosophy`.
- **No UI before territories.** ≥3 scored, one selected, before any token
  or component.
- **Tokens before values.** No raw hex, raw px or arbitrary Tailwind value
  outside `design-tokens`.
- **Server Components first** unless a skill justifies a client boundary.
- **Immersion needs a purpose** (`57` §6.2), reduced motion and graceful
  degradation; never trap the user in an animation.
- **Check precedent before inventing** (`design-philosophy`'s Precedent
  Review). Finding nothing that transfers is a valid result.

**Evidence: what may be claimed**

- **No provenance, not evidence.** Every factual claim in the product
  documents and research outputs carries `[supplied]`, `[source: …]` or
  `[assumed]`. Untagged reads as assumed. An `[assumed]` claim may shape a
  question to the user, never an Evidence Binding row.
- **No evidence, no visual decision.** Every major visual decision cites
  an input that existed *before* it (Evidence Binding,
  `specificity-scan.sh`). Citing something written alongside the decision
  is circular.
- **No source, no imagery.** Every imagery role has a source class:
  `[supplied: path]`, `[generate: method]` or `[code-made: technique]`.
  `[none]` is resolved at `63`, never at build time with a placeholder. A
  stand-in that must exist is labeled `data-placeholder="<role>"`. Real
  work that is live is never `[none]`: it is `[generate: capture <url>]`
  via `render-capture.sh`.
- **A brief's examples are not answers.** An "Example:" headline,
  palette or layout in the user's brief illustrates intent. Shipping it
  verbatim needs the user's confirmation, and it cannot be its own
  Evidence Binding row. A brief that lists sections, nav links or button
  count fixes the *content*; the arrangement and color are still decided
  at `63`.
- **Memories are constraints, not evidence.** A saved preference from
  earlier projects can rule an option out; it cannot be the reason one
  is chosen. A DNA bound only to memories is a ban list plus whatever was
  left over, and what is left over is the default. `specificity-scan.sh`
  flags an Evidence Binding row that cites a memory.
- **Material before direction.** A surface with no product material
  (work, people, product UI, photography, a reference) has nothing to be
  specific about. Ask for it before territories, and list what is
  missing as Evidence Gaps rather than designing around its absence.

**Honesty: what may be reported**

- **Never invent what is not there.** No made-up facts, metrics, users,
  quotes, testimonials, client names, screens, assets or measurements.
  When an input is missing, stop at that point and record the gap and
  what would fill it. Do not fill the gap with a plausible guess.
- **A check ran only if its output is in the conversation.** Do not write
  "validated," "passes," "scan clean" or a score unless the command or
  agent output it comes from is quoted. Otherwise write NOT RUN.
- **Every score carries its basis:** OBSERVED (rendered),
  SOURCE-DERIVED (read from code) or NOT VERIFIED. NOT VERIFIED is
  BLOCKED, never a guessed 9.
- **No self-certified PASS.** A score an author gives its own work in the
  same context is SELF-REVIEW. Design review (`34`) and genericness
  (`64`) are dispatched blind to `agents/design-reviewer.md` and
  `agents/genericness-detector.md`.
- **When the user has declined judge agents, the scripts still run.**
  Minimum, all zero-token: `render-capture.sh` (light and dark),
  `specificity-scan.sh` and `output-ledger.sh query --dna` on the DNA,
  `slop-scan.sh` on the surface. Quote their output and report the
  result as SELF-REVIEW with the open findings listed, never as PASS.
- **Predictions are labeled as predictions.** Simulated users, predicted
  heatmaps and estimated impact are hypotheses to validate, never results.
- **A review where everything passes first time is suspect.** Re-read the
  surface before reporting it.

**Process**

- **Nothing ships without its review skill**: `awwwards-judge` and
  `apple-judge` for standout landing pages, `accessibility-specialist`
  for components, `code-review` for code.
- **The build loop closes**: build → browser verification (scroll, click,
  hover, keyboard, resize, animate, submit, loading/error/empty states,
  not inferred from source) → parallel review → reconcile per §3 → fix
  blockers → verify again. `/aesthetic-gate` is this loop. Its evidence
  is captured by `validators/render-capture.sh`; a judge handed source
  only reports SOURCE-DERIVED.
- **Self-review before handoff.** Every skill ends in a rubric; run it.
- **Contracts are binding**: SPEC CONFLICT (§1.2), DESIGN DNA CONFLICT
  (§1.4). Never a silent redefinition.
- **Knowledge is consulted, never obeyed** (§1.5).

→ Rationale: [`docs/architecture.md` §1.2, §5.1–§5.3](docs/architecture.md)

---

## 3. How skills compose

§3 decides which *concern* wins; §7 decides whose *claim* wins. Resolve the
category first, then the source within it.

### Priority hierarchy

```text
Product correctness
  > Usability & accessibility
  > Performance
  > Engineering correctness
  > Product specificity (the Swappable Design Test)
  > Aesthetic quality (apple-judge, design-review distinctiveness)
  > Spectacle (awwwards-judge)
```

Specificity sits above aesthetics on purpose: a beautiful generic design
fails. The higher tier wins unless the user explicitly prioritizes the
lower one for that surface. `/aesthetic-gate` §26 applies this when
judges disagree.

### Composition

Skills assume their predecessors: `component-design` assumes tokens,
`motion-principles` assumes components, `awwwards-judge` assumes
`design-review` passed.

---

## 4. Anti-patterns for Claude itself

- Calling work done without its review skill. Inventing a token outside
  `design-tokens`/`color-system`. Treating a skill as a vibe instead of
  pointing at the rule used.
- **Generic structure**: centered hero + 3 feature cards + testimonials.
  Check `64` §4's scored clusters, not this list.
- **Four sections converge to one shape whatever the register**: hero
  (pill → stacked headline → gray subhead → CTA pair → floating card),
  nav (logo · centered links · CTA), footer (logo+tagline → link
  columns → copyright bar, built last), pricing (cards → "Recommended"
  pill → checkmarks → button). Every recurring section is a decision
  (`layout-system` §3).
- **The eyebrow pill defaults to off** (`landing-page-design` §3).
- **Escaping dark/glass lands on Clusters 5-7**: cream canvas + serif
  display + terracotta; near-black + one acid accent doing every job;
  broadsheet hairlines + zero radius + dense columns.
- **Chrome tells (Cluster 8)**: tracked ALL-CAPS eyebrows, middle-dot meta
  strings, `WORD — fragment` labels, tinted near-black canvas, mono on
  non-data labels, `→` on buttons, one accented headline word,
  `01 / 02 / 03` on non-sequences. The only local fix: strip them all and
  re-read; if nothing changed, none carried information.
- **Beautiful emptiness**: scroll distance with no narrative or visual
  change (`22` §7).
- **Imagery by substitution**: tinted box, gradient wash, empty
  `aspect-video` or random-image URL where the DNA said photography, 3D
  or illustration. Decided in Imagery Sources before the build (§2).
  Emoji in chrome, a repeated icon tile, or a mascot the Brand Mark
  section never listed is the same substitution (Cluster 9).

---

## 5. Skill index

67 skills, grouped by phase in `README.md`, registered in
`.claude-plugin/plugin.json`. The decision layer: `65-experience-
strategist` (journey), `63-design-territories` and
`64-ai-aesthetic-detector` (visual direction).

## 6. Enforcement — the rules that are not advisory

Hooks in `hooks/hooks.json` run whether or not a skill was read. Each
script's header documents exactly what it checks.

| Check | Fires | Effect |
|---|---|---|
| `design-dna-gate.sh` | PreToolUse, Write of `.tsx/.jsx/.vue/.svelte/.astro/.css/.scss` | **Blocks** without `design-dna.md` |
| `slop-scan.sh` | PostToolUse Write/Edit | Reports ≥3 co-occurring markers per group (atmospheric, Cluster 8 chrome, Cluster 5), any default typeface, and Cluster 9 emoji / icon tiles. Answer by citing the DNA clause or returning to `63` |
| `provenance-scan.sh` | PostToolUse, product docs / research | Reports untagged claims and a missing Assumptions Register |
| `specificity-scan.sh` | PostToolUse, `design-dna.md` / `design-territories.md` | Resolves Evidence Binding citations; checks Attractor Declaration, Surface Fingerprint, catalog-query narrowing |
| `example-leakage-guard.sh` | PostToolUse, same | Reports overlap with this framework's own examples (§8) |
| `asset-sufficiency.sh` | PostToolUse, DNA and surfaces | Reports unsourced imagery roles, an unsourced or generated Brand Mark, and unlabeled stand-ins |
| `output-ledger.sh` | PostToolUse, `design-dna.md`; manual `query` | Records the Surface Fingerprint; returns prior entries (§1.4) |
| `render-capture.sh` | Manual, `/aesthetic-gate` §22.1 | Produces the screenshot set; `NO RENDERER` exits non-zero |
| `font-query.sh` | Manual, `04` §5A.2 | Names the deciding term at ≤ 3 candidates (§8.4) |
| `token-scan.sh`, `skill-budget.sh` | Manual / CI | Raw value leaks; instruction load |

All live in `validators/`. Hooks fail open on infrastructure problems and
closed on design violations. Waivers are stated decisions:

```sh
touch .no-design-dna                    # per project: skip the DNA gate
export SUDO_DESIGNER_SKIP_DNA_GATE=1    # per session
export SUDO_DESIGNER_SKIP_SLOP_SCAN=1
export SUDO_DESIGNER_SKIP_ASSET_SCAN=1
export SUDO_DESIGNER_SLOP_THRESHOLD=4   # default 3
export SUDO_DESIGNER_CHROME_THRESHOLD=4 # default 3
```

Only `name`, `description`, `allowed-tools` and `disable-model-invocation`
in skill frontmatter are read. Anything load-bearing goes in `hooks/` or
`validators/`.

### 6.1 Why Evidence Binding is the load-bearing check

Prose can always be written after the fact; a citation to an input that
existed *before* the decision cannot. `specificity-scan.sh` resolves the
citation but cannot verify the cited section says what the row claims.
That judgment stays with the blind judges.
→ [`docs/architecture.md` §5.1](docs/architecture.md)

---

## 7. Knowledge Layer Priority

```text
1. Product / brand requirements    business-context.md, product-spec.md,
                                   real brand assets → SPEC CONFLICT
2. Framework principles            §2, skills/, design-dna.md once
                                   selected → DESIGN DNA CONFLICT
3. Case-study design intelligence  patterns/, references/inspiration/
4. Internal patterns/anti-patterns references/{anti-patterns,nng,
                                   apple-hig,material3,refactoring-ui}.md
5. Imported UI/UX knowledge        references/knowledge/ (advisory, §1.5)
6. Framework conventions           stacks/, library docs
7. Generic defaults                never a justification
```

A lower tier does not win by being more specific, recent or better
documented. Consulting tier 5 produces a *check*, not a *direction*.

## 8. Example convergence — when this framework becomes the default

Three sources of default answers: the model, this framework's worked
examples, and the pipeline itself. → [`docs/architecture.md` §6](docs/architecture.md)

### 8.1 Instruction data and candidate data are different things

For anyone editing a skill: no design output in normative examples (no
exact color, named font as an answer, worked palette or hero
composition). A needed instance is marked `ILLUSTRATIVE ONLY — DO NOT
REUSE AS A DEFAULT`. Never show one selected winner; rotate option order;
a lookup table ends at the criteria, not a named answer.

### 8.2 Two kinds of repetition — only one is a failure

**Evidence convergence** (the product forces it) is kept. **Example
convergence** (a skill example supplied it) is not. For each repeated
decision: (1) what evidence, predating it, caused it? (2) would it still
be made with the skill examples hidden? (3) does the evidence rule the
alternatives *out*, or only permit this one? Question 3 does the work.

### 8.3 What this does not license

Derivation is the goal, not diversity. Never randomize, rotate palettes,
or reject an answer only for resembling another project when this
product's evidence points there. Where evidence leaves a dimension open,
a value the pipeline is known to produce does not win a *tie*; it does
not lose a non-tie either. Never invent a value, or nudge one inside its
band, to differ.

### 8.4 Process convergence — the pipeline as its own attractor

Same steps on the same evidence give the same answer wherever the evidence
is silent. Record and compare (`output-ledger.sh`; only open matches
count). The fix is more product evidence: each open dimension names what
would decide it, and that goes to the user. A catalog lookup that leaves
≤ 3 candidates made the decision; its deciding term needs its own evidence
or is dropped (`font-query.sh`).
