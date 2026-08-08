# Competitor-Mapped Capability Sections

**Category:** layout
**Source:** Huly (huly.io), case study dated 2026-08-08
**Page/section studied:** homepage — the full section sequence
(Unmatched Productivity, Work Together/Virtual Office, Sync with
GitHub, Huly MetaBrain, Knowledge at Your Fingertips), each mapped to
one of the four named competitors in the hero (Linear, Slack, Jira,
Notion respectively).
**Evidence type:** DOM-source evidence + IA-navigation evidence (via
`WebFetch` structural pass); the 1:1 competitor mapping itself is
STRONG INFERENCE — never stated explicitly in the copy, but strongly
supported by section count, content, and order.

## Purpose
Turns one large, hard-to-believe breadth claim ("we replace 4 tools")
into several smaller, independently falsifiable depth claims, each
proved on its own terms.

## Why it works
Breadth claims fail by default because a reader assumes generalist
tools sacrifice specialist depth. Splitting the page into sections
that each map to one specific incumbent, with specific (not generic)
proof — e.g. Huly's GitHub-sync section lists two-way sync, private
tasks, multi-repo support, milestone migration, and advanced
filtering, not just "integrates with GitHub" — lets a skeptical reader
check depth area-by-area instead of having to accept the aggregate
claim on faith.

## When to use
Any marketing page making a genuine multi-capability or multi-tool-
replacement claim, where each capability area can be given real,
specific (not generic) proof content.

## When NOT to use
Single-capability products — there's nothing to map, and forcing this
structure manufactures sections with nothing distinct to prove. Also
avoid when the product can't back one or more mapped areas with proof
as specific as the others — an uneven mapping (four strong sections,
one thin one) undermines the whole mechanism by exposing exactly the
weak spot a skeptical reader is looking for.

## Failure modes
At more than roughly 5–6 mapped sections, the structure risks spending
its entire narrative budget proving coverage rather than ever building
escalating desire for any one capability — a real tradeoff even when
executed well (see the Huly case study's Experience Arc analysis: the
page's own arc skips a distinct "Desire" beat for exactly this reason).

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for: SaaS
products making a genuine, credible multi-tool consolidation claim
(project management, collaboration, all-in-one platforms). Requires:
a genuinely mappable set of named or implied competitors, and specific
(not generic) proof content per section. Does not work well for:
single-capability point solutions, or products where one mapped area
is meaningfully weaker than the others. Why: the mechanism's
persuasive power is proportional to how specific and even the proof is
across every mapped section — it degrades gracefully with fewer
sections but fails visibly with uneven ones.

## Confidence
SOURCE-DERIVED for section existence/content/order (HIGH); STRONG
INFERENCE for the explicit 1:1 competitor-mapping interpretation
(MEDIUM-HIGH) — the mapping itself is this study's inference, not
Huly's stated claim.

## Retrieval metadata
Product category: B2B SaaS, consolidation/multi-capability platforms.
Audience: evaluators comparing against named or implied incumbents.
Business model: any. Register: any (structural pattern, register-
agnostic). Primary UX problem: making a breadth claim credible without
sacrificing depth-per-area proof. Secondary UX problem: page length/
density management for a multi-capability product. Surface: homepage/
landing page. Pattern category: layout / information-architecture.
Interaction type: static section sequence. Complexity: Medium
(requires real content strategy, not just visual layout). Density:
High (multiple full sections). Keywords: capability-mapping,
consolidation-saas, breadth-claim, section-sequencing, objection-
handling.

## Implementation notes
Sequence sections so the most technically verifiable/specific proof
(in Huly's case, the GitHub-sync section) sits where it can do the most
objection-handling work, not necessarily first. Reserve one section
for forward-looking/vision content (Huly's MetaBrain) positioned after
core-capability proof, not before it, so ambition doesn't have to
carry the credibility burden the proof sections are meant to establish
first.

## Accessibility considerations
Long, section-dense pages benefit from a clear heading hierarchy
(H2 per section) and, ideally, an in-page navigation aid (skip links or
a section jump-menu) so keyboard/screen-reader users aren't forced to
traverse the entire sequence linearly to reach a specific capability's
proof — not confirmed present on Huly's site (`Unknown`), but a real
consideration for anyone implementing this pattern.
