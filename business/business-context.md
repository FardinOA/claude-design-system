# Business Context — Reference

`templates/business-context-template.md` is the fill-in-the-blank
artifact a project actually completes (per `CLAUDE.md` §1.2). This
`business/` directory is its prose counterpart — deeper reference
material on *how* to fill each of that template's sections well,
the same relationship `references/` already has to the skills it
supports elsewhere in this plugin. Fill out the template; use these
files when a section is hard to answer well.

- **This file** — what "business context" actually means for a design/
  build task, and why every immersive or business-facing surface needs
  it before design starts.
- **`product-invariants.md`** — deeper guidance on identifying real
  invariants (template §3), with cross-domain examples.
- **`success-metrics.md`** — deeper guidance on choosing metrics that
  actually validate the work (template §1), with anti-patterns for
  metrics that look rigorous but aren't.
- **This file's Economic Mechanism section below** — deeper guidance on
  template §1's economic-mechanism field: stating the actual path from
  "the primary goal moved" to "the business is worth more money," not
  just that it did.

---

## What business context is for

Every downstream skill in this plugin's routing chain — from
`01-design-philosophy` through `57-immersive-experience` through
`/aesthetic-gate`'s final sign-off — makes decisions that should trace
back to something. Without a written business context, that
"something" is whatever felt reasonable in the moment to whoever was
building, which drifts silently across a multi-session, multi-skill
build. Business context is the fixed reference point every one of
those decisions is checked against.

## The three things every project needs to know

Per `templates/business-context-template.md`'s structure:

1. **Goals** (template §1) — what specifically counts as this working.
   See `success-metrics.md` for choosing goals that are actually
   measurable and actually validate the work, not just plausible-
   sounding.
2. **Constraints** (template §2) — the facts the design and build are
   bound by (regulated claims, pricing rules, roles/permissions,
   regions, technical limitations). These aren't preferences; they're
   the walls of the room the work happens in.
3. **Invariants** (template §3) — things later work must never change,
   regardless of how reasonable a specific improvement looks in
   isolation. See `product-invariants.md` for how to identify real
   ones.

## Relationship to immersive work specifically

`57-immersive-experience`'s entire Immersion Level selection (§6.1)
depends on a stated business reason existing in this context first —
"does a conventional UI genuinely under-serve the business objective"
has no answer without an actual, written business objective to check
against. Skipping this step doesn't skip the decision; it just makes
the decision implicit and unreviewable.

## Economic Mechanism

Template §1 asks for a primary goal and metric — "40% of signups
complete onboarding within 24 hours." That's necessary but not
sufficient for a high-stakes engagement, because it stops one step
short of the question that actually justifies the spend: **if that
metric moves, what is that worth, in money, to this business?**

State the mechanism as a chain, not a claim:

> [Design decision] → [behavior/metric that changes] → [what that
> metric is worth, at this business's actual numbers]

A stated dollar figure isn't the point — a *traceable path* to one is.
"This will feel more premium and convert better" is not a mechanism;
it's the same unfalsifiable shape §6.1's Evidence Binding discussion
warns about, applied to money instead of aesthetics. It can be written
for any project, regardless of whether it's true, which is exactly why
it doesn't count. A real mechanism names the specific number
(demo-to-close rate, checkout abandonment, support-ticket volume,
average deal size, activation rate) and the business's actual figures
for it — figures that can be wrong, checked, and argued about, unlike
an adjective.

**Anti-patterns specific to this field:**

- **Vibes-to-value.** "A more premium design justifies premium
  pricing" with no stated number connecting the two — the design
  equivalent of `success-metrics.md`'s vanity-metric warning, applied
  one layer up, to the business case itself rather than the design
  metric.
- **Borrowed benchmarks.** Citing an industry-average conversion lift
  instead of this business's own funnel numbers — directionally
  useful for sizing ambition, but not a substitute for this product's
  actual figures once they're knowable.
- **Retrofitted ROI.** Written after the design is chosen, to justify
  a decision already made on aesthetic grounds, rather than informing
  the decision before it's made — the same failure `41-product-
  strategist` §8 names for metrics generally.

This section is optional the way a metric can genuinely not exist yet
(a pre-revenue product with no funnel data) — in that case, state that
explicitly rather than inventing a number. It is not optional to skip
when the number is knowable and simply wasn't asked for.

## Rule

Fill out `templates/business-context-template.md` before any design
work starts on a new product, per `CLAUDE.md` §1.2 — this directory
supports that document, it doesn't replace the requirement to actually
complete it. For engagements with a paying external client, also
consider `templates/client-narrative-template.md` (§1.2) once this
document and `product-spec.md` exist — the client-facing recap of the
same decisions, never a second source of truth for them.
