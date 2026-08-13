# Progressive Disclosure

Revealing complexity gradually without sacrificing usability —
particularly important for technical products, financial products,
dashboards, complex SaaS, data-heavy experiences, and product demos,
where the full complexity genuinely can't (and shouldn't) be shown at
once, but withholding it entirely would leave an expert user unable to
do their job.

## Distinction from `narrative-reveal.md`

`narrative-reveal.md` paces information for emotional/storytelling
effect on a first-visit, largely linear experience (a marketing page).
This file paces information for *comprehension and usability* on
content a user may return to, skip around in, or need at varying
levels of depth depending on their expertise — a dashboard, a
technical product's documentation-adjacent UI, a configurator. The
two can overlap (a product demo often wants both), but the governing
concern differs: narrative-reveal optimizes for a satisfying arc;
progressive-disclosure optimizes for not overwhelming a user who needs
to actually operate the thing.

## The core technique

Show the summary/default view first; let depth be reached
deliberately (expand, drill in, advanced-mode toggle) rather than
shown by default. This is the same principle `16-empty-states` and
`17-forms` already apply to their own contexts, generalized to a whole
product surface.

## Rules specific to data-heavy/technical contexts

- Never require progressing through a narrative sequence to reach
  information an expert user needs immediately and repeatedly — a
  returning user should have a fast path that bypasses first-visit
  pacing entirely.
- State what's hidden and how to reach it — a collapsed/advanced
  section should be discoverable (a visible "advanced options" toggle),
  not literally hidden with no affordance.
- Default to the level of detail that serves the *stated user goal*
  from the Experience Map (`experience-architecture.md`), not the
  level that looks cleanest — a configurator whose default hides a
  setting most users actually need to change first is optimizing
  appearance over task completion.

## Do not sacrifice usability for mystery

The line this file exists to hold: progressive disclosure is a
comprehension tool, not a suspense tool. If withholding a piece of
information serves narrative tension rather than genuine
comprehension pacing, that's `narrative-reveal.md`'s territory and
should be justified by that file's arc, not smuggled in here as if it
were a usability decision.

## Rule

For any hidden/collapsed/advanced content, name the specific user who
benefits from the default (hidden) state and the specific user who
needs the expanded state — if no one actually needs the collapsed
default, it's added complexity, not simplification.
