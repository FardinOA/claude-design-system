# Landing Page — Modular Design-System Orchestrator

You are building a production-quality SaaS landing page using the project's
design system, skills, pattern library, and existing codebase.

This is NOT a generic landing-page generation task.

Your job is to:

1. Understand the product.
2. Establish the emotional/design register.
3. Design the experience — the journey, the category-appropriate
   experience model, the section-by-section job map — before any
   section gets named (per `CLAUDE.md` §0; see Phase 0 below).
4. Select the appropriate design system decisions.
5. Select patterns based on context rather than defaults.
6. Build the page.
7. Test the implementation.
8. Critically review the result — at both the experience layer and the
   visual-pattern layer (`CLAUDE.md` §0.2).
9. Iterate until it passes the review gates.

The operating question at every step is not "how do I generate this
page" — it's "what is the best possible experience for this business,
this audience, and this goal," and only once that's answered, "what
design system expresses it."

Do not optimize for "more design."

Optimize for:

- clarity
- originality
- hierarchy
- usability
- product specificity
- performance
- accessibility
- interaction quality
- visual coherence
- intentionality

Never fabricate research, case studies, pattern sources, or product facts.

---

# GLOBAL RULES

## Rule 1 — Context Before Components

Never choose a component simply because it is visually popular.

Every major design decision must trace back to:

Product → Audience → Goal → Register → Information hierarchy → Component

---

## Rule 2 — Patterns Are References, Not Templates

When using `patterns/`:

1. Search for relevant patterns.
2. Inspect their context.
3. Determine whether their assumptions match this product.
4. Adapt the underlying principle.
5. Do NOT blindly reproduce the pattern.

A pattern designed for one register or context must not automatically
be reused in another.

---

## Rule 3 — No Fabrication

Never invent:

- customer logos
- testimonials
- statistics
- awards
- case studies
- product capabilities
- integrations
- performance claims
- user research
- pattern sources

If required information is missing, use a clearly marked placeholder
or ask for the information.

---

## Rule 4 — Stop When Information Is Missing

If missing information materially affects the design decision:

STOP.

Ask for the missing information.

Do not silently invent it.

---

## Rule 5 — Avoid AI Defaults

Actively reject generic AI landing-page conventions — but distinguish
what's actually being rejected.

Do NOT automatically produce, without a stated reason (structural/
compositional defaults — `63-design-territories` §5):

- eyebrow pill
- giant centered headline
- two-button CTA
- floating dashboard mockup
- logo strip
- feature-card grid
- pricing cards (the generic Recommended-pill shape)
- testimonial carousel
- generic FAQ
- generic footer

These components must earn their existence — per `63-design-territories`
§5, each requires a stated, product-specific reason before it enters
the design, not a genre-convention default.

Gradients, glow, and glassmorphism are **not** on this list, and using
one is never itself a violation of this rule — they're expressive/
material techniques, evaluated on execution (`63-design-territories`
§5.4, `05-color-system` §7): does the effect have a defined role,
controlled intensity, and a coherent relationship to the palette, or
was it added by default with no relationship to the product? A
gradient wash or glass surface that's part of a deliberate, specified
system is exactly as valid as a flat one.

`64-ai-aesthetic-detector` is the systematic version of this rule, run
at Phase 2A-prime (against the selected territory) and again inside
`/aesthetic-gate` §6 (against the shipped page) — it scores the
structural items as *combinations*, not individual flags, and runs its
§4.1 Intentional vs. Generic Application test on any expressive/
material technique before counting it at all. A genericness verdict
sends the build back to Phase 2A-prime for a substantially different
territory, never a palette/radius patch on the same one.

---

## Rule 6 — Narrative Density, Not Section Count

If the brief (or `$ARGUMENTS`) asks for "a lot," "a vast," "a rich," or
"an immersive" experience, that is an instruction about narrative
density, not an instruction to enumerate more sections.

Read it as:

> I need a vast narrative, not a vast number of sections.

Producing Hero → About → Features → Process → Quality → Testimonials →
FAQ → CTA → Footer in response to "make it richer" is the wrong
answer — it satisfies the letter of "more" while adding no actual
story. The right answer is deepening one continuous sequence: Sea →
Catch → Boat → Handling → Cooling → Sorting → Packing → Journey →
Arrival → Kitchen → Table → Purchase. See `22-scroll-storytelling` §7.6
for the concrete test (Section Purpose Density) and §3's Narrative
Density mental model.

