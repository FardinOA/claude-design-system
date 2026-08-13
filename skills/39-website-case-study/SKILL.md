---
name: website-case-study
description: Use this skill whenever a website, product, or interface needs to be reverse-engineered for reusable design and engineering lessons — a competitor site, an inspiration reference, an Awwwards/Land-book find, a screenshot, or any third-party product worth studying. Runs every finding through the full extraction chain (product/business context → user + job-to-be-done → design problem → constraints → design decision → why it works → tradeoff → observed outcome → transferability → reusable principle → pattern/anti-pattern) and separates every observation into four levels (surface aesthetic → design pattern → design principle → product context) so a case study teaches transferable reasoning, never visual imitation. Opens with an Observation Capability Check (what the current session can actually inspect — screenshots, source/DOM, live interaction, scrolling, animation, responsive states, performance) and never claims scrolling, hovering, clicking, dragging, live animation, transition timing, responsive reflow, interaction states, loading states, cursor effects, sticky behavior, or video behavior was observed unless that capability actually exists this session — every finding carries a Finding/Evidence/Evidence type/Confidence/Why-it-matters record instead. Produces two outputs: a human-readable case study (product/business context, Product DNA, Category Context, experience map and arc, section-by-section anatomy, transition intelligence, information/visual/motion/responsive/psychology/conversion analysis, Design DNA, a rated pattern library with false friends and anti-patterns flagged separately, decision rules, a Design Decision Graph) and a condensed, machine-reusable Design Intelligence Record (reuse matrix, retrieval tags, source-traceable patterns) a future session can consult when building an unrelated product in the same category — never a template to clone. Checks new findings against existing patterns/principles before writing, and records contradictions explicitly rather than silently overwriting them. Trigger on requests like "analyze this website," "what can we learn from this site," "study this competitor," "reverse-engineer this landing page," "write a case study on X" — even if the user doesn't name this skill directly. Never describe what something looks like without explaining why it works, never memorize pixels over principles, never assert an interaction or animation that wasn't actually observed, and never confuse "this looks good" with an analysis.
---

# Skill 39 — Website Case Study

**Role modeled:** Design Intelligence Researcher — UX researcher, creative
director, frontend architect, and Awwwards judge, applied outward at a
product you didn't build, instead of your own
**Consulted:** any time a third-party site, screenshot, or interface
needs to be studied for reusable lessons — before starting a new
product (grounds `design-philosophy`'s register decisions in real
references instead of guesswork), when a stakeholder says "make it
feel like X," or standalone as research. Independent of build order —
usable before `01` or after `38`.
**Depends on:** applies the analytical lenses already defined by
`03-layout-system`, `04-typography`, `05-color-system`,
`08-visual-hierarchy`, `12-mobile-design`, `13-responsive-design`,
`18-copywriting`, `19-motion-principles`, `22-scroll-storytelling`,
`23-microinteractions`, `29-performance-engineer`,
`30-accessibility-specialist`, `33-awwwards-judge`,
`43-information-architect` (site mapping), `44-product-psychology`
(trust/conversion analysis) — outward, at a site you didn't build,
rather than re-deriving each analysis from scratch
**Feeds into:** `01-design-philosophy` (register decisions grounded in
real references), `11-landing-page-design` (a growing pattern library
instead of re-deciding hero/nav/footer choices from zero every time),
`patterns/` (every extracted pattern is written there, persisting
across research sessions — see §7)

---

## 1. Purpose

The job is not to describe a website. It's to reverse-engineer *why* its
product, design, engineering, and psychology decisions work together the
way they do, separate what's genuinely transferable from what's specific
to this one brand, and extract lessons a future, unrelated product could
actually reuse. A case study that ends in "it looks premium" taught
nothing — a case study that ends in "restraint reads as trust because it
removes every signal that would normally justify a price" taught
something transferable.

A website is a collection of *solved design problems*. Every meaningful
finding runs through the full extraction chain (§3's Extraction Chain
mental model) from the surface all the way to a transferability rating —
skipping straight from "what it looks like" to "use this" is exactly
the shortcut this skill exists to close.

Over many studies, this accumulates into a *design decision system*:
product context → emotional register → relevant principles → relevant
patterns → tradeoffs → direction, not a mood board of things that
looked nice once. The goal is never "make the new thing look like the
references" — it's "use the accumulated evidence from excellent design
to make a better decision on a product these references never saw."
The system should remember *why*, not merely *what*.

For a large or complex site, `/case-study` runs this same skill with
Phase 3's analytical lenses (visual, motion, technical, narrative/
psychology) parallelized across independent agents instead of one long
serial pass — the lenses don't depend on each other's findings, so they
parallelize cleanly. For a smaller site, running this skill directly in
one pass is simpler and sufficient.

**This is not necessarily a browser.** The agent running this skill may
only have `WebFetch`, source/DOM inspection, or supplied screenshots and
images — no interactive browser automation. That constraint doesn't
lower the bar for a case study; it changes what's allowed to be claimed
as fact. Phase 0's Observation Capability Check (§7) exists specifically
to state, up front, what this session can and can't actually inspect —
and nothing later in the study is allowed to claim more than that check
supports. A case study that never scrolled the page does not get to
describe how a scroll animation feels.

