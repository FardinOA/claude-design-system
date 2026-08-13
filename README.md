# sudo-designer

![skills](https://img.shields.io/badge/skills-62-6366f1)
![status](https://img.shields.io/badge/status-complete-22c55e)
![claude code](https://img.shields.io/badge/claude%20code-plugin-111827)

> Elevated privileges for design taste.

A production-grade Claude Code plugin: 62 skills, each a standalone
internal-handbook-style document that encodes the mindset, rules, and
review bar of a real specialist — a Design Director, a Staff Frontend
Engineer, a Motion Director, an Awwwards jury member. Not prompts —
philosophy, principles, hard rules, decision trees, anti-patterns,
checklists, and a scored self-review rubric for every one of them.

Drop this into any Claude Code project so Claude behaves like a
coordinated team of specialists instead of a single generalist
assistant.

## At a glance

| Phase | Skills | Answers |
|---|---|---|
| **Product Intelligence** | 5 | What are we building, for whom, and why would they care — before any pixel? |
| **Foundation** | 9 | What are the tokens and visual mood, and what's the taste filter everything else passes through? |
| **Design** | 11 | How does that foundation become a real screen — dashboard, landing page, form, empty state? |
| **Motion** | 12 | Does this animation earn its place, and how is it actually implemented? |
| **Engineering** | 15 | Is the code itself correct — architecture, types, performance, security, accessibility, SEO, assets, localization? |
| **Review** | 8 | Is this actually done, by whose bar, and could it be simpler? |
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

Twelve guided slash commands. The first four are requirements
interviews that route through a skill chain; the rest orchestrate
parallel agents or lenses into review/diagnosis pipelines, or (for the
two immersive-specific commands) compose with the first four and
`/aesthetic-gate` rather than duplicating them. None of them writes a
line of code (or a review verdict) until their interview/gate is
answered — the one exception is `/improve-animations`' optional
`execute` step, which writes to an isolated worktree, never the
checkout under review.

The first four don't each carry their own review logic — they all end
by handing off to `/aesthetic-gate`, the one closed loop: implement →
browser verification → parallel review → reconcile findings → fix →
browser verification again → re-review → sign-off. One command owns
that loop instead of four slightly-drifted copies of it.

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
| `/landing-page` | A single conversion-driven page | `(product-strategist → ux-researcher → information-architect) → design-philosophy → art-director → design-tokens → layout-system → landing-page-design → scroll-storytelling (if scroll drives a narrative) → typography → color-system → component-design → copywriting → asset-management → staff-frontend-engineer → accessibility-specialist → seo → performance-engineer` → `/aesthetic-gate` (implement → browser-verify → storytelling check → parallel review → reconcile → fix → browser-verify again → re-review → sign-off) |
| `/marketing-site` | A multi-page site (home, pricing, about, blog, …) | Same chain as above, applied per page, register/tokens decided once site-wide → `/aesthetic-gate` per page (full Award-Caliber Review on Home + highest-intent page, `apple-judge`-only reduction pass elsewhere) → `ux-review` once across the cross-page path |
| `/dashboard` | An internal tool, admin panel, or analytics view | `design-philosophy → design-tokens → layout-system → dashboard-design → data-visualization → component-design → react-architect/nextjs-architect → accessibility-specialist → performance-engineer` → `/aesthetic-gate` (`awwwards-judge` resolves `N/A` — not hero-driven) |
| `/saas-product` | A full product: marketing + app + auth + billing | Scopes which surfaces are needed first, then composes the chains above per surface, each ending in its own `/aesthetic-gate` run, with `security-review` mandatory on any auth/billing surface and `ux-review` once across the cross-surface journey |
| `/design-gate` | Is the underlying premise of a change correct — before implementation review | Dispatches `premise-critic` + `domain-invariant` + `architecture-critic` in parallel, reaches a consensus verdict (`broken`/`needs-refinement`/`sound`), hard-stops on `broken` |
| `/review-branch` | Full branch review before opening a PR | Runs `/design-gate` as phase 0 (hard stop if the premise is broken), then dispatches `qa-regression` + `ui-ux-reviewer` + `cross-repo-consistency` + `code-quality` in parallel, reconciles one consensus list, applies approved fixes sequentially, verifies by actually running tests |
| `/aesthetic-gate` | Full pre-release sign-off on any production surface, after `design-review` | Runs the 31-section launch gate — product correctness, navigation/footer decisions, section-by-section justification, anti-generic/anti-template checks, copy-integrity checks, component/hierarchy/typography/color/layout/motion/responsive/accessibility/engineering/security/performance/conversion/SEO checks, browser + interaction verification, a storytelling surface check (scroll-driven pages: Scroll Frame Test, Boredom Test, narrative density), award-caliber review (dispatching `apple-judge` + `awwwards-judge` in parallel, blind to each other), `design-review`, `ux-review`, and multi-judge reconciliation — each scored `PASS`/`FAIL`/`BLOCKED`/`N/A` with required evidence, iterated until every blocking gate clears |
| `/case-study` | A large/complex site, for `website-case-study` | Runs Phase 1/2 once, then parallelizes Phase 3's independent lenses (visual, motion, technical, narrative/psychology) across agents instead of one long serial pass |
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

Ten subagents under `agents/` — a spec writer, three adversarial
design-review critics, four code-review agents, and two aesthetic-bar
judges. All ten are project-agnostic: no hardcoded repo names,
frameworks, or business rules. They discover a project's own
conventions (its `CLAUDE.md`, its actual enums/branches, its actual
`package.json` scripts) rather than assuming any of it. `/design-gate`
and `/review-branch` dispatch their respective agents together, blind
to each other's verdicts; `apple-judge` and `awwwards-judge` are
invoked standalone or inline by the design-facing commands instead.
Each agent is also callable standalone for a single perspective.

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
design-philosophy → design-tokens → layout-system → dashboard-design →
data-visualization → component-design → react-architect/nextjs-architect →
accessibility-specialist → design-review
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
> - **Server Components first**, unless a skill explicitly justifies a
>   client boundary.
> - **Never skip straight to code.** Design-facing work starts at
>   `design-philosophy`, not at the component.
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
│   ├── plugin.json          # plugin manifest — 62 skills + 12 commands + 10 agents registered
│   └── marketplace.json     # local marketplace catalog
├── CLAUDE.md                 # global operating rules + skill routing table
├── README.md                 # this file
├── commands/                 # 12 guided slash commands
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
│   └── immersive-gate.md     # Level 2+ front matter around /aesthetic-gate, not a second gate
├── agents/                   # 10 subagents (spec writer + design/code review + aesthetic judges)
│   ├── architect.md
│   ├── architecture-critic.md
│   ├── premise-critic.md
│   ├── domain-invariant.md
│   ├── qa-regression.md
│   ├── code-quality.md
│   ├── ui-ux-reviewer.md
│   ├── cross-repo-consistency.md
│   ├── apple-judge.md
│   └── awwwards-judge.md
├── templates/                 # fill-in-the-blank briefs, referenced by skills/commands
│   ├── design-brief-template.md
│   ├── page-brief-template.md
│   ├── component-spec-template.md
│   ├── business-context-template.md
│   ├── product-spec-template.md
│   └── immersive-experience-spec.md
├── business/                   # prose reference behind business-context-template.md
│   ├── business-context.md
│   ├── product-invariants.md
│   └── success-metrics.md
├── checklists/                # cross-cutting checklists (span multiple skills)
│   └── award-winning-launch-checklist.md
├── validators/                 # executable deterministic checks (heavier prompts graduate here)
│   └── token-scan.sh          # runnable counterpart to prompts/token-leak-audit.md, CI-gateable
├── prompts/                   # single-shot spot-check prompts (lighter than commands/)
│   ├── grayscale-hierarchy-test.md
│   ├── awwwards-critique.md
│   ├── token-leak-audit.md
│   ├── accessibility-quick-check.md
│   └── color-ramp-generator.md
├── references/                 # condensed notes on external authorities
│   ├── refactoring-ui.md
│   ├── apple-hig.md
│   ├── material3.md
│   ├── nng.md
│   ├── anti-patterns.md      # cross-cutting index of all 62 skills' §8 sections
│   └── inspiration/          # raw references studied by website-case-study
│       └── <reference-name>/
│           ├── reference.md  # (or the source asset itself, when saveable)
│           └── analysis.md
├── patterns/                  # accumulating library, populated by website-case-study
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
│   └── commerce/              # product cards, catalog rows, promo treatments
└── skills/                   # all 62 skills, each with SKILL.md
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
    └── 62-immersive-visual-qa/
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
- **`business/`** — prose reference behind
  `business-context-template.md`'s fields (`CLAUDE.md` §1.3), the same
  relationship `references/` has to the skills it supports. Fill out
  the template; use these when a field (an invariant, a success
  metric) is hard to answer well.
- **`checklists/award-winning-launch-checklist.md`** — the master gate,
  synthesizing the hard bars from all 62 skills (tokens → hierarchy →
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
  part.
- **`prompts/`** — short, single-shot prompts for a quick spot-check
  mid-build (grayscale/hierarchy test, a fast Awwwards-style critique,
  a token-leak grep audit, an accessibility pass, an HSL ramp
  generator) — lighter-weight than the full guided `commands/` or a
  complete skill application, for when you just need one quick check.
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
  process: reference → observation → principle → pattern).
- **`patterns/`** — an accumulating pattern library, not seeded with
  invented examples. `39-website-case-study` writes every pattern it
  extracts here (in addition to that run's report), so real research
  compounds across sessions instead of starting from zero each time.
  Thirteen categories (hero, navigation, footer, pricing, dashboard,
  forms, onboarding, empty-states, motion, search, buttons, layout,
  commerce), each with a `README.md` explaining what belongs there and
  cross-referencing the skill that governs it.

## The 62 skills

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

For a brand-new product, this chain culminates in two documents, not
just conversation output — `templates/business-context-template.md`
(goals, constraints, invariants) and `templates/product-spec-template.md`
(frozen scope, page/flow inventory). See `CLAUDE.md` §1.2.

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
