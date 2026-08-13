---
name: landing-page-design
description: Use this skill when designing marketing sites, landing pages, or any first-impression, conversion-driven page for a stranger's first visit. Governs message-first structuring, the anti-template rule, and conversion-path clarity. Trigger on requests like "design a landing page," "build a marketing site," "create a hero section," "product page for launch" — even if not explicitly named.
---

# Skill 11 — Landing Page Design

**Role modeled:** Product Marketing Designer / Growth Designer
**Consulted:** for any first-visit, conversion-oriented page — after
`65-experience-strategist` has produced `experience-model.md`
**Depends on:** `01-design-philosophy`, `65-experience-strategist`
(`experience-model.md`'s journey, Section Job Model, and hero-shape
decision — this skill is the landing-page-specific execution of that
skill's Landing Page category model, §6, not a second, competing
requirements process), `03-layout-system`, `18-copywriting`
**Feeds into:** `33-awwwards-judge`, `36-product-review`

---

## 1. Purpose

A landing page has one job: convert a stranger's attention into the next
action (signup, purchase, contact) within a very short window of patience.
This skill governs structuring the page around the actual argument for why
someone should care, rather than defaulting to the generic
hero-features-testimonials-pricing template shape.

---

## 2. Philosophy

**One page, one primary conversion goal.** A landing page asking for three
different actions (sign up, download the app, book a demo) with equal
weight dilutes all three. Pick the one action that matters most for this
page and make everything else secondary.

**The message determines the structure, not the other way around.** What
does this specific product need to prove, in what order, to convince a
skeptical stranger? That argument order is the actual page structure —
see `03-layout-system` §6.1, and `65-experience-strategist` §5's
Section Job Model for the cross-category version of this same
discipline (every section needs a named job — orient, prove, reassure,
convert, ... — or it gets cut). The generic template shape is what
happens when that question is skipped.

**Trust is built incrementally.** Strangers don't extend trust on a
headline alone. Each section should either remove a specific doubt
(does this work? is it credible? is it for me? what does it cost?) or
move toward the action — sections that do neither are dead weight.

---

## 3. Mental Models

**The Skeptical Stranger.** Write and structure the page for someone who
has never heard of the product, is mildly annoyed at another sales pitch,
and will leave within seconds if not given a reason to stay. Every section
should survive being read by that person specifically.

**Above-the-Fold Contract.** Within the first viewport, a visitor should
be able to answer: what is this, who is it for, and what do I do next.
Failing any of these three within the first screen is the single most
common landing-page failure.

**Objection Mapping.** List the real objections a skeptical visitor would
raise (too expensive, too complex, not for my use case, is this
legitimate) and map each to a specific section that addresses it. Sections
that don't map to a real objection or a step toward conversion should be
cut.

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

