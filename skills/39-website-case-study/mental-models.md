# 39-website-case-study — §3 Mental Models (continued), §7 Phase 0 label list

Kept in `SKILL.md` §3: The Extraction Chain, The Four Levels, The Five-Level Evidence Scale (its list), The Screenshot Trap, Phase-Gated Exploration. Borrowed Lens and The Narrative Arc are in `phase-3-lenses.md`.

## 3. Mental Models (continued)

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

*(continuation of The Five-Level Evidence Scale:)*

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

## 7. Best Practices — Phase 0 per-finding label list (excerpt; the capability block and the paragraph after this list are in `SKILL.md` §7)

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