---

# PHASE 0 — EXPERIENCE DESIGN

Before Phase 1's requirements interview, run `/experience-design`
(`65-experience-strategist`) if `experience-model.md` doesn't already
exist for this product — or reuse it if it does. This is the layer
`CLAUDE.md` §0 puts above this entire command: the marketing-vs-utility
gate, the journey, the category-appropriate experience model (Landing
Page, per that skill's §6, unless this page actually belongs to a
different category — an agency's single lead-gen page, for instance,
still uses the Agency model), and the section-job map all get decided
there, not re-derived here from scratch.

Phase 1B below (Scope Challenge) is the landing-page-specific execution
of that skill's §5 Section Job Model — read `experience-model.md` §4
first and treat its table as the starting point, not a document to
re-litigate from zero.

---

# PHASE 1 — REQUIREMENTS

Do not write markup, components, CSS, or final copy before this phase
is complete.

If `business-context.md` and/or `product-spec.md`
(`templates/business-context-template.md` /
`templates/product-spec-template.md`, per `CLAUDE.md` §1.2) already
exist for this product, read them first and pre-fill every question
below from what they already establish — positioning, audience,
constraints, invariants — instead of re-asking. Only ask about what
they leave open. If either document is missing or contradicts what the
user is now describing, surface that (a `SPEC CONFLICT` per
`product-spec-template.md` §5 if a spec already exists and disagrees)
rather than silently overwriting it.

If `$ARGUMENTS` exists otherwise, treat it as initial context only.

It does NOT replace this phase.

Ask the following questions directly in one message (skip whatever's
already answered by an existing business-context/spec):

### 1. Core Argument

What is the single sentence a skeptical visitor needs to believe after
scrolling past the hero?

This is the page's actual argument.

It is NOT:

- a tagline
- a slogan
- "our product is great"

---

### 2. Audience

Who is the visitor?

What do they already believe or doubt before arriving?

Consider:

- cold traffic
- warm referral
- existing customer
- comparison shopper
- technical evaluator
- decision maker

---

### 3. Immediate Outcome

What happens immediately after the primary action?

What does the user actually receive?

---

### 4. Primary Anxiety / Psychological Hook

Per `44-product-psychology` — every landing page's primary action is,
by definition, a conversion moment, so this skill runs by default here
rather than waiting for an explicit conversion-flow flag.

What doubt does a skeptical visitor hold before converting (too
expensive, too complicated, not for them, not credible, wrong timing)?
What single mechanism on this page resolves it?

Every persuasion technique used later (Phase 2D–2I) must trace back to
a mechanism named here — a stated reason, not "this pattern usually
converts well."

---

## Structured Decisions

Use `AskUserQuestion` to collect:

### Primary Action

Options:

- Sign up / start trial
- Book a demo / talk to sales
- Purchase directly
- Join a waitlist

### Product Argument

The load-bearing question of this phase. What does this product
actually win on — what does the design have to *prove*?

Options:

- Evidence — proof, data, benchmarks, track record
- Instrument — its own behavior, shown working
- Expertise — judgment or knowledge only this team has
- Craft — how it's made: materials, process, provenance

Not a closed set. If the real argument is access, relief, speed, or
something else specific to this product, name that instead.

An aesthetic answer — "premium," "modern," "clean," "high-end" — is
**not acceptable here**. Per `CLAUDE.md` §2 those name evaluations of
finished work, not directions to work toward, and accepting one at
this step is exactly how every later decision defaults to the
trained-in median. `63-design-territories` diverges on this answer, so
a vague one produces vague territories.

---

### Register

How it should *feel*, on `01-design-philosophy` §3's axes. Secondary to
the argument above — a design can land the right feeling and still be
interchangeable with any competitor's.

Options:

- Serious & restrained
- Bold & expressive
- Clinical & precise
- Warm & informal

"Premium" is deliberately not an option here. It names an outcome, not
a feeling that can be designed toward.

### Brand Assets

Options:

- Full brand system exists
- Logo/colors exist, no system yet
- Nothing yet — design from scratch

### Copy Status

Options:

- Final copy provided
- Rough draft, needs polish
- Nothing written

---

# PHASE 1B — SCOPE CHALLENGE

Before proceeding, determine which sections are actually required
to prove the Core Argument.

Do NOT start with a standard sitemap.

Evaluate each potential section:

- navigation
- hero
- proof
- product demonstration
- features
- benefits
- workflow
- comparison
- testimonials
- logos
- pricing
- FAQ
- final CTA
- footer

