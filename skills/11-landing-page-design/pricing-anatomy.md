# Skill 11 — Landing Page Design: §3 Mental Models — pricing tables

## 3. Mental Models

**Pricing tables converge to sameness fastest of all, because they feel
like a solved problem.** Side-by-side cards, a rounded "Recommended" /
"Most Popular" pill on the featured tier, a checkmark bulleted feature
list, a button at the bottom of each card — this shape is common enough
that it genuinely does work as a starting point structurally. But two
things still go wrong by default: the *signal* for the featured tier
converges to the identical pill regardless of register (the same
genericism as the hero eyebrow pill, §3 above, recurring in a different
spot), and the *visual language* of the whole section — color, tone,
weight — often doesn't get checked against the product's actual
register at all, because "pricing tables just look like this."

| Decision | A product where the purchase decision is quick/low-stakes (a utility app, a single low-cost tier) | A product where the decision is considered/high-stakes, or emotionally loaded (coaching, health, relationships, anything personal) |
|---|---|---|
| Card layout | Side-by-side cards are fine — the comparison is simple | Side-by-side cards still work, but consider whether a plain feature-comparison table (rows=features, columns=tiers) actually serves a more analytical decision better than duplicated bullet lists |
| Featured-tier signal | A pill can be fine here — the stakes are low enough that a direct nudge doesn't feel pushy | Reconsider a pill specifically — see the alternatives below. A red/high-saturation "MOST POPULAR" badge reads as retail urgency, which can feel wrong for a decision the user needs to feel good about, not rushed into |
| Visual tone/color | Can afford more energy — saturated CTAs, higher contrast | Should be checked against `product-psychology` §3's Trust Ledger and `art-director` §3's mood direction explicitly — a stark, dark, urgency-coded palette under a product about something personal (relationships, health, money) can undercut the trust the rest of the product worked to build |
| Feature list | A flat checkmark list is fine for a short, simple list | Consider grouping/categorizing features, or leading with outcomes ("full coaching relationship") rather than a flat feature dump — a considered buyer is evaluating value, not counting checkmarks |

**Alternatives to the featured-tier pill**, since the underlying need
(help the user know which tier to pick) is usually real, unlike the
hero eyebrow — the fix here is to vary the *signal*, not eliminate it
by default:

1. **Scale or elevate the card itself** (slightly larger, a shadow the
   others don't have) instead of adding a separate badge object.
2. **A background/surface color difference** on the featured card, with
   no badge at all — the whole card reads as distinct, not just a
   corner of it.
3. **A specific, benefit-driven line** instead of generic "Recommended"/
   "Most Popular" — "Best for daily use," "What most teams choose after
   the trial" — carries the same signal with less retail-coded
   language.
4. **No signal at all**, if the tiers are few enough (2, as in a plain
   free/paid split) that the upgrade path is already obvious without a
   badge pointing at it.

Whichever is chosen, run it through the same swapped-logo-style test:
does this pricing section's *tone* — not just its structure — actually
fit this product, or would it look identical bolted onto an unrelated
product in a completely different register?