**The output is not a website, it's design intelligence.** A case study
that could be regenerated from memory as "here's what site X looks
like" hasn't done its job. The job is to leave behind two things a
future, unrelated project can actually use: a human-readable case study
(the full reasoning, in narrative form) and a condensed, machine-
reusable **Design Intelligence Record** (§7, end) — decisions,
patterns, relationships, constraints, and the reasons behind them,
tagged for retrieval by product category. Never store the website
itself as a template to be cloned; store why its decisions worked, so a
future session can decide whether the same reasoning applies to a
product this reference never saw (§7's Non-Copying Rule).

---

## 2. Philosophy

**A screenshot is not a case study.** A screenshot shows *what*. This
skill exists to determine *why* — what problem a decision solves, what
it costs, and what would break if it were removed. If an observation
could be written by looking at a still image with the sound off, it
hasn't gone deep enough yet.

**Observe fully before judging any of it.** First impressions bias what
gets noticed afterward. Judging the hero before ever reaching the
pricing page, the empty state, or the 404 produces a case study of a
first impression, not of the product.

**This system already has the analytical vocabulary — use it outward.**
This plugin didn't build typography, color, motion, and accessibility
rules for one direction only. The same lenses that govern *your* product
apply just as rigorously to *studying someone else's* — reapplying them
here, instead of re-deriving "how to analyze typography" from scratch,
is what makes research and practice speak the same language.

**Teach principles, not trivia.** "This site uses a lot of whitespace"
is trivia. "Whitespace here scales with section importance, not
uniformly (`layout-system` §6.3), which is why the pricing section reads
as the most consequential moment on the page" is a principle — restate
it, and it applies to the next product too.

**Reasoning over reproduction, always.** "Large serif heading = premium"
is not a lesson — it's a correlation mistaken for a mechanism. The
lesson is "large editorial typography can create a premium/editorial
perception when the emotional register supports it, the message stays
short enough to preserve hierarchy, and the surrounding UI stays
restrained" — a rule that tells a future product *when* to reach for
the technique and when not to, not a rule that says to copy the font
size.

**Do not memorize pixels.** Exact hex values, font sizes, spacing
values, border radii, section heights, animation durations, screenshot
positioning, copy, and component dimensions are not primary reusable
knowledge — unless the value itself is the actual subject of the study
(e.g. a study specifically about a duration budget). Prioritize
hierarchy, relationships, constraints, information architecture, visual
roles, interaction logic, narrative sequencing, motion purpose,
component behavior, tradeoffs, decision rules, accessibility
implications, performance implications, and transferability instead.

**Do not flatter the reference.** Visually impressive is not the same
as good UX. Minimal is not automatically premium. Animated is not
automatically better storytelling. Whitespace is not automatically
sophistication. Complexity is not automatically creativity. A popular
pattern is not automatically appropriate for the next product. Every
one of these has to be argued from the specific evidence in front of
you, not assumed.

**Never claim what wasn't observed.** "Feels smooth," "animates
elegantly on scroll," "reflows gracefully on mobile," "the hover state
is delightful" — every one of these is an interaction or motion claim,
and every one requires the capability to actually see it happen, not
just to read that it's implemented. If the tooling available this
session can only fetch static source, the honest finding is "an
animation/transition implementation exists in source; live behavior
could not be verified" — not a smoothed-over guess dressed as
observation. Guessing plausible-sounding motion/interaction detail is a
worse failure than leaving it blank, because it teaches a future
session to trust a claim nobody actually checked.

**Store decisions, not templates.** The reusable unit leaving this
skill is never "here's the layout" — it's the problem, the constraint,
the decision, why it worked, the tradeoff, the register it depends on,
and when to reuse or avoid it. A future session should be able to make
a *better* decision for an unrelated product because of this study,
never simply *copy* this product's decision.

---

## 3. Mental Models

**The Extraction Chain.** Every meaningful finding traces this full
path, not a shortcut through the middle of it:

```text
WEBSITE
  ↓
PRODUCT / BUSINESS CONTEXT
  ↓
USER + JOB TO BE DONE
  ↓
DESIGN PROBLEM
  ↓
CONSTRAINTS
  ↓
DESIGN DECISION
  ↓
WHY THE DECISION WORKS
  ↓
TRADEOFF
  ↓
OBSERVED OUTCOME
  ↓
TRANSFERABILITY
  ↓
REUSABLE PRINCIPLE
  ↓
PATTERN / ANTI-PATTERN
```

A finding that jumps from "website" straight to "pattern" without
passing through the problem it solved and the tradeoff it accepted
hasn't actually been extracted — it's been copied. §7's Design Problem
and Design Decision blocks are how this chain gets written down
explicitly, link by link, for every decision that matters.

**The Four Levels.** Every observation gets sorted, explicitly, into
one of four levels — collapsing them is the single most common way a
case study degrades into a mood board:

1. **Surface / Aesthetic** — what literally appears (serif typography,
   dark background, rounded cards, oversized image).
2. **Design Pattern** — the reusable interaction or structural solution
   the surface detail is an instance of (editorial hero, progressive
   disclosure, scroll-driven storytelling, comparison cards).
3. **Design Principle** — the underlying reasoning that makes the
   pattern work (progressive disclosure reduces initial cognitive load;
   motion should reinforce spatial continuity; whitespace can create
   perceived importance *when the content justifies it*).
4. **Product Context** — when and why the decision is actually
   appropriate (luxury ecommerce vs. financial dashboard vs. developer
   tool vs. editorial publication).

A pattern-library entry lives at Level 2, grounded in a Level 3
principle, scoped to Level 4 contexts. Never present a Level 1
observation ("uses a lot of whitespace") as if it were a Level 3
principle ("whitespace creates sophistication") — that's the exact
collapse that turns research into cargo-culting.

**The Observation Capability Boundary.** Before any finding can be
evidence-scaled, the session has to know what it's actually capable of
inspecting — a screenshot-only session and a live-browser session don't
earn the same claims. §7's Phase 0 (Observation Capability Check) makes
this explicit at the start of every study: what tool(s) are available,
whether screenshots/DOM/source can be obtained, and whether scrolling,
hover, click, drag, live animation, or responsive states can actually
be triggered and seen. Every later section is read against this
boundary — a claim the boundary doesn't support isn't a weaker version
of the finding, it's not a finding at all, and gets written as
`UNKNOWN` / "could not be verified" instead.

**The Five-Level Evidence Scale.** Every finding states exactly one:

- **OBSERVED** — directly visible or directly experienced (includes
  **DIRECTLY OBSERVED** cases — e.g. a screenshot actually captured
  mid-interaction or mid-animation, not just the resting state).
- **SOURCE-SUPPORTED** (also called **SOURCE-DERIVED** when the
  evidence specifically comes from reading DOM/CSS/JS/markup rather
  than a rendered view) — explicitly documented by the company, design
  team, code, an article, documentation, or another authoritative
  source. Source-derived evidence establishes that something is
  *implemented*, not that it *renders or behaves* a given way — those
  are separate claims (§7's Motion Intelligence and Evidence Model make
  this split explicit).
- **STRONG INFERENCE** — not explicitly documented, but strongly
  supported by repeated evidence in the experience.
- **WEAK INFERENCE** — a plausible explanation that cannot be
  confidently established. (STRONG and WEAK INFERENCE are jointly
  **INFERRED** wherever a single, coarser label is more useful than the
  two-way split.)
- **UNKNOWN** — cannot be verified. Never invent an explanation to fill
  this in; say so instead.

This is the canonical scale; the domain-specific labels used elsewhere
in this skill are applications of it, not separate systems — a
performance claim's **Measured** is OBSERVED with an instrumented
number attached, its **Observed** (uninstrumented) is still OBSERVED,
its **Inferred** is STRONG or WEAK INFERENCE depending on signal
strength, and its **Unknown** maps directly. Same for accessibility's
Observed / Potential risk / Requires code verification, and for the
Observation Capability Check's own OBSERVED / DIRECTLY OBSERVED /
SOURCE-DERIVED / INFERRED / UNKNOWN classification (§7, Phase 0). Never
turn an inference into a stated fact regardless of which label set is
in use.

**Evidence Type, alongside Evidence Level.** The Five-Level scale says
*how confident* a finding is; it doesn't say *what kind* of evidence
produced that confidence — two OBSERVED findings from a screenshot and
from reading the DOM rest on different signals, and a future reader
benefits from knowing which. §7's Evidence Model attaches an explicit
**Evidence type** to every finding not already carried by a Design
Problem/Decision/Pattern block: Visual observation, DOM/source
evidence, Screenshot evidence, Interaction observation, Animation
observation, Responsive observation, Copy/content evidence,
IA/navigation evidence, Performance measurement, Accessibility
evidence, Inference, or Unknown. Alongside it, a coarser **Confidence**
band (HIGH / MEDIUM / LOW) is used wherever a quick, scannable read
matters more than the fine five-level gradient — HIGH maps to OBSERVED
or a clear, repeated SOURCE-SUPPORTED signal, MEDIUM to STRONG
INFERENCE, LOW to WEAK INFERENCE. `UNKNOWN` is never a confidence
level — it means no finding gets asserted at all.

**False Friends Are Not Anti-Patterns.** An anti-pattern is a decision
that's simply wrong. A false friend is worse to miss, because it looks
right: a pattern that *appears* broadly reusable but actually carries a
hidden dependency that only holds in its original context. "Large
animated product UI in the hero" looks like a reusable premium-SaaS
move — until the hidden dependency (the product's own interface has to
be visually self-explanatory) is missing, at which point copying it
produces an expensive, meaningless hero. §7's False Friend block exists
specifically to catch these before they get recommended.

**Category Convention vs. Product-Specific Decision.** For every major
decision, classify which of five things is actually happening:
**category convention** (this is just how the genre works),
**category evolution** (the genre is visibly shifting and this is an
early instance), **product-specific decision** (this diverges because
of a real constraint unique to this product), **brand-specific
decision** (this diverges for brand-identity reasons, not a functional
constraint), or **experimental/novel** (nothing established yet
explains this). Skipping this classification is how a system
incorrectly learns "all SaaS websites should look like this" instead of
"these are common SaaS conventions; this product deliberately diverges
here, because of this constraint."

**Product DNA vs. Design DNA — different altitudes, both required.**
These are easy to collapse into one thing; they aren't. **Product DNA**
(§7, Phase 1.5) is business/positioning identity — category, audience,
business model, conversion goal, emotional register, trust and
differentiation strategy — extracted early, largely from what the site
says about itself and how it's structured, before the visual lenses run.
**Design DNA** (§7) is the whole-site visual-and-interaction-system
synthesis, written last, after typography/color/layout/motion have all
been analyzed. They should agree; when they don't (a product that
positions itself as premium but executes as generic SaaS, say), that
disagreement is itself a finding worth recording, not a contradiction to
quietly resolve in either direction.

**Category Context is a whole-site rollup, not a per-decision label.**
The Category Convention vs. Product-Specific classification above
answers "what is this *one* decision doing." Category Context (§7,
Phase 1.5) asks the aggregate question: primary/secondary category, what
the site follows as pure category convention, what it deliberately
deviates from, and what a *different* product in the same category could
learn from the deviation without copying it outright. This is the single
biggest lever for future retrieval — a pattern library searchable by
category answers "what should I consider for another fintech onboarding
flow," not just "what did this one site do."

**The Screenshot Trap.** The most common failure mode in this kind of
analysis: describing pixels instead of decisions. Every observation
should survive the question "so what would happen if this were removed
or changed?" — if there's no answer, it wasn't an analysis yet.

**Phase-Gated Exploration.** Understand the product → explore the
complete surface via the Experience Map (§7) → record observations
without judging → apply the analytical lenses → extract patterns/
principles through the full extraction chain → critique → check against
existing knowledge → synthesize decision rules → write lessons.
Skipping straight to the report from a first look at the hero collapses
all of this into a first impression wearing the format of an analysis.

**Borrowed Lens, Not Reinvented Lens.** Typography gets analyzed through
`04-typography`'s actual framework (hierarchy from weight/contrast, not
size alone; the two-weight discipline). Color through `05-color-system`
(is there evidence of a systematic ramp, or eyeballed one-offs). Motion
through `19-motion-principles` (does every animation answer a "why").
Responsive behavior through `13-responsive-design`'s actual test — does
the layout genuinely *reflow* at breakpoints (different column counts,
different information priority, different navigation pattern) or does
it just resize the same structure smaller, and mobile-specific
interaction through `12-mobile-design` (touch target sizing, thumb
reach, what got deprioritized on the small screen and why). Accessibility
through `30-accessibility-specialist`'s actual checklist. Scroll-driven
narrative through `22-scroll-storytelling`'s vocabulary (trigger-once
vs. scroll-scrubbed, narrative budget). Spectacle through
`33-awwwards-judge`'s Genre Comparison Test. Applying someone else's
site to this plugin's own rubrics is what turns research into something
the rest of the system can use.

**The Narrative Arc.** Marketing pages tend to follow a
hook → problem → agitation → solution → proof → objection-handling →
CTA shape — the same underlying logic as `11-landing-page-design`'s
Objection Mapping, run in reverse to infer what someone else decided to
address, in what order, and what they chose to leave out. For scroll-
driven surfaces specifically, classify what scrolling actually *does*:
mere navigation, progressive content reveal, spatial storytelling,
transformation, cinematic narrative, product demonstration, or some
combination — and state which, with evidence, rather than assuming
"there's scrolling" means "there's a story" (`22-scroll-storytelling`'s
own distinction between a real sequential arc and effects applied to
content with no story to tell).

**Contradiction Is Data, Not an Error.** When a new reference's evidence
conflicts with an already-recorded pattern or principle, that
contradiction is itself valuable knowledge — it usually means the
existing rule was under-scoped (missing a context boundary), not that
one of the two studies is simply wrong. Silently overwriting the old
entry destroys that signal; recording the contradiction preserves it.

**Three or More References Deserve a Synthesis.** A single case study
teaches one product's answer to a problem. When `patterns/<category>/`
already holds two entries addressing the same underlying problem and a
third study finds it again, the individually-true findings compound
into something more valuable: the common principle, isolated from any
one implementation, plus the contextual variation that actually
explains why the implementations differ (Decision Tree 6.4).

---

## 4. Principles

1. **Every observation is sorted into one of the Four Levels** (§3),
   and Level 1 is never presented as if it were Level 3.
2. **Every meaningful finding runs the full Extraction Chain** (§3) —
   from product/business context through to a stated transferability
   rating, not a shortcut from "website" straight to "pattern."
