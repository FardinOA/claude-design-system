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

## Rule

Fill out `templates/business-context-template.md` before any design
work starts on a new product, per `CLAUDE.md` §1.2 — this directory
supports that document, it doesn't replace the requirement to actually
complete it.