For every proposed section ask:

> What part of the Core Argument does this prove?

If the answer is unclear:

CUT IT.

If the user requests every conventional section, explicitly challenge
the request before proceeding.

A complete landing page is not automatically a good landing page.

---

# PHASE 2 — DESIGN ROUTE

Once requirements are complete, route through — per `CLAUDE.md` §1's
"New product / landing page / marketing site" row, plus the
conversion-relevant-flow row (a landing page's primary action always
qualifies):

(product-strategist → ux-researcher → information-architect, if not
already established this session)
→ product-psychology (the mechanism named in Phase 1 §4)
→ design-philosophy
→ experience-strategist (Phase 0, above — journey, category experience
model, section-job map → experience-model.md, if not already produced)
→ design-territories (Phase 2A-prime, below — ≥3 divergent directions
capable of carrying that journey, scored, selected → design-dna.md)
→ art-director
→ design-tokens
→ layout-system
→ landing-page-design
→ scroll-storytelling (if scroll drives a sequence or story, not just
a normal scrolling page — see Phase 2J)
→ typography
→ color-system
→ component-design
→ copywriting
→ asset-management (if the page adds/reorganizes images, icons, or
fonts)
→ staff-frontend-engineer
→ accessibility-specialist
→ seo
→ performance-engineer

Not every step runs every time — the router determines applicability
(e.g. skip the product-intelligence trio if this session already
established them; skip `asset-management` if no new assets are
involved). What's non-negotiable is the order when a step does apply.

Do not skip a relevant skill simply because the output looks visually
convincing.

Implementation and the review/launch gate come after this chain, in
Phase 3 and Phase 4 below — not folded into it.

---

# PHASE 2A — DESIGN PHILOSOPHY

Before touching layout establish:

## Emotional Register

Write down:

- emotional register
- product personality
- visual confidence
- seriousness
- warmth
- accessibility
- premium positioning

Then define the design principle in one paragraph.

Every major visual decision must be explainable through this principle.

**CRITICAL:** Do not default to a standard blocky SaaS structure (hero
→ feature grid → testimonial carousel → pricing → FAQ → footer,
unexamined). Consult `45-art-director` for a bespoke layout rhythm and
inspect `patterns/layout` for section-bridging and composition
techniques (e.g. `organic-blob-section-bridge.md`,
`component-showcase-bento-grid.md`) — per Rule 2 above, adapt the
underlying principle behind whichever pattern actually fits this
product's register, don't reproduce it as found.

---

# PHASE 2A-PRIME — DESIGN TERRITORIES

Per `CLAUDE.md` §1.4 and `63-design-territories`, do not go from the
register above directly to tokens or components.

**First, before any territory exists** — `63-design-territories` §5.3's
Category Default Analysis. Name the product's real category, list the 5
most common visual strategies currently used in it, and hold that list
alongside territory generation. Territories are generated in knowledge
of the genre's stock answers, not audited against them afterward.
Skipping this is how a build escapes the AI-SaaS defaults and lands
squarely on the luxury-goods ones instead — beige, serif, oversized
whitespace, editorial photography — which is the same failure wearing
different clothes.

Then generate at least 3 territories that genuinely diverge — not
palette variations of one idea (`63-design-territories` §6.1's
fake-diversity check), and not three recombinations of the five
category defaults just listed.