3. **The complete experience is explored before any of it is judged** —
   hero, nav, scroll, hover, forms, pricing, footer, empty/error/loading
   states, 404, dark mode, responsive behavior, not just the first
   viewport.
4. **This plugin's own lenses are applied outward, not re-derived** —
   cite the specific skill and rule being applied, every time.
5. **Every extracted pattern states purpose, why it works, when to use
   it, when *not* to, its failure modes, a transferability rating, and
   a confidence rating** — a pattern with no boundary condition is a
   trend, not a lesson, and a pattern with no stated failure mode
   hasn't been stress-tested yet.
6. **Every finding is evidence-scaled per the Five-Level Evidence
   Scale** (§3), never asserted as fact beyond what it actually is.
7. **Existing knowledge is checked before anything new is written** —
   a close match gets strengthened with the new source, not duplicated;
   a genuine conflict gets recorded as a contradiction, not silently
   resolved in either direction; three or more matches get synthesized.
8. **False friends are identified explicitly, separately from
   anti-patterns** — a pattern that looks reusable but carries a hidden
   dependency is a distinct, more dangerous failure mode than a pattern
   that's simply wrong.
9. **The strongest findings get converted into decision rules**
   (IF/AND/THEN) and traced in a Design Decision Graph — the output
   should let a future session *choose* an approach for an unrelated
   product, not just admire this one.
10. **Remember why, not what** — pixel-exact values are never the
    primary reusable takeaway (§2), unless the study is specifically
    about that value.
11. **The output is teaching material for future products**, not a
    review of this one — every section should answer "so what do I do
    differently next time," including an explicit "what should NOT be
    learned from this" check.
12. **Nothing is claimed beyond what the Observation Capability Check
    supports** — scrolling, hovering, clicking, dragging, live
    animation, transition timing, responsive reflow, interaction
    states, loading states, cursor effects, sticky behavior, and video
    behavior are never asserted as observed unless the tooling actually
    performed or captured them, or they were explicitly supplied as
    evidence (§3, §7 Phase 0).
13. **Every study produces two outputs** — a human-readable case study
    and a condensed, machine-reusable Design Intelligence Record (§7,
    end) — and the second is judged by whether it changes a future
    decision, not by how long it is.
