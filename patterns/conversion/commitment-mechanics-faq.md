# Commitment-Mechanics FAQ

**Category:** conversion
**Source:** UI Flip (uiflip.com), inspiration study dated 2026-09-08
**Page/section studied:** homepage — the FAQ section.
**Evidence type:** Copy-content evidence read directly from the document's
`<h3>` elements: "How long does it take to receive my designs?", "Is
there a limit to how many requests I can have?", "How do I request
designs?", "What if I don't like the design?", "How does pausing
subscription work?", "Will I lose my spot, by pausing my subscription?",
"Is there any design work you don't cover?", "What programs do you design
in?"

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** For a subscription or retainer
offer, every real question is a version of "can I stop?", so the FAQ
should answer the mechanics of the commitment rather than the features of
the product.
**Reuse this when:** the thing being bought is an ongoing commitment
rather than a one-off purchase.

## Purpose
Removing the specific fear a recurring commitment creates — being trapped
— rather than answering questions about the deliverable.

## Why it works
Most FAQs answer product questions: what it does, who it is for, how it
compares. Those are questions a visitor already answered by reading the
page. The question they have *not* answered, and cannot answer from the
page, is what happens after they commit.

Every item in this source's FAQ is a mechanic of the commitment: request
limits (how much can I actually get), the request process (how much of my
time does this take), rejection handling (what if the output is wrong),
pausing (can I stop paying), spot retention on pause (does stopping cost
me my place), scope exclusions (what will you refuse), and tooling (will
the output be usable by my team). Read together they answer one question
in seven forms: *what is my exposure?*

"Will I lose my spot, by pausing my subscription?" is the most instructive
item, because it answers a fear the buyer has not yet articulated — the
suspicion that pausing is nominally allowed but practically punished. A
seller who anticipates that has demonstrated they have run the model
before, which is itself the strongest reassurance on the page.

## When to use
Subscriptions, retainers, fractional and embedded engagements,
usage-priced products, memberships — anything where the buyer's risk is
ongoing rather than one-time.

## When NOT to use
One-off purchases, where commitment mechanics do not exist and the FAQ
should answer product and delivery questions instead. Also avoid it as a
substitute for stating the terms plainly: if the answers are short and
unambiguous, they belong in the pricing section, not hidden behind an
accordion.

## Failure modes
Hedged answers are worse than no FAQ: "pausing is generally possible"
converts a reassurance into a warning. The second failure mode is
completeness theatre — eight questions of which two are real and six are
padding ("What programs do you design in?" is borderline) dilutes the
signal that the seller has anticipated the buyer's exposure. The third is
contradiction with the actual terms: an FAQ answer that the contract does
not support is a liability, not a conversion asset.

## Transferability
★★★★★ Highly reusable for recurring-commitment offers. **Works especially
well for:** design and dev subscriptions, fractional services,
memberships, retainers, usage-priced tools. **Requires:** answers that are
unhedged and that the terms of service actually support.
**Does not work well for:** one-off purchases. **Why:** the mechanism
addresses a fear specific to recurrence, which does not exist in a
single transaction.

## Confidence
SOURCE-SUPPORTED for the questions, which were read directly from the
document's heading structure. The **answers** were not extracted this
session, so whether they are unhedged — the condition the pattern depends
on — is `Unknown`.

## Retrieval metadata
Product category: subscription services, fractional/embedded services,
memberships, retainers, usage-priced SaaS. Audience: buyers evaluating a
recurring commitment. Business model: subscription, retainer. Register:
plain, transparent. Primary UX problem: removing the fear of being
trapped by a recurring commitment. Surface: FAQ section. Interaction type:
expand/collapse. Complexity: Low. Keywords: faq, subscription-mechanics,
pause-resume, objection-handling, churn-fear, retainer, conversion-copy.

## Implementation notes
Enumerate the buyer's exposure, then write one question per item:

1. **Volume** — how much do I actually get? (request limits, throughput)
2. **My cost in time** — how much of my attention does this need?
3. **Quality risk** — what happens if the output is wrong?
4. **Exit** — how do I stop, and how fast?
5. **Cost of stopping** — does pausing lose me anything I have earned?
6. **Refusal** — what will you decline to do?
7. **Portability** — can my team use what you produce, in the tools we
   have?

Answer each in one or two unhedged sentences and verify each against the
actual terms. Put the two or three most-feared answers (exit and cost of
stopping) in the pricing section as well, not only in the FAQ — a buyer
who has to go looking for the exit terms has already registered that they
were not offered.

## Accessibility considerations
Implement as a properly-wired accordion or, better, as plain expanded
content: `<h3>` questions with the answer following, so heading navigation
works and no content is hidden behind a control. If collapsible, the
trigger must be a `<button>` with `aria-expanded`, the panel associated
via `aria-controls`, and the content must be reachable by keyboard and
findable by in-page search — browser find-in-page does not reach
`display: none` content, which for terms a buyer is actively looking for
is a real failure. Never make the FAQ the *only* place the exit terms
appear.