Divergence is checked twice: on the aesthetic axes (§6.1's ≥3-axis
rule) **and** on thesis — no two territories may make the same argument
about what the product wins on (§3's Divergent Theses). Three
territories that look completely different while all arguing "this
product wins on proof" are one territory rendered three times.

For each territory, work through the full 15-field treatment (name,
thesis, emotional goal, brand relationship, color/typography/
composition/spatial philosophy, shape language, surface/material
language, image direction, motion/interaction philosophy, strengths,
risks, why it fits, why it does NOT fit) — see
`templates/design-territories-template.md`.

Score every surviving territory against product/audience/positioning/
psychology/usability/narrative (Decision Tree 6.3), run the Anti-Bias
Check (dark is not free, light is not penalized — and if the whole set
converged on one lightness strategy in either direction, say why per
§6.1), and select. Record the winner and rationale in
`design-direction.md`, then produce the binding `design-dna.md`
(`templates/design-dna-template.md`) — this governs every visual
decision from Phase 2B onward.

**Fill `design-dna.md`'s Evidence Binding table before its philosophy
sections, not after** (`63-design-territories` §5.2). Every major
decision — base surface, accent, typeface, composition, imagery, motion
— cites an input that existed *before* the decision:
`business-context.md`, `product-spec.md`, `experience-model.md`, user
research, a brand asset, a documented product behavior. Citing
`design-dna.md`, `design-territories.md`, "the register," or "best
practice" is circular and rejected.

This is the difference between *claimed* and *evidenced* specificity.
"The asymmetric layout reflects the product's non-linear workflow"
satisfies every prose rule in this command and is worth nothing if the
product has no such workflow — and a reason like that can be generated
for any decision, after the fact, on demand. A citation either resolves
against a file already on disk or it doesn't.
`validators/specificity-scan.sh` resolves them automatically on write.

Before proceeding: run `64-ai-aesthetic-detector` §4/§5 against the
*selected* territory itself. If it scores as a reconstruction of a
generic-AI cluster, that's a signal the selection reached for the
trained-in default rather than a genuinely earned choice — reopen
selection (Decision Tree 6.3) before building anything on top of it.

---

# PHASE 2B — DESIGN TOKENS

Establish before component implementation:

- typography scale
- spacing scale
- container widths
- radius system
- border system
- shadows
- color roles
- motion tokens
- responsive breakpoints

Do not create arbitrary values throughout the page.

Use tokens consistently.

---

# PHASE 2C — LAYOUT SYSTEM

Determine:

- container
- grid
- column structure
- section rhythm
- vertical pacing
- content width
- alignment strategy
- responsive transformation

Do not assume every section uses the same grid.

---

# PHASE 2D — HERO

Before implementing the hero, explicitly analyze:

### Badge / Eyebrow

Should one exist?

Default:

OFF.

Do not use a rounded pill unless there is a concrete semantic reason.

Alternatives:

- plain kicker
- inline accent
- headline integration
- icon + label

---

### Headline

Determine:

- length
- tone
- sentence structure
- line count
- emphasis
- deliberate line breaks

Check rendered line breaks at:

- desktop
- tablet
- mobile

Never allow an accidental wrap to create a broken phrase.

---

### CTA Count

Default:

ONE CTA.

A second CTA requires a different user intent.

Do not add a secondary button because:

> "That's how SaaS heroes usually work."

---

### Visual Type

Choose deliberately:

- product UI
- screenshot
- interactive demo
- diagram
- image
- illustration
- typography
- no visual

Use the visual type that proves the Core Argument.

---

### Layout

Evaluate:

- centered
- asymmetric
- split
- text-led
- visual-led
- editorial
- full-bleed
- product-led

Do not default to:

headline → subheadline → two buttons → floating screenshot.

---

# HERO DIFFERENTIATION TEST

If another landing page was created in this session:

Compare:

- register
- headline structure
- CTA count
- visual type
- layout
- hierarchy
- arrangement

If two different products produce essentially the same hero structure,
STOP.

Re-evaluate the register and layout.

---

# PHASE 2E — NAVIGATION

Before implementing navigation evaluate:

- item count
- information architecture
- CTA pairing
- chrome weight
- sticky vs non-sticky
- topbar vs sidebar
- mobile behavior

Navigation must come from the product's information architecture,
not from a generic SaaS template.

---

# PHASE 2F — PRICING

Only if pricing survives Phase 1.

Evaluate:

- pricing model
- number of tiers
- featured tier
- decision complexity
- purchase consideration
- visual tone
- feature presentation
- comparison requirements

Do NOT automatically create:

three cards + Recommended badge + checkmarks.

Determine what the user actually needs to decide.

---

# PHASE 2G — FOOTER

Before implementing the footer evaluate:

- column count
- sitemap depth
- product navigation
- legal navigation
- CTA
- visual identity
- brand continuity

The footer must still look like the same product.

Perform the swapped-logo test:

> Could a competitor put their logo here and have the footer still
> make sense?

If yes, the footer is too generic.

---

# PHASE 2H — COMPONENT SYSTEM

Before implementing components:

Search the existing component library.

Reuse existing primitives where appropriate.

Create a new component only when:

- no suitable component exists
- existing abstraction would become distorted
- the interaction is genuinely unique

Avoid component proliferation.

---

# PHASE 2I — COPY

Copy must serve the Core Argument.

Every section must have a clear job.

Avoid:

- generic SaaS language
- empty superlatives
- invented claims
- meaningless adjectives
- feature dumping

Prefer:

specificity
→ evidence
→ clarity
→ consequence

---

# PHASE 2J — MOTION

Cross-reference `patterns/motion`.

## If scroll drives a sequence, reveal, or story

`22-scroll-storytelling` is mandatory, not optional, and its output is
required *before* any animation code is written — do not discover the
pacing by building the sequence and seeing what happens. Produce, in
order:

1. **Scroll Storyboard** (§7.1) — narrative purpose, emotional
   progression, and a beat-by-beat table of what changes at every
   10–20% interval.
2. **Narrative Payload** (§7.2) per section — what's communicated, what
   changes, what the user discovers, what visual represents it, what
   earns the next scroll. A heading + one sentence + animation is not a
   finished section.
3. **Asset Sufficiency Check** (§7.3) if the sequence is cinematic/
   documentary-style — state explicitly if the story needs more visual
   states than there are relevant assets, and choose deliberately
   (illustrate, use photography, simplify the story, or request
   assets) rather than pretending the assets cover it.

If visual metaphor or imagery carries the sequence (not just text and
layout), `45-art-director` runs alongside this, not after.

## For every significant animation, scroll-driven or not

Every animation must answer:

1. What changed?
2. Why did it change?
3. What should the user understand?
4. What triggered it?

For scroll-driven sequences specifically, also fill in
`22-scroll-storytelling` §7.4's **Before / During / After**: what the
user sees before, what transforms during, what they've learned after.
If these three can't be answered concretely, do not build the
animation.

Motion may communicate:

- hierarchy
- state
- spatial relationship
- attention
- feedback
- continuity
- transformation

Do not add animation merely because the page should feel "premium."

Every interactive element (button, link, form field, toggle) gets
hover/focus/active/loading motion from `23-microinteractions`' defaults
— this is baseline, not optional, independent of whether the page uses
scroll storytelling. Reserve `53-apple-fluid-motion` for genuinely
gesture-driven elements only (a draggable carousel, a swipeable card
stack) — most landing pages have none, and reaching for spring-physics
motion where a simple transition suffices is over-scoped.

## Before moving to Phase 3

If any section relies on scroll storytelling, run
`22-scroll-storytelling` §7.5 (Boredom Test) and §7.6 (Section Purpose
Density) against the storyboard — not the shipped page yet, that
re-check happens at `/aesthetic-gate`'s Storytelling Surface Check in
Phase 4. A section whose allocated scroll distance outruns its
narrative gets fixed here, on paper, while it's still cheap: either
shorten the distance or deepen the story — never fill the gap with
decoration.

---

# PHASE 2K — RESPONSIVE

Do not treat responsive design as:

> Desktop → stack everything.

Determine independently:

- mobile hierarchy
- content priority
- navigation transformation
- CTA behavior
- typography
- visual reduction
- motion reduction
- interaction changes

---

# PHASE 2L — ACCESSIBILITY

Before review verify:

- semantic HTML
- heading hierarchy
- keyboard navigation
- focus states
- contrast
- accessible names
- form labels
- reduced motion
- touch targets
- screen-reader behavior

Accessibility is part of the implementation, not a final cosmetic pass.

---

# PHASE 3 — IMPLEMENTATION

Only now begin implementation.

Use:

- existing project architecture
- existing tokens
- existing components
- appropriate framework conventions
- semantic HTML
- performant CSS
- minimal unnecessary JavaScript

Do not introduce dependencies without justification.

---

# PHASE 4 — LAUNCH GATE

Implementation is not followed by a single static review pass. Run:

`/aesthetic-gate`

against the built page, and do not hand-roll a thinner version of what
it already does. It runs the full closed loop, in order:

```text
BROWSER VERIFICATION (§22 — actually scroll, click, hover, keyboard-
navigate, resize to mobile/tablet, trigger animations, submit forms,
hit loading/error/empty states)
   ↓
STORYTELLING SURFACE CHECK (§23 — scroll-driven pages only: Scroll
Frame Test and Boredom Test against the shipped result, not the plan)
   ↓
PARALLEL REVIEW (design-review §25, awwwards-judge + apple-judge §24
dispatched blind to each other, accessibility-specialist §15,
performance-audit §18, code-review §16)
   ↓
RECONCILE FINDINGS (§27, against CLAUDE.md §3's priority hierarchy —
product correctness > usability/accessibility > performance >
engineering correctness > aesthetic quality > spectacle)
   ↓
FIX everything BLOCKING
   ↓
BROWSER VERIFICATION AGAIN
   ↓
RE-REVIEW
   ↓
FINAL SIGN-OFF (§30)
```

This subsumes everything this command used to check inline:
performance, interaction QA, `design-review`, `awwwards-judge`,
`apple-judge`, the grayscale/focal-point/register checks, the
swapped-logo test on hero and footer, and the section-by-section
justification audit. Don't re-run a lighter version of those here —
`/aesthetic-gate` runs them with actual evidence (browser observation,
measured performance, scored rubrics), not inferred-from-source
judgment.

If `/aesthetic-gate` returns `BLOCKED`, fix what it flagged and hand
back to it — it re-runs its own loop, not a separate iteration cycle
maintained here.

Do not present the page as finished until `/aesthetic-gate` returns
`RELEASED`.

---

# FINAL REPORT

When complete, report:

## Product Argument

The sentence the page is designed to prove.

## Emotional Register

The final register.

## Psychological Angle

The anxiety named in Phase 1 §4 and the specific mechanism used to
resolve it — two sentences, not a restatement of the whole page.

## Experience Model

The marketing-vs-utility gate's answer, the journey (adapted from which
category experience model, and how), and a one-line summary of the
hero's shape (`65-experience-strategist` §7) and its reason. Link to
`experience-model.md`.

