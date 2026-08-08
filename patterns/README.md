# Pattern Library

The accumulating output of `39-website-case-study`. Every case study's
Pattern Library section (report structure item 17) doesn't just live in
that one report — each individual pattern also gets written here, as
its own file, so the library grows across many research sessions
instead of being rediscovered (or forgotten) every time.

Before writing a new pattern, check here first per `39-website-case-
study` Decision Tree 6.4 — a close match gets strengthened with the new
source (and its variation noted) rather than duplicated, and a genuine
conflict gets recorded as a contradiction in the new study's report,
not silently resolved in either direction.

This directory is empty of actual patterns until the first real
`website-case-study` run populates it — nothing here is seeded with
invented examples. A pattern file's whole value is that it traces to a
real, cited piece of research; a fabricated one would be worse than no
file at all.

One category, `buttons/`, is the exception to "case-study populated":
component-level patterns rarely come from a full case study, so that
category is populated directly from real, shipped component code the
user provides. The same non-fabrication rule still applies — see
`patterns/buttons/README.md` for how sourcing works there.

---

## Format

One file per pattern: `patterns/<category>/<kebab-case-pattern-name>.md`

```markdown
# <Pattern Name>

**Category:** <hero | navigation | footer | pricing | dashboard | forms
| onboarding | empty-states | motion | search | buttons | layout
| commerce>
**Source:** <site studied>, case study dated <YYYY-MM-DD>

## Purpose
What problem this pattern solves.

## Why it works
The specific mechanism — not "it looks clean," the actual reason it
functions (per `39-website-case-study` §5's rule against unexplained
adjectives).

## When to use
The conditions under which this pattern is the right choice.

## When NOT to use
Its boundary condition — per `39-website-case-study` Decision Tree 6.1,
a pattern with no stated limit isn't reusable, it's a screenshot with
commentary.

## Failure modes
What goes wrong when this pattern is used in the *right* context but
executed poorly or pushed too far — not a repeat of "when not to use,"
which is about context fit, not execution risk. E.g. large editorial
typography's failure mode is slow scanning if overused, not "wrong for
dense UI" (that's a when-not-to-use).

## Confidence
High / Medium / Low, reflecting the quality of evidence this pattern is
based on — a single screenshot supports Medium at best; a live,
interacted-with site with a clear repeated mechanism supports High.
Never High by default.

## Implementation notes
Concrete enough for `staff-frontend-engineer`/`component-design` to
build from, not just described in the abstract.

## Accessibility considerations
Anything `30-accessibility-specialist` should flag if this pattern is
reused without care.
```

## Categories

- **`hero/`** — see `11-landing-page-design` §3's Hero Anatomy table for
  the decision axes patterns here should address (badge, headline
  length, CTA pairing, visual type, layout split).
- **`navigation/`** — see `03-layout-system`'s Navigation Is Not Fixed
  mental model.
- **`footer/`** — see `03-layout-system`'s Footer Is Not Fixed mental
  model and `11-landing-page-design` §3's footer table.
- **`pricing/`**, **`onboarding/`**, **`forms/`**, **`empty-states/`**,
  **`search/`**, **`dashboard/`**, **`motion/`** — patterns specific to
  each surface, cross-referencing the matching skill
  (`17-forms`, `16-empty-states`, `10-dashboard-design`,
  `19-motion-principles`, etc.).
- **`buttons/`** — component-level, not page-level; see
  `patterns/buttons/README.md` for its different sourcing rule.
  Cross-references `09-component-design`'s Button Personality Is Not
  Fixed model.
- **`layout/`** — cross-page/cross-section composition techniques
  (section-boundary treatments, grid/whitespace strategy) rather than
  a single component's anatomy — see `patterns/layout/README.md`.
- **`commerce/`** — product-catalog and transaction-adjacent patterns
  (product cards, catalog rows, promo treatments) distinct from
  `pricing/`'s plan/tier-comparison focus — see
  `patterns/commerce/README.md`.

## Using this library

Before designing any of the above surfaces, check whether a relevant
pattern already exists here — reusing a documented pattern (with its
when-NOT-to-use boundary respected) is faster and more grounded than
re-deriving a decision from nothing. This is what makes the plugin
improve over repeated use instead of starting fresh every project — but
per `11-landing-page-design` and `03-layout-system`'s recurring-section
discipline, a pattern from here still needs to be checked against *this*
product's actual register (`01-design-philosophy` §3), not applied by
default just because it worked somewhere else.
