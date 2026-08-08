# Named-Competitor Substitution Framing

**Category:** hero
**Source:** Huly (huly.io), case study dated 2026-08-08
**Page/section studied:** homepage hero — headline "Everything App for
your teams," subheadline "...an all-in-one replacement of Linear,
Jira, Slack, and Notion."
**Evidence type:** DOM-source evidence + Copy-content evidence (via
`WebFetch` structural pass)

## Purpose
Makes an abstract consolidation/replacement claim ("we replace your
fragmented toolchain") concrete and checkable by naming the exact,
recognized tools a visitor already uses.

## Why it works
A vague replacement claim can't be verified by the reader — they have
nothing to check it against. Naming specific, well-known competitors
gives the visitor an immediate, personal reference point: if they use
2 of the 4 named tools, the claim becomes instantly self-relevant and
falsifiable, which is more persuasive than a generic claim precisely
because it invites scrutiny instead of avoiding it.

## When to use
When the product's replacement/consolidation claim is genuinely broad
and credible, and the named competitors are recognized by the actual
target audience (shared vocabulary is the precondition, not the
product's own confidence).

## When NOT to use
When the audience doesn't share recognition of the named tools, when
the replacement claim is narrower than "genuinely replaces this," when
the register is enterprise/regulated (procurement-driven trust
processes read direct competitor-naming as aggressive rather than
confident), or when the claim can't be backed by area-by-area proof as
specific as Huly's GitHub-sync section (see `patterns/layout/
competitor-mapped-capability-sections.md`).

## Failure modes
Pushed too far — naming more competitors than the page has dedicated
proof sections for — the technique decays from a value proposition
into a claim war; the mechanism depends on staying roughly 1:1 between
named competitor and dedicated proof.

## Transferability
★★★☆☆ Context dependent — Works especially well for: developer-facing
or self-serve B2B SaaS with well-known incumbents and a self-serve
(not procurement-gated) buying process. Requires: audience-shared
recognition of the named tools, and credible per-tool proof elsewhere
on the page. Does not work well for: enterprise/regulated buyers,
unrecognized or narrow-audience competitors, unproven claims. Why: the
technique's persuasive power comes entirely from inviting a check the
claim can actually survive — remove that precondition and it becomes a
liability instead of an asset.

## Confidence
SOURCE-DERIVED (a `WebFetch` structural/markdown pass, not raw HTML
inspection) — HIGH for the fact the copy exists as described; the
copy's actual rendered visual treatment (size, weight, placement)
could not be verified this session.

## Retrieval metadata
Product category: B2B SaaS, consolidation/multi-tool-replacement
products. Audience: technical/self-serve evaluators. Business model:
open-source + usage-metered cloud. Register: confident, direct.
Primary UX problem: making an abstract breadth/consolidation claim
credible on first contact. Surface: marketing homepage hero. Pattern
category: hero / positioning. Interaction type: static copy, no
interaction. Complexity: Low. Density: Low (one sentence). Motion
intensity: none. Keywords: competitor-naming, substitution-claim,
consolidation-saas, positioning, hero-copy.

## Implementation notes
Keep the named list short (Huly names exactly 4) and place it in the
subheadline, not the primary headline — the headline carries the
category claim ("Everything App"), the subheadline carries the
falsifiable specifics. Pair with at least one dedicated proof section
per named competitor elsewhere on the page (see the companion layout
pattern) — naming without proof is the failure mode.

## Accessibility considerations
None specific to this pattern beyond standard heading/subheading
semantic structure — this is a copy/positioning decision, not an
interaction or visual-accessibility concern.
