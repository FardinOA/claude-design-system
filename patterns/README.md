# Pattern Library

The accumulating output of `39-website-case-study`. Every case study's
Pattern Library section (report structure item 20) doesn't just live in
that one report — each individual pattern also gets written here, as
its own file, so the library grows across many research sessions
instead of being rediscovered (or forgotten) every time.

Before writing a new pattern, check here first per `39-website-case-
study` Decision Tree 6.4 — a close match gets strengthened with the new
source (and its variation noted) rather than duplicated, a genuine
conflict gets recorded as a contradiction in the new study's report
rather than silently resolved, and a *third* reference on the same
underlying problem gets written up as a synthesis entry instead of a
fourth near-duplicate file. Decision Tree 6.5 governs the adjacent
question — whether a finding is a reusable pattern, a false friend
(looks reusable, has a hidden dependency — recorded in the case study
itself, not filed here), or an anti-pattern (`references/
anti-patterns.md`).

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
**Page/section studied:** <where on the site this pattern was found —
e.g. "pricing page, tier-comparison table" — not just the site name>
**Evidence type:** <Visual observation / DOM-source evidence /
Screenshot evidence / Interaction observation / Animation observation /
Responsive observation / Copy-content evidence / IA-navigation evidence
/ Performance measurement / Accessibility evidence / Inference — per
`39-website-case-study` §7's Evidence Model>

No pattern file is written without all four of Source, Page/section,
Evidence type, and Confidence (below) — an entry missing any of these
has no provenance back to real research and doesn't get promoted here
(`39-website-case-study` Decision Tree 6.6).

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

## Transferability
★★★★★ Highly reusable / ★★★★☆ Reusable with adaptation / ★★★☆☆ Context
dependent / ★★☆☆☆ Mostly product-specific / ★☆☆☆☆ Do not generalize —
per `39-website-case-study` §7. Never rated highly because the pattern
looks good; the rating reflects how many contexts the underlying
mechanism actually survives. Add "Works especially well for" /
"Requires" / "Does not work well for" / "Why" beneath the rating.

## Confidence
One of the Five-Level Evidence Scale values (`39-website-case-study`
§3): OBSERVED / SOURCE-SUPPORTED / STRONG INFERENCE / WEAK INFERENCE /
UNKNOWN, reflecting the quality of evidence this pattern is based on —
a single screenshot supports STRONG INFERENCE at best; a live,
interacted-with site with a clear repeated mechanism supports OBSERVED.
Never OBSERVED by default.

## Retrieval metadata
Product category, subcategory, audience, business model, register,
primary UX problem, surface, interaction type, complexity, density,
motion intensity, keywords — whatever subset is actually known (per
`39-website-case-study` §7's Retrieval Metadata block). This is what
lets a future search find "premium SaaS patterns for explaining complex
capabilities" instead of requiring the site's name.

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
- **`conversion/`** — CTA, trust-signal, and conversion-mechanism
  patterns distinct from `pricing/`'s plan/tier focus — cross-
  references `44-product-psychology`.
- **`backgrounds/`** — base/texture/motion/reveal background-layer
  techniques — cross-references `45-art-director`'s Background
  Decision Stack (§3), which every pattern here should be read
  alongside, not as a replacement for.
- **`storytelling/`** — narrative pacing, chapter/transition signals,
  and scroll-driven sequencing techniques — cross-references
  `22-scroll-storytelling`.

### Allowed, not-yet-created categories

The following are valid categories a `39-website-case-study` run may
use, cross-referencing the matching skill — but none has a directory
yet, per this file's own non-fabrication rule (a category gets created
when a real finding needs it, never speculatively seeded ahead of
actual research):

`typography` (`04-typography`), `color` (`05-color-system`), `spacing`
(`06-spacing-system`), `cursor` (`23-microinteractions`), `interaction`
(`23-microinteractions`),
`information-architecture` (`43-information-architect`),
`product-psychology` (`44-product-psychology`), `responsive`
(`13-responsive-design`), `accessibility` (`30-accessibility-
specialist`), `performance` (`29-performance-engineer`).

If a finding doesn't fit any existing or listed category, that's the
one case where creating a genuinely new category is warranted — per
`39-website-case-study`'s own rule against forcing a finding into a
category it doesn't belong in.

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
