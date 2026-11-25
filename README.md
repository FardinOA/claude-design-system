# sudo-designer

![skills](https://img.shields.io/badge/skills-67-6366f1)
![status](https://img.shields.io/badge/status-complete-22c55e)
![claude code](https://img.shields.io/badge/claude%20code-plugin-111827)

> Elevated privileges for design taste.

A production-grade Claude Code plugin: 67 skills, each a standalone
internal-handbook-style document that encodes the mindset, rules, and
review bar of a real specialist — a Design Director, a Staff Frontend
Engineer, a Motion Director, an Awwwards jury member. Not prompts —
philosophy, principles, hard rules, decision trees, anti-patterns,
checklists, and a scored self-review rubric for every one of them.

Drop this into any Claude Code project so Claude behaves like a
coordinated team of specialists instead of a single generalist
assistant.

**The operating question is never "how do I generate this."** It's
"what is the best possible product experience for this business, this
audience, and this goal — and what's the best way to communicate it?"
`CLAUDE.md` §0 is a genuine orchestration layer above the skill-routing
table: `65-experience-strategist` turns positioning/audience/goal into
a user journey, a category-aware experience model (SaaS, landing page,
agency, portfolio, creative studio, product launch), and a
section-by-section job map — *before* `63-design-territories` explores
a single visual direction, before `02-design-tokens` defines a value,
and long before any component gets named. Product thinking, then
design direction, then design system, then implementation — in that
order, structurally, not as a hopeful sequence of prompts.

## At a glance

| Phase | Skills | Answers |
|---|---|---|
| **Product Intelligence** | 6 | What are we building, for whom, why would they care, and what experience — journey, category model, section jobs — communicates it, before any pixel? |
| **Foundation** | 10 | What are the tokens and visual mood, and what's the taste filter everything else passes through — including which visual direction, out of genuine alternatives, this specific product actually earns? |
| **Design** | 11 | How does that foundation become a real screen — dashboard, landing page, form, empty state? |
| **Motion** | 12 | Does this animation earn its place, and how is it actually implemented? |
| **Engineering** | 15 | Is the code itself correct — architecture, types, performance, security, accessibility, SEO, assets, localization? |
| **Review** | 10 | Did the build survive the design decisions, is this actually done, by whose bar, could it be simpler, and does it just look like every other generated site? |
| **Research** | 2 | What can be reverse-engineered from a site you didn't build — and how do you rethink and rebuild one you already own? |

## Install

**Quick (no marketplace):** copy `skills/*` into your project's
`.claude/skills/`, `commands/*` into `.claude/commands/`, and `agents/*`
into `.claude/agents/` — Claude Code picks all three up automatically.

```bash
cp -r skills/* /path/to/your-project/.claude/skills/
cp -r commands/* /path/to/your-project/.claude/commands/
cp -r agents/* /path/to/your-project/.claude/agents/
```

**As a proper plugin (skills, commands, and agents all included):**
```
/plugin marketplace add /path/to/sudo-designer
/plugin install sudo-designer@claude-design-system-marketplace
```

See `CLAUDE.md` for the full routing table — which skills to consult for
which kind of task, and the non-negotiables (nothing ships without its
review skill; tokens before raw values; Server Components first, etc.).

## Commands

Sixteen guided slash commands. `/experience-design` is the Product
Thinking orchestration layer (`CLAUDE.md` §0) made directly invocable —
journey, category-aware experience model, section-job map, hero shape,
show-don't-tell audit, and the experience-level critique, all before
any visual territory or component exists. The next four are
requirements interviews that route through a skill chain, entering
*through* `/experience-design` rather than re-deriving their own
requirements logic; the rest orchestrate parallel agents or lenses into
review/diagnosis pipelines, or (for the two immersive-specific
commands) compose with the build commands and `/aesthetic-gate` rather
than duplicating them. None of them writes a line of code (or a review
verdict) until their interview/gate is answered — the one exception is
`/improve-animations`' optional `execute` step, which writes to an
isolated worktree, never the checkout under review.

The four build commands don't each carry their own review logic — they
all end by handing off to `/aesthetic-gate`, the one closed loop:
implement → browser verification → parallel review → reconcile
findings → fix → browser verification again → re-review → sign-off.
One command owns that loop instead of four slightly-drifted copies of
it. Nor do they each carry their own requirements/experience logic —
that's `/experience-design`'s job, once, upstream of all four.

Reconciliation isn't a vibe — `CLAUDE.md` §3 fixes a priority
hierarchy (product correctness > usability/accessibility > performance
> engineering correctness > aesthetic quality > spectacle) that every
review-facing command falls back to when findings conflict.
`awwwards-judge` sits at the bottom on purpose: it's a layer applied on
top of an already-correct, accessible, performant, well-engineered
surface, never a reason to compromise one of those to look more
impressive.

| Command | For | Routes through |
|---|---|---|
| `/experience-design` | The Product Thinking layer itself, standalone or as Phase 0 for the four commands below | Reads/writes `business-context.md`/`product-spec.md` → marketing-vs-utility gate (`experience-strategist` §4) → journey (§5) → category-aware experience model (§6, adapted not templated) → section-job map → hero-as-opening-scene, product visualization, signature-experience candidates → show-don't-tell audit → experience critique + Final Quality Test (§9) → writes `experience-model.md`, hands off |
| `/landing-page` | A single conversion-driven page | `(product-strategist → ux-researcher → information-architect) → design-philosophy → experience-strategist (journey, category model, section-job map → experience-model.md) → design-territories (≥3 divergent visual directions, scored, selected → design-dna.md) → art-director → design-tokens → layout-system → landing-page-design → scroll-storytelling (if scroll drives a narrative) → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer` → `/aesthetic-gate` (implement → browser-verify → storytelling check → parallel review, including ai-aesthetic-detector's combination/diversity check and experience-strategist's journey-level critique → reconcile → fix (a genericness verdict returns to whichever layer it traces to — journey or visual territory — never a surface patch) → browser-verify again → re-review → sign-off) |
| `/marketing-site` | A multi-page site (home, pricing, about, blog, …) | Same chain as above, applied per page, journey/register/tokens decided once site-wide → `/aesthetic-gate` per page (full Award-Caliber Review on Home + highest-intent page, `apple-judge`-only reduction pass elsewhere) → `ux-review` once across the cross-page path |
| `/dashboard` | An internal tool, admin panel, or analytics view | `design-philosophy → experience-strategist (§4's gate routes here directly, skipping the journey/narrative apparatus) → design-territories → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react-architect/nextjs-architect → accessibility-specialist → performance-engineer` → `/aesthetic-gate` (`awwwards-judge` resolves `N/A` — not hero-driven; `ai-aesthetic-detector` still runs, generic dashboard chrome is its own failure mode) |
| `/saas-product` | A full product: marketing + app + auth + billing | Scopes which surfaces are needed first, then composes the chains above per surface (marketing surfaces through the full experience-strategist journey, the app surface through its utility gate), each ending in its own `/aesthetic-gate` run, with `security-review` mandatory on any auth/billing surface and `ux-review` once across the cross-surface journey |
| `/design-gate` | Is the underlying premise of a change correct — before implementation review | Dispatches `premise-critic` + `domain-invariant` + `architecture-critic` in parallel, reaches a consensus verdict (`broken`/`needs-refinement`/`sound`), hard-stops on `broken` |
| `/review-branch` | Full branch review before opening a PR | Runs `/design-gate` as phase 0 (hard stop if the premise is broken), then dispatches `qa-regression` + `ui-ux-reviewer` + `cross-repo-consistency` + `code-quality` in parallel, reconciles one consensus list, applies approved fixes sequentially, verifies by actually running tests |
| `/aesthetic-gate` | Full pre-release sign-off on any production surface, after `design-review` | Runs the 31-section launch gate — product correctness, navigation/footer decisions, section-by-section justification, anti-generic/anti-template checks, copy-integrity checks, component/hierarchy/typography/color/layout/motion/responsive/accessibility/engineering/security/performance/conversion/SEO checks, browser + interaction verification, a storytelling surface check (scroll-driven pages: Scroll Frame Test, Boredom Test, narrative density), award-caliber review (dispatching `apple-judge` + `awwwards-judge` in parallel, blind to each other), `design-review`, `ux-review`, and multi-judge reconciliation — each scored `PASS`/`FAIL`/`BLOCKED`/`N/A` with required evidence, iterated until every blocking gate clears |
| `/case-study` | A large/complex site, for `website-case-study` | Runs Phase 1/2 once, then parallelizes Phase 3's independent lenses (visual, motion, technical, narrative/psychology) across agents instead of one long serial pass |
| `/reference-build` | A brief that names specific reference sites to build "in the spirit of," never to clone | `website-case-study` per reference → Reference Synthesis (`reference-synthesis.md`) → `/experience-design` (journey informed by reference Experience-Arc comparanda) → `design-territories` (§5.3's Category Default Analysis seeded from real observed references; Evidence Binding may cite only Level-3 principles from the synthesis, never a bare reference name) → normal build chain → a pre-`/aesthetic-gate` craft-parity + non-copying structural check against the references → `/aesthetic-gate` |
| `/inspiration-add` | Adding design references (URLs or screenshots) to a reusable, persistent library | Observation Capability Check → per-reference analysis across eight observable dimensions (layout, typography, color, geometry, surface, imagery, motion, hierarchy — `--deep` runs the full `website-case-study`) → partial per-dimension preferences (`like`/`dislike`/`use-only`/`ignore`) → taxonomy tags → `card.md` per source → `inspiration-index.sh build`. Writes to `~/.claude/sudo-designer/inspiration/` by default (`--project` / `--bundled` for the other tiers) |
| `/inspiration-search` | Pulling relevant references from the library before designing a screen | Task Profile from the product's own docs → `inspiration-index.sh search` (returns only matches, never the catalog) → one role per retrieved source, conflicts resolved deliberately not averaged, preferences enforced → writes `inspiration-brief.md` (Approved Principles are the only reference-derived Evidence-Binding citations `design-dna.md` may use) → handed to the implementation agent explicitly |
| `/reimagine` | Redesigning/rebuilding an existing product you own, for `reimagine` | Parallelizes the diagnosis phase's five independent lenses (design, code, accessibility, performance, SEO) across agents, reconciles into a Keep/Rebuild/Remove triage, then hands Rebuild items to the normal chain |
| `/improve-animations` | Auditing existing motion code across a codebase and turning findings into executable fix plans | Recon once → fans out up to 8 category audits (citing `motion-craft`/`apple-fluid-motion`/`motion-opportunity-audit` for values rather than re-deriving them) → vets every finding at its real `file:line` → user selects which become plans → writes self-contained `plans/NNN-slug.md` files a separate, weaker executor can run; optional `execute`/`reconcile` sub-commands |
| `/immersive-site` | A project where cinematic, scroll-driven, spatial, or 3D treatment might be warranted — undecided | `business-context.md` → `immersive-experience` (Immersion Level 0-5 selection, §6.1, never defaults to 5) → hands off to `/landing-page`/`/marketing-site`/`/dashboard` for the underlying build, with immersive skills layered on conditionally by level → `/immersive-gate` at Level 2+ |
| `/immersive-gate` | Pre-release sign-off for a Level 2+ immersive surface | The business/experience-level front matter around `/aesthetic-gate` — never reimplements its closed loop, only adds `immersive-visual-qa`'s viewport matrix/scroll-state/interaction evidence and `immersive-performance`/`immersive-accessibility`'s checklists into `/aesthetic-gate`'s existing sections, then reports that gate's actual verdict |

Each of the first four opens by asking what it actually needs to know —
the argument a landing page has to win, who uses a dashboard and how
often, which surfaces a SaaS build needs right now — rather than
assuming a default shape. See any file in `commands/` for the exact
requirements interview or orchestration logic.

Note: `/design-gate` is a deliberate rename of the source workflow this
was ported from (which called it "design-review") — this plugin already
has a skill named `34-design-review` that does something unrelated (a
scored visual/UX rubric), so the orchestrator got a distinct name to
avoid confusion between the two.

## Agents

Twelve subagents under `agents/` — a spec writer, three adversarial
design-review critics, four code-review agents, two aesthetic-bar
judges, and two blind reviewers. All twelve are project-agnostic: no
hardcoded repo names, frameworks, or business rules. They discover a
project's own conventions (its `CLAUDE.md`, its actual enums/branches,
its actual `package.json` scripts) rather than assuming any of it.
`/design-gate` and `/review-branch` dispatch their respective agents
together, blind to each other's verdicts; `/aesthetic-gate` dispatches
`design-reviewer`, `genericness-detector`, `apple-judge` and
`awwwards-judge` the same way, so no gate score comes from the author
scoring its own work. Each agent is also callable standalone for a
single perspective.

Not every skill has (or needs) an agent counterpart — subagents earn
their place for *independent, simultaneous* perspectives on one
artifact where blindness to each other's conclusions matters (it
prevents one verdict anchoring the next). Sequential, generative skills
(the Product Intelligence family, `art-director`, `seo`,
`asset-management`) are applied inline by whoever's building instead —
see [CLAUDE.md](CLAUDE.md) §1 for the full routing logic.

| Agent | Reviews | Invoked by |
|---|---|---|
| `architect` | Writes a spec (`docs/spec.md`) from requirements — TDD-ordered, structural changes before behavioral, security considered per feature | Standalone, before implementation starts |
| `architecture-critic` | Whether a change's layer placement, coupling, and API/DTO contracts are *correct* — not whether they match convention | `/design-gate`, phase 0 of `/review-branch` |
| `premise-critic` | Whether the intent a change was handed is itself right, reconstructed independently from the code rather than trusted from the brief | `/design-gate`, phase 0 of `/review-branch` |
| `domain-invariant` | Whether a change preserves the domain's real distinctions (enums, state machines, roles) instead of silently collapsing them | `/design-gate`, phase 0 of `/review-branch` |
| `qa-regression` | Two-lens regression check: was the intended change applied completely, and did it break something it wasn't supposed to touch | `/review-branch` |
| `code-quality` | Security holes, duplication, SEO/asset conventions, and this project's own `CLAUDE.md` conventions; backend-specific checks (guards, N+1, migrations) when relevant | `/review-branch` |
| `ui-ux-reviewer` | Frontend symptom-based review: layout overflow, scroll, navigation/history, the loading/empty/error triad, design-token consistency | `/review-branch` (returns N/A on non-frontend changes) |
| `cross-repo-consistency` | API-contract drift across a backend + client split, if pointed at both repos | `/review-branch` (returns N/A with no counterpart repo) |
| `apple-judge` | Reduction — is every element/screen/step/word actually necessary, could two things become one, does it feel inevitable | `/landing-page`, `/marketing-site`, `/dashboard`, `/saas-product` (every surface), and standalone |
| `awwwards-judge` | Spectacle — a genuine wow-moment, genre-comparison originality, a usability floor spectacle can't excuse (hero-driven surfaces only) | `/landing-page`, `/marketing-site`, `/saas-product` (marketing surface), and standalone |
| `design-reviewer` | `34-design-review`'s ten-category rubric, blind — every score carries OBSERVED / SOURCE-DERIVED / NOT VERIFIED, and an unobserved category is BLOCKED rather than a 9 | `/aesthetic-gate` §25, and standalone |
| `genericness-detector` | `64-ai-aesthetic-detector`, blind — writes its own cold attractor before reading the design, scores the attractor match and the Swappable Design Test before any cluster; a clean cluster score never yields PASS on its own | `/aesthetic-gate` §6, territory selection, and standalone |

The three design-review critics and `cross-repo-consistency` share one
discipline worth calling out: they never edit files (Bash is read-only,
`sed -i` and git-state changes are refused), verify via a disposable
`git worktree` rather than touching your checkout, and every finding
needs a concrete repro scenario or it gets dropped — findings that can't
clear that bar get demoted to `needs intent confirmation` with a stated
decision criterion, not silently dropped or silently kept. Each reports
in whichever language it was invoked in.

## See it in action

A prompt like *"add dark mode to the settings page"* doesn't get treated
as one undifferentiated ask. Per `CLAUDE.md`'s routing table, a
dashboard/internal-tool task pulls in:

```
design-philosophy → design-territories → design-tokens → layout-system →
dashboard-design → data-visualization → component-design →
react-architect/nextjs-architect → accessibility-specialist → design-review
```

and `14-dark-mode` + `05-color-system` layer on for the dark-mode work
specifically. That's the difference between "make it dark" and enforcing
a rule like this one, straight from `05-color-system`'s anti-patterns:

> **Mechanically inverted dark mode.** Light-mode hex values run through
> an automatic invert filter — produces muddy, harsh, or washed-out
> results instead of a deliberately tuned dark palette.

Every skill ends in a scored self-review rubric, so "done" isn't a vibe —
before shipping, this work gets checked against rows like:

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Dark mode quality | Naive inversion, harsh/muddy | Deliberately tuned per token, comfortable to view |

*(from `05-color-system`'s Self-Review Rubric, §11)*

## Non-negotiables

Straight from `CLAUDE.md` §2 — these apply regardless of which skills a
task routes through:

> - **Nothing ships without its review skill.** A component isn't done
>   after it looks right; it needs `accessibility-specialist`. Code
>   isn't done after it works; it needs `code-review`.
> - **Tokens before values.** No raw hex, no raw px spacing, no
>   arbitrary Tailwind value ships without checking `design-tokens`
>   first.
> - **No source → no imagery.** Every imagery role in `design-dna.md`
>   names where it comes from — supplied, generated, code-made — before
>   a surface is built; a placeholder that must exist for now is labeled.
> - **Server Components first**, unless a skill explicitly justifies a
>   client boundary.
> - **Never skip straight to code.** Design-facing work starts at
>   `design-philosophy`, not at the component.
> - **Experience before design system, design system before
>   implementation.** `experience-strategist` (journey, category
>   experience model, section-job map) runs before `design-territories`
>   explores a single visual direction — a distinctive palette on a
>   generic journey hasn't satisfied this rule.
> - **The Product Spec is a contract, not a suggestion.** Once filled
>   out, design/engineering work that contradicts it raises
>   `SPEC CONFLICT` and asks the user, rather than silently redefining
>   scope.
> - **Self-review before handoff.** Every skill's rubric runs before
>   presenting work as finished, not after the user points out the gaps.

## Structure

```
sudo-designer/
├── .claude-plugin/
│   ├── plugin.json          # plugin manifest — 67 skills + 16 commands + 12 agents registered
│   └── marketplace.json     # local marketplace catalog
├── CLAUDE.md                 # global operating rules + Product Thinking orchestration layer (§0) + skill routing table
├── README.md                 # this file
├── commands/                 # 16 guided slash commands
│   ├── experience-design.md  # Product Thinking orchestration layer, standalone or as Phase 0
│   ├── landing-page.md
│   ├── marketing-site.md
│   ├── dashboard.md
│   ├── saas-product.md
│   ├── design-gate.md        # orchestrates the 3 design-review agents
│   ├── review-branch.md      # orchestrates all 4 code-review agents into one pipeline
│   ├── aesthetic-gate.md     # 31-section pre-release launch gate (product → award-caliber review)
│   ├── case-study.md         # parallelizes website-case-study's Phase 3 lenses
│   ├── reimagine.md          # parallelizes reimagine's 5-lens diagnosis phase
│   ├── improve-animations.md # audits motion code, writes executable fix plans to plans/
│   ├── immersive-site.md     # selects Immersion Level 0-5, routes conditionally
│   ├── immersive-gate.md     # Level 2+ front matter around /aesthetic-gate, not a second gate
│   ├── reference-build.md    # brief that names reference sites — study, synthesize, hand off
│   ├── inspiration-add.md    # ingest URLs/screenshots into the persistent inspiration library
│   └── inspiration-search.md # retrieve relevant references → inspiration-brief.md
├── agents/                   # 12 subagents (spec writer + design/code review + aesthetic judges + blind reviewers)
│   ├── architect.md
│   ├── architecture-critic.md
│   ├── premise-critic.md
│   ├── domain-invariant.md
│   ├── qa-regression.md
│   ├── code-quality.md
│   ├── ui-ux-reviewer.md
│   ├── cross-repo-consistency.md
│   ├── apple-judge.md
│   ├── awwwards-judge.md
│   ├── design-reviewer.md    # 34-design-review, dispatched blind — never the author's own score
│   └── genericness-detector.md # 64-ai-aesthetic-detector, dispatched blind — attractor + swap test first
├── templates/                 # fill-in-the-blank briefs, referenced by skills/commands
│   ├── design-brief-template.md
│   ├── page-brief-template.md
│   ├── component-spec-template.md
│   ├── business-context-template.md
│   ├── product-spec-template.md
│   ├── immersive-experience-spec.md
│   ├── experience-model-template.md
│   ├── design-territories-template.md
│   ├── design-dna-template.md
│   ├── client-narrative-template.md   # optional — paying-client engagements only
│   ├── reference-synthesis-template.md # optional — /reference-build only
│   ├── inspiration-source-template.md  # per-reference: source/observations/implications/preferences
│   ├── inspiration-card-template.md    # the retrieval unit — YAML front-matter schema
│   └── inspiration-brief-template.md   # the per-task consumption contract
├── business/                   # prose reference behind business-context-template.md
│   ├── business-context.md
│   ├── product-invariants.md
│   └── success-metrics.md
├── checklists/                # cross-cutting checklists (span multiple skills)
│   └── award-winning-launch-checklist.md
├── docs/                       # architecture notes for maintainers
│   └── inspiration-library-architecture.md
├── validators/                 # executable deterministic checks (heavier prompts graduate here)
│   ├── token-scan.sh          # runnable counterpart to prompts/token-leak-audit.md, CI-gateable
│   ├── design-dna-gate.sh     # PreToolUse — blocks UI writes with no design-dna.md
│   ├── slop-scan.sh           # PostToolUse — reports generic-aesthetic cluster co-occurrence
│   ├── specificity-scan.sh    # PostToolUse — resolves design-dna.md Evidence Binding citations
│   ├── example-leakage-guard.sh # PostToolUse — flags design decisions copied from this framework's OWN skill examples (CLAUDE.md §8)
│   ├── provenance-scan.sh     # PostToolUse — reports research claims with no [supplied]/[source:]/[assumed] tag
│   ├── asset-sufficiency.sh   # PostToolUse — reports unsourced Image Direction roles and unlabeled placeholders in markup
│   ├── render-capture.sh      # manual — the breakpoint screenshot set /aesthetic-gate §22.1 hands to the blind judges
│   ├── skill-budget.sh        # manual/CI — instruction load per skill and per command chain
│   └── inspiration-index.sh   # build/search/validate the inspiration library index
├── prompts/                   # single-shot spot-check prompts (lighter than commands/)
│   ├── grayscale-hierarchy-test.md
│   ├── awwwards-critique.md
│   ├── token-leak-audit.md
│   ├── accessibility-quick-check.md
│   └── color-ramp-generator.md
├── tests/                     # plugin benchmark suite — repeated/varied runs, not unit tests
│   ├── README.md              # how to run a benchmark pass (fresh session per run)
│   ├── expected-behaviors.md  # PASS/FAIL rubric per test
│   ├── benchmark-prompts/     # 10 prompts: zero-context, product-type variation,
│   │                          #   gradients-allowed, inspiration on/off, repetition, blind-swap
│   └── logs/                  # dated run logs — tracks convergence rate over time
├── references/                 # condensed notes on external authorities
│   ├── refactoring-ui.md
│   ├── apple-hig.md
│   ├── material3.md
│   ├── nng.md
│   ├── anti-patterns.md      # cross-cutting index of all 67 skills' §8 sections
│   ├── inspiration/          # the inspiration library — bundled seed tier (also: ~/.claude/sudo-designer/inspiration/)
│   │   ├── _index/           #   taxonomy.md (controlled vocab) + built index.json / tags.json
│   │   └── <source-slug>/
│   │       ├── source.md · observations.md · implications.md · preferences.md
│   │       ├── card.md       #   the retrieval unit (YAML front-matter → index)
│   │       ├── screenshots/  #   captured or uploaded — the durable evidence
│   │       └── analysis.md   #   only when studied with --deep / website-case-study
│   └── knowledge/            # imported third-party craft knowledge (MIT) — ADVISORY
│       ├── README.md         #   the patterns/ vs knowledge/ distinction
│       ├── ATTRIBUTION.md    #   sources, licenses, and what was deliberately NOT imported
│       ├── ux/               #   119 issue-keyed UX defects, severity-ranked
│       ├── charts/           #   25 data shapes → chart type + When-NOT-to-Use + a11y fallback
│       ├── icons/            #   105 icons keyed on semantic role, not visual style
│       ├── stacks/           #   22 frameworks, raw CSV (incl. SwiftUI, Flutter, Compose, Three.js)
│       └── fonts/            #   1934 Google Fonts families + resolved per-family licenses
├── patterns/                  # accumulating library, populated by website-case-study + inspiration-add
│   ├── hero/
│   ├── navigation/
│   ├── footer/
│   ├── pricing/
│   ├── dashboard/
│   ├── forms/
│   ├── onboarding/
│   ├── empty-states/
│   ├── motion/
│   ├── search/
│   ├── buttons/               # component-level, sourced from real shipped code
│   ├── layout/                # cross-section composition techniques
│   ├── commerce/              # product cards, catalog rows, promo treatments
│   ├── backgrounds/           # canvas/WebGL architecture + the still layer behind it
│   ├── conversion/            # framing, objection handling, proof placement, CTA anatomy
│   ├── storytelling/          # narrative structure across a page or a scroll
│   └── tokens/                # how a token layer is authored — naming, storage, theme pairing
└── skills/                   # all 67 skills, each with SKILL.md
    ├── 01-design-philosophy/
    ├── 02-design-tokens/
    ├── ...
    ├── 39-website-case-study/
    ├── 40-apple-judge/
    ├── 41-product-strategist/
    ├── 42-ux-researcher/
    ├── 43-information-architect/
    ├── 44-product-psychology/
    ├── 45-art-director/
    ├── 46-seo/
    ├── 47-content-research/
    ├── 48-asset-management/
    ├── 49-reimagine/
    ├── 50-motion-craft/
    ├── 51-motion-implementation/
    ├── 52-motion-vocabulary/
    ├── 53-apple-fluid-motion/
    ├── 54-motion-opportunity-audit/
    ├── 55-frontend-library-picks/
    ├── 56-variant-prototyping/
    ├── 57-immersive-experience/
    ├── 58-webgl-3d/
    ├── 59-immersive-performance/
    ├── 60-immersive-accessibility/
    ├── 61-localization-stress-test/
    ├── 62-immersive-visual-qa/
    ├── 63-design-territories/
    ├── 64-ai-aesthetic-detector/
    ├── 65-experience-strategist/
    ├── 66-cinematic-scroll-experience/
    └── 67-markup-defect-sweep/
```

- **`templates/`** — fill-in-the-blank briefs, not code scaffolding.
  Each traces its fields directly to a skill's own checklist/decision
  trees (e.g. `design-brief-template.md` is `01-design-philosophy` §10
  turned into a document you actually fill out and keep with the
  project, referenced during review). `business-context-template.md`
  and `product-spec-template.md` are the pair the Product Intelligence
  chain produces (`CLAUDE.md` §1.2) — once filled out, they're a
  contract: downstream design/engineering work that contradicts them
  raises `SPEC CONFLICT` and asks the user instead of quietly
  redefining scope. `immersive-experience-spec.md` is the same
  contract, specialized for `57-immersive-experience` Level 2+ work —
  filled out after, not instead of, the two above.
  `experience-model-template.md` is `65-experience-strategist`'s
  artifact — the journey, category experience model, and section-job
  map — filled out *before* `design-territories-template.md` and
  `design-dna-template.md`, `63-design-territories`' pair: the
  exploration record (every territory generated, scored, and either
  selected or rejected) and
  the binding Design DNA contract downstream design/motion work is
  checked against, the same bindingness pattern one layer down from
  `product-spec.md`. `reference-synthesis-template.md` is
  `/reference-build`'s artifact — aggregates N `website-case-study`
  reports into a Category Default Analysis input and a pre-authorized,
  Level-3-only citation pool for `design-dna.md`'s Evidence Binding
  table; advisory (tier 3, `CLAUDE.md` §7), never binding the way
  `design-dna.md` itself is. `brand-rules-template.md` condenses a
  finished DNA and its tokens into a one-screen digest for another AI
  tool or a team. It is derived and never edited on its own: when it
  disagrees with the DNA, the DNA wins and the digest is regenerated.
- **`checklists/60-second-slop-check.md`** — the one check written for
  a person, not an agent: cover the logo, then six things to look for,
  each mapped to the `64` cluster that decides it. A hit means "run the
  real review". A clean pass is not a PASS.
- **`business/`** — prose reference behind
  `business-context-template.md`'s fields (`CLAUDE.md` §1.3), the same
  relationship `references/` has to the skills it supports. Fill out
  the template; use these when a field (an invariant, a success
  metric) is hard to answer well.
- **`checklists/award-winning-launch-checklist.md`** — the master gate,
  synthesizing the hard bars from all 67 skills (tokens → hierarchy →
  accessibility → code review → performance → the scored design-review
  rubric → the award-caliber bar for hero surfaces → final sign-off)
  into one sequence, so nothing gets skipped under deadline pressure.
  This is the single most direct answer to "is this actually
  award-winning" — see [See it in action](#see-it-in-action) below for
  how it composes with the rest of the plugin.
- **`validators/`** — where a deterministic check graduates from a
  prompt into an actual executable once it's worth CI-gating.
  `token-scan.sh` is the pilot: the same three greps
  `prompts/token-leak-audit.md` describes, runnable directly
  (`validators/token-scan.sh [target-dir]`), exiting non-zero on any
  leak. The judgment layer (should-fix vs. propose-a-new-token per hit)
  stays in the prompt — the script only automates the deterministic
  part. `render-capture.sh` and `asset-sufficiency.sh` are the newest:
  the first produces the breakpoint screenshot set `/aesthetic-gate`
  §22.1 hands to the dispatched judges, with a manifest of what each
  capture is and is not evidence for; the second holds a build to
  `design-dna.md`'s Imagery Sources table — a decided image with no
  origin, or a placeholder shipped unlabeled, is reported on write.
  `output-ledger.sh` records each `design-dna.md`'s Surface Fingerprint
  and returns what the framework already produced for the same brief,
  product or category, so a run can see the convergence it cannot
  observe alone. `font-query.sh` names the filter term that decided a
  font lookup leaving three or fewer families.
- **`prompts/`** — short, single-shot prompts for a quick spot-check
  mid-build (grayscale/hierarchy test, a fast Awwwards-style critique,
  a token-leak grep audit, an accessibility pass, an HSL ramp
  generator) — lighter-weight than the full guided `commands/` or a
  complete skill application, for when you just need one quick check.
  `master-immersive.md` is the one exception in kind, not just
  content — a compressed, single-message kickoff for the whole
  `CLAUDE.md` §0 marketing-facing pipeline (Product Intelligence check
  → utility gate → Experience Design → Design Territories/DNA → Design
  System → motion craft → `64-ai-aesthetic-detector` →
  `/aesthetic-gate`), for starting a bespoke immersive build without
  stepping through `/experience-design` interactively — it still runs
  every gate in that chain, including refusing to proceed past §0.1's
  gate on a utility surface, so it's a shortcut to the pipeline, never
  around it.
- **`references/`** — condensed notes on external authorities cited by
  several skills: `refactoring-ui.md`, `apple-hig.md`, `material3.md`,
  and `nng.md` (Nielsen Norman Group) are all populated.
  `anti-patterns.md` is different in kind — a cross-cutting index of
  every skill's own §8 Anti-patterns section, organized by category
  (decoration, layout, motion, trust, accessibility, ...) instead of by
  skill, for a fast last-pass check. `references/inspiration/` is a
  third kind again — the original, uninterpreted reference material
  (a screenshot, a site, a provided asset) that a `39-website-case-
  study` run studied, one subdirectory per reference, kept separate
  from the *interpreted* output in `patterns/` (§5 of the skill's own
  process: reference → observation → principle → pattern). It is also
  the **bundled seed tier** of the inspiration library
  (`/inspiration-add`, `/inspiration-search`,
  `docs/inspiration-library-architecture.md`): the same directory shape,
  now with a `card.md` retrieval unit per source, an `_index/` with the
  controlled tag taxonomy and the built query index, and two further
  tiers a query merges in — the persistent user library at
  `~/.claude/sudo-designer/inspiration/` and an optional per-project
  `inspiration/`. Per-dimension preferences (`like`/`dislike`/
  `use-only`/`ignore`) recorded at ingest are enforced by the index, so
  a reference the user only likes one aspect of cannot influence any
  other; retrieval returns only task-relevant sources and writes
  `inspiration-brief.md`, whose Approved Principles are the only
  reference-derived citations `design-dna.md`'s Evidence Binding table
  may use.
  `references/knowledge/` is a fourth kind — imported third-party craft
  knowledge from `ui-ux-pro-max` (MIT), held **advisory and
  subordinate** at tier 5 of CLAUDE.md §7's Knowledge Layer Priority.
  It records what is generally known about a *problem* (119 UX defects,
  25 data-shape→chart mappings, a 105-icon semantic-role taxonomy, 22
  frameworks' implementation guidelines, 1934 Google Fonts families
  with resolved licenses) and never what a given product should look
  like. It enters at Implementation and review, never at art direction,
  and `validators/specificity-scan.sh` rejects it as evidence for a
  visual decision. The source plugin's product-category-keyed
  tables — `products.csv`, `colors.csv`, `ui-reasoning.csv`,
  `styles.csv` — were deliberately not imported, for the reason
  recorded in `ATTRIBUTION.md`: they answer "what should this look
  like" from the genre alone, which is the failure CLAUDE.md §2 opens
  by prohibiting.
- **`patterns/`** — an accumulating pattern library, not seeded with
  invented examples. `39-website-case-study` writes every pattern it
  extracts here (in addition to that run's report), so real research
  compounds across sessions instead of starting from zero each time.
  `/inspiration-add` writes here too. Seventeen categories (hero,
  navigation, footer, pricing, dashboard, forms, onboarding,
  empty-states, motion, search, buttons, layout, commerce, backgrounds,
  conversion, storytelling, tokens), each with a `README.md` explaining
  what belongs there and cross-referencing the skill that governs it.
  Two of those READMEs carry an exclusion the directory enforces:
  `conversion/` refuses fabricated urgency and fabricated price anchors,
  and `tokens/` refuses files that end in a recommended palette.

## The 67 skills

Numbered by the order they were added to the plugin, not by consultation
order — the phase groupings below (and `CLAUDE.md`'s routing table) are
the actual order to consult them in. Product Intelligence, for instance,
runs *before* Foundation despite being numbered `41`–`44` and `47`.

### Product Intelligence — the pre-design layer, before any pixel
41. **Product Strategist** — one-sentence positioning, primary CTA, success metrics, decided before design starts
42. **UX Researcher** — real pain points and JTBD framing, not an assumed persona
43. **Information Architect** — sitemap and content grouping decided before navigation
44. **Product Psychology** — cognitive load and conversion psychology as one lens, always with a stated mechanism
47. **Content Research** — what to write about and why, grounded in a real question, before copywriting executes
65. **Experience Strategist** — the orchestration-layer skill (`CLAUDE.md` §0): turns positioning/audience/goal into a user journey, a category-aware experience model (SaaS/landing page/agency/portfolio/creative studio/product launch, adapted not templated), and a section-by-section job map — before `design-territories` explores a single visual direction; also owns the marketing-vs-utility gate that decides whether the immersive quality bar applies at all

For a brand-new product, this chain culminates in three documents, not
just conversation output — `templates/business-context-template.md`
(goals, constraints, invariants, and the economic mechanism behind the
primary goal), `templates/product-spec-template.md` (frozen scope,
page/flow inventory), and `templates/experience-model-template.md`
(journey, category experience model, section-job map —
`65-experience-strategist`'s output, and what `design-territories.md`
is checked against). See `CLAUDE.md` §0 and §1.2. For engagements with
a paying external client, `templates/client-narrative-template.md`
packages those same decisions into a client-readable recap — optional,
and never a second source of truth for them.

### Foundation — the taste and token layer everything else builds on
1. **Design Philosophy** — the mindset/taste filter all downstream design passes through
2. **Design Tokens** — the closed set of color, type, spacing, radius, shadow, motion values
3. **Layout System** — grid, whitespace, asymmetry, attention flow
4. **Typography** — hierarchy from weight/color/spacing, not size alone
5. **Color System** — systematic ramps, state colors, dark-mode tuning
6. **Spacing System** — inset/stack/section spacing roles and rhythm
7. **Iconography** — one icon language, label-unless-universal
8. **Visual Hierarchy** — the synthesis diagnostic (squint test, five-second test)
45. **Art Director** — mood, photography/illustration direction, depth and materiality, beyond token values
63. **Design Territories** — generates ≥3 genuinely divergent visual directions (not palette swaps of one) capable of carrying the journey `65-experience-strategist` defined, critiques and scores each against the product, and produces the binding `design-dna.md` contract — the stage that stops "premium" from defaulting to dark/gradient/glass; runs between Experience Strategist and Art Director/Design Tokens

### Design — applying the foundation to real surfaces
9. **Component Design** — the six required properties every component needs
10. **Dashboard Design** — density and scanability for expert repeat users
11. **Landing Page Design** — argument-driven structure, not template defaults
12. **Mobile Design** — touch targets, thumb reach, content prioritization
13. **Responsive Design** — breakpoints as content decisions, structural reflow
14. **Dark Mode** — token remap, elevation via lightness, no pure black
15. **Data Visualization** — chart type follows the question, not novelty
16. **Empty States** — first-use / zero-results / cleared, each designed distinctly
17. **Forms** — field-necessity audits, validation timing, actionable errors
18. **Copywriting** — clarity over cleverness, one voice, contextual tone
56. **Variant Prototyping** — build several genuinely different, fully-working versions of one UI piece behind a fixed visual picker, judged live instead of debated in the abstract; explicit-invocation only

### Motion — movement with a reason
19. **Motion Principles** — every animation answers a "why"
20. **Framer Motion** — variants, AnimatePresence, compositor-only properties
21. **GSAP** — timelines, ScrollTrigger, React-safe scoping
22. **Scroll Storytelling** — mandatory Scroll Storyboard, Narrative Payload, and Asset Sufficiency Check before implementation; narrative budget, trigger-once vs. scroll-scrubbed
23. **Microinteractions** — trigger/rules/feedback/loop for high-frequency moments
50. **Motion Craft** — the implementation-level layer beneath Motion Principles: exact duration/easing/spring values, transform-origin, clip-path techniques, gesture physics
51. **Motion Implementation** — the construction skill that actually writes the animation: a strict build sequence (should this animate → purpose → cheapest tool → ingredients → exit) plus a ready-recipe library for the most common cases
52. **Motion Vocabulary** — reverse-lookup glossary turning a vague description ("the bouncy thing when a popover opens") into its exact term (Pop in), for naming an effect rather than designing or building one
53. **Apple Fluid Motion** — gesture-driven spring physics (interruptibility, velocity handoff, momentum projection, rubber-banding) for drag/swipe/sheet UI, plus the translucent-materials system that goes with it
54. **Motion Opportunity Audit** — read-only sweep for missing (or excessive) animation, gating every candidate against the frequency/purpose/speed/function test and reporting rejected candidates with equal rigor to survivors
57. **Immersive Experience** — selects an explicit Immersion Level (0-5) before any cinematic/scroll-driven/spatial/3D work starts, never defaults to Level 5, routes conditionally to the skills below instead of activating all of them
58. **WebGL / 3D** — real Three.js/R3F scenes (camera, lighting, materials, particles), scoped by a Medium Ladder so CSS/SVG/Canvas2D get tried first; mandatory GPU budget and graceful-degradation fallback
66. **Cinematic Scroll Experience** — the production layer for scroll-scrubbed camera chains: the frame-conditioning seam law that makes chained clips join invisibly, the camera-architecture decision, a capability contract that qualifies any generation backend by probe rather than naming a vendor, the native-portrait-over-crop rule for phones, and the runtime behaviors (blob seeking, seek coalescing, poster-until-paint) that keep a scrub from freezing; gated so that answering "no, use discrete reveals" is the expected outcome, and never entered before the storyboard and `design-dna.md` exist

### Engineering — building it right
24. **Staff Frontend Engineer** — architecture, derived state, effects-synchronize
25. **Next.js Architect** — Server/Client boundaries, rendering modes
26. **React Architect** — state placement, hook design, composition patterns
27. **TypeScript Expert** — discriminated unions, no `any`, strict mode
28. **Tailwind Expert** — no arbitrary values, cva for variants, semantic utilities
29. **Performance Engineer** — Core Web Vitals, measure-before-optimizing
30. **Accessibility Specialist** — WCAG AA as the floor, checked throughout
31. **Security Review** — never trust the client, validate at every boundary
32. **Testing** — behavior over implementation, the testing pyramid
46. **SEO** — crawlability as a prerequisite, metadata specific per page, never a post-launch pass
48. **Asset Management** — naming conventions, an automated optimization pipeline, licensing tracked
55. **Frontend Library Picks** — a curated, opinionated pick per common task (toasts, OTP inputs, charts, drag and drop, state, styling); explicit-invocation only, the one skill in this plugin that doesn't auto-trigger
59. **Immersive Performance** — extends performance-engineer/performance-audit's measure-don't-assume discipline to animation frame rate, WebGL frame budget, and device-adaptive quality scaling
60. **Immersive Accessibility** — the specific risks immersive interaction adds beyond the WCAG baseline: scroll-hijack escape routes, custom-cursor affordances, spatial/3D screen-reader equivalents, vestibular-safety limits
61. **Localization Stress Test** — real (or pseudo-localized) rendered content, RTL verified per-element against a mirror line, never "does this support RTL" answered from the code

### Review — the mandatory gates before anything ships
33. **Awwwards Judge** — the subjective spectacle bar for hero surfaces, now scoring Spatiality on 3D/WebGL surfaces
34. **Design Review** — the scored, 10-category correctness gate
35. **Code Review** — the scored engineering gate (architecture/types/security/a11y)
36. **Product Review** — does this actually solve the problem, calibrated to reversibility
37. **UX Review** — end-to-end flow usability, not just per-screen design
38. **Performance Audit** — measured Core Web Vitals and bundle budgets, pass/fail
40. **Apple Judge** — a third, distinct bar: reduction, not correctness or spectacle
62. **Immersive Visual QA** — the viewport matrix, scroll-state, and interaction-sequence evidence `/aesthetic-gate` §22 requires for immersive surfaces specifically, plus a floor-and-ceiling experience score no aesthetic dimension can buy back a usability/accessibility/performance failure on
64. **AI Aesthetic Detector** — scores generic-AI-aesthetic pattern *combinations* (never single elements in isolation) against the selected territory before build and the shipped surface after; a genericness verdict routes back to Design Territories for a substantially different direction, never a surface-value patch on the same one
67. **Markup Defect Sweep** — the build-layer verification pass between a design decision and the markup emitted for it: heading measure collapse computed as arithmetic against the role the composition gave the heading (not a fixed line-count law), grid dead cells resolved by area conservation, interactive labels swept across every surface and state they render on, horizontal overflow isolated to the offending element rather than clipped at the page root, affordance gaps located and routed instead of filled with invented motion, chrome labels removal-tested, spacing rhythm checked as a ratio, unlabeled placeholders surfaced — every finding carrying a measurement and routed to the skill that owns it; it selects no typeface, composition, palette, section order or animation library, and a clean sweep is not a passed review

### Research — standalone, independent of build order
39. **Website Case Study** — reverse-engineers any third-party site into reusable design/engineering lessons, applying this plugin's own skills (typography, color, motion, accessibility, awwwards-judge) outward instead of re-deriving them
49. **Reimagine** — diagnoses a product you already own with this plugin's own review skills, triages every surface Keep/Rebuild/Remove, and routes rebuilds through the full normal chain instead of a reskin

## How every skill is written

Every `SKILL.md` follows the same spine:

1. Purpose
2. Philosophy
3. Mental Models
4. Principles
5. Rules
6. Decision Trees
7. Best Practices
8. Anti-patterns
9. Examples (where most illustrative)
10. Checklists
11. Self-Review Rubric
12. References

Each skill also names its dependencies and what it feeds into, so the
routing in `CLAUDE.md` reflects a real dependency graph, not a flat list.

## Author

Built and maintained by [Fardin Omor Afnan](https://github.com/FardinOA).