**The nav bar gets the same treatment.** "Logo left, links centered,
one CTA button right" is the marketing-site equivalent of the recolored
hero (`layout-system`'s Navigation Is Not Fixed mental model) — and
because nav gets built once, early, and rarely revisited, it's actually
*more* likely than the hero to silently carry over from the last
project unchanged:

| Decision | A loud, physical, real-world consumer product | A calm, enterprise/professional platform |
|---|---|---|
| Item count | Fewer, or none — a single-purpose app may need only a logo and one CTA, not a five-item menu | Can carry more items (Product, Pricing, Docs, Company) — this audience expects to survey the offering before acting |
| CTA count | One unmistakable action; a second nav CTA competes for attention this register can't spare | Primary + a lower-commitment secondary ("Book a demo," "Talk to sales") is often genuinely useful here |
| Weight/chrome | Can be minimal or float over the hero, transparent, low-chrome — energy comes from content, not frame | A more structured, solid bar from the first pixel often reads as more trustworthy/stable for this audience |
| Persistence | Consider whether it needs to be sticky at all — for a short, punchy page the nav may matter less than getting out of the way | Sticky is often worth it — a longer evaluation journey benefits from the primary action staying reachable |

If a landing page for a loud consumer app and one for a calm B2B
platform end up with the same item count, the same CTA pairing, and the
same chrome weight, that's the nav version of the recolored hero —
check it with the same discipline.

**The footer is where distinctiveness usually dies.** It's built last,
treated as pure utility, and gets close to zero design attention by
default — which makes it the most likely section to silently revert to
generic multi-column sitemap chrome the moment a distinctive hero and
nav are already done. A page that commits hard to a specific visual
identity above the fold and then ends on boilerplate reads as that
identity being a costume, not a character — the reader's last
impression undoes the first one:

| Decision | A bold, visually-distinctive, spectacle-register product (e.g. a futuristic/robotics showcase, a design tool, anything competing on originality) | A calm, utility-first, information-dense product |
|---|---|---|
| Column count / sitemap depth | Only as many links as the site actually has — a 5-page site doesn't need 4 columns to look "complete" | Can genuinely need a fuller sitemap (docs, security, status, changelog) — this audience looks for it |
| Visual language | Should still look like *this* product — its shapes, its motion language, its iconography — not a plain link list that could belong to any dark-mode SaaS site | A quieter, more restrained footer is often the *correct* choice here — restraint reads as professional, not as an afterthought, as long as it's a decision and not a default |
| Craft budget | Per `design-philosophy`'s Craft Is Distributed model — if this product's whole pitch is spectacle/originality, the footer is part of that surface, not exempt from it; a genuinely flat template footer directly under an award-caliber hero is an inconsistency `awwwards-judge` should catch | Systematic, on-token, unremarkable is the right target — don't over-invest craft here at the expense of the surfaces this audience actually spends time on |
| The one-line send-off | Worth a real, specific line ("Built for teams who'd rather ask than search") over a generic "All rights reserved" filler, if the product's voice earns it | A plain, clear copyright/legal line is often correct — cleverness here can undercut trust for this register |

The test that matters most: **would this exact footer make sense on a
completely different, unrelated product with the logo swapped?** If
yes, it hasn't done its job — same swapped-logo test as the hero visual
(Decision Tree 6.3), applied to the last thing a visitor sees instead of
the first.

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

---

## 4. Principles

1. **One primary CTA per page**, repeated consistently, not competing
   with secondary asks of equal visual weight.
2. **Above-the-fold answers what/who/what-next** within one screen.
3. **Every section maps to a real objection or a step toward
   conversion** — cut anything that doesn't.
4. **Structure follows the specific argument**, not a generic template
   (`03-layout-system` §6.1).
5. **Social proof is specific, not generic** — a named result beats a
   vague "loved by thousands."
6. **Hero anatomy is re-decided per product** — badge or not, headline
   length, CTA count and pairing, visual type, and layout split are each
   a register-driven decision (§3, Hero Anatomy Is Not Fixed), not
   inherited from the last hero built.

---

## 5. Rules

- Never give two different CTAs equal visual weight on the same page —
  pick a primary and demote the rest.
- Never default to hero → 3-feature-grid → testimonials → pricing → FAQ
  without deliberately confirming that order matches this product's
  actual argument.
- Never ship a hero that doesn't answer what/who/what's-next within one
  viewport.
- Never use vague social proof ("thousands of happy customers") when a
  specific, checkable claim is available.
- Never bury the primary CTA below multiple scroll-lengths of content
  it's the destination of — repeat it at logical intervals instead.
- Never carry a hero's structure over from a different product without
  re-deciding each row of §3's Hero Anatomy table against *this*
  product's register — a badge pill, a two-button CTA pair, and a
  right-side floating visual are each defaults to justify, not a
  starting template.
- Never add an eyebrow pill (a rounded-border chip above the headline)
  without a stated reason beyond "it fits the register" — default to
  none, per §3's alternatives (fold it into the headline, plain text
  with no container, an inline accent, or unboxed icon+label).
- Never add a second hero CTA button by habit. Default to one. A
  second button needs a stated reason it answers a genuinely different
  question than the first ("see how it works" for a skeptical browser
  vs. "download" for a ready buyer) — "it's common to pair a primary
  and secondary button" is not that reason.
- Never let the footer be the one section that gets zero design
  attention — its column count, sitemap depth, and visual language are
  decisions like every other section's, not an exemption because it's
  built last.
- Never default a pricing table's featured-tier signal to a rounded
  "Recommended"/"Most Popular" pill without checking it against the
  product's register — for a considered or emotionally-loaded purchase
  decision, use one of §3's alternatives instead (scale/elevation, a
  background difference, a benefit-driven line, or no signal at all).

---

## 6. Decision Trees

### 6.1 "What goes above the fold?"
```
Can a first-time visitor answer what/who/what's-next from this content
alone, without scrolling?
├─ Yes → Correct starting point.
└─ No → Cut or simplify until it does — everything else moves below the
         fold, however important it feels.
```

### 6.2 "Does this section earn its place?"
```
Does it address a real objection from the Objection Map, or move the
visitor toward the primary CTA?
├─ Yes → Keep, sized per its importance to that objection
         (03-layout-system §6.3).
└─ No → Cut it.
```

### 6.3 "What should the hero visual actually show?"
```
Is the product's value fundamentally physical/real-world (used in a
real room, on a real body, on a real device) or fundamentally
abstract/systemic (data, integrations, orchestration)?
├─ Physical/real-world → A literal photo or recognizable real-use
│  context beats an abstract diagram — abstraction here reads as
│  evasive ("show me it actually working," not a stylized icon of it).
└─ Abstract/systemic → A diagram or screenshot can work, but it must
   represent THIS product's actual model (its real integrations, its
   real data flow) — not a generic radiating-hub-and-nodes shape that
   would be equally true of any AI/SaaS product. If the diagram would
   still make sense with the logo swapped for a competitor's, it hasn't
   said anything product-specific yet.
```

---

## 7. Best Practices

- Write the Objection Map before laying out the page — list real
  objections, map each to a section, and treat any unmapped section as a
  candidate for removal.
- Test the above-the-fold contract with a 5-second, first-viewport-only
  screenshot shown to someone unfamiliar with the product.
- Repeat the primary CTA at natural pauses in the argument (after the
  hero, after proof, at the end) rather than only once at the very top or
  bottom.