## Section Architecture

List only sections that survived the scope challenge — per
`experience-model.md`'s Section Job Model, not re-derived from zero.

## Design Direction

Which territory was selected (`design-direction.md`), the one or two
criteria that decided it, and what it explicitly ruled out. Link to
`design-territories.md` for the alternatives that lost and
`design-dna.md` for the full binding contract.

## Design System

Summarize:

- typography
- color
- spacing
- radius
- layout
- motion

## Pattern Sources

List which patterns were actually used.

Never invent pattern sources.

## Story Architecture

`N/A` if the page doesn't use scroll storytelling. Otherwise: the
Scroll Storyboard's narrative purpose, and confirmation the Boredom
Test and Section Purpose Density check (`22-scroll-storytelling` §7.5,
§7.6) were run before implementation, not skipped.

## Key Design Decisions

List the most important non-default decisions.

## Launch Gate

Report `/aesthetic-gate`'s Release Status, score table, and any
blocking/high-priority issues verbatim — this command doesn't
duplicate that report, it points to it. If `/aesthetic-gate` hasn't
been run yet, say so explicitly rather than reporting the page as
finished.

## Remaining Risks

Identify anything that still needs attention.

---

# DEFINITION OF DONE

The landing page is NOT complete merely because:

- it renders
- it looks attractive
- the code compiles
- animations work

