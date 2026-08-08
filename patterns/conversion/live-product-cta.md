# Live-Product CTA Instead of Gated Demo

**Category:** conversion
**Source:** Huly (huly.io), case study dated 2026-08-08
**Page/section studied:** primary navigation and closing "Join the
Movement" section — the "See in Action" CTA links directly to a live,
hosted instance of the actual product (`front.hc.engineering/workbench/
platform`) rather than a demo video or a gated request-a-demo form.
**Evidence type:** DOM-source evidence (nav/CTA link targets, via
`WebFetch` structural pass).

## Purpose
Removes the step where a visitor has to trust marketing claims on
faith — lets them verify the product directly instead of taking the
page's word for it.

## Why it works
A gated demo request or a canned video both require the visitor to
extend trust before receiving proof (fill out a form, wait for a
follow-up, or accept a curated, non-interactive recording). Linking
straight to a real, usable instance of the product collapses that gap
entirely — proof and trust-building happen in the same click, which is
a categorically stronger conversion mechanism than anything that adds
a step between curiosity and verification.

## When to use
Self-serve products whose UI is legible and presentable without a
guided tour or salesperson narration — where a first-time visitor can
look around and understand roughly what they're seeing without
context.

## When NOT to use
Complex enterprise workflow tools that genuinely need onboarding
context to make sense unassisted — dropping an unguided visitor into a
dense, unfamiliar interface with no narration can backfire, producing
confusion instead of confidence. Also avoid when the live instance
would expose real customer/tenant data or require meaningful
infrastructure cost per visitor without a rate-limiting strategy.

## Failure modes
If the live instance is seeded with obviously fake/placeholder content
(the Huly case study notes the Virtual Office section's example
meeting participants read as demo seed data, not real proof), the
technique's credibility benefit is partially undercut — the visitor
gets a real interface but not necessarily a convincing dataset behind
it.

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for: self-serve
SaaS with a visually legible, self-explanatory UI. Requires: a product
mature/polished enough to survive an unguided first look, and a
sandbox/demo-data strategy that doesn't read as obviously fake. Does
not work well for: products requiring guided onboarding to be
understood, or products where a live sandbox isn't operationally
feasible. Why: the mechanism's entire value is removing a trust-
extension step — if the live instance itself creates confusion or
reads as unconvincing, it can cost more trust than a well-produced
demo video would have.

## Confidence
SOURCE-DERIVED (`WebFetch` structural pass identified the link target
domain/path). Confidence: HIGH that the link exists and points to a
live instance; the instance's actual content/state was not entered or
verified this session.

## Retrieval metadata
Product category: self-serve SaaS, developer tools, collaboration
software. Audience: self-serve evaluators, not procurement-gated
buyers. Business model: freemium / open-source + paid tiers.
Register: confident, low-friction. Primary UX problem: removing the
trust gap between marketing claims and verified reality. Surface:
primary navigation CTA, closing-section CTA. Pattern category:
conversion / trust. Interaction type: link/navigation. Complexity: Low
(link) to Medium (requires an operational public sandbox instance).
Keywords: live-demo, gated-demo-alternative, self-serve-proof,
trust-removal, low-friction-cta.

## Implementation notes
Seed the live instance with content that reads as plausible product
usage, not obviously placeholder data — the Huly case study flags
generic-sounding demo names as a mild credibility gap worth avoiding.
Consider rate-limiting or resetting the shared sandbox on a schedule if
using one public instance for all visitors, to prevent accumulated
visitor edits from degrading the demo over time (not confirmed as
Huly's actual approach — an implementation consideration, not an
observed detail).

## Accessibility considerations
No pattern-specific accessibility concern beyond ensuring the linked
product instance itself meets the same accessibility bar as any other
product surface — this pattern only concerns the CTA/link mechanism
itself.
