# Architecture & Rationale

This file holds the *why* behind `CLAUDE.md`'s rules. `CLAUDE.md` is the
operating layer — loaded every session, every turn, and therefore kept to
rules a run can be held to. This file is the reference layer: read it when
a rule's intent is unclear, when extending the framework, or when deciding
whether a proposed change contradicts something discovered by measurement.

Nothing here is optional reading for correctness. Everything here is
optional reading for *compliance* — the rules in `CLAUDE.md` stand on their
own; these are the arguments that produced them.

---

## §0 — Why Product Thinking sits above routing

`CLAUDE.md` §1's routing table answers "which skill chain for which task
shape." It cannot answer a prior question: **what experience is this task
actually asking for.**

The operating question is never "how do I generate this." It is: what is
the best possible product experience for this business, this audience, and
this goal — and what is the best way to communicate it? Only once that is
answered does "what design system expresses it" get asked, and only last
does "how is it implemented."

Left to itself, a generation pass inverts that order, because
implementation is the most concrete part of the request and concreteness
attracts attention. §0's node sequence is the structural fix: it is not
another skill in the list, it is the layer every design-facing task passes
through before a chain from §1 is entered.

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
                                 actually traces to)
```

### How §1 is entered

Every routing-table row leading to a marketing-facing surface (landing
page, marketing site, agency/portfolio site, product launch) is entered
**through** `65-experience-strategist`, not directly.
`business-context.md`/`product-spec.md` and `01-design-philosophy`'s
register feed it; it produces `experience-model.md` — the journey, the
category experience model (adapted, never templated), the section-job map,
the hero's shape, the signature-experience candidates. Only then does
`63-design-territories` explore visual territories capable of carrying that
journey, and only then do §1's chains for tokens, layout, and
category-specific UI design apply.

`commands/experience-design.md` runs this front half end to end and is the
Phase 0 that `/landing-page`, `/marketing-site`, `/dashboard` and
`/saas-product` enter through, rather than each re-deriving its own
requirements interview.

### The marketing-vs-utility gate

`65-experience-strategist` §4 asks: is this surface something a visitor
arrives at to be informed/persuaded/moved, or something a user operates
repeatedly to get a task done?

Marketing-facing surfaces get the full node sequence, including the
immersive/story-driven default quality bar. Utility surfaces (dashboards,
admin panels, forms, dense workflows) explicitly do not — they skip the
journey/narrative/hero apparatus and go straight to `10-dashboard-design`,
still through `63-design-territories` for visual identity, since a
dashboard's "premium" answer is real and product-specific, just never
reached through storytelling machinery.

Applying the immersive bar to a settings page is exactly as wrong as
applying flat utility chrome to a product launch. This gate is what
prevents either direction.

### Why two independent critique layers

The DESIGN CRITIC node is deliberately two separate checks, run
independently, because they catch different failures:

- **`65-experience-strategist` §9** — is the *journey* generic? A site can
  have a genuinely original palette and still be understand → trust →
  convert told through a hero, three features, a testimonial wall and a
  pricing table, just painted differently. Fixing the palette does not fix
  it.
- **`64-ai-aesthetic-detector`** — is the *visual pattern combination*
  generic? A site can have a genuinely well-designed journey and still
  reach for the trained-in visual default in execution.

A REJECT from either routes to a **different** layer, per each skill's own
patch-vs-re-imagine tree (`65-experience-strategist` §9.1,
`64-ai-aesthetic-detector` §6.2). An experience-layer failure returns to
Experience Design; a visual-pattern failure returns to Art Direction.
Neither is ever resolved by patching the other layer, and neither is ever
resolved by adjusting a surface value on the same underlying structure.

### Code is the final expression, not the first constraint

Implementation constraints are real and get consulted during
Implementation. They do not get to shrink what the experience is allowed to
be before Experience Design has run. A real constraint discovered later
that contradicts `experience-model.md` or `design-dna.md` is a conflict to
raise explicitly (the `DESIGN DNA CONFLICT` shape), not a silent scope
reduction.

### The compressed kickoff

`prompts/master-immersive.md` is a single-message version of this chain for
kicking off a bespoke marketing build without stepping through
`/experience-design`'s phases. It is a shortcut *to* invoking the pipeline,
never a shortcut *around* it — it still opens by confirming
`business-context.md`/`product-spec.md`, still runs the marketing-vs-utility
gate first, and still routes any REJECT back through
`63-design-territories` or `65-experience-strategist`.

`prompts/studio-agency-brief.md` is its counterpart from the other
direction, and the two are complementary rather than alternatives:
`master-immersive.md` is a *directive* prompt telling the model how to
behave; the brief is the *evidence* it gets held to. Since Evidence Binding
requires every visual decision to cite an input predating it, whatever a
kickoff message carries becomes the citable pool — so a build opened with
directives but no product facts is unbound from its first decision, however
strict the directives were.

---

## §1.1 — Why scroll storytelling is routed, not optional

`22-scroll-storytelling` was originally in neither routing row, so motion
could be implemented while never being forced to answer "what is the story
being told during this scroll distance?" That is how a scroll experience
ends up as *beautiful section → whitespace → next text → whitespace*
instead of an actual sequence with visual states that transform.

It runs *before* `19-motion-principles`' animation-by-animation rules and
before implementation, producing a Scroll Storyboard (skill §7) that
`framer-motion`/`gsap` implement against — not the other way around.

If the page also uses visual metaphor, imagery, or illustration to carry
the sequence, `45-art-director` is mandatory alongside it, for the same
reason: motion requirements can be technically satisfied with
text-fade/image-fade/text-slide without ever becoming visual storytelling
(water → fish → net → boat → ice → crate → route → home, not fade-in →
fade-in → fade-in).

**Narrative density, not section count.** When a brief asks for "a lot of
sections" or "a rich experience," that is an instruction about narrative
density, not an instruction to enumerate more sections. A single story with
real transformation at every interval is the correct reading, per
`22-scroll-storytelling` §7's Section Purpose Density rule and
`11-landing-page-design`'s Scope Challenge. Do not interpret "more" as
"more sections" when the actual gap is "more story."

---

## §1.2 — Why the Product Spec is a contract

The Product Intelligence chain produces real decisions — a positioning
sentence, a persona, a sitemap — but as prose scattered across a
conversation, those decisions are easy for later work to misremember,
narrow, or quietly reinterpret. `templates/business-context-template.md`
and `templates/product-spec-template.md` turn that output into an artifact.

Once both exist they are binding, not reference material. A downstream
skill discovering a contradiction does not pick a side and continue — it
raises `SPEC CONFLICT` per `product-spec-template.md` §5: state the
contradiction, state both positions, ask the user. The resolution is
appended to the Amendment Log (§6); the spec is never silently rewritten to
match whatever got built.

**Economic mechanism, not just a metric.** `business-context-template.md`
§1 asks for the *economic mechanism* behind the primary goal — the
traceable path from that metric moving to what it is worth to the business.
This is required for the same reason positioning is required in one
sentence: an untraceable "this will convert better" is exactly as
unfalsifiable as an untraceable "this feels premium," and the fix is the
same one Evidence Binding applies to aesthetics. A claim that could be
written regardless of whether it is true is not evidence.

**Client-facing engagements.** `templates/client-narrative-template.md`
packages already-made decisions into a form a paying client can read once
and repeat back. It never decides anything itself; if it and a source
document disagree, the source document is correct and the narrative is
stale.

---

## §1.3 — Why immersion is level-selected

`57-immersive-experience` is the orchestration layer above
`45-art-director`, `22-scroll-storytelling`, the motion skills and
`58-webgl-3d`. It decides *whether* and *how much* immersion a surface
warrants before any of those execute. See that skill's §3 for the
Immersion Level scale (0-5) and §6.1 for the selection Decision Tree.

**Never default to Level 5.** This is restated in `CLAUDE.md` because it is
the single most important rule in that skill, not because it is optional
guidance confined to one file.

Do not activate every immersive skill blindly regardless of level.
`58-webgl-3d` has no reason to run for a Level 2 surface, and
`22-scroll-storytelling` has no reason to run for a Level 1 surface.

**Business Brain.** `business/business-context.md`, `product-invariants.md`
and `success-metrics.md` are the prose reference layer behind
`templates/business-context-template.md` — read them when a template field
is hard to answer well; the template is still the artifact that gets filled
out and becomes binding. Every Immersion Level selection traces back to
this business context; an immersive decision with no traceable business
reason fails `57-immersive-experience` §6.2's gate.

**Entry point.** `commands/immersive-site.md` runs level selection and
conditional routing end to end, then hands off to the underlying build
command and to `commands/immersive-gate.md` for sign-off at Level 2+.

---

## §1.4 — Why territories precede UI

"Premium," "modern," "high-end" and "luxury" are **outcome** descriptors,
not visual recipes. Left unconstrained, this system (like any generative
one) converges on the same trained-in median for "premium tech product" —
dark navy, a blue/purple gradient, a giant centered hero, a glowing orb, a
floating dashboard mockup, glass cards, pill badges — regardless of what
the actual product, audience or content calls for.

The full sequence between Experience Design and Implementation:

```text
PRODUCT
  ↓
