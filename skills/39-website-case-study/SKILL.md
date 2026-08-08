---
name: website-case-study
description: Use this skill whenever a website, product, or interface needs to be reverse-engineered for reusable design and engineering lessons — a competitor site, an inspiration reference, an Awwwards/Land-book find, a screenshot, or any third-party product worth studying. Runs every finding through the full extraction chain (product/business context → user + job-to-be-done → design problem → constraints → design decision → why it works → tradeoff → observed outcome → transferability → reusable principle → pattern/anti-pattern) and separates every observation into four levels (surface aesthetic → design pattern → design principle → product context) so a case study teaches transferable reasoning, never visual imitation. Produces product/business context, an experience map, emotional register, information/visual/motion/psychology/conversion analysis, Design DNA, a rated pattern library with false friends flagged separately from anti-patterns, decision rules, a Design Decision Graph, and retrieval metadata for future reuse — never a description of screenshots. Checks new findings against existing patterns/principles before writing, and records contradictions explicitly rather than silently overwriting them. Trigger on requests like "analyze this website," "what can we learn from this site," "study this competitor," "reverse-engineer this landing page," "write a case study on X" — even if the user doesn't name this skill directly. Never describe what something looks like without explaining why it works, never memorize pixels over principles, and never confuse "this looks good" with an analysis.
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

**The Five-Level Evidence Scale.** Every finding states exactly one:

- **OBSERVED** — directly visible or directly experienced.
- **SOURCE-SUPPORTED** — explicitly documented by the company, design
  team, code, an article, documentation, or another authoritative
  source.
- **STRONG INFERENCE** — not explicitly documented, but strongly
  supported by repeated evidence in the experience.
- **WEAK INFERENCE** — a plausible explanation that cannot be
  confidently established.
- **UNKNOWN** — cannot be verified. Never invent an explanation to fill
  this in; say so instead.

This is the canonical scale; the domain-specific labels used elsewhere
in this skill are applications of it, not separate systems — a
performance claim's **Measured** is OBSERVED with an instrumented
number attached, its **Observed** (uninstrumented) is still OBSERVED,
its **Inferred** is STRONG or WEAK INFERENCE depending on signal
strength, and its **Unknown** maps directly. Same for accessibility's
Observed / Potential risk / Requires code verification. Never turn an
inference into a stated fact regardless of which label set is in use.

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

---

## 7. Best Practices

**Phase 0 — Identify the reference before analyzing it.** Reference
name, type (screenshot / live site / product), product category,
industry, primary surface, target audience (if observable), likely
business model, primary user goal, primary business goal, emotional
register, visual character, interaction intensity, information density,
conversion intensity. Anything not establishable from the supplied
material gets written as "Unknown from provided evidence," never
invented.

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

**Phase 2 — Explore the complete surface before analyzing any of it.**
Landing, navigation (all states, dropdowns, mega-menus), scroll
behavior, hover and focus states, animations, forms and validation,
pricing interactions, product demonstrations, footer interactions,
modal/drawer behavior, cursor interactions, video behavior, progressive
disclosure, sticky/fixed elements, responsive behavior, dark mode if
present, loading/empty/error states, 404, auth flow if reachable,
dashboard preview, search. Record what's there without judgment yet —
judgment comes after the lenses in Phase 3. Never claim an interaction
exists unless it was actually observed or is source-supported — if
browser interaction is unavailable, record explicitly under `Needs
human/browser verification`.

**Build the Experience Map before writing the report** — this is more
important than listing sections:

```text
Entry → First impression → Primary argument → Proof → Objection
handling → Product understanding → Conversion → Post-click experience
```

For each stage: the user's question at that moment, the website's
response, the visual mechanism, the interaction mechanism, the
emotional effect, any friction, and the evidence level.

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
premium↔accessible, warm↔clinical, editorial↔functional,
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

**When a past case study is applied to a new project later, use the
Future Recommendation Protocol** — never say "use Huly's hero":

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
  never speculatively.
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

**Report structure** (once exploration and analysis are complete):

