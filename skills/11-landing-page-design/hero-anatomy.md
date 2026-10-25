# Skill 11 — Landing Page Design: §3 Mental Models — Hero Anatomy Is Not Fixed, the eyebrow pill

## 3. Mental Models

**Hero Anatomy Is Not Fixed.** A hero has no default shape. "Badge pill
+ big stacked headline + gray subhead + two-button CTA + right-side
floating visual" is not a neutral starting point — it's one specific
composition that happens to be extremely common right now, and reaching
for it by habit produces the exact failure `01-design-philosophy` §8
warns about: two products with different registers ending up
structurally identical, just recolored. Every piece of hero anatomy is a
decision that should be re-made per product, against its register
(`design-philosophy` §3) and the psychology of who's actually looking at
it:

| Decision | A loud, physical, real-world consumer product (register: playful, loud, accessible, warm) | A calm, enterprise/professional platform (register: serious, quiet, premium) |
|---|---|---|
| Headline | Short, punchy, could be spoken aloud — energy over precision | Can afford to be longer/more precise; energy would read as untrustworthy |
| Badge/eyebrow pill | **Default: no pill.** The headline should carry all the energy itself | **Default: no pill here either.** A calm register doesn't make the pill free — it's still the single most genre-saturated element in the current hero shape (§8) |
| CTA pairing | **Default: one CTA.** A second button needs a stated reason ("see how it works" genuinely answers a different question than "download") — decided fast, one clear action | A secondary CTA (demo, docs) is more often earned here — this audience needs to evaluate before committing — but still state the reason, don't add it by habit |
| Visual | A real photo of the product in actual use, or literal device/context — abstraction reads as evasive for something physical | A screenshot, diagram, or abstraction can work — but should look like *this* product's actual system, not a generic node-web/orbit diagram every AI tool uses |
| Layout split | Full-bleed, motion, or asymmetric-but-unconventional splits fit an energetic register better than a tidy 50/50 | A calm, even split can be the *correct* deliberate choice here (`layout-system` §6.2) — this is one of the few registers where that's true |

Whatever the headline row decides, check its actual rendered line
breaks at every breakpoint against `04-typography`'s Deliberate Line
Breaks model — a short, punchy headline can still wrap mid-clause by
accident, which undoes the "could be spoken aloud" quality this table
just asked for.

This table is illustrative, not exhaustive — the point isn't "consumer
products look like column A." It's that **every row is a decision**, and
if two products with different registers land in the same cell on every
row, nobody actually made the decision.

**The table's rows assume a fixed arrangement — that's a decision too,
and the easiest one to skip.** It's possible to vary every row above
(no pill, different CTA count, a product-specific visual) and still end
up with the same hero as every other product, because the *order and
rhythm* of the text column was never questioned: eyebrow, then
headline, then subhead, then CTA, then a trust line underneath, evenly
spaced, left-aligned, top to bottom. That arrangement is itself a
template the same way the badge pill is. Concrete alternatives worth
actually considering, not just the default stack:
- **Lead with proof or a trust signal**, not a category label — for a
  register where credibility is the harder problem than clarity.
- **Put the CTA earlier**, directly under the headline, with supporting
  detail *after* it instead of gating the action behind a full
  paragraph — for a register where the visitor already knows what they
  want and the paragraph is just friction before it.
- **Let the visual interrupt the text column** instead of sitting fully
  separate beside it — a supporting image or diagram breaking up the
  headline and the CTA can read as more considered than two clean,
  independent halves.
- **Compress the CTA into the input itself** (an email field with an
  inline button, a single combined action) instead of a headline →
  paragraph → separate button sequence — this changes the *rhythm*, not
  just which words are used.

None of these is a new default to replace the old one — the point is
that the arrangement is a decision with real alternatives, the same as
every row in the table above it.

**The eyebrow pill specifically needs a higher bar than the rest of the
table.** Every other row has a real "it depends on register" answer.
This one doesn't — a rounded-border chip sitting above the headline,
containing a short phrase, is currently the single most reached-for
element in AI-generated heroes, regardless of what the product actually
is or what register it's in. "It's calm/premium so a pill fits" is not
a real justification; it's the same default with a different excuse.
**Treat it as needing an explicit, stated reason to include at all —
not a default with an opt-out.**

If the pill was trying to carry a category signal, a key
differentiator, or a trust claim, that information still usually needs
to exist — it just doesn't need a pill-shaped container to hold it.
Concrete alternatives, roughly in order of how often they're the right
call:

1. **Cut it.** Fold whatever it was saying into the headline or subhead
   directly — a category signal ("wireless microphone") or a
   differentiator ("zero hardware") is usually stronger as the
   headline's actual subject than as a preamble to it.
2. **Plain text, no container.** A short kicker line above the headline
   — smaller size, a distinct weight or color from the headline — with
   **no border, no background fill, no rounded shape**. This keeps the
   "read this first, small" hierarchy signal without the chip object
   that's become the genre cliché.
3. **An inline accent within the headline itself** — one word or phrase
   in the brand color or a different weight, doing the "this is the
   category/differentiator" job inside the sentence instead of above it.
4. **Icon + label, unboxed.** If a category marker genuinely needs to
   stand apart from the headline (rare), pair a small icon with text
   directly, with no pill/badge container around the pair.

The test either way: would this element survive if every other AI-
generated landing page stopped using a pill tomorrow? If the honest
answer is "I'm using it because it's what heroes look like," that's the
default talking, not a decision.
