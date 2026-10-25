# 03-layout-system — §3 Navigation Is Not Fixed / Footer Is Not Fixed, §6.6 Top navigation bar, sidebar, or something else?

## 3. Mental Models (excerpt)

**Navigation Is Not Fixed.** "Logo left, links centered, one CTA button
right, in a fixed-height horizontal bar" is not a neutral starting
point for navigation any more than the badge-pill hero is neutral for a
hero (`11-landing-page-design` §3) — it's one specific, extremely common
composition. Every piece of it is a decision: does this product even
need a persistent top bar (a single-purpose tool might not), how many
items belong in it (fewer reads as more premium/confident, more reads
as comprehensive/trustworthy), whether there's one CTA or a
primary+secondary pairing, whether it's sticky or scrolls away, whether
it's transparent over the hero or solid from the first pixel, and
whether a horizontal bar is even the right shape at all versus a
sidebar (`10-dashboard-design` §3) for a dense, deeply-nested app. Two
products with different registers producing the identical nav shape —
same item count, same CTA treatment, same position, just recolored — is
the same failure as the recolored hero, and just as easy to default
into without noticing, because nav gets built once early and then never
revisited.

**Footer Is Not Fixed.** The same failure, one section further down and
even easier to miss: logo + one-line tagline on the left, three or four
label-and-links columns (Product/Company/Resources/Legal), a divider,
then a copyright line and a stray tagline in the bottom bar. This is the
single most common footer shape regardless of what the product actually
is, because a footer is built last, treated as pure utility, and gets
essentially zero design attention by default — which means it's the
section most likely to silently revert to generic chrome the moment a
distinctive hero and nav are done. That's a real inconsistency, not a
neutral choice: a page that commits to a specific visual identity in the
hero and then ends on boilerplate reads as the identity being a
costume, not a character. Column count, whether the footer needs a
comprehensive sitemap at all (a five-page marketing site doesn't need
four columns of links), and — the part that's easiest to skip — whether
the footer's *visual language* (shape, texture, iconography, motion)
still looks like this specific product or has quietly reset to generic
SaaS chrome, are each a decision. See `11-landing-page-design` §3 for
the concrete footer table.

## 6. Decision Trees (excerpt)

### 6.6 "Top navigation bar, sidebar, or something else?"

```
How many top-level sections does this product have, and how deep does
navigation nest?
├─ Few top-level sections (marketing site, single-purpose tool, a
│  handful of app views) → A horizontal top bar fits, but still make
│  every choice inside it deliberate: item count, CTA pairing, sticky
│  behavior (see Navigation Is Not Fixed above) — don't stop deciding
│  just because the bar shape itself is right.
├─ Many sections, or nesting beyond one level (most dashboards,
│  admin tools, anything with sub-navigation) → A sidebar almost
│  always serves information density and wayfinding better than
│  cramming a deep hierarchy into a horizontal bar — see
│  `10-dashboard-design` §3.
└─ Effectively one core task, low-frequency use (a focused conversion
   flow, a single-page tool) → Consider whether persistent navigation
   chrome is needed at all. Chrome that exists "because sites have
   navigation" competes with the actual task for attention
   (`design-philosophy` §3, Attention Budget) — the strongest choice is
   sometimes no persistent nav bar.
```