BUSINESS UNDERSTANDING (business-context.md / product-spec.md)
  ↓
AUDIENCE / PSYCHOLOGY (design-philosophy §3, product-psychology)
  ↓
DESIGN OBJECTIVES (design-philosophy's register, written down)
  ↓
EXPERIENCE DESIGN (65-experience-strategist → experience-model.md)
  ↓
CATEGORY DEFAULT ANALYSIS (63-design-territories §5.3 — this product's
  real category and its 5 stock visual strategies, named BEFORE any
  territory exists, so territories are generated knowing the genre's
  median rather than audited against it afterward)
  ↓
VISUAL TERRITORIES (≥3, genuinely divergent on BOTH the aesthetic axes
  and the thesis, each capable of carrying the journey above, none a
  recombination of the category defaults)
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
CRITIQUE (65-experience-strategist §9, 64-ai-aesthetic-detector,
  design-review, awwwards-judge, apple-judge)
  ↓
RE-IMAGINATION (only if critique rejects — back to EXPERIENCE DESIGN or
  VISUAL TERRITORIES depending on which layer the finding traces to)
  ↓
FINAL VALIDATION (/aesthetic-gate → RELEASED)
```

Do not skip Visual Territories because a request already sounds visually
decided ("make it dark and premium, like Linear"). A stated preference is
one input into territory generation, not a license to skip generating and
scoring alternatives against it. If the user's stated preference is also
the strongest territory after real alternatives were built and scored, it
wins fairly; it does not win by never being compared.

### Two different things get checked for "default aesthetic"

`63-design-territories` §5 draws a line that used to be flattened into one
list:

- **Structural/compositional defaults** — floating dashboard mockups, giant
  centered heroes, pill badges, generic feature grids, generic
  testimonial/pricing/footer shapes, fade-up-as-the-only-motion vocabulary.
  These require a *stated, product-specific reason* before entering a
  territory. Never a default.
- **Expressive/material techniques** — dark surfaces, gradients,
  glassmorphism, glow, saturated accent color, heavy rounding. These are
  **not** on that list, and using one is never itself a finding. What is
  evaluated is execution: does the technique have a defined role,
  controlled and consistent application, and a coherent relationship to the
  rest of the system?

A dark, gradient-rich, glass-surfaced interface with a controlled palette
and a stated purpose for every layer is not generic. The same techniques
reached for by default, competing with each other, or standing in for
hierarchy are — regardless of which techniques they are. This applies
symmetrically to lightness: a light interface is never scored as inherently
less premium than a dark one, and dark mode is never penalized by default
(`63-design-territories` §6.3's Anti-Bias Check).

### Why a genericness verdict cannot be patched

Changing a gradient's hue, a border-radius, a font, or a button style on
the same structure patches the symptom, and the detector finds the same
structural signature on re-check (`64-ai-aesthetic-detector` §6.2's worked
example). The required response is returning to `63-design-territories`.
This is a hard stop in the same sense a `SPEC CONFLICT` is.

---

## §1.5 — Why the knowledge layer is held at arm's length

`references/knowledge/` holds third-party craft knowledge imported from
`ui-ux-pro-max` (MIT — see that directory's `ATTRIBUTION.md`). It is
genuinely useful and deliberately subordinate, because a knowledge base
that answers "what should this look like" is indistinguishable from the
trained-in default this framework exists to prevent.

**The rule that decided what was imported**, and that governs any future
import:

> Import a file if its primary key is a **problem**.
> Refuse it if its primary key is a **product category**.

The source plugin's `products.csv`, `colors.csv` and `ui-reasoning.csv` are
one joined table keyed on product type — `SaaS (General)` → glassmorphism →
`Hero + Features + CTA` → trust blue → `#2563EB`. That is art direction
pre-decided by genre, arriving before `63-design-territories` has run,
which is `CLAUDE.md` §2's first non-negotiable inverted. None of the three
was imported, nor `styles.csv`'s 88-style menu, nor the generator script
that turns a query string into a finished design system. Those omissions
are recorded in `ATTRIBUTION.md` so they are not "completed" later by
someone assuming the import was unfinished.

A visual decision citing a file in `references/knowledge/` as its evidence
**fails** Evidence Binding — that requires an input about *this product*,
and nothing in that directory is about any particular product.
`validators/specificity-scan.sh` treats such a citation as it treats a
circular one.

### Why there is no house-style catalog

The recurring outside proposal — and the one a reader of §6 will make —
is a *house style*: eight to twelve named palettes, type pairings and
layout recipes the model picks from, so every task starts from a curated
direction instead of the trained-in one. It is attractive because it is
small, and because it would work, in the sense of making output
consistent.

It is refused for the same reason `products.csv` was. A catalog keyed on
mood or product type is a product-category-keyed table with the owner's
taste in the value column; "pick from the house style" is tier 5 of §7
promoted to generator, with better entries. And consistency is exactly
the measured failure: §6 records that a catalog of *one* — this
framework's own worked examples — produced 5/5 convergence. A catalog of
twelve produces twelve-way convergence, the same failure with a larger
modulus, and every entry it holds is one the next product cannot escape.
The legitimate form of the idea already exists: the inspiration library
(§1.7), which stores references as Level 3 principles, retrieves by task
profile, filters by per-dimension preference and never averages — and
whose Mode B says explicitly that retrieving nothing is not a lesser
outcome.

What the proposal gets right is kept. A four-line rule that fires every
time beats a 600 KB one that is paraphrased, which is `skill-budget.sh`'s
measurement and §5.2's open problem. Imagery is where most of the visible
gap to art-directed reference work sits, and a loop that never looks at
the rendered page cannot close — both are §5.3.

---

## §1.6 — Why reference-grounded builds are synthesized, never cloned

A brief that opens with named reference sites is a variant of the "New
product / landing page" row, not a different pipeline — it just arrives
with its evidence already named. `39-website-case-study` reverse-engineers
a third-party site into reusable lessons sorted into Four Levels (surface
aesthetic → design pattern → design principle → product context)
specifically so a study teaches transferable reasoning, never imitation.

**Two insertion points, both additive:**

- `63-design-territories` §5.3's Category Default Analysis is seeded from
  real, observed strategies shared across the studied references
  (`templates/reference-synthesis-template.md` §4) — stronger evidence than
  the skill's default process, not a replacement for its logic.
- `design-dna.md`'s Evidence Binding table may cite reference-derived
  evidence, but only a Level 3 principle recorded in
  `reference-synthesis.md` §7, each with its own citation into a specific
  reference's `analysis.md` section. A bare citation by name ("looks like
  site X's hero") is exactly the Level 1 surface detail §5.2 exists to
  reject, and is not made valid by arriving through this command.

**What does not change:** `65-experience-strategist` still derives the
journey from *this* product's audience and goal (a reference's Experience
Arc is comparison data, never a template to reorder);
`63-design-territories` still generates ≥3 divergent territories;
`64-ai-aesthetic-detector` and `/aesthetic-gate` still run in full.
`reference-build.md` adds one check before the gate: whether the finished
build, logo and copy swapped, would be mistaken for one of the *studied
references specifically* — not just the category median.

