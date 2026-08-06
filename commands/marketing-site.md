---
description: Design and build a multi-page marketing site — gathers the sitemap, per-page goals, and register before routing through the landing-page-design chain and cross-page review gates.
argument-hint: [optional: one-line company/product description]
---

# Marketing Site

A marketing site is not one landing page stretched across a nav bar —
it's several pages, each making a different argument to a different
visitor intent, held together by one consistent register. Do not
scaffold pages before Phase 1 is answered. If `$ARGUMENTS` was supplied,
treat it as a starting point only.

## Phase 1 — Requirements

**Ask directly, in one message**:
1. What's the primary conversion goal, site-wide? (trial signup, demo
   request, newsletter/content capture, direct purchase)
2. What are the 2-3 distinct visitor intents this site needs to serve
   (e.g. "evaluating vs. competitor," "just discovered us via content,"
   "ready to buy, checking pricing")? Different pages should be built for
   different intents, not one page repeated with a new headline.
3. Nav structure — how many top-level items, any dropdown/mega-menu
   needs?

**Then call `AskUserQuestion`** (batch together, up to 4 per call):
1. Which pages does this site actually need? — multiSelect: *Home*,
   *Product/Features*, *Pricing*, *About*, *Blog/Resources*,
   *Customers/Case studies*, *Docs*, *Careers*, *Contact*. Don't accept a
   stock sitemap by default — every page selected needs a goal from
   question 2 above.
2. Register — `design-philosophy` §3 axes. Options: *Serious & premium*,
   *Playful & accessible*, *Clinical & trustworthy*, *Bold & loud*
3. Existing brand system — options: *Full system, use it*, *Partial —
   logo/colors only*, *None — from scratch*
4. Content readiness — options: *All copy final*, *Mixed — some pages
   need drafting*, *Nothing written yet*

**One more direct question once pages are chosen:** is this a standalone
site, or does it live alongside an existing app (shared header, shared
auth, shared design tokens)? This changes whether Phase 2 starts from
`design-tokens` fresh or inherits an existing set.

## Phase 2 — Route

Per page, the specialist chain is the same as a landing page:

```
design-philosophy → design-tokens → layout-system → landing-page-design
→ typography → color-system → component-design → copywriting →
staff-frontend-engineer → accessibility-specialist
```

The register and token decisions from Phase 1 are made **once**, site-
wide — every page must stay visually consistent with them
(`design-philosophy` §2: "Consistency is a trust signal, not a style
rule"). Any hero across the site defaults to no eyebrow pill above the
headline, same as a single landing page (`landing-page-design` §3) —
this default doesn't loosen just because there are more pages to fill.
Design the nav and footer once, as a shared `component-design`
component, not rebuilt per page.

**When designing that shared nav**, work through `landing-page-design`
§3's nav table against this site's register before defaulting to "logo
left, links centered, one CTA right" — item count, CTA pairing, chrome
weight, sticky-or-not are each a decision. If this site's nav ends up
structurally identical to a different, different-register project's nav
with only the palette changed, that's `layout-system`'s Navigation Is
Not Fixed problem — re-decide it, don't reuse it.

**Same discipline for the shared footer** — a multi-page site's footer
usually needs a real sitemap, which makes it even easier to default to
generic column-of-links chrome than a single landing page's footer.
Work through `landing-page-design` §3's footer table: does the visual
language still read as this product, or has it quietly reset to a
template the moment the "interesting" pages were done?

## Phase 3 — Review gate (non-negotiable)

- `design-review` on every page
- `awwwards-judge` at minimum on Home and the highest-intent conversion
  page
- `ux-review` across the cross-page path (e.g. Home → Pricing →
  Signup) — a marketing site is judged on the path a visitor actually
  takes, not any single page in isolation
