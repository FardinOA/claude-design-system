# Layout Stress (Combined Worst Case)

Every other file in this skill tests one dimension in isolation —
expansion, RTL, numbers, dates, currencies. This file governs testing
them stacked, because real translated content combines several of
these at once, and issues that don't appear in any single-dimension
test frequently appear when they compound.

## The combined stress pass

Before shipping a multi-locale claim, test at least one page/flow with
all of the following simultaneously, not each in a separate,
unrelated test:

- A long-word locale (German) for text expansion
- A real RTL locale (Arabic or Hebrew) for the Mirror Line and bidi
  behavior
- A large formatted number and a locale-formatted currency value in
  the same view
- A locale-formatted date, ideally a relative one (long phrasing:
  "il y a 2 jours" vs. "2d ago")
- At least one string containing mixed-direction content (a product
  name or number embedded in RTL prose)

## What this catches that isolated tests miss

- A component sized correctly for German's expansion in an LTR test
  that then overflows differently once also mirrored for RTL — the two
  failure modes can interact rather than simply add.
- A currency value that's individually correctly formatted but breaks
  the line-wrapping of a price+description combination once the whole
  string is longer AND right-to-left.
- A date/relative-time string that's correct in isolation but,
  combined with a long localized label in the same row, causes the row
  to wrap in a way neither individual test surfaced.

## Reference locale set

For the combined pass, use a small representative set covering the
distinct failure classes named above rather than every supported
locale exhaustively: one long-word LTR locale (German), one RTL locale
(Arabic), and one locale with distinct number/date conventions from
the development locale (e.g. Hindi's digit grouping, or a
European date/decimal-separator locale if the product was built
US-first).

## Rule

A product isn't localization-tested until it has passed at least one
combined stress pass, not just each individual dimension's isolated
check — per this skill's `SKILL.md` §10 checklist, the combined pass
is a separate, required item, not implied by the individual ones
passing.