`39-website-case-study` §7's Non-Copying Rule and the tier-3 status of
case-study intelligence are not suspended for this command — they are the
entire reason it is safe to name real competitor sites in a brief at all.

---

## §1.7 — Why the inspiration library is retrieved, never averaged

`/reference-build` handles a brief that names its own references. The
inspiration library handles the other direction: references accumulated
over time, pulled back only where a later task makes them relevant.
`docs/inspiration-library-architecture.md` is the full spec.

**Retrieval is optional, gated on relevance.** Before querying anything,
`/inspiration-search` decides whether relevant inspiration exists and
whether using it would improve the result:

- **Mode A — inspiration-assisted.** Task → retrieve → `inspiration-brief.md`
  → design. Runs when the user asks, or the library surfaces a genuine match.
- **Mode B — independent design.** Task → product/task analysis → visual
  exploration → design. Runs when no relevant inspiration exists, or the
  task doesn't call for external reference at all.

**Mode B is never a lower-quality outcome.** This plugin must be able to
generate original visual directions with no reference site anywhere in the
loop; inspiration expands the available vocabulary, it is not a
prerequisite for design competence.

**Three storage tiers**, merged at retrieval, ranked project > user >
bundled:

- bundled seed — `${CLAUDE_PLUGIN_ROOT}/references/inspiration/`
- user library — `~/.claude/sudo-designer/inspiration/` (survives updates)
- project overlay — `<project>/inspiration/` (optional, `--project`)