1. Executive Summary
2. Reference Identification (Phase 0's fields)
3. Product & Business Context (Phase 1's Product Context block)
4. Experience Map — stage-by-stage, per §7
5. Emotional Register — the nine axes, each with a stated *why*
6. Information Architecture (full section map, purpose/audience/
   message/order, and the actual attention/argument sequence)
7. Storytelling & Narrative Arc — including the scroll-behavior
   classification, cite `22-scroll-storytelling`
8. Visual Design — typography, color, layout, spacing (cite `04`/`05`/
   `03`/`06`)
9. Components — for each significant reusable component: purpose,
   primary variant, states, interaction, responsive behavior,
   accessibility considerations, why it exists, when an alternative
   would be better
10. Motion & Interaction (cite `19`/`23`) — trigger, what changes,
    direction, purpose, and whether it communicates something or is
    decorative, for every significant pattern; anything not verifiable
    from the supplied material marked "Requires rendered verification"
11. **Responsive & Mobile Behavior** — does structure genuinely reflow
    at breakpoints or just resize (cite `13-responsive-design`'s Reflow
    Point); touch targets, thumb reach, and what got cut for small
    screens and why (cite `12-mobile-design`)
12. Accessibility (cite `30`) — per the Five-Level Evidence Scale, never
    asserted as compliant from a screenshot
13. Performance & Engineering Inference — Measured/Observed/Inferred/
    Unknown (cite `29`)
14. Psychology — mechanism-by-mechanism, each with how the design
    creates it, why it may work, when appropriate, when not
15. Conversion Strategy (cite `44-product-psychology`) — CTA hierarchy,
    friction, objection-handling, the removal test per element
16. Distinctive vs. Generic, and Category-Convention Classification
    (§3) — what survives the logo-removal test, and which of the five
    classifications applies to each major decision
17. **Design DNA** — the whole-site synthesis, ending in the
    Product-Specific Signature
18. **Design Problems & Decisions** — the Extraction Chain written out
    explicitly for every major decision (§7)
19. **Principles (Level 3)** — the underlying reasoning extracted
    independent of this reference's specific visual style
20. **Pattern Library (Level 2)** — the core deliverable; every entry
    has purpose, why it works, when to use, when not to, failure modes,
    transferability rating, confidence, retrieval metadata,
    implementation notes — and is also written to `patterns/` (§7)
21. **False Friends** — patterns that look reusable but carry a hidden
    dependency, flagged separately from anti-patterns (§3, §6.5)
22. Failure Modes — for every major pattern extracted, what goes wrong
    when it's used in the right context but poorly
23. Contradictions Found / Pattern Comparison-Synthesis, if any
    (Decision Tree 6.4)
24. Decision Rules — IF/AND/THEN, synthesizing the strongest findings
25. **Design Decision Graph** — the end-to-end trace per major decision
26. Context-Suitability Matrix, plus Context Adaptation notes for
    high-value patterns
27. What Should NOT Be Learned — mandatory, per reference
28. Weaknesses & Critique — honest, specific, what an Awwwards judge
    (`33-awwwards-judge`) would flag
29. Final Design Intelligence Summary — what should be remembered
    (5–15 lessons), what should not be copied (5–15 items), most
    reusable patterns, most reusable principles, important constraints,
    and one paragraph naming the single deepest lesson this reference
    actually taught
30. Scores — Originality, Storytelling, Hierarchy, Typography, Motion,
    Responsive Craft, Accessibility, Performance, Conversion, Overall
    (1-10 each, every score with stated reasoning, not a bare number)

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

---

## 10. Checklists

**Exploration checklist (before any analysis begins):**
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

*Anti-copying*
- [ ] Does the study teach the underlying problem, not just the
      surface solution?
- [ ] Does it discourage literal imitation?
- [ ] Does it explain how the decision should change for another
      product (Context Adaptation, Future Recommendation Protocol)?
- [ ] "What should NOT be learned" explicitly stated?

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
  to (including Transferability and Retrieval Metadata fields), so the
  library accumulates across research sessions, and the full allowed
  category taxonomy.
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
