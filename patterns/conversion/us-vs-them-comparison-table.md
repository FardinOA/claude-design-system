# Us vs. Them Comparison Table

**Category:** conversion
**Source:** Aceternity "Productized Agency Template", case study
dated 2026-08-08
**Page/section studied:** live template
(`productized-agency-template-acetern.vercel.app`) — the "Aceternity
VS Traditional Service Providers" section, comparing the agency against
generic incumbent behavior across Approach, Process, Design Philosophy,
Development Stack, Communication, Deliverables, and Support.
**Evidence type:** Copy-content evidence + IA-navigation evidence (raw
HTML/text read directly via `curl`).

## Purpose
Differentiates a services/agency business against generic incumbent
behavior in the category, rather than against named specific
competitors — a distinct mechanism from Huly's named-competitor
substitution framing (`patterns/hero/named-competitor-substitution-
framing.md`), more appropriate when "the competition" is a pattern of
behavior (slow, opaque, call-heavy service delivery) rather than a
short list of recognizable rival brands.

## Why it works
A side-by-side, attribute-by-attribute table makes the differentiation
claim concrete and scannable rather than asserting it in prose — a
visitor can check each row against their own experience with
traditional service providers and agree or disagree per-attribute,
which is more persuasive than a single "we're different" claim because
it invites verification instead of asking for blind trust. Framing the
comparison against a category of behavior ("Traditional Service
Providers") rather than named companies also sidesteps the credibility
and legal-risk requirements Huly's named-competitor approach carries —
this technique doesn't need the audience to recognize specific rival
brands, only to recognize the generic pattern of behavior being
described.

## When to use
Services, agency, or consultancy businesses whose actual
differentiation is *how* they work (process, communication,
philosophy, deliverables) rather than a specific product feature —
especially when there isn't a short, credible list of named
competitors worth calling out directly.

## When NOT to use
Product-led SaaS businesses where the differentiation is feature- or
capability-based rather than process-based — a feature comparison
table (a different, more common SaaS pattern) fits that case better.
Also avoid when the "Them" column can't be characterized fairly or
recognizably — an uncharitable or exaggerated caricature of the
alternative undermines the table's credibility rather than building it.

## Failure modes
If the "Them" column reads as a strawman (exaggerated, unfair, or
unrecognizable as the actual behavior of real alternatives), the
technique backfires — it reads as defensive or dishonest rather than
confidently differentiated. The table also loses its persuasive power
if too many rows are included and the genuinely differentiating
attributes get diluted among minor or self-evident ones.

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for: services,
agency, and consultancy businesses; SaaS products differentiating
against a legacy/manual-process incumbent behavior rather than named
software competitors. Requires: a genuinely fair, recognizable
characterization of the alternative, and real, specific attributes to
compare (not vague adjectives). Does not work well for: product-led
SaaS with feature-based differentiation (use a feature-comparison
table instead), or any product where a credible "Them" characterization
isn't available. Why: the technique's persuasive power depends on the
comparison being recognizable as true — the same precondition Huly's
named-competitor framing depends on, applied here to a behavior
pattern instead of a brand list.

## Confidence
OBSERVED (raw HTML/text read directly via `curl`). Confidence: HIGH
for the table's existence, content, and structure; `Unknown` on its
actual visual/interaction execution (no renderer was available this
session).

## Retrieval metadata
Product category: creative/design agencies, consultancies, productized
services, SaaS differentiating against manual/legacy processes.
Audience: prospective clients/buyers evaluating a services purchase.
Business model: project-based or retainer services; also applicable to
SaaS. Register: confident, differentiated. Primary UX problem:
communicating process/philosophy differentiation concretely rather
than through unverifiable prose claims. Surface: mid-page proof/
differentiation section. Pattern category: conversion / differentiation.
Interaction type: static table (no interaction confirmed). Complexity:
Low (a content/copy exercise more than an engineering one).
Keywords: comparison-table, us-vs-them, agency-differentiation,
process-comparison, generic-incumbent-framing.

## Implementation notes
Keep the attribute list focused on genuinely differentiating
dimensions (5-8 rows is typically enough) rather than padding with
self-evident or minor points. Write the "Them" column from a fair,
recognizable description of common alternative behavior — specific
enough to feel true, not exaggerated enough to feel like a strawman.
Pair each row with a one-line description on both sides rather than a
single word, so the contrast reads as substantive rather than glib.

## Accessibility considerations
Use a real `<table>` element (or an ARIA-equivalent grid structure)
with proper header associations so the comparison structure is
navigable and announced correctly by screen readers, not just a
visually-styled set of divs — not confirmed either way from this
session's evidence; flagged as a requirement for anyone implementing
this pattern.