**Partial preferences are structural.** Each reference carries a
per-dimension preference — `like` / `neutral` / `dislike` / `use-only` /
`ignore`. `use-only` on any dimension makes every other dimension of that
reference non-retrievable; `dislike` dimensions auto-populate the brief's
Rejected Principles. "I only like the nav in screenshot 1" is enforced by
the index, not by memory.

**Roles are singular.** Each retrieved source gets exactly one role.
Conflicts between a sparse reference and a dense one are resolved *for this
product* with a stated reason, never blended into an averaged style — the
same failure `64-ai-aesthetic-detector` exists to catch, arriving through
the research door.

Traceability runs source → observations → retrieval match → brief principle
→ `design-dna.md` row → code annotation
(`<!-- inspiration: <slug>#<principle-id> -->`), each hop a file that greps.

---

## §1.8 — Why cinematic scroll chains are produced, never art-directed

`66-cinematic-scroll-experience` is a production skill, not a design one.
It owns the camera-architecture decision, the frame-conditioning law that
makes chained clips seamless, the capability contract that decides whether
a generation backend can hold a seam, and what the scroll-scrub runtime
must do to avoid freezing. It owns nothing about what the world looks like.

**The gate comes before the craft.** Its §6.1 asks whether the narrative
genuinely depends on continuous spatial travel. Discrete reveals, pinned
sequences and transform-driven scroll tell most scroll stories better, cost
a fraction, and degrade gracefully by default. A "no" is the expected
result, not a failure of ambition.

