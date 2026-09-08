# Quantity Scale as the Graphic

**Category:** conversion
**Source:** Framer Lab (framerlab.dev), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the element immediately above the
"Launch in Days, Not Months / Deliver Projects Faster Than Ever."
heading.
**Evidence type:** DOM-source evidence — the literal token sequence
`0.5D 1.0D 1.5D 2.0D 2.5D 3.0D 3.5D 4.0D 4.5D 5.0D 5.5D 6.0D 6.5D 7.0D
7.5D 8.0D 8.5D 9.0D 10.5D 11.0D 11.5D 12.0D 12.5D 13.0D 13.5D 14.0D
14.5D 15.0D` was read directly from the document, in order, adjacent to
that heading.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** When the claim is about a quantity,
rendering the quantity's whole scale lets the reader calibrate the promise
against a visible range instead of accepting an adjective.
**Reuse this when:** the headline contains a comparative about a
measurable thing ("faster", "cheaper", "fewer steps").

## Purpose
Making a comparative claim checkable at a glance, by showing the units it
is measured in.

## Why it works
"Launch in Days, Not Months" is a comparative with no referent. Days
compared to what? Which days? The reader has to supply the scale from
their own experience, and if their experience says agency projects take
three months, the claim registers as marketing.

Rendering the scale supplies the referent. A ladder running 0.5D to 15.0D
does three things at once: it establishes the *unit* (half-day
granularity, not weeks), it establishes the *range* (the whole span fits
in fifteen days, so "days" is literal), and it makes the claim
**bounded** — the promise has a stated ceiling, which is a far stronger
signal than an open-ended superlative. A seller willing to publish the
top of their range is implicitly committing to it.

It also converts a text claim into a visual one at no cost in imagery.
Most quantitative headlines are illustrated with a stock graphic that
carries none of the claim's content; here the illustration *is* the
content.

## When to use
Any headline claim about a measurable quantity where publishing the range
is flattering: turnaround time, step count, setup time, price bands, load
time, lines of code, number of integrations.

## When NOT to use
Claims with no natural unit ("better design", "clearer messaging"), and —
critically — claims where publishing the scale is *unflattering*. If the
honest range is 3–90 days, rendering it makes the page worse, and the
correct response is to fix the offer or drop the claim, not to render a
truncated scale.

## Failure modes
A truncated or cherry-picked scale is the failure that matters: a ladder
that stops at the best case is a fabricated reference point in the same
family as a struck-through price that was never charged, and it fails
`44-product-psychology`'s real-versus-fabricated test. (Note that the
observed sequence skips from 9.0D to 10.5D — a gap this session could not
explain, and exactly the kind of irregularity that invites the reader to
wonder what else was omitted.) The second failure mode is decoration: an
animated counter racing through the numbers reads as a loading spinner
rather than as a scale, and the reader learns nothing. The third is a
scale so dense it becomes texture — the numbers must remain individually
legible or they convey nothing.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** service
businesses competing on turnaround, tools competing on setup time or step
count, anything with a short, publishable range.
**Requires:** a real, complete range the business will stand behind, a
unit the audience already understands, and legible rendering.
**Does not work well for:** unmeasurable claims, or measurable ones whose
honest range is embarrassing. **Why:** the mechanism's persuasive force
comes entirely from the range being complete and true; a partial scale is
weaker than no scale, because it invites suspicion.

## Confidence
SOURCE-SUPPORTED. The full token sequence and its adjacency to the
heading were read directly from the document. Whether the ladder animates,
whether it is interactive, and how it is composed visually are all
`Unknown` — the page was never rendered, and the site emits all motion at
runtime with zero CSS keyframes.

## Retrieval metadata
Product category: agencies, productized services, developer tools, B2B
SaaS. Audience: buyers comparing on a measurable dimension. Business
model: project fees, subscription. Register: direct, quantitative.
Primary UX problem: making a comparative claim checkable. Surface: a
claim section or hero adjunct. Interaction type: read, optionally scrub.
Complexity: Low. Motion intensity: low — and better static than animated.
Keywords: quantitative-claim, scale-graphic, turnaround, bounded-promise,
data-as-illustration, conversion-copy.

## Implementation notes
Render the complete range with its unit attached to every step (the
source repeats the `D` on all 28 labels rather than labelling the axis
once — redundant, but it means no single glance is ambiguous). Keep the
granularity meaningful: half-days communicate "we schedule in half-days",
which is itself a claim about how the business runs.

Prefer static. If it must move, tie the motion to scroll position so the
reader controls it and can stop on any value, rather than auto-counting —
an auto-counter is unreadable and reads as a loading state. Mark the
claim's own position on the scale if there is one ("most projects: 5–7D")
so the ladder answers "and where do I land" rather than only "what is
possible".

Never truncate. If the top of the honest range does not support the
headline, the headline is the thing to change.

## Accessibility considerations
28 numeric labels in the DOM will be read out one by one by a screen
reader, which is noise. Render the scale as one accessible statement —
`role="img"` with an `aria-label` such as "Project turnaround scale from
half a day to fifteen days", with the individual tick labels
`aria-hidden="true"` — so the information arrives once, in a sentence.
Keep the text claim ("Launch in Days, Not Months") as the accessible
heading so the argument does not depend on the graphic at all. Ensure the
tick labels meet contrast requirements at their rendered size; small
tabular numerals on a near-black ground are a common failure, and the
scale is worthless if it is not legible.
