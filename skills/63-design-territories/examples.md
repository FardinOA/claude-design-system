# Skill 63 — Design Territories: worked examples (§3, §5.1, §5.2, §5.3, §9)

Read only to recognize a failure a check has already flagged. Nothing here is a candidate pool for generating territories (`CLAUDE.md` §8.1).

## 3. Mental Models — Divergent Theses, illustrative table

| Territory | Thesis (the argument) | Wins if the product's edge is |
|---|---|---|
| Evidence | Composition is information-led and dense; the design's job is to let a skeptic verify | proof, data, track record |
| Instrument | The product's own interface *is* the visual language; the design gets out of its way and shows it working | behavior, capability |
| Editorial | Content and narrative lead; typography and rhythm carry authority | knowledge, judgment, taste |
| Provenance | Material, process, and origin are shown; texture and photography do the arguing | craft, sourcing, making |

### 5.1 No Moodboard Reasoning — rejected/accepted pair

> ❌ "Warm ivory creates a sophisticated editorial feel."
>
> True of any editorial product. Says nothing. Rejected.

> ✅ "The primary surface is warm ivory rather than white because this
> is a research workspace used for hour-long reading sessions, and the
> paper association pulls it away from the dashboard category its
> users are actively trying to escape."
>
> Traces to product behavior (long reading sessions), audience context
> (escaping dashboards), and a physical metaphor (paper). Swapping in
> a different product breaks the sentence. Accepted.

Note the second example still contains no banned adjective at all —
that is typical. Reasoning that starts from the product rarely needs
the words in the first place; reaching for them is usually the signal
that the product wasn't consulted.

### 5.2 Evidence Binding — claimed vs. evidenced specificity

§5.1 stops reasoning-by-adjective. It does not stop the harder failure,
and this section exists because that failure is the one that survives
every other check in this plugin:

> "The asymmetric layout reflects the product's non-linear workflow."

Nothing in §5.1 catches this. It names a mechanism, it references
product behavior, it reads as thoroughly product-specific — and it is
worthless if the product has no non-linear workflow. A language model
can generate a convincing product-specific reason for *any* visual
decision, after the fact, on demand. Requiring "a product-specific
reason" therefore constrains the prose, not the design.

The distinction that matters:

| | |
|---|---|
| **Claimed specificity** | "This is asymmetric because the product has a non-linear workflow." Unfalsifiable. Written after the decision. |
| **Evidenced specificity** | "The product lets users branch from any research node into a new investigation (`experience-model.md` §2, journey step 4), so the primary navigation deliberately avoids a linear sequence." Points at something a reader can go check. |

### 5.3 Category Default Analysis — per-category example lists (step 2)

   For AI SaaS: giant hero, product screenshot, logo wall, feature
   cards, dark gradient, glowing orb. For luxury goods: serif display
   type, oversized whitespace, editorial photography, cream/beige, thin
   rules, asymmetric grid. For developer tools: near-black terminal,
   monospace, code blocks, blue/purple accent, grid, technical diagram.

## 9. Examples

**Weak (fake diversity, would fail 6.1):**
> Territory A: "Nightfall" — deep navy background, blue gradient
> accents, glassmorphic cards.
> Territory B: "Aurora" — deep charcoal background, purple gradient
> accents, glassmorphic cards.
> Territory C: "Eclipse" — near-black background, teal gradient
> accents, glassmorphic cards.

Every axis but hue is identical across all three. This is one
territory, not three — it fails Decision Tree 6.1 before it ever
reaches selection.

**Strong (genuine divergence — the shape, not the directions):**

A strong set is deliberately not shown here as three finished
territories. The previous version of this example was measured being
selected in 5/5 cold-start runs on an unrelated product, quarantine
label and all (`tests/logs/09-repetition-log-2026-09-05-regression.md`);
per `CLAUDE.md` §8.1 a concrete demonstration becomes the candidate
pool, and a label does not stop that. What a strong set has is
describable without naming a single canvas, accent, typeface, or motif:

- **Three different theses** (§3) — three different claims about what
  this product wins on, each traceable to `01-design-philosophy` §3's
  Product Argument. Not three moods for one claim.
- **≥ 3 axes flipped per pair** (§6.1), where the flips *follow from*
  the theses rather than the other way round. A thesis about proof
  pushes toward density and tabular clarity; one about making pushes
  toward texture and photography; one about behavior pushes toward
  the product's own interface as the visual language. The aesthetics
  are consequences.
- **A named risk per territory**, including the one the Anti-Bias
  Check (§6.3) exists for: which territory would be picked on
  instinct, and whether its product reason still holds with the
  instinct subtracted.
- **The Attractor Declaration (§5.5) developed honestly as one of the
  candidates** when it is plausible, so that if it wins it wins against
  real alternatives on evidence that discriminates — and if it loses,
  the record shows what beat it.
- **No winner.** Selection is §6.3's job, against a real audience.

Wanting a worked instance to copy from is the signal this example was
rewritten to remove. Generate from the product in front of you.