**Why the three prerequisites are hard.** This skill generates assets that
cost real money and cannot be edited afterwards. A chain rendered before
the visual direction was decided has either guessed at a world or imported
one — and an imported one is example convergence with a production budget
attached. Every generation prompt derives from `design-dna.md`; a property
the generator needs that was never decided there is a gap to resolve at
`63-design-territories`, not at render time.

**It names no vendor.** The skill states the *capabilities* a backend must
have and requires a cheap probe to verify them before any batch. Platforms
and models move faster than any document tracks; hard-coding one turns a
method into an integration that quietly expires.

**The still layer is a deliverable, not a fallback.** Every segment's
opening frame ships as poster, reduced-motion experience, no-JS experience
and slow-connection first paint. If the story is not legible in that layer
alone, the chain is decoration over an untold story.

---

## §1.9 — Why the defect sweep is not a review

`67-markup-defect-sweep` occupies the gap between a design decision and the
markup emitted for it. Every skill above it decides something; none of them
checks whether the decision survived the build.

**The distinction that makes it safe.** A heading rendering over five
ragged lines when its composition asked it to read as one spoken statement
is not an aesthetic disagreement — the role came from
`11-landing-page-design` §3, the line count is countable, and the cause is
one of exactly three terms in a calculation (container measure, type size,
copy length). That is a defect. "This headline should be bigger" is a
preference, and not this skill's to hold.

**It locates; the owning skill decides.** An affordance gap goes to
`23-microinteractions`/`51-motion-implementation`; a headline too long for
its role goes to `18-copywriting`; a contrast failure goes to
`30-accessibility-specialist`, which holds every threshold; a defect at one
width only goes to `13-responsive-design`. A sweep that answers one of
those itself has acquired art direction through a verification door.

**A clean sweep is not a passed review.** It means the build no longer
obscures the design — which is the point of running it first, so a reviewer
spends attention on the design rather than on build noise.

---

## §3 — Why product specificity is its own tier

Correctness asks "does this work"; specificity asks "could this only have
been made for this product." A surface can be entirely correct — accurate
copy, working flows, real data — and still be a design borrowed wholesale
from a genre.

Placing specificity above aesthetic quality is what makes **a beautiful
generic design a failing result rather than a passing one**. Without that
ordering, polish reliably argues its way past interchangeability, because
polish is the easier thing to see.

