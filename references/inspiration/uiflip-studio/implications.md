# Design Implications: UI Flip

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | The `<h2>` states the buyer's current failure — "You shipped without a designer. Now it's costing you growth." | When the buyer already has the problem and hasn't named it, the second line's job is to name it as a *cost already being paid*, not to describe the service; the offer then arrives as relief rather than as a purchase | Buyers who don't yet have the problem, or categories where asserting a failure the visitor may not have reads as insulting or presumptuous |
| hierarchy | The offer framed against the specific alternative hire, naming both of its costs: "without the headcount and the equity" | Name the exact alternative the buyer is weighing and both of its prices — the comparison is what makes the offer's price legible | Where the alternative is doing nothing, or where naming the alternative advertises it |
| hierarchy | The value section argues in the buyer's accounting ("more signups, more retained users, and less churn… that's profit and growth") | Translate the deliverable into the buyer's own metric before asking for the sale; "it pays for itself" only lands with the mechanism spelled out | Where the mechanism can't be stated without inventing numbers — a vague ROI claim is worse than none |
| hierarchy | FAQ answers subscription-*mechanics* objections (pausing, spot retention, request limits, scope exclusions) | A subscription or retainer offer's FAQ should answer the mechanics of the commitment, not the product; the fear is being trapped, and every question here is a version of "can I stop" | One-off purchases, where mechanics questions don't exist |
| imagery | The trust row is five named individuals, not company logos | Where the buyer is a founder, other founders' names carry more weight than their companies' logos — the proof is peer identity, not corporate scale | Enterprise buyers, where the logo is the credential and a personal name means nothing |
| hierarchy | One long testimonial with three phrases emphasised inside the quote | Emphasis inside a quotation directs a skimmer to the three claims you want carried, without editing the source | Short quotes, where emphasis on a fragment reads as manipulation |
| color | Near-black with a green cast (`rgb(1, 24, 24)`) rather than a neutral black | A tinted near-black is a real decision that costs nothing and reads as a chosen ground rather than a default — but only if the tint relates to the accent system | When the tint is arbitrary; `CLAUDE.md` §4 lists "a tinted near-black standing in for a decided canvas value" as a Cluster 8 chrome tell, so the tint needs a stated role, not just a hue shift |

## Strengths
- **Failure-first second line.** The `<h2>` names a cost the buyer is
  already paying rather than describing the service.
- **The alternative named with both its prices** ("headcount and
  equity").
- **ROI argued in the buyer's metric** with the mechanism spelled out.
- **Named-founder trust row** rather than a logo wall.
- **A mechanics-shaped FAQ** matched to the fear a subscription creates.

## Limitations
- **The hero subtree ships four times** — one per Framer breakpoint
  variant, meaning four `<h1>`s and four copies of the trust row and CTA
  in the accessibility tree and in the indexable text. An anti-example.
- **Six type families** including a handwriting face (Shantell Sans)
  alongside Google Sans, Poppins, Manrope and Ubuntu Mono, with no
  readable role assignment.
- **Three saturated accents** (blue, green, violet) on one page, one of
  which is probably Framer's own `#09f` default rather than a decision.
- **Geometry is unreadable** — Framer emits hashed per-node variables.
- **One `prefers-reduced-motion` reference in 1.81MB** alongside 151
  `will-change`, 76 `perspective` and Rive.
- Nothing was observed rendered.

## Best used for
- Retainer, subscription and embedded-service positioning: failure-first
  framing, alternative-hire comparison, mechanics-shaped FAQ.
- Deciding between a logo wall and named individuals as trust proof.

## Unsuitable for
- Typography, geometry, colour-system or accessibility guidance.
- Any claim about the rendered design — nothing was observed.