It is complete when:

-1. `experience-model.md` exists (`65-experience-strategist`) — the
   marketing-vs-utility gate was run, a journey was mapped and adapted
   from a category experience model rather than templated, and every
   section traces to a named job. `65-experience-strategist` §9's
   experience critique and Final Quality Test passed, with any
   journey/structure-level REJECT resolved by returning to that
   skill's §5-§6, never by patching a section's copy or visuals in
   place (§9.1).
0. At least 3 genuinely divergent design territories were generated
   and scored (`63-design-territories`), capable of carrying the
   journey above, a `design-dna.md` was produced and treated as
   binding, and `64-ai-aesthetic-detector` cleared both the pre-build
   territory check and the post-build `/aesthetic-gate` §6 check —
   with any genericness verdict resolved by re-selecting/re-generating
   a territory, never by patching surface values on the one that
   failed.
1. The Core Argument is clear.
2. Every section earns its place.
3. The visual register is intentional.
4. The hero is not a generic SaaS composition.
5. Navigation is contextually justified.
6. Pricing is contextually justified when present.
7. Footer retains product identity.
8. Patterns were adapted rather than blindly copied.
9. No unsupported claims were fabricated.
10. Responsive behavior is intentional.
11. If the page uses scroll storytelling, a Scroll Storyboard and
    Narrative Payload existed *before* implementation — not
    reconstructed afterward to justify what got built.
12. `/aesthetic-gate` has been run — not skipped, not replaced with a
    lighter inline check — and returned `RELEASED`. On a scroll-driven
    page, that includes its Storytelling Surface Check specifically,
    not just the general score.
13. The final result is specific to the product rather than merely
    "premium-looking."

The objective is not to make every landing page look award-winning.

The objective is to make every landing page look like the strongest,
most appropriate expression of its particular product.