`awwwards-judge` sits at the bottom on purpose. It is a layer applied *on
top of* an already product-correct, accessible, performant, well-engineered
surface — never a reason to compromise any of those to be more impressive.
The failure mode this prevents: internalizing "make it more impressive" as
the operating instruction, when the actual instruction is "make it more
appropriate, then make the appropriate thing exceptional." An AI-generated,
award-*looking* site and a genuinely good design system are not the same
output, and this ordering is what keeps them from converging.

---

## §5.1 — Why Evidence Binding is the load-bearing check

Every other rule in this framework constrains *prose*, and prose is the one
thing a language model can always produce more of. "Requires a
product-specific reason" is satisfiable by inventing one:

> "The asymmetric layout reflects the product's non-linear workflow."

That sentence names a mechanism, references product behavior, and reads as
thoroughly specific. It passes the reasoning-by-adjective check. It is
worthless if the product has no non-linear workflow — and an equally
convincing sentence can be generated for any decision, after the fact, on
demand. This is **claimed** specificity. It is unfalsifiable by
construction.

`63-design-territories` §5.2 replaces it with **evidenced** specificity:
every major visual decision cites an input that existed *before* the
decision was made. "Before" is the entire mechanism. A citation into
`business-context.md`, `product-spec.md` or `experience-model.md` either
resolves or it does not, and `specificity-scan.sh` resolves it — checking
the file exists, the `§N` section is really there, and the source is not
circular (`design-dna.md` and `design-territories.md` are produced *with*
the visual decision, so citing them proves nothing).

The result is a constraint that cannot be met by writing better text — only
by the product actually having the property claimed, recorded somewhere the
user can see and contest. That is the difference between a system that
knows what slop looks like and one that is structurally prevented from
producing it.

**What is deliberately not automated.** `slop-scan.sh` enumerates known
clusters, so it catches the current generation of defaults and decays as
those shift — which is why §5.3 requires a Category Default Analysis
*before* territories are generated: slop is genre-dependent, and a check
tuned to AI-SaaS defaults (dark, gradient, glow) waves luxury-goods
defaults (beige, serif, oversized whitespace) straight through. The durable
check is the **Swappable Design Test** (`34-design-review` §3,
`awwwards-judge` §3.4), which needs judgment and lives in the judges. And
`specificity-scan.sh` can resolve a citation but cannot verify the cited
section *says* what the row claims. These narrow the gap. None closes it,
and none substitutes for `/aesthetic-gate` running.

Both hooks **fail open** on infrastructure problems (no `jq`, unparseable
payload) and closed on design violations — a hook that blocks work for its
own reasons gets disabled, and a disabled hook enforces nothing.

---

## §5.2 — Why provenance, blind review, and the attractor declaration

Three failures survived §5.1's machinery. All three were found by
measurement rather than reasoning, and each is a hallucination with a
different shape.

**Fabricated evidence, one step upstream.** Evidence Binding resolves a
citation. It cannot tell whether the cited fact was supplied by the user
or written by the same session that then cited it. Cold-start runs of a
three-sentence brief wrote `business-context.md` — audience, pain points,
metrics, an economic mechanism — and cited it; every citation resolved.
The chain was sound and the root was invented, because an invented fact
and a supplied fact are written in the same sentence shape. Provenance
tags (`[supplied]`, `[source: …]`, `[assumed]`) make the difference a
property of the text; `provenance-scan.sh` reports claims that lack one,
and `specificity-scan.sh` refuses a citation into a section whose facts
are assumed. The research skills still run with no data. They write
hypotheses and what would verify them, which is the honest output and the
one the user can act on.

**Self-certification.** The gate dispatched `apple-judge` and
`awwwards-judge` blind, and ran design review and the genericness
detector inline. Four of five converged runs invoked the detector on
their own output, scored 0/N on every cluster, and passed — while
producing the same design as each other. A reviewer that shares the
author's context shares the author's blind spots, and a scored rubric
does not fix that; it gives the blind spot a number. The two inline
reviews are now agents, dispatched with the artifact and the product
documents only, and every score carries a basis — OBSERVED,
SOURCE-DERIVED, NOT VERIFIED — so a category nobody looked at is
BLOCKED instead of 9.

