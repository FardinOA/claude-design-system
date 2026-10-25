---
name: website-case-study
description: Use this skill whenever a website, product, or interface needs to be reverse-engineered for reusable design lessons — a competitor, an inspiration reference, a screenshot. Trigger on "analyze this website," "what can we learn from this site," "study this competitor," "reverse-engineer this landing page," "write a case study on X" — even if the skill isn't named.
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
**Depends on:** this plugin's analytical lenses, applied outward — the full list moved to `phase-3-lenses.md`; read it at Phase 3.
**Feeds into:** `01-design-philosophy` (register decisions grounded in
real references), `11-landing-page-design` (a growing pattern library
instead of re-deciding hero/nav/footer choices from zero every time),
`patterns/` (every extracted pattern is written there, persisting
across research sessions — see §7)

**Satellite files** — each phase's templates, read when that phase
starts. What every invocation needs stays here.

| File | Holds | Read when |
|---|---|---|
| `phase-1-product.md` | §7 Phase 0.5, 1, 1.5 | Phase 0 is done |
| `phase-2-exploration.md` | §5 exploration rule; §7 Phase 2, Experience Map/Arc; §10 Exploration checklist | exploring the surface |
| `phase-3-lenses.md` | Depends-on lens list; §3 Borrowed Lens, Narrative Arc; §5 lens rules; §6.3; §7 Phase 3 through Design System sheet | applying the lenses, or as a `/case-study` lens agent |
| `extraction-and-synthesis.md` | §5 Alternative-considered rule; §7 Design Problem/Decision through the practice list | writing up a decision or pattern; synthesizing |
| `pattern-promotion.md` | §5 pattern rules; §6.1, §6.4–§6.7 | a candidate pattern surfaces; before writing to `patterns/` |
| `report-structure.md` | §1 two-outputs paragraph; §7 Report items 1–40, Output B; §10 Quality Gate | writing the report; before calling it finished |
| `mental-models.md` | the other §3 models; Phase 0's label list | classifying a decision, writing Product/Design DNA, or a file cites one |
| `anti-patterns-and-examples.md` | §7 Evidence Model example; §8; §9 | phrasing a Finding or motion claim; a §11 score below 5 |
| `philosophy-and-principles.md` | two §1 paragraphs, §2, §4, §12 | a rule's intent is unclear; extending this skill |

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

*"Over many studies…" → moved to `philosophy-and-principles.md`. Read it when a rule's intent is unclear.*

For a large or complex site, `/case-study` runs this same skill with
Phase 3's analytical lenses (visual, motion, technical, narrative/
psychology) parallelized across independent agents instead of one long
serial pass — the lenses don't depend on each other's findings, so they
parallelize cleanly. For a smaller site, running this skill directly in
one pass is simpler and sufficient.

*"This is not necessarily a browser" → moved to `philosophy-and-principles.md`. Read it when a rule's intent is unclear. Phase 0 (§7) is its operational form.*

*"The output is not a website, it's design intelligence" (Output A + Output B) → moved to `report-structure.md`. Read it when writing the report.*

---

## 2. Philosophy

→ moved to `philosophy-and-principles.md`. Read it when a rule's intent is unclear.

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

*Its label crosswalk → `mental-models.md`.*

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

*Moved to `mental-models.md`: Observation Capability Boundary; Evidence Type, alongside Evidence Level; False Friends Are Not Anti-Patterns; Category Convention vs. Product-Specific Decision; Product DNA vs. Design DNA; Category Context is a whole-site rollup; Contradiction Is Data, Not an Error; Three or More References Deserve a Synthesis. Read it when classifying a decision, writing Product/Design DNA, or a file cites one. Borrowed Lens and The Narrative Arc → `phase-3-lenses.md`.*

---

## 4. Principles

→ moved to `philosophy-and-principles.md`. Read it when a rule's intent is unclear. Each is enforced by a §5 rule or §3 model.

---

## 5. Rules