14. **Store decisions, not templates** (§2) — the reusable unit is
    always the reasoning (problem, constraint, decision, tradeoff,
    register, reuse/avoid conditions), never the layout, copy, brand
    asset, or proprietary interaction itself (§7's Non-Copying Rule).

---

## 5. Rules

- Never write "looks modern," "feels premium," "looks clean," or any
  unexplained adjective — name the actual mechanism (a contrast ratio, a
  spacing rhythm, a restrained palette, whatever it specifically is).
- Never judge before completing the full exploration phase.
- Never limit exploration to the hero/first viewport — the footer, empty
  states, 404 page, and form validation are where genericism and
  craft-allocation choices are most revealing (`design-philosophy`
  §6.2's craft-allocation model is exactly what to check for there).
- Never assert an engineering stack, library, or accessibility
  compliance with false certainty — state the Five-Level Evidence Scale
  explicitly (§3), and never claim WCAG compliance from a screenshot
  alone.
- Never extract a "pattern" with no stated when-NOT-to-use boundary, no
  stated failure mode, and no transferability rating — a technique with
  no limit isn't reusable, it's a screenshot with commentary.
- Never re-derive an analysis this plugin's other skills already own —
  cite and apply them (§3, Borrowed Lens) instead of reinventing
  typography/color/motion/accessibility/performance rules from scratch.
- Never assume a popular or widely-copied pattern is automatically
  appropriate — popularity is evidence of frequency, not evidence of
  fit for the next, unrelated product.
- Never silently overwrite an existing pattern or principle that this
  new reference's evidence contradicts — record it as a contradiction
  (§6.4) so the context-dependency gets surfaced, not erased.
- Never skip the "what NOT to learn" check (§7) — every reference
  invites at least one superficial, wrong lesson, and naming it
  explicitly is what stops it from being drawn later.
- Never treat a pixel-exact value (a hex code, a duration, a border
  radius) as the primary reusable lesson from a pattern, unless the
  study is specifically about that value (§2).
- Never fabricate an "Alternative considered" for a Design Decision
  block — if the actual design team's decision process isn't
  documented, the field is `Unknown`, not a guess dressed as history.
- Never fold a false friend into the generic anti-patterns list — flag
  it with its own hidden-dependency structure (§7) so a future reader
  understands *why* it looks safe to copy and isn't.
- Never state that scrolling, hovering, clicking, dragging, a live
  animation, transition timing, a responsive reflow, an interaction
  state, a loading state, a cursor effect, sticky behavior, or video
  behavior was observed unless the Observation Capability Check (§7,
  Phase 0) confirms the tooling actually performed or captured it, or
  it was explicitly supplied as evidence — write "could not be
  verified" and still analyze the static structure instead.
- Never promote a finding to `patterns/` without full source
  traceability — source site, page/section, evidence type, date
  studied, confidence (§7, §20-equivalent Pattern Storage rules) — an
  orphan pattern with no provenance doesn't get written.
- Never leave a "Confidence: HIGH/MEDIUM/LOW" or Five-Level Evidence
  label standing without the paired Evidence type naming what
  specifically produced it (§3, §7's Evidence Model).
- Never promote a Category H finding (Decision Tree 6.7 — a generic
  template convention with no deviation, no unusual execution, and no
  decision behind it) to `patterns/`, no matter how strong its
  evidence or confidence rating — good sourcing on a non-decision still
  produces a non-pattern.

---

## 6. Decision Trees

### 6.1 "Is this a reusable pattern, or a one-off?"
```
Would this technique still make sense applied to a different product in
a different register?
├─ Yes → It's a pattern. Run it through the Extraction Chain (§3) and
│        extract with purpose / why-it-works / when-to-use /
│        when-not-to-use / failure modes / transferability rating /
│        confidence / implementation notes.
└─ No, it only works because of this specific brand/content/context →
   Note it as a context-specific choice, not a transferable pattern —
   forcing it into the pattern library teaches the wrong lesson.
```

### 6.2 "What evidence level applies to this finding?"
```
Does the Observation Capability Check (§7, Phase 0) confirm this
session can actually see/verify this kind of thing at all?
├─ No → UNKNOWN. Stop here — do not proceed to infer a specific
│       behavior (timing, easing, hover feel, reflow) the tooling
│       structurally cannot confirm; source-derived implementation
│       evidence, if any, is still fine to report as SOURCE-SUPPORTED.
└─ Yes → continue:

Directly visible or directly experienced?
├─ Yes → OBSERVED.
└─ No →
   Explicitly documented by the company, design team, code, or another
   authoritative source?
   ├─ Yes → SOURCE-SUPPORTED.
   └─ No →
      Strongly supported by repeated evidence in the experience, even
      without documentation?
      ├─ Yes → STRONG INFERENCE.
      └─ No →
         A plausible explanation that can't be confidently established?
         ├─ Yes → WEAK INFERENCE.
         └─ No real signal at all → UNKNOWN. Say so; never fabricate.
```

### 6.3 "Is this a visual observation or a psychology observation?"
```
Is this describing a visual property (spacing, color, size), or the
effect that property has on trust/urgency/behavior?
├─ Visual property only → That belongs in Visual Design/Typography/
│  Color, not Psychology — don't relabel a spacing observation as
│  "builds trust" without stating the causal link.
└─ Behavioral/emotional effect, with the visual mechanism that causes it
   named → That's a genuine Product Psychology observation.
```

### 6.4 "Does this contradict existing knowledge, or complete a synthesis?"
```
Check patterns/<category>/ and this reference's closest analogues before
writing anything new.
├─ No close match exists → Write the new pattern/principle normally.
├─ One close match exists and this evidence agrees/adds nuance →
│  Strengthen the existing file: add this source, add the variation,
│  note when the variation is useful — don't create a near-duplicate
│  file.
├─ One close match exists and this evidence conflicts with it → Do not
│  silently pick a winner. Record explicitly: the existing principle,
│  the new evidence, why they appear to differ, the likely context
│  boundary causing the difference, and whether the existing entry's
│  when-to-use/when-not-to-use needs to be narrowed as a result.
└─ Two existing matches already exist and this is the third reference
   on the same underlying problem → Write a synthesis entry (§7):
   common principle + contextual variation + strongest reusable rule +
   known failure modes + a recommended decision tree, not a fourth
   near-identical pattern file.
```

### 6.5 "Pattern, false friend, or anti-pattern?"
```
Does the technique, applied elsewhere, produce a good result?
├─ Yes, reliably, within a statable context → Pattern (6.1).
├─ It looks like it should generalize, but depends on a hidden
│  condition specific to this reference (a capability, an asset, a
│  trust level already established) → False Friend (§7) — flag the
│  hidden dependency explicitly, separate from anti-patterns.
└─ No, it's simply the wrong decision, in this context or generally →
   Anti-pattern (§7) — a violated principle, user problem, or
   measurable consequence must be named; personal taste isn't enough.
```

### 6.6 "Does this observation get promoted to `patterns/`, or stay in the case study only?"
```
Does it represent a meaningful, reusable design decision — not just an
attractive detail (a nice photo, a pleasant color someone happened to
pick)?
├─ No → Keep it in the case study only.
└─ Yes →
   Is there sufficient evidence — a stated Evidence type and Confidence
   (§3, §7)?
   ├─ No → Keep it in the case study only, flagged for re-study if a
   │       stronger source turns up later.
   └─ Yes →
      Is it reusable outside this specific site, with context, register,
      and limitations documented (6.1)?
      ├─ No → Keep it in the case study only — it's a context-specific
      │       choice, not a transferable pattern.
      └─ Yes → Promote to `patterns/<category>/`, with full source
              traceability attached: source site, page/section,
              evidence type, date studied, confidence. No pattern file
              is written without all five.
```

### 6.7 "Pattern, or generic template convention?" (the A–H classifier)

Run this on anything that survives 6.6, before writing the file — 6.6
gates *whether* something is well-evidenced and reusable in principle;
this gates whether it's actually a **decision** worth teaching, versus
merely what every site in the category does with no decision behind
it. A finding can pass 6.6 (well-evidenced, technically transferable)
and still be Category H — evidence and genericism are independent
axes. Classify into exactly one of eight categories:

```
A — Product-specific mechanism. Solves a problem unique to this
    product's actual constraints (not just its brand). Highest pattern
    value — extract in full.
B — Category-defining convention, executed with unusual craft. It's
    the standard move for this category, but the execution reveals a
    real, statable technique (a specific mechanism, not just "did it
    well"). Extract it, but label it explicitly as convention-plus-
    craft, not invention — the reusable lesson is the execution
    technique, not "have this section at all."
C — Brand-specific variation on a category convention. Diverges from
    the norm for identity reasons, not a functional constraint.
    Extract as a documented variation, with the brand-specific
    reasoning stated so it doesn't get mistaken for a universal
    upgrade.
D — Category evolution / emerging convention. The genre is visibly
    shifting and this is an early, still-uncommon instance. Extract
    and timestamp it explicitly as early-stage — its transferability
    may look different in two years.
E — Cross-category transferable principle. The underlying mechanism
    generalizes past this product's own category entirely. Rare;
    when genuinely found, this is the highest-value output the whole
    skill produces.
F — Execution-quality signal only. Proof of baseline competence
    (consistent spacing, correct contrast, no layout bugs) with no
    distinct decision behind it. Worth noting as evidence the site is
    well-built; not a pattern-library entry — competence isn't a
    technique.
G — Aesthetic preference with no stated mechanism. "This color looks
    nice," "this photo is appealing" — no causal link to a user
    problem or design decision. Not a pattern. If a mechanism can be
    named, it isn't actually Category G — reclassify.
H — Generic template convention. This is simply how every site in the
    category does it, full stop — no deviation, no unusual execution,
    no craft signal, no decision to point to. Carries no design
    intelligence.
```

```
Does the finding show evidence of an actual decision (a constraint it
solves, a deliberate deviation, or an unusually well-executed
mechanism) — or would literally any competent site in this category
have produced the same thing by default?
├─ Shows a real decision or a distinct mechanism → Classify A–E per
│  the branches above; promote per 6.6's evidence/reusability gates.
├─ Shows competence but no distinct decision (consistent, correct,
│  unremarkable) → F. Note in the case study as evidence of quality;
│  do not promote to `patterns/`.
├─ Shows appeal but no stated mechanism connecting it to a user
│  problem → G. Do not promote; if a mechanism later becomes statable,
│  reclassify and reconsider.
└─ No deviation, no craft signal, no decision at all — pure category
   default → H. Never promote to `patterns/`, regardless of how well
   the evidence is sourced or how confidently it was observed. Note it
   in the case study only, if at all, as "category convention, not a
   design decision" — this is the specific case the Category
   Convention vs. Product-Specific classifier (§3) exists to catch
   before it gets mistaken for a lesson.
```

---

## 7. Best Practices

**Phase 0 — Observation Capability Check.** Before identifying the
reference or forming any impression, record what this session can
actually inspect. This gates every claim made downstream — it is not a
formality to skip past:

```text
## Observation Capability

URL / source:
Tool(s) available this session: (WebFetch / source-DOM inspection /
  supplied screenshots or images / live browser automation, if any)
Screenshots obtainable: Yes / No / Only what was supplied
DOM or page source inspectable: Yes / No
Live interaction possible (click / hover / drag / type): Yes / No
Scrolling performable: Yes / No
Animation observable in motion (not just present in source): Yes / No
Responsive / breakpoint states observable: Yes / No
Network or performance data available: Yes / No
Authenticated / gated areas reachable: Yes / No
```

Every finding in the study is then classified as one of:

- **OBSERVED** / **DIRECTLY OBSERVED** — actually seen through an
  available tool this session (a rendered screenshot, a fetched and
  rendered page, a supplied image) — DIRECTLY OBSERVED specifically
  when the behavior itself was captured (mid-hover, mid-animation), not
  just the resting state.
- **SOURCE-DERIVED** — established by reading DOM/CSS/JS/markup, not by
  seeing the rendered behavior. Establishes that something is
  *implemented*; whether it *renders or behaves* a given way is a
  separate, unconfirmed claim.
- **INFERRED** — not directly seen or sourced, but a reasonable
  conclusion from repeated, consistent evidence elsewhere in the study
  (spans STRONG/WEAK INFERENCE, §3, depending on signal strength).
- **UNKNOWN** — no signal this session can produce. Never converted
  into an assertion — state it as unknown and move on.

This is the Five-Level Evidence Scale (§3) applied specifically to what
the *tooling* can confirm. If live browser interaction, scrolling,
hover/click, or rendered animation is unavailable, say so explicitly
here, once, so every later "could not be verified" note in the report
is a restatement of a known constraint rather than a surprise excuse
invented mid-section.

**Phase 0.5 — Identify the reference before analyzing it.** Reference
name, type (screenshot / live site / product), product category,
industry, primary surface, target audience (if observable), likely
business model, primary user goal, primary business goal, emotional
register, visual character, interaction intensity, information density,
conversion intensity. Anything not establishable from the supplied
material gets written as "Unknown from provided evidence," never
invented.

**The Evidence Model — attach this to every significant finding not
already carried by a Design Problem/Decision/Pattern/Transferability
block below.** A section-anatomy observation, a transition, a motion
claim, a responsive claim, a design-system value — anything not already
wrapped in one of this skill's other structured blocks — gets written
in this explicit form, never as a bare sentence with an implied,
unstated evidence level:

```text
## Finding

Finding:
Evidence:
Evidence type: (Visual observation / DOM-source evidence / Screenshot
  evidence / Interaction observation / Animation observation /
  Responsive observation / Copy-content evidence / IA-navigation
  evidence / Performance measurement / Accessibility evidence /
  Inference / Unknown)
Confidence: HIGH / MEDIUM / LOW (crosswalks to §3's Five-Level scale:
  HIGH = OBSERVED or a clear, repeated SOURCE-SUPPORTED signal;
  MEDIUM = STRONG INFERENCE; LOW = WEAK INFERENCE. UNKNOWN is not a
  confidence level — it means no Finding gets written, or the Finding
  explicitly states nothing could be established.)
Why it matters:
```

Example:

```text
Finding: Hero uses a split visual/editorial composition.
Evidence: Desktop screenshot plus DOM structure showing a two-column
  grid — copy on one side, imagery on the other.
Evidence type: Visual observation + DOM-source evidence.
Confidence: HIGH.
Why it matters: splits attention between message and proof in the
  first viewport instead of asking either to carry the argument alone —
  relevant to any product where the value prop needs both a claim and a
  credibility signal up front.
```

Never write "the hero smoothly animates into view" from source code
alone. Write: "the source contains an animation implementation on the
hero; live motion — timing, easing, whether it actually plays smoothly
— could not be verified this session" (§9 has the full weak/strong
example pair).

**Phase 1 — Understand the product before opening a second page.**

```text
## Product Context

Product:
Category:
Primary audience:
Secondary audience:
Primary job-to-be-done:
Business model:
Primary conversion:
Product maturity:
Competitive category:
Register:
Positioning:
Major user objections:
What the site needs to convince the visitor of:
Evidence:
Confidence: (Five-Level Evidence Scale, §3)
```

Everything downstream is judged against this, not against taste in the
abstract. Mark anything unknown as `Unknown` — never fabricate.

**Phase 1.5 — Extract Product DNA and Category Context.** Sharpen
Phase 1's Product Context into two outputs reused verbatim in the final
Design Intelligence Record (§7, end):

```text
## Product DNA

Product category:
Audience:
Business model: (if discoverable)
Primary conversion goal:
User intent:
Emotional register:
Brand personality:
Trust strategy:
Differentiation strategy:
Information density:
Content strategy:
Visual personality:
Motion personality: (source-derived/implemented only at this stage —
  verified motion is established later in Motion Intelligence)
Interaction personality:
Conversion strategy:
Evidence:
Confidence:
```

Then answer explicitly: **what makes this website feel like *this*
product rather than a generic website in its category?** A Product DNA
block that could describe three competitors equally well hasn't found
the actual signature yet — keep pressing until swapping in a
competitor's name would make the answer read false.

Product DNA is not the same artifact as the whole-site **Design DNA**
synthesized later (§7) — see §3's Product DNA vs. Design DNA mental
model for why both are required and what it means if they disagree.

```text
## Category Context

Primary category:
Secondary category:
(closest fit from: project management SaaS, developer tools, AI SaaS,
fintech, ecommerce, consumer productivity, enterprise software,
creative software, healthcare, education, marketplace, or another
category the evidence actually supports — never a forced match)

## Category conventions
What this site follows that's standard for its category — cite the
convention, not just "this is common."

## Category deviations
What it deliberately does differently, and why that appears deliberate
rather than an oversight (§3's Category Convention vs. Product-Specific
Decision model, applied here at the whole-site level).

## Differentiation opportunities
What a *different* product in the same category could learn from this
site's approach — the mechanism, not the surface — without copying it
outright (§7's Non-Copying Rule applies directly here).
```

**Phase 2 — Explore the complete surface before analyzing any of it,
strictly within what Phase 0 confirmed is inspectable.** Landing,
navigation (all states, dropdowns, mega-menus), scroll behavior, hover
and focus states, animations, forms and validation, pricing
interactions, product demonstrations, footer interactions, modal/drawer
behavior, cursor interactions, video behavior, progressive disclosure,
sticky/fixed elements, responsive behavior, dark mode if present,
loading/empty/error states, 404, auth flow if reachable, dashboard
preview, search. Record what's there without judgment yet — judgment
comes after the lenses in Phase 3. **Never claim scrolling, hovering,
clicking, dragging, a live animation, transition timing, a responsive
reflow, an interaction state, a loading state, a cursor effect, sticky
behavior, or video behavior was observed unless Phase 0 confirmed the
tooling can actually perform or capture it, or it was explicitly
supplied as evidence** — if it's unavailable, record explicitly under
`Needs human/browser verification` and still describe what the static
source/markup shows, per the Evidence Model above.

**Build the Experience Map before writing the report** — this is more
important than listing sections:

```text
Entry → First impression → Primary argument → Proof → Objection
handling → Product understanding → Conversion → Post-click experience
```

For each stage: the user's question at that moment, the website's
response, the visual mechanism, the interaction mechanism, the
emotional effect, any friction, and the evidence level.

**Overlay the Experience Arc on top of the Experience Map.** The
Experience Map is functional — stages of the actual page journey. The
Experience Arc is the emotional throughline across those same stages,
and is written as its own pass because the two don't always line up
one-to-one (a single page section can carry more than one emotional
beat, or one arc stage can span several sections):

```text
## Experience Arc

Arrival → Orientation → Curiosity → Understanding → Proof → Desire →
Confidence → Action
```

Map the site's actual sections onto these stages — but don't force a
site into this exact sequence if its evidence shows a different
narrative structure (a documentation-first developer tool, for
instance, may run Arrival → Understanding → Proof → Action with no real
"Desire" beat at all). If the shape differs, document the *actual*
structure instead of bending the site to fit this default one, and
state why the substitution happened.

**Phase 3 — Apply each existing skill's lens to what was observed,**
by name: navigation structure via `layout-system`'s Navigation Is Not
Fixed framework; typography via `04-typography`; color via
`05-color-system`; grid/rhythm/spacing via `03-layout-system`;
responsive behavior via `13-responsive-design` (reflow vs. resize) and
mobile-specific interaction via `12-mobile-design`; motion via
`19-motion-principles` and `23-microinteractions`, classifying each
significant motion by trigger/what-changes/direction/purpose and
whether it communicates something or is decorative; scroll-driven
narrative via `22-scroll-storytelling`'s vocabulary; **emotional
register** across nine axes — serious↔playful, quiet↔loud,
understated↔expressive, warm↔clinical, editorial↔functional,
traditional↔experimental, minimal↔expressive, trustworthy↔energetic,
crafted↔technical — each with a stated *why*, never "premium" used as
its own explanation; **psychology** — which of curiosity, anticipation,
discovery, trust, scarcity, social proof, authority, familiarity,
delight, perceived craftsmanship, reduced uncertainty, or momentum is
actually being engineered, by what specific mechanism, and whether the
technique tips into manipulative territory; **conversion strategy** —
primary/secondary CTA, hierarchy, friction, objection-handling, and for
every element the removal test ("if this were deleted, would the
conversion argument get weaker?"); accessibility via `30-accessibility-
specialist`'s checklist, every claim marked per the Five-Level Evidence
Scale, never asserted as compliant from a static reference; performance
via `29-performance-engineer`, every claim classified Measured /
Observed / Inferred / Unknown (§3's cross-walk to the Evidence Scale);
originality/spectacle via `33-awwwards-judge`'s Genre Comparison Test.

**Walk the page as a sequence and document Section-by-Section Design
Anatomy** — this is more structured than, and complements, the
Information Architecture map: the IA map gives the order and purpose at
a glance, this gives the per-section deep-dive.

```text
1. Navigation
2. Hero
3. Section 2
4. Section 3
...
N. Footer

For each section:

Purpose:
User question answered:
Content:
Visual strategy:
Layout strategy:
Typography strategy:
Color strategy:
Interaction: (Evidence type + Confidence per the Evidence Model — never
  asserted beyond Phase 0's capability)
Motion: (same — see Motion Intelligence below)
Transition from previous section:
Transition into next section:
Primary focal point:
Why this section exists:
Evidence:
Confidence:
```

Don't assume every section is a conversion section — classify each as
one (or more) of: orientation, education, proof, differentiation,
objection handling, demonstration, emotional reinforcement, conversion,
navigation, trust, or retention. A site with six sections and only one
real conversion beat still taught something; forcing "conversion" onto
all six manufactures a lesson that isn't there.

**Analyze Transition Intelligence at every section boundary** —
especially important for premium sites, where the transition often
carries as much of the argument as the sections themselves:

```text
Section A → Section B

visual continuity:
background transition:
spacing transition:
typography transition:
image transition:
narrative transition:
motion transition:
density transition:
emotional transition:
```

If live transition behavior (how it actually plays while scrolling)
can't be verified per Phase 0, say so explicitly — "transition behavior
could not be verified this session" — but still analyze the *static*
structural relationship (do the backgrounds/colors/type change abruptly
or gradually at the boundary, does density step up or down, does the
image treatment shift). A strong, well-evidenced transition is worth
promoting to `patterns/` in its own right (§6.6).

**Separate Motion Intelligence into what was actually confirmed, not
just what's plausible.** This applies stricter discipline than Phase
3's brief motion pass above — every significant motion gets its own
record, sorted into exactly one of four states:

```text
IMPLEMENTED MOTION — an animation/transition exists in source (CSS,
  JS, a library reference) but live playback wasn't seen this session.
OBSERVED MOTION — actually seen playing (a captured mid-animation
  screenshot, or live interaction Phase 0 confirmed is available).
INFERRED MOTION — not directly sourced or seen, but a reasonable
  conclusion from a strong, repeated signal (e.g. a design system known
  to use consistent motion timing across every other verified instance).
UNKNOWN MOTION — no signal. Never asserted.
```

For every motion in the OBSERVED or IMPLEMENTED state:

```text
Purpose:
Trigger:
Element:
Movement:
Timing: (only if actually measured/observed — otherwise `Unknown`)
Easing: (same caveat)
Relationship to scroll:
User communication:
Performance implication:
Accessibility / reduced-motion behavior:
Evidence:
Confidence:
```

The question that matters is **why the animation exists** — what it
communicates, and whether it would be missed if removed — not whether
it "looks cool." Never write "the animation feels smooth" from source
alone; write "an animation implementation is present in source; live
timing and easing could not be verified this session" instead (§9's
example pair shows the exact phrasing).

**Separate Responsive Intelligence the same way** — only claim
responsive behavior where evidence actually exists, and check for real
*reflow* (`13-responsive-design`'s Reflow Point — different column
counts, different navigation pattern, reprioritized content), not
just proportional resizing:

```text
Desktop:
Tablet:
Mobile:

For each (where evidence exists):
- layout changes
- typography changes
- navigation changes
- content priority changes
- image treatment
- spacing changes
- interaction changes
```

If mobile/tablet states can't be observed per Phase 0, write "mobile
behavior not verified this session" — never invent plausible-sounding
responsive behavior to fill the gap.

**Extract a Design System sheet, gated by evidence** — this is the
token-level companion to the Visual Design analysis above, not a
duplicate of it; include only values actually supported by evidence,
never filled in by convention or guess:

```text
## Typography
font family / hierarchy / scale / weight / line-height / measure /
casing / deliberate line breaks

## Color
primary / secondary / background / surface / accent / semantic colors /
contrast strategy

## Shape
radius / borders / shadows / containers / cards

## Spacing
rhythm / section spacing / density

## Components
buttons / inputs / cards / nav / tabs / badges / tooltips / modals

## Motion
reveal / hover / transition / scroll / cursor / parallax — cross-
reference Motion Intelligence above; never restate an unverified motion
claim here just because this section asks for one
```

**For every major design decision, extract the problem and the
decision separately:**

```text
## Design Problem

Problem:
Who experiences it:
Why it matters:
Constraint:
Evidence:
Confidence:
```

Don't manufacture a problem just to justify a visual choice — if no
real problem explains a decision, say so rather than inventing one.

```text
## Design Decision

Problem:
Decision:
Alternative considered: (or `Unknown` — never fabricate the design
  team's actual process)
Why this decision fits:
Constraint:
Tradeoff:
Observed outcome:
Evidence:
Confidence:
```

**For every important pattern, rate transferability explicitly:**

```text
## Transferability

Transferability: ★★★★★ Highly reusable
                  ★★★★☆ Reusable with adaptation
                  ★★★☆☆ Context dependent
                  ★★☆☆☆ Mostly product-specific
                  ★☆☆☆☆ Do not generalize
Works especially well for:
Requires:
Does not work well for:
Why:
```

Never rate a pattern highly transferable merely because it looks good
— the rating reflects how many contexts the *underlying mechanism*
survives, not how attractive the surface is. For high-value patterns,
add a Context Adaptation note — how the principle changes across
product categories (SaaS, fintech, healthcare, developer tool,
consumer, luxury/premium, marketplace, portfolio/agency) — filling only
the categories where the reasoning is actually useful, never generic
filler for categories with nothing meaningful to say.

**Flag false friends separately from anti-patterns** (Decision Tree
6.5):

```text
## False Friend

Pattern:
Why it looks reusable:
Hidden dependency:
Why blindly copying it fails:
Only use when:
Avoid when:
```

**Classify every major decision** (§3's Category Convention vs.
Product-Specific model): category convention / category evolution /
product-specific decision / brand-specific decision / experimental-
novel. This is what prevents the system from learning "all SaaS sites
should look like this" instead of "this is a common convention; this
product deliberately diverges here, for this reason."

**Synthesize Design DNA** once the full study is complete:

```text
## Design DNA

Emotional Register:
Visual Grammar:
Information Architecture:
Hierarchy Strategy:
Typography Strategy:
Color Strategy:
Layout Strategy:
Motion Strategy:
Interaction Strategy:
Narrative Strategy:
Conversion Strategy:
Craft Allocation:
Product-Specific Signature:
```

The last field is the critical one: what makes this website belong to
*this product* rather than merely to its category.

**Produce a Design Decision Graph** at the end of the study — the most
important artifact in the case study, one trace per major decision:

```text
PRODUCT NEED → USER NEED → DESIGN CONSTRAINT → DESIGN DECISION →
VISUAL/INTERACTION IMPLEMENTATION → EXPECTED USER EFFECT →
OBSERVED RESULT → TRANSFERABILITY
```

**Attach Retrieval Metadata** to every case study and every extracted
pattern, so future work can search by problem and context, not just by
site name:

```text
## Retrieval Metadata

Product category:
Subcategory:
Audience:
Business model:
Register:
Primary UX problem:
Secondary UX problems:
Surface:
Pattern category:
Interaction type:
Narrative role:
Conversion role:
Complexity:
Density:
Motion intensity:
Visual distinctiveness:
Transferability:
Evidence level:
Keywords:
```

This is what lets a future project ask "show me references for premium
SaaS products that need to explain complex capabilities" instead of
"show me Huly."

**Flatten the strongest patterns into a Reuse Matrix** — a quick-scan
companion to the Context-Suitability Matrix below (that one is a full
grid per pattern; this is one row per pattern, for a fast read):

```text
## Reuse Matrix

| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
```

Example row: `Editorial Hero | SaaS | Premium | High | Utility UI |
High`.

**Attach flat Retrieval Tags** alongside the structured Retrieval
Metadata above — a simple keyword list, for the cases where a fast tag
match is more useful than querying structured fields:

```text
## Similar Product Retrieval Tags

saas, productivity, collaboration, premium, editorial, dark-ui, b2b,
modern, motion-heavy, conversion-focused
```

(Illustrative only — the actual tag list is derived from this specific
study's Retrieval Metadata, never copied from an example.)

**When a past case study is applied to a new project later, use the
Future Reference / Future Recommendation Protocol** — never say "use
Huly's hero":

```text
Relevant reference:
Relevant problem:
Reusable principle:
Why it may apply:
Differences in current product:
Adaptation required:
Risk of copying:
Recommendation:
```

The reference is evidence, not an instruction. When searching past
studies for a new project, select by product category, user problem,
visitor intent, register, surface, interaction type, density, and
transferability — never solely because a reference is visually
impressive; prefer references that solved a similar problem.

- Map the full information architecture — every section, its purpose,
  its audience, its message, and why it sits where it does in the
  actual attention/argument sequence (not merely "Hero → Features →
  Testimonials → CTA," but "first the design establishes X, then
  resolves Y, then builds confidence through Z, then asks for action").
- **Before writing any new pattern or principle, check existing
  knowledge** (`patterns/<category>/`, and this skill's own prior case
  studies under `references/inspiration/`) per Decision Tree 6.4 —
  strengthen a close match with the new source rather than duplicating
  it, record genuine contradictions explicitly, and write a synthesis
  entry once a third reference lands on the same problem.
- Extract patterns and principles *during* Phase 2/3, not retroactively
  while writing the report — the pattern library is the most valuable
  output, and reconstructing it from memory afterward loses the
  specific detail that made it worth extracting. Only extract what has
  genuine reuse potential — do not manufacture a pattern for every
  visual detail merely to grow the library; quality of knowledge beats
  quantity of knowledge.
- For every extracted pattern, also work out its **failure modes**
  (what goes wrong when the pattern is used in the right context but
  poorly — e.g. large editorial typography → slow scanning if overused;
  scroll storytelling → the user feels trapped in a long sequence;
  generous whitespace → reads as unfinished if the content doesn't
  justify the space) — this is mandatory, not optional detail.
- **Write every extracted pattern to `patterns/<category>/<pattern-
  name>.md`**, using the format in `patterns/README.md` (purpose, why
  it works, when to use, when not to, failure modes, transferability,
  confidence, retrieval metadata, implementation notes, accessibility
  considerations), in addition to including it in this report's Pattern
  Library section. Categories are not limited to the original ten —
  `patterns/README.md` documents the full allowed taxonomy (typography,
  color, spacing, backgrounds, cursor, interaction, storytelling,
  information-architecture, conversion, product-psychology, responsive,
  accessibility, performance, alongside the existing categories); a new
  category directory gets created only when a real finding needs it,
  never speculatively. **A pattern only earns promotion to this
  directory once it clears Decision Tree 6.6's gate** — meaningful
  decision, sufficient evidence, reusable outside the original site,
  context/register/limitations documented — never written just because
  an observation exists. **Every promoted pattern carries full source
  traceability**: source website, page/section studied, evidence type,
  date studied, confidence — an orphan pattern with no provenance back
  to real research doesn't get written (`patterns/README.md`'s format
  now includes these fields explicitly).
- **When the reference itself is worth keeping** (not just the patterns
  extracted from it — e.g. it's a rich, multi-lens study someone will
  want to re-read later), save it under
  `references/inspiration/<descriptive-name>/`: the source asset
  itself where a file/URL is actually available (`reference.md` noting
  it otherwise, with an honest note if the binary couldn't be saved —
  never fabricate having archived something that wasn't accessible),
  plus a full `analysis.md` covering every section in this skill's
  report structure below. This is a persisted, optional step beyond the
  always-required pattern-writing above. Case studies and their
  Principles/Decision-Rules/Design-DNA/Design-Decision-Graph sections
  live inside this one `analysis.md` — there is no separate
  `case-studies/` or `principles/` directory; splitting a single
  study's findings across multiple top-level directories fragments a
  story that's meant to be read as one document.
- Research 5-10 genre-adjacent sites when judging originality, the same
  discipline `33-awwwards-judge` requires for your own work.
- Convert the strongest findings into **decision rules** — IF this
  product context AND this constraint THEN this design direction — so
  a future session can choose an approach, not just admire this one.
  Example: *IF the product requires high trust AND the user needs to
  understand complex information quickly, THEN prioritize clear
  hierarchy and progressive disclosure over decorative motion.*
- Build a **context-suitability matrix** for the reference's important
  patterns — Best Context / Good / Neutral / Avoid across the product
  categories this plugin actually builds for (ecommerce, SaaS,
  portfolio, editorial, dashboard, marketplace, mobile app,
  storytelling site, and so on) — leaving a cell blank rather than
  guessing when there's insufficient evidence to rate it.
- Explicitly state **what should NOT be learned** from this reference —
  the superficial, wrong conclusion someone might draw (`"dark
  background = premium"`) paired with the corrected lesson
  (`"controlled contrast, restrained typography, and deliberate
  composition can create a premium perception under the right product
  context"`). This section is mandatory, not optional, for the same
  reason `references/anti-patterns.md` exists — the wrong lesson is
  exactly as durable as the right one if it isn't named.

**The Non-Copying Rule — state explicitly, every study.** Everything
this skill produces is reasoning, never a clone kit. The stored
intelligence must never encourage: copying exact layouts, copying exact
copy/microcopy, copying branding, copying illustrations or distinctive
proprietary visual assets, or reproducing a proprietary interaction
wholesale. This isn't a new constraint — it's what §2's "do not
memorize pixels" principle and the "what should NOT be learned" section
above have already been protecting against — but it's restated here as
its own explicit rule because it's the one most easily lost once a
study starts accumulating detailed, specific observations. The purpose
of every pattern, principle, and Design Decision block in this report
is to extract the transferable *reasoning*, never to hand the next
project a copyable asset.

**Report structure** (once exploration and analysis are complete):

1. Executive Summary
2. **Observation Capability** — what this session could and couldn't
   inspect, stated up front so every later claim is read against it
   (§7, Phase 0)
3. Reference Identification (Phase 0.5's fields)
4. Product & Business Context (Phase 1's Product Context block)
5. **Product DNA** (§7, Phase 1.5) — ending in the explicit answer to
   "what makes this feel like *this* product, not a generic one in its
   category?"
6. **Category Context** (§7, Phase 1.5) — primary/secondary category,
   conventions, deviations, differentiation opportunities
7. Experience Map — stage-by-stage, per §7
8. **Experience Arc** — the emotional throughline overlaid on the
   Experience Map's stages, or the site's actual narrative structure if
   it diverges from Arrival→...→Action
9. Emotional Register — the nine axes, each with a stated *why*
10. Information Architecture (full section map, purpose/audience/
    message/order, and the actual attention/argument sequence)
11. **Section-by-Section Design Anatomy** — the per-section deep-dive
    (purpose, strategy per lens, role classification, transitions in/
    out, focal point, why it exists) that the IA map above summarizes
12. **Transition Intelligence** — every section boundary's visual,
    spacing, typography, narrative, motion, density, and emotional
    continuity; static structural relationship even where live
    transition behavior couldn't be verified
13. Storytelling & Narrative Arc — including the scroll-behavior
    classification, cite `22-scroll-storytelling`
14. **Visual Design & Design System Extraction** — typography, color,
    layout, spacing narrative (cite `04`/`05`/`03`/`06`), plus the
    evidence-gated token sheet (typography/color/shape/spacing/
    components/motion) from §7 — never filled in by convention where
    evidence doesn't support a value
15. Components — for each significant reusable component: purpose,
    primary variant, states, interaction, responsive behavior,
    accessibility considerations, why it exists, when an alternative
    would be better
16. **Motion Intelligence** (cite `19`/`23`) — IMPLEMENTED / OBSERVED /
    INFERRED / UNKNOWN MOTION, per §7's per-animation template; never a
    smoothed-over description of unverified live playback
17. **Responsive & Mobile Intelligence** — Desktop/Tablet/Mobile
    breakdown per §7, does structure genuinely reflow at breakpoints or
    just resize (cite `13-responsive-design`'s Reflow Point); touch
    targets, thumb reach, and what got cut for small screens and why
    (cite `12-mobile-design`); "not verified this session" wherever
    breakpoints couldn't actually be checked
18. Accessibility (cite `30`) — per the Five-Level Evidence Scale, never
    asserted as compliant from a screenshot
19. Performance & Engineering Inference — Measured/Observed/Inferred/
    Unknown (cite `29`)
20. Psychology — mechanism-by-mechanism, each with how the design
    creates it, why it may work, when appropriate, when not
21. Conversion Strategy (cite `44-product-psychology`) — CTA hierarchy,
    friction, objection-handling, the removal test per element
22. Distinctive vs. Generic, and Category-Convention Classification
    (§3) — what survives the logo-removal test, and which of the five
    classifications applies to each major decision
23. **Design DNA** — the whole-site synthesis, ending in the
    Product-Specific Signature; cross-check against item 5's Product
    DNA and record any disagreement (§3)
24. **Design Problems & Decisions** — the Extraction Chain written out
    explicitly for every major decision (§7)
25. **Principles (Level 3)** — the underlying reasoning extracted
    independent of this reference's specific visual style
26. **Pattern Library (Level 2)** — the core deliverable; every entry
    has purpose, why it works, when to use, when not to, failure modes,
    transferability rating, confidence, retrieval metadata,
    implementation notes — and is also written to `patterns/`, gated by
    Decision Tree 6.6, with full source traceability (§7)
27. **False Friends** — patterns that look reusable but carry a hidden
    dependency, flagged separately from anti-patterns (§3, §6.5)
28. **Design Anti-Patterns** — the site's own meaningful weak decisions,
    each recording what happens, why it hurts, where it's appropriate/
    not, evidence, confidence, and a better alternative; distinct from
    this skill's own methodology anti-patterns in §8 below, and from
    item 29's Failure Modes, which covers otherwise-good patterns
    misused elsewhere, not the site's own bad decisions
29. Failure Modes — for every major pattern extracted, what goes wrong
    when it's used in the right context but poorly
30. Contradictions Found / Pattern Comparison-Synthesis, if any
    (Decision Tree 6.4)
31. Decision Rules — IF/AND/THEN, synthesizing the strongest findings
32. **Design Decision Graph** — the end-to-end trace per major decision
33. **Reuse Matrix** — the flattened Pattern/Category/Register/Reuse/
    Avoid/Confidence table (§7)
34. Context-Suitability Matrix, plus Context Adaptation notes for
    high-value patterns
35. **Similar Product Retrieval Tags** — the flat keyword list
    companion to Retrieval Metadata (§7)
36. What Should NOT Be Learned, and What Must Not Be Copied — mandatory,
    per reference; the second half is the Non-Copying Rule (§7) applied
    to this specific study, not a generic restatement
37. Weaknesses & Critique — honest, specific, what an Awwwards judge
    (`33-awwwards-judge`) would flag
38. Final Design Intelligence Summary — what should be remembered
    (5–15 lessons), what should not be copied (5–15 items), most
    reusable patterns, most reusable principles, important constraints,
    and one paragraph naming the single deepest lesson this reference
    actually taught
39. Scores — Originality, Storytelling, Hierarchy, Typography, Motion,
    Responsive Craft, Accessibility, Performance, Conversion, Overall
    (1-10 each, every score with stated reasoning, not a bare number)
40. **Design Intelligence Record** — the condensed, machine-reusable
    Output B (§7, below); written last, from what items 1–39 already
    established, never as a shortcut around them

Items 1–39 are the human-readable case study (Output A, §1). Item 40 is
the second, machine-reusable output — see below for its required shape.

**The Design Intelligence Record (Output B).** A future session should
be able to read *only* this section — not the full 39-item report — and
still make a better decision for an unrelated product in the same
category. It consolidates, without re-deriving:

```text
## Design Intelligence Record

Source: (site, URL if applicable, date studied)
Category: (primary/secondary, from item 6)
Product DNA summary: (the one-paragraph signature from item 5)
Category conventions followed / deviated from: (from item 6)
Differentiation opportunities: (from item 6)
Reuse Matrix: (from item 33)
Retrieval tags: (from item 35)
Patterns promoted to patterns/: (list with file path + confidence)
False friends: (name + hidden dependency, one line each)
Anti-patterns to avoid: (name + why, one line each)
What NOT to copy: (the Non-Copying Rule's specific list for this study)
Future Reference guidance: (per the Future Reference / Future
  Recommendation Protocol above — framed as "consider this," never
  "build the same thing")
```

This record lives inside the same `analysis.md` as the rest of the
study (§7's non-fragmentation rule still applies — it is a clearly
demarcated final section, not a separate file), and every field in it
must trace back to a numbered item above — nothing gets introduced here
for the first time.

---

## 8. Anti-patterns

- **Screenshot narration.** "The hero has a large headline and a
  button" — no mechanism, no lesson, could have been written from a
  still image.
- **Level 1 masquerading as Level 3.** "Uses a lot of whitespace" (a
  Level 1 surface observation) presented as if it were the principle
  ("whitespace creates sophistication") without ever establishing the
  mechanism connecting them (§3's Four Levels).
- **Skipping the Extraction Chain.** Jumping straight from "the website
  does X" to "pattern: do X" with no stated problem, constraint,
  tradeoff, or transferability rating in between.
- **Judging before exploring.** Critiquing the hero before ever reaching
  the pricing page, the empty state, or the 404.
- **Adjective-only scoring.** "Feels premium: 9/10" with no stated
  reasoning behind the number.
- **False-certainty tech or accessibility claims.** "This is built with
  Next.js and Framer Motion" or "this is WCAG AA compliant" with no
  signal cited, or asserted from a screenshot alone.
- **Boundary-less patterns.** A pattern-library entry with no
  when-NOT-to-use, no stated failure mode, and no transferability
  rating — teaches the technique without teaching its limits, which is
  exactly how it gets misapplied on the next project.
- **A false friend recommended as a clean pattern.** Suggesting a
  technique because it worked here, without checking (Decision Tree
  6.5) whether it depends on something the next product may not have.
- **Memorizing pixels.** Treating an exact hex value, font size,
  spacing value, radius, or duration as the primary reusable takeaway,
  when the study wasn't specifically about that value (§2).
- **A fabricated "Alternative considered."** Inventing what the
  original design team supposedly weighed and rejected, instead of
  marking the field `Unknown` when it isn't documented.
- **Flattery scoring.** Treating "this is visually impressive" as
  sufficient evidence of good UX, or assuming a popular/widely-copied
  pattern is automatically the right choice for the next, unrelated
  product.
- **Silent contradiction overwrite.** Discovering this reference
  conflicts with an already-recorded pattern or principle and quietly
  editing one of them to match, instead of recording the contradiction
  and the likely context boundary causing it (Decision Tree 6.4).
- **Reinventing what this plugin already owns.** Deriving accessibility,
  typography, color, or motion rules from scratch instead of citing and
  applying `30-accessibility-specialist`, `04-typography`,
  `05-color-system`, `19-motion-principles` directly.
- **"Checked responsive" as a screenshot, not an analysis.** Resizing the
  window and noting "it looks fine on mobile" without checking whether
  anything actually *reflowed* (`13-responsive-design`'s core question)
  — a different column count, a different nav pattern, reprioritized
  content — versus everything just scaling down proportionally.
- **Skipping "what NOT to learn."** Ending the study without naming the
  superficial, wrong lesson someone might otherwise draw — leaves the
  wrong takeaway just as available as the right one.
- **Claiming an unobserved interaction.** Writing that a hero "smoothly
  animates in," a card "lifts nicely on hover," or a layout "reflows
  gracefully on mobile" when the Observation Capability Check (§7,
  Phase 0) never confirmed scrolling, hover, click, drag, live
  animation, or responsive states were actually inspectable this
  session — a source-derived implementation detail is not a rendered
  observation, and the two must never be blurred together.
- **Skipping the Observation Capability Check.** Starting Phase 0.5 or
  Phase 1 without first stating what this session can and can't
  actually inspect — every "could not be verified" note later in the
  report needs this stated once, up front, or it reads as an ad hoc
  excuse rather than a known constraint.
- **The website as template.** Producing a case study detailed enough
  to be regenerated as a clone — exact layout, exact copy, exact
  proprietary interaction — instead of the decisions, patterns,
  relationships, constraints, and reasons behind them (§2, §7's
  Non-Copying Rule).
- **The orphan pattern.** Writing a file to `patterns/` with no source
  website, no page/section, no evidence type, no date studied, and no
  confidence attached — a pattern's whole value is that it traces to
  real, cited research (Decision Tree 6.6, §7).
- **Promoting Category H as if it were a lesson.** Extracting "has a
  hero, has three feature cards, has a footer with link columns" as a
  reusable pattern because it was well-sourced and confidently
  observed — well-evidenced is not the same test as non-generic
  (Decision Tree 6.7). A finding needs a decision behind it, not just
  a citation.

---

## 9. Examples

**Weak (screenshot narration, Level 1 presented as Level 3, chain skipped):**
> The pricing page has a clean layout and nice typography. It feels
> premium and trustworthy. Use this layout.

**Strong (full extraction chain, sorted by level, transferability rated):**
> **Design Problem:** SaaS buyers comparing three tiers need to judge
> value without being visually nudged toward one option by decoration
> alone. **Constraint:** all three tiers must appear equally legitimate.
> **Level 1 (surface):** exactly two font weights and three sizes on the
> pricing page. **Level 2 (pattern):** minimal-hierarchy comparison
> layout. **Level 3 (principle):** removing weight-vs-weight competition
> lets the eye land on the price with nothing to fight it for attention
> (`04-typography`'s two-weight discipline); no gradient, no shadow
> depth beyond a 1px border — restraint is doing the "trustworthy" work,
> not decoration. **Tradeoff:** no visual mechanism nudges toward the
> recommended tier, so that has to be argued in copy instead. Swapped-
> price test (adapting `landing-page-design` 6.3's swapped-logo test):
> change only the number, and this layout would look identical on a
> $9/mo and a $900/mo tier — which is the actual point. **Level 4
> (context):** works when tiers are genuinely comparable (SaaS,
> subscription); breaks down for a single-price product, where
> justifying the one number *is* the actual job. **Failure mode:** at
> more than ~4 tiers, the same minimal treatment stops scanning well.
> **Transferability:** ★★★★☆ — reusable with adaptation; requires
> genuinely comparable tiers. **Confidence:** OBSERVED.

**False Friend example:**
> **Pattern:** Large animated product UI in the hero.
> **Why it looks reusable:** many premium SaaS sites use it, and it
> reads as "confident, product-led."
> **Hidden dependency:** the product's own interface has to be visually
> self-explanatory *without narration* — the hero is doing no work if a
> viewer can't tell what they're looking at.
> **Why blindly copying it fails:** a dense, ordinary, or jargon-heavy
> interface animated in a hero communicates nothing; the animation
> spend is wasted on a UI that needed explanation, not exposure.
> **Avoid when:** the product's interface requires context to be
> meaningful.

**Observation-honesty example (the exact failure this update exists to
prevent):**

Weak — asserts unverified live behavior:
> The hero smoothly animates into view, and the layout reflows
> elegantly on mobile.

Strong — states exactly what was and wasn't confirmed:
> The source contains an animation implementation on the hero (a CSS
> transition on the headline and image), but live motion — whether it
> actually plays smoothly, its timing, and its easing — could not be
> verified this session (Evidence type: DOM/source evidence.
> Confidence: MEDIUM — implementation is confirmed, rendered behavior
> is not). Mobile layout behavior was not observed this session and is
> marked `Unknown` rather than assumed from the desktop structure.

---

## 10. Checklists

**Exploration checklist (before any analysis begins):**
- [ ] Observation Capability Check completed and stated (§7, Phase 0) —
      before anything else
- [ ] Landing/hero
- [ ] Navigation, all states (scrolled, mobile, dropdown/mega-menu)
- [ ] Scroll behavior and animations
- [ ] Hover, focus, and pressed states; cursor interactions
- [ ] Forms and validation states
- [ ] Pricing, FAQ, and product-demonstration interactions
- [ ] Footer, including its interactions
- [ ] Modal/drawer behavior; sticky/fixed elements; progressive
      disclosure; video behavior
- [ ] Responsive behavior across at least mobile/tablet/desktop — check
      for actual reflow (`13-responsive-design`), not just resizing
- [ ] Mobile-specific interaction — touch target sizing, thumb reach,
      what content/features were cut for small screens (`12-mobile-design`)
- [ ] Dark mode, if present
- [ ] Loading, empty, and error states
- [ ] 404 / not-found page
- [ ] Auth flow, if reachable without an account
- [ ] Search, if present
- [ ] Anything not actually observable recorded under `Needs human/
      browser verification`, never asserted

**Quality Gate, before presenting the case study as finished** —
grouped by what each question actually protects; if the last group's
last item is "no," the study is incomplete:

*Understanding*
- [ ] Do we understand what the product is trying to accomplish?
- [ ] Do we understand who the website is persuading?
- [ ] Do we understand the primary user journey (Experience Map)?

*Reasoning*
- [ ] Did we identify actual design problems, not manufactured ones?
- [ ] Did we explain why important decisions were made (Extraction
      Chain)?
- [ ] Did we state evidence level per the Five-Level Evidence Scale
      throughout?
- [ ] Did we identify tradeoffs for every major decision?

*Transferability*
- [ ] Does every important pattern have a transferability rating?
- [ ] Does every pattern explain when NOT to use it, and its failure
      modes?
- [ ] Did we identify false friends, separately from anti-patterns?
- [ ] Did we classify major decisions as category convention / category
      evolution / product-specific / brand-specific / experimental?

*Knowledge quality*
- [ ] Are we remembering principles rather than screenshots (never
      memorizing pixels)?
- [ ] Are patterns searchable by problem and context (Retrieval
      Metadata attached)?
- [ ] Could another designer use this knowledge without seeing the
      original website?
- [ ] Would applying a pattern blindly, without its stated boundary,
      potentially produce a bad result — and did we say so?
- [ ] Existing knowledge checked for duplicates/contradictions/
      synthesis opportunities (Decision Tree 6.4)?
- [ ] Every pattern proposed for promotion classified A–H (Decision
      Tree 6.7), with no Category H (generic template convention)
      promoted regardless of evidence strength?

*Anti-copying*
- [ ] Does the study teach the underlying problem, not just the
      surface solution?
- [ ] Does it discourage literal imitation?
- [ ] Does it explain how the decision should change for another
      product (Context Adaptation, Future Recommendation Protocol)?
- [ ] "What should NOT be learned" explicitly stated?
- [ ] Non-Copying Rule applied — no encouragement to copy exact
      layouts, copy/microcopy, branding, illustrations, or proprietary
      interactions (§7)?

*Evidence discipline*
- [ ] Observation Capability Check completed and stated up front (§7,
      Phase 0)?
- [ ] No scrolling/hovering/clicking/dragging/live-animation/
      transition-timing/responsive-reflow/interaction-state/loading-
      state/cursor-effect/sticky-behavior/video-behavior claimed as
      observed unless Phase 0 confirmed it was actually inspectable?
- [ ] Every Finding not already carried by a Design Problem/Decision/
      Pattern block states Evidence, Evidence type, Confidence, and Why
      it matters (§7's Evidence Model)?
- [ ] Motion separated into IMPLEMENTED / OBSERVED / INFERRED / UNKNOWN,
      never asserted as smoothly playing from source alone?
- [ ] Responsive behavior separated from inference, marked "not
      verified this session" wherever breakpoints couldn't be checked?

*Design Intelligence completeness*
- [ ] Product understood, category identified, visitor intent
      identified?
- [ ] Product DNA extracted, ending in the "what makes this feel like
      THIS product" answer?
- [ ] Category conventions, deviations, and differentiation
      opportunities documented?
- [ ] Section-by-Section Design Anatomy documented, with role
      classification per section?
- [ ] Experience Arc documented (or its actual substitute structure, if
      different)?
- [ ] Design system extracted where evidence exists, with no invented
      values?
- [ ] Reuse Matrix and Similar Product Retrieval Tags created?
- [ ] Source traceability preserved on every pattern promoted to
      `patterns/` (site, page/section, evidence type, date, confidence)?
- [ ] Design Intelligence Record (Output B) written, and every field in
      it traces back to a numbered report item rather than introducing
      something new?

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Depth of exploration | Judged from the hero alone | Full surface explored via the Experience Map before any judgment |
| Level discipline | Level 1 surface details presented as Level 3 principles | Every observation correctly sorted; principles stated independent of this reference's specific style |
| Chain completeness | Findings jump from website to pattern with no stated problem/tradeoff | Every major finding traces the full Extraction Chain (§3) |
| Explanatory rigor | Adjective-only observations ("looks premium") | Every observation states the specific mechanism |
| Pattern reusability | Patterns with no boundary condition, failure mode, or transferability rating | Every pattern has purpose, when-to-use, when-not-to-use, failure modes, transferability, confidence |
| False-friend discipline | Reusable-looking patterns recommended without a hidden-dependency check | False friends identified and flagged separately from anti-patterns |
| Evidence calibration | Technical/accessibility claims stated as fact | Every finding scaled per the Five-Level Evidence Scale, tied to a signal |
| Compositional integrity | Re-derives typography/color/motion/accessibility from scratch | Applies this plugin's existing skill lenses, cited by name |
| Knowledge integrity | New patterns duplicate or silently overwrite existing ones | Existing knowledge checked first; contradictions recorded; synthesis written at 3+ references |
| Actionability | Generic praise/criticism, no synthesis | Decision rules + Design Decision Graph + context matrix let a future session choose an approach for an unrelated product |
| Observation honesty | Interaction/animation/responsive states asserted with no capability to have seen them | Every such claim checked against the Observation Capability Check; unverifiable claims stated as "could not be verified," not smoothed over |
| Design Intelligence usability | Only the full narrative teaches anything; nothing is retrievable without rereading it | The Design Intelligence Record alone lets a future session make a better decision for an unrelated product in the same category, without rereading the full report |

---

## 12. References

- `01-design-philosophy`, `03-layout-system`, `04-typography`,
  `05-color-system`, `08-visual-hierarchy`, `11-landing-page-design`,
  `12-mobile-design`, `13-responsive-design`, `18-copywriting`,
  `19-motion-principles`, `22-scroll-storytelling`,
  `23-microinteractions`, `29-performance-engineer`,
  `30-accessibility-specialist`, `33-awwwards-judge`,
  `43-information-architect`, `44-product-psychology` — the lenses this
  skill applies outward.
- `patterns/README.md` — the format every extracted pattern is written
  to (including Transferability, Retrieval Metadata, and source
  traceability — source site, page/section, evidence type, date
  studied, confidence), so the library accumulates across research
  sessions, and the full allowed category taxonomy.
- `references/inspiration/` — where the source reference and full
  analysis persist for a deep study worth keeping (§7), including its
  Principles/Decision-Rules/Design-DNA/Design-Decision-Graph sections —
  kept as one document per reference rather than fragmented across
  separate top-level directories.
- `references/anti-patterns.md` — the single curated cross-cutting
  anti-pattern index; a genuinely new, recurring anti-pattern this
  study surfaces is proposed there, not filed as its own new top-level
  file per instance. False friends are a distinct category from this
  index — they're recorded in the case study itself (§7), not folded
  into the general anti-pattern list.
- Awwwards, Land-book, Godly, Site of the Day archives — primary source
  material for what's worth studying.
- AIDA / PAS direct-response copywriting frameworks — the narrative-arc
  structure this skill applies when reverse-engineering storytelling.

---

**Previous phase:** Review (`33`–`38`). This skill stands outside the
main build sequence — see `CLAUDE.md`'s Research row in the routing
table for when to reach for it.
