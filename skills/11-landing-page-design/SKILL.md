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

**Satellite files** (moved verbatim from §3, § numbers kept). §5's
rules state each default; the files hold the per-register decision tables:

| File | Holds | Read when |
|---|---|---|
| `hero-anatomy.md` | Hero Anatomy table, text-column arrangements, eyebrow-pill alternatives | designing or reviewing the hero |
| `nav-anatomy.md` | nav decision table | designing or reviewing the nav |
| `footer-anatomy.md` | footer decision table, swapped-logo test | designing or reviewing the footer |
| `pricing-anatomy.md` | Pricing Anatomy table, featured-tier signal alternatives | the page has pricing |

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

**Hero Anatomy Is Not Fixed.** → moved to `hero-anatomy.md`. Read it when
designing or reviewing the hero.

**The eyebrow pill specifically needs a higher bar than the rest of the
table.** → also in `hero-anatomy.md`, with its four alternatives.

**The nav bar gets the same treatment.** → moved to `nav-anatomy.md`.
Read it when designing or reviewing the nav.

**The footer is where distinctiveness usually dies.** → moved to
`footer-anatomy.md`. Read it when designing or reviewing the footer.

**Pricing tables converge to sameness fastest of all.** → moved to
`pricing-anatomy.md`. Read it when the page has pricing.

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