- Never write "looks modern," "feels premium," "looks clean," or any
  unexplained adjective — name the actual mechanism (a contrast ratio, a
  spacing rhythm, a restrained palette, whatever it specifically is).
- Never judge before completing the full exploration phase.
- Never skip the "what NOT to learn" check (§7) — every reference
  invites at least one superficial, wrong lesson, and naming it
  explicitly is what stops it from being drawn later.
- Never state that scrolling, hovering, clicking, dragging, a live
  animation, transition timing, a responsive reflow, an interaction
  state, a loading state, a cursor effect, sticky behavior, or video
  behavior was observed unless the Observation Capability Check (§7,
  Phase 0) confirms the tooling actually performed or captured it, or
  it was explicitly supplied as evidence — write "could not be
  verified" and still analyze the static structure instead.
- Never leave a "Confidence: HIGH/MEDIUM/LOW" or Five-Level Evidence
  label standing without the paired Evidence type naming what
  specifically produced it (§3, §7's Evidence Model).
- *Phase-specific rules → `phase-2-exploration.md`, `phase-3-lenses.md`, `extraction-and-synthesis.md`, `pattern-promotion.md`; read each with its phase.*

---

## 6. Decision Trees

### 6.1 "Is this a reusable pattern, or a one-off?"

→ moved to `pattern-promotion.md`. Read it when a candidate pattern surfaces.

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

→ moved to `phase-3-lenses.md`. Read it when writing a psychology observation.

### 6.4 "Does this contradict existing knowledge, or complete a synthesis?"

→ moved to `pattern-promotion.md`. Read it when a candidate pattern surfaces.

### 6.5 "Pattern, false friend, or anti-pattern?"

→ moved to `pattern-promotion.md`. Read it when a candidate pattern surfaces.

### 6.6 "Does this observation get promoted to `patterns/`, or stay in the case study only?"

→ moved to `pattern-promotion.md`. Read it when a candidate pattern surfaces.

### 6.7 "Pattern, or generic template convention?" (the A–H classifier)

→ moved to `pattern-promotion.md`. Read it when a candidate pattern surfaces.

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

*Phase 0's per-finding label list (OBSERVED / DIRECTLY OBSERVED, SOURCE-DERIVED, INFERRED, UNKNOWN — the §3 scale's labels) → `mental-models.md`.*

This is the Five-Level Evidence Scale (§3) applied specifically to what
the *tooling* can confirm. If live browser interaction, scrolling,
hover/click, or rendered animation is unavailable, say so explicitly
here, once, so every later "could not be verified" note in the report
is a restatement of a known constraint rather than a surprise excuse
invented mid-section.

**Phase 0.5, 1, 1.5** → moved to `phase-1-product.md`. Read it when Phase 0 is done.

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

*Worked example → moved to `anti-patterns-and-examples.md`. Read it when phrasing a Finding, or a §11 score is below 5.*

**Phase 2, Experience Map/Arc** → moved to `phase-2-exploration.md`. Read it when exploring the surface.

**Phase 3 through the Design System sheet** → moved to `phase-3-lenses.md`. Read it when applying the lenses.

**Design Problem/Decision through the practice list** → moved to `extraction-and-synthesis.md`. Read it when writing up a decision or pattern.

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

**Report structure, Output B** → moved to `report-structure.md`. Read it when writing the report.

---

## 8. Anti-patterns

→ moved to `anti-patterns-and-examples.md`. Read it when phrasing a Finding, or a §11 score is below 5.

---

## 9. Examples

→ moved to `anti-patterns-and-examples.md`. Read it when phrasing a Finding, or a §11 score is below 5.

---

## 10. Checklists

Exploration checklist → `phase-2-exploration.md`; Quality Gate → `report-structure.md` (read before calling the study finished).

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

→ moved to `philosophy-and-principles.md`. Read it when a rule's intent is unclear.

---

**Previous phase:** Review (`33`–`38`). This skill stands outside the
main build sequence — see `CLAUDE.md`'s Research row in the routing
table for when to reach for it.
