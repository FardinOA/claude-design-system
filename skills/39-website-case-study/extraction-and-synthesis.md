# 39-website-case-study — §5 Alternative-considered rule, §7 extraction blocks, synthesis, retrieval, and the practice list

## 5. Rules (excerpt — the rest are in `SKILL.md` §5)

- Never fabricate an "Alternative considered" for a Design Decision
  block — if the actual design team's decision process isn't
  documented, the field is `Unknown`, not a guess dressed as history.

## 7. Best Practices (excerpt)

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