**Certification by complement.** The detector's clusters enumerate known
defaults. Anything not on the list passes, so a convergence the list does
not name is certified as distinctive with full confidence — and the
measured convergence was exactly that: not on the list, not in the
examples once they were deleted, in the base model. The Attractor
Declaration (`63-design-territories` §5.5) asks the one question with no
complement: what would this run have produced with no skills loaded?
Written before territories, carried into the DNA, scored against the
shipped surface by the detector, and written a second time, cold, by the
blind agent so that a declaration tuned to be easy to beat is itself
visible. It does not ban the attractor — §8.3 still holds — it makes the
attractor compete on evidence that rules alternatives out.

**What this still does not close.** The attractor is self-reported by the
same model that holds it. The agent's second, cold declaration narrows
that; a cross-run comparison
(`tests/benchmark-prompts/09-repetition-stress-test.md`) is the only
check that sees it from outside, and nothing inside a single session
substitutes for running it. And `skill-budget.sh` measures a cause none
of the above addresses: a build command loads 20-30 skills, 430-675 KB
of instruction, and past a certain load a model paraphrases procedure
from memory instead of executing it. The hooks catch the paraphrase;
shrinking the load is the structural fix, and it is not done.

---

## §5.3 — Why imagery has a source table and the loop has a capture script

Two gaps survived §5.1 and §5.2. Both were found by holding the
framework's output against art-directed reference work rather than
against its own rules.

**The DNA could decide imagery the build could not produce.** Image
Direction is a philosophy section; it got an Evidence Binding row like
any other, and the row resolved. Then the build reached the hero, found
no photograph, and shipped a tinted `aspect-video` box, a gradient wash
or a random-image URL — the decision honoured in the document and
substituted for in the markup, with nothing between the two to notice.
Measured against the references, this is most of the visible gap: their
impact is carried by photography, renders and illustration, and a build
with no asset for the slot fills it with the thing that looks most like
an asset. The Imagery Sources table is Evidence Binding applied to
*origin* instead of *reason* — every role names where it comes from,
`[none]` is a gap resolved where the territory was chosen, and
`asset-sufficiency.sh` resolves a `[supplied]` path the way
`specificity-scan.sh` resolves a citation. Its companion check on markup
is `67` §5.7 made executable: a stand-in may exist, labeled, so it can be
found; it may not pass as final.

**The loop said "verify in a browser" and nothing produced a browser.**
§22 was prose, and the blind agents of §5.2 were honest about it: they
recorded SOURCE-DERIVED, capped the category at 8 or BLOCKED it, and the
gate stopped there — or the author, holding a BLOCKED row and a deadline,
described the page in words and moved on. `render-capture.sh` is the
evidence step the loop was missing: one script, one directory, one
manifest that says what each PNG is and is not evidence for, so a capture
can upgrade a composition claim to OBSERVED and cannot upgrade a hover or
motion claim to anything. When no renderer exists it says so in the
manifest and exits non-zero rather than letting the gate proceed on
source.

Neither mechanism judges anything — the right photograph, the right
composition — and neither narrows §5.1's gap about honesty. They close
the two places where the loop had no evidence at all.

---

## §6 — Example convergence: when this framework becomes the default

`CLAUDE.md` §2's first non-negotiable targets the model's *native*
defaults. The knowledge-layer tiering targets a knowledge base answering
before thinking starts. This targets the third source, discovered by
measurement rather than reasoning: **this framework's own worked
examples.**

`tests/logs/09-repetition-log-2026-09-04.md` recorded five cold-start runs
of one identical prompt. All five avoided every named generic cluster — no
dark+purple+glow, no eyebrow pill, no Inter, no floating mockup, no "Most
Popular" badge. `slop-scan.sh` was clean on all five. And all five produced
the same canvas, the same accent strategy, the same compositional shape,
and font families named in `04-typography`'s own tables.
`tests/example-leakage-report.md` traces each element to a specific line in
a specific skill.

The suppression worked. The substitution worked too. A skill that
demonstrates one answer four times has not taught a procedure — it has
taught an answer, and taught it more effectively than the procedure wrapped
around it.

### Instruction data and candidate data are different things

A skill file contains principles, constraints, procedures and examples. To
a generation pass, all four are one context, and the concrete part is the
most usable part. So:

> **Instruction examples must never become the default candidate pool.**

Concretely, in any skill:

- **No design output in normative examples.** No exact color value, no
  named font family as an answer, no complete worked palette, no specific
  hero composition, no named motif presented as the correct outcome.
