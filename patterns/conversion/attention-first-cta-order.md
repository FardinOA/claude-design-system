# Attention-First CTA Ordering

**Category:** conversion
**Source:** Fangs VFX (fangsvfx.studio), inspiration study dated
2026-09-08
**Page/section studied:** homepage hero — the primary CTA pair.
**Evidence type:** Copy-content evidence read directly from the anchor
text, in document order: "Watch The Work" then "Hire Me".

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** When the product can be sampled in
seconds, the first CTA should ask for attention rather than commitment,
because the sample is what does the selling.
**Reuse this when:** the work itself is the strongest argument and it can
be experienced immediately on the page.

## Purpose
Ordering a CTA pair so the first action is one the visitor can take
without having decided anything.

## Why it works
The default hero pair is a commitment action plus a hedge ("Get started"
/ "Learn more"). That ordering assumes the visitor's bottleneck is
friction — that they want the thing and need a path to it. For a
portfolio of media, the bottleneck is different: the visitor has no idea
yet whether this person is any good, and no amount of copy will tell them
in less time than watching thirty seconds of the work.

Putting "Watch The Work" first matches the actual sequence of the
visitor's decision. It asks for something they can give immediately and
at no risk, it hands them the evidence, and it leaves "Hire Me" waiting
for the moment when they have a reason to press it. The contact CTA is
not de-emphasised — it is *deferred to when it can succeed*.

There is a second effect: an attention-first CTA implicitly claims the
work will survive being looked at. A page that leads with "Hire Me"
before showing anything makes the opposite implicit claim.

## When to use
Portfolios of media (video, motion, VFX, photography, music, writing),
demo-able products, anything where a sample is both fast and convincing.
Strongest where the sample lives on the page or one click away.

## When NOT to use
Products that cannot be sampled quickly, where an attention CTA leads to
a wait rather than to evidence. Categories where attention is abundant and
contact is the actual bottleneck — a high-intent visitor who arrived from
a referral and already knows the work should not be routed back into
browsing. And any funnel where the analytics show the visitor's problem is
finding the contact form.

## Failure modes
An attention CTA that leads somewhere disappointing is worse than no
attention CTA — the visitor has now evaluated the work and left. It must
point at the *strongest* sample, not at a gallery index. The second
failure mode is losing the high-intent visitor: the contact action must
still be visibly and permanently available (in the nav, in the footer),
not only as the second hero button. The third is off-site leakage — this
source's work grid links to YouTube, so the attention CTA can send the
visitor to a platform that will happily keep them.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** video and
motion portfolios, photography, music, creative studios, demo-able
products. **Requires:** a sample that is fast, on-page or one click away,
and genuinely strong; plus a permanently available contact route
elsewhere. **Does not work well for:** products that cannot be sampled
quickly, high-intent referral traffic, funnels bottlenecked on contact.
**Why:** the mechanism defers the ask until evidence has been delivered,
which requires the evidence to be immediately deliverable and good.

## Confidence
SOURCE-SUPPORTED. The CTA pair and its order were read directly from the
document's anchor text. The page was never rendered, so the relative
visual weight of the two buttons — which determines whether the ordering
is reinforced or contradicted by the design — is `Unknown`, and the
destination of "Watch The Work" was not followed.

## Retrieval metadata
Product category: media portfolios, video/motion/VFX, photography, music,
creative studios. Audience: prospective clients evaluating craft. Business
model: freelance and project-based services. Register: direct, informal.
Primary UX problem: ordering a CTA pair when the visitor has no basis yet
for the commitment action. Surface: hero. Interaction type: click.
Complexity: Low. Keywords: cta-order, hero-cta, attention-first,
portfolio-conversion, sample-first, deferred-ask.

## Implementation notes
Point the attention CTA at the single strongest piece, not at an index —
"Watch The Work" should resolve to the best thirty seconds available, and
the gallery can follow from there. Keep it on-site where possible: an
embedded player retains the visitor where a link to a hosting platform
hands them to that platform's recommendation engine.

Keep the commitment action permanently reachable — in the nav and the
footer, not only as the hero's second button — so a high-intent visitor
never has to go back through the sample. Give both buttons real visual
weight; deferring the ask is not the same as hiding it, and a barely-visible
"Hire Me" converts the pattern into a dead end.

Instrument both. If the data shows visitors arriving with intent and
bouncing off the sample, the ordering is wrong for that traffic and should
be reversed for those sources.

## Accessibility considerations
Both CTAs need accessible names that state their destination and, for the
attention CTA, its medium — "Watch the work" implies video, and a
screen-reader user benefits from knowing that before activating it. If the
attention CTA opens a video, it must not autoplay with sound, must expose
full player controls, must be keyboard-operable, and must respect
`prefers-reduced-motion` for any surrounding transition. Provide captions
on any sampled video; an uncaptioned sample makes the page's central
evidence unavailable to deaf and hard-of-hearing visitors, which is
precisely the visitors the pattern is trying to persuade.