- Use specific, checkable proof (real numbers, named customers, real
  screenshots) over generic superlatives.
- Before designing hero, navigation, footer, or pricing from scratch,
  run Design Precedent Review (`01-design-philosophy` §3): check
  `patterns/hero/`, `patterns/navigation/`, `patterns/footer/`, and
  `patterns/pricing/` for relevant precedent, filter candidates through
  a Context Transfer Analysis (`patterns/README.md`), and transform
  whatever survives rather than executing it as found. This is what
  keeps §3's recurring-section discipline grounded in real research
  instead of default template shapes.

---

## 8. Anti-patterns

- **The default template.** Hero, 3-up features, logo cloud, testimonial
  carousel, pricing table, FAQ accordion, footer — applied regardless of
  what this specific product needs to prove.
- **CTA competition.** "Start Free Trial" and "Book a Demo" given equal
  size and prominence, forcing the visitor to make a decision the page
  should have made for them.
- **Vague social proof.** "Trusted by industry leaders" with no names,
  numbers, or specifics.
- **Feature-dump hero.** Cramming five value propositions into the
  headline instead of picking the single strongest one.
- **Unmapped sections.** A section that exists because "landing pages
  usually have one" rather than because it addresses a real objection.
- **The recolored hero.** Badge pill, big stacked headline, gray
  subhead, primary/secondary CTA pair, right-side floating card or
  diagram — built for a loud consumer app and a calm enterprise
  platform alike, with only the palette changed between them. See §3's
  Hero Anatomy table: if every row landed in the same place for two
  different-register products, the structure was inherited, not
  decided.
- **The generic systems diagram.** A radiating hub with lines to app
  icons/logos used as "the AI/integration visual" — recognizable as a
  stock composition regardless of what the product actually connects to
  or how. Passes Decision Tree 6.3's swapped-logo test as a fail.
- **The eyebrow pill.** A rounded-border chip above the headline,
  present regardless of register — a loud consumer app and a calm
  enterprise platform both reaching for the identical chip shape, just
  recolored. The single most common individual element in genre-
  saturated AI heroes right now; see §3's alternatives (fold into the
  headline, plain unboxed text, an inline accent, unboxed icon+label)
  before defaulting to it.
- **The recolored nav.** Logo left, links centered, one CTA button
  right, same item count, same weight — across every project regardless
  of register, because nav gets built once and never revisited. See §3's
  nav table.
- **The template footer.** Logo + tagline, three or four link columns
  (Product/Company/Resources/Legal), divider, copyright bar — identical
  regardless of whether the product above it was a loud spectacle piece
  or a calm enterprise tool. The section most likely to be zero-effort
  by default, since it's built last and treated as pure utility. Fails
  the same swapped-logo test as the hero visual.
- **The template pricing table.** Side-by-side cards, a rounded
  "Recommended"/"Most Popular" pill on one of them, a checkmark bullet
  list, a button per card — structurally reasonable, but shipped with
  no check against register or tone. Worst version: an urgency-red
  "MOST POPULAR" badge and a stark, high-contrast dark theme on a
  product whose actual subject (coaching, health, relationships,
  anything personal) calls for a warmer, more reassuring tone — the
  pricing section actively working against the trust the rest of the
  product built. See §3's Pricing Anatomy table and pill alternatives.

---

## 9. Checklists

- [ ] Objection Map written before layout begins
- [ ] Above-the-fold answers what/who/what's-next
- [ ] One primary CTA, consistent and repeated at natural intervals
- [ ] Every section traces to a real objection or conversion step
- [ ] Social proof is specific and checkable, not generic
- [ ] Every row of the Hero Anatomy table (§3) was a deliberate decision
      for this product, not inherited from a prior build
- [ ] Nav item count, CTA pairing, and chrome weight were decided
      against this product's register, not carried over from the last one
- [ ] Hero visual passes the swapped-logo test (6.3) — it says something
      specific to this product, not any product in its category
- [ ] Footer's column count, sitemap depth, and visual language were
      decided against this product's register — it isn't the one section
      that got zero design attention by default
- [ ] No eyebrow pill above the headline unless it has a stated reason
      beyond "it fits the register" — default is none (§3)
- [ ] Pricing table's featured-tier signal and visual tone were checked
      against register — not a default "Recommended" pill on a stark
      theme regardless of what's being sold (§3)

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Fold clarity | What/who/next unclear on first screen | All three answered within the first viewport |
| CTA focus | Multiple competing CTAs | One clear primary, consistently weighted |
| Structural intent | Generic template order | Structure follows this product's specific argument |
| Section distinctiveness (hero/nav/footer/pricing) | Same anatomy as other products, just recolored — including the footer reverting to generic chrome and pricing shipping a default pill on a tone-mismatched theme | Every hero, nav, footer, and pricing decision (§3) traced to this product's specific register, top to bottom |
| Proof quality | Vague superlatives | Specific, checkable social proof |

---

## 11. References

- `18-copywriting` — the message-crafting skill this page structure is
  built to support.
- `33-awwwards-judge` — the higher subjective bar applied after this
  skill's structural pass.

---

**Next in build order:** `12-mobile-design`.