- **Where a concrete instance genuinely aids comprehension**, mark it
  `ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT`, and prefer parameterized
  ranges over a canonical value. Do not reuse one exact number across a
  skill.
- **Never demonstrate one selected winner.** If a procedure generates three
  directions, either select none, or show the same procedure selecting
  *differently* on different evidence — which is what proves the selection
  is evidence-driven rather than fixed.
- **Watch position.** Measured across every multi-option demonstration
  audited, the first-listed option is the one reproduced; options B and C
  appeared zero times in five runs. Presenting alternatives is not
  sufficient. Order and rotate deliberately.
- **A lookup table must not end in the answer.** A descriptor → criteria →
  *named winner* table makes its own first two columns decorative. It ends
  at the criteria, and the criteria are what get applied.

### Why the three questions cannot be replaced by inspection

Both kinds of repetition look identical in the output, and both can carry a
resolving Evidence Binding row. In the measured run, the Dhaka→Korea
route-line motif was **evidence convergence** — no skill anywhere contains
it, and the product is literally a corridor between two countries. The
warm-paper canvas was **example convergence** — four skill demonstrations
supplied it. Both appeared in most runs. Only one was a defect.

Question 3 of `CLAUDE.md` §6's interrogation is the one that does the work.
A citation is not evidence that a decision was derived; it is evidence that
a citation exists. Evidence must rule alternatives *out*.

That canvas, its terracotta accent and the high-contrast serif it arrives
with are now a scored cluster (`64-ai-aesthetic-detector` §4, Cluster 5)
and greppable at write time (`slop-scan.sh`'s group C) — while still being
handed back as three questions rather than asserted as a verdict, since a
product genuinely made of paper is entitled to the answer.

### What this does not license

Diversity is not the goal; *derivation* is. Do not randomize values, rotate
palettes on a schedule, or reject an answer for resembling a previous
project's if this product's evidence genuinely points there. Injecting
variance to clear a check is the same failure as copying an example to
satisfy a rule — in both cases the decision was made by something other
than the product.

### Process convergence: why the ledger, and why only open matches

`tests/logs/09-repetition-log-2026-10-26.md` is the first rerun in which
every earlier mechanism held. The warm-paper shape was gone from all five
runs, every run sourced its facts, declared an attractor, and scored
itself honestly, and no skill example value recurred. Four of the five
runs still landed on one surface: a cool near-white canvas at L ≈ 97, an
ink button with no brand hue, and the same display face.

None of the three existing sources explains that. It was not the model's
default, because each run scored 2–4/7 against its own declaration. It
was not an example, because no skill names those values. It was not
retrieval, because no run retrieved inspiration. It was the procedure.
Given the same brief, the same skills build the same evidence, and
wherever that evidence is silent the same steps choose the same way. A
run sees only its own context, so the default is invisible to it.

The ledger makes it visible by giving each run the others. Two design
choices follow from §8.3:

- **Only open matches count.** The passport→ARC narrative repeated in
  five of five runs, and it was the right answer, because every run found
  the same real Korean prepaid-line rule. A ledger that counted it would
  push the next run off a true answer. The forced/open tag separates the
  two cases, and the blind detector re-checks every forced tag against
  its Evidence Binding row instead of trusting it.
- **Evidence first, tie-break second, never invention.** The durable fix
  for an open dimension is product evidence, so each one names what would
  decide it and that becomes a question for the user. A run that cannot
  ask re-decides among territories it already generated and scored, and
  the ledger value does not win the tie. Neither path creates a value in
  order to differ.

The same log shows a narrower case of the same failure. The font catalog
filtered for "Bengali" leaves 10 families, and adding "has a width axis"
leaves 3, two of them Noto text faces. No product document asked for a
width axis. The filter chose the face, and `font-query.sh` exists to say
which term did. Any lookup that narrows to almost one answer has this
property, so the rule is general (CLAUDE.md §8.4). The script covers the
one catalog that is measured to have done it.

What this does not fix. One benchmark brief repeats; real projects
mostly do not, so the brief-key match covers re-runs and the
product-slug match covers repeat projects, while the category match is
best-effort word overlap. The ledger also does not stop a batch of runs
started in parallel from converging together, because none of them has
recorded anything yet when the others query. It narrows the gap across
time. More product evidence is still the only thing that closes it.
