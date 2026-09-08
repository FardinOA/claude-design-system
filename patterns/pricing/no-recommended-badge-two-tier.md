# Two-Tier Pricing Without a Recommended Badge

**Category:** pricing
**Source:** Quick14 (quick14studio.com), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the `pricing-card-section`.
**Evidence type:** Copy-content evidence read directly from the document:
two tiers ("Landing Page", "Multi-Page"), each with a buyer-situation
line ("Perfect for revamping your existing landing page or creating a new
one." / "Ideal for designing or redesigning multi-page websites to double
your conversion rates."), a turnaround line ("2-3 days turnaround" /
"12-14 days turnaround (Per page 2-3 days)"), a named add-on ("No-Code
Development: $1800" / "$3000") — and **no** "Most Popular"/"Recommended"
badge string anywhere in the section.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle, and
a direct counter-example to a convention `CLAUDE.md` §4 names as a
default.
**Why this works, in one sentence:** With two tiers, a sentence naming
the buyer's situation steers the choice as well as a badge does, without
importing the badge's template chrome or its implicit "we want you to
pick this" pressure.
**Reuse this when:** the pricing table has two tiers and the difference
between them is a fact about the buyer, not a value judgement.

## Purpose
Steering a pricing choice without the "Recommended" pill that
`11-landing-page-design` §3 and `CLAUDE.md` §4 both identify as an
unconsidered default.

## Why it works
The recommended badge exists to solve a real problem — a visitor facing
three or more similar tiers needs an anchor. With two tiers there is no
anchoring problem to solve: the visitor's task is not "which is best" but
"which am I." A badge answers the wrong question, and answers it in a way
that reveals the seller's preference, which invites the visitor to
discount it.

A buyer-situation line answers the actual question. "Perfect for
revamping your existing landing page" and "Ideal for designing or
redesigning multi-page websites" are not persuasion; they are a
classification the visitor performs on themselves in a second, and the
one they match is the one they buy. The seller's preference stays out of
it.

The source reinforces the classification with two more facts per tier
rather than with emphasis: a turnaround commitment inside the tier
("2-3 days" versus "12-14 days"), and the same optional add-on priced
differently in each. A visitor comparing two tiers on scope, time and
add-on cost has everything they need, and no tier had to be visually
promoted.

## When to use
Two-tier pricing where the tiers map onto distinguishable buyer
situations — scope, size, stage, team versus individual. Strongest for
productized services where the deliverable differs in extent rather than
in quality.

## When NOT to use
Three or more tiers, where a middle-tier anchor is doing genuine work and
removing it leaves the visitor to compare unfamiliar dimensions unaided.
Also unsuitable where the tiers differ in *quality of outcome* rather than
in scope — there the seller does have a recommendation and hiding it is
unhelpful.

## Failure modes
The situation lines have to be genuinely discriminating. If both could
plausibly describe the same visitor, the pattern removes the badge and
supplies nothing in its place, which is worse than the badge. The second
failure mode is visual: with no promoted tier, two identical cards can
read as an unresolved layout, so the composition has to be deliberate
(the tiers can still differ in scale, order or ground — just not via a
pill). The third is scope creep: once a third tier is added, the pattern
stops applying and the page needs a different anatomy.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:**
productized services, agencies, two-plan SaaS, anything sold by scope.
**Requires:** exactly two tiers, mutually exclusive buyer situations
stated in one sentence each, and at least one comparable hard fact per
tier (time, quantity, limit). **Does not work well for:** three-plus
tiers, quality-differentiated tiers. **Why:** the mechanism replaces an
anchor with a self-classification, which only works when the
classification is unambiguous.

## Confidence
SOURCE-SUPPORTED. The tier names, situation lines, turnaround lines and
add-on prices were read directly from the document, and the absence of any
badge string in the pricing section was verified by search. The page was
never rendered, so the visual treatment of the two cards — whether one is
nonetheless emphasised by scale or ground — is `Unknown`; the external
Webflow stylesheet was not fetched.

## Retrieval metadata
Product category: agencies, productized services, two-plan SaaS,
freelance services. Audience: founders, startups, agencies (this source's
three named segments). Business model: fixed-scope project fees. Register:
plain, transparent. Primary UX problem: steering a two-way pricing choice
without seller-preference chrome. Surface: pricing section. Interaction
type: read and choose. Complexity: Low. Keywords: pricing, two-tier,
no-recommended-badge, buyer-situation, turnaround, scope-based-pricing,
productized-service.

## Implementation notes
Write each tier as: name → one buyer-situation sentence → the hard facts
→ the price → the CTA. Make the situation sentences mutually exclusive by
construction ("existing single page" versus "multi-page"), and put at
least one directly comparable number in both tiers so the reader can see
the trade rather than infer it. Price add-ons separately per tier rather
than folding them in, so the base price stays comparable.

Differentiate the two cards compositionally if they need it — scale, order,
or a background difference (`11-landing-page-design` §3's alternatives to
the pill) — but never with a badge that names a winner.

Two elements from this source's pricing section are deliberately **not**
part of this pattern and should not be carried with it: the "4 Spots left"
scarcity counter above the headline, and the struck higher price beside
each tier. Both fail `44-product-psychology`'s real-versus-fabricated
test unless the number and the list price are genuine and verifiable.

## Accessibility considerations
Without a badge, the tiers' distinction rests entirely on text, which is
good for screen-reader users — but the two cards must then be marked up as
a comparable set, not as two unrelated blocks: use a list, give each tier
an accessible name from its heading, and keep the fact order identical
between tiers so a screen-reader user hears scope, time and price in the
same sequence in both. Do not convey the tier difference through card
scale alone, since that is invisible non-visually. Ensure prices are read
correctly — write "$3,000" or use `<data>`/`aria-label` rather than
relying on a styled fragment that a screen reader may announce as digits.
