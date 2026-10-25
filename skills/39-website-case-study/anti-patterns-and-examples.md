# 39-website-case-study — §7 Evidence Model example, §8 Anti-patterns, §9 Examples

## 7. Best Practices — Evidence Model example (excerpt)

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
