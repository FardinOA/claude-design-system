# Honest Roadmap Labeling on Pricing

**Category:** pricing
**Source:** Huly (huly.io), case study dated 2026-08-08
**Page/section studied:** `/pricing` — all four tiers (Common, Rare,
Epic, Legendary) list "AI—TBD" for the AI/MetaBrain capability that is
prominently featured on the homepage.
**Evidence type:** Visual observation (raw HTML/CSS read directly via
`curl`) — treated as this study's strongest evidence tier given no
renderer was available this session.

## Purpose
Prevents the mismatch between a product's most exciting marketed
capability and what a paying customer actually receives from curdling
into a trust problem at the exact moment a purchase decision is made.

## Why it works
The homepage's most ambitious section (an AI-powered "second brain")
isn't shippable yet. Instead of quietly omitting it from the pricing
page (which would just create a confusing gap) or implying it's
included (which would be a direct trust violation the moment a
customer notices), Huly states "AI—TBD" explicitly on every tier. This
keeps the roadmap claim visible (it's still part of the story) while
being unambiguous about current reality — the visitor's trust is
protected at the cost of the pricing tiers currently differentiating
only on a fairly commodity axis (storage/bandwidth quotas).

## When to use
Any product marketing a headline capability — especially an AI feature
— that isn't yet fully shippable, the moment that product also has a
pricing page a prospective buyer will compare tiers against.

## When NOT to use
There's no real "avoid" case for the honesty itself — omitting or
implying availability of an unshipped feature is the actual anti-
pattern (see the Huly case study's Design Anti-Patterns section on the
resulting weak tier-differentiation). The judgment call is really about
*how much homepage prominence* an unshippable feature should get
relative to this labeling, not whether to label it honestly.

## Failure modes
Overused across too many tiers/features simultaneously, honest "TBD"
labeling can make an entire pricing page read as mostly unfinished
rather than mostly honest — it depends on TBD items staying a minority
of what's listed, not the majority.

## Transferability
★★★★★ Highly reusable — Works especially well for: any SaaS marketing
a forward-looking or AI capability ahead of general availability.
Requires: the discipline to actually label it, even when doing so
exposes a real gap in current tier differentiation. Does not work well
for: N/A — this is close to universally safe advice, though its cost
(weaker tier differentiation until the feature ships) should be
budgeted for consciously. Why: the downside of dishonesty here (a
customer discovering a marketed feature isn't actually included) is
categorically worse than the downside of honesty (a slightly less
compelling pricing ladder in the interim).

## Confidence
OBSERVED (raw HTML read directly from the pricing page). Confidence:
HIGH.

## Retrieval metadata
Product category: any SaaS with an unshipped headline feature,
especially AI-forward products. Audience: prospective paying
customers evaluating tiers. Business model: any. Register: any.
Primary UX problem: trust protection at the pricing/purchase-decision
moment. Surface: pricing page. Pattern category: pricing / trust.
Interaction type: static label/copy. Complexity: Low. Density: Low.
Keywords: roadmap-honesty, ai-feature-labeling, pricing-trust,
tbd-labeling, trust-protection.

## Implementation notes
Label at the same visual weight/place as shipped features (not buried
or de-emphasized) so it reads as transparency rather than fine print.
Cross-check homepage prominence against pricing-page substance
periodically — if the gap between "how exciting the homepage makes
this sound" and "what pricing actually reflects" grows, that's the
signal to either de-emphasize the homepage claim or accelerate
shipping, not to keep the labeling honest while letting the gap widen
indefinitely.

## Accessibility considerations
Ensure the "TBD" or equivalent label isn't communicated by color/icon
alone (e.g. a greyed-out row with no text label) — pair it with
explicit text so screen-reader users and colorblind users get the same
information sighted users relying on visual de-emphasis would.
