# Marketing Site — Multi-Page Marketing Orchestrator

A marketing site is not one landing page stretched across multiple URLs.

It is a collection of pages, each serving a different visitor intent,
held together by one coherent product identity.

The system must therefore optimize:

> Visitor intent → information architecture → page argument →
> conversion path → shared design language.

Do not scaffold pages before requirements are understood.

If `$ARGUMENTS` is supplied, treat it as a starting point only.

---

# CORE PRINCIPLE

A marketing site is a system.

Do not independently design:

* Home
* Pricing
* Features
* About
* Case Studies
* Contact

as unrelated pages.

Instead establish:

1. site-wide strategy
2. visitor intents
3. information architecture
4. shared design foundation
5. shared navigation
6. shared footer
7. page-specific arguments
8. cross-page conversion journey
9. review

The site should feel like:

> One product with multiple arguments.

Not:

> A collection of beautiful pages.

---

# PATTERN DISCIPLINE

`patterns/` is the accumulating output of `39-website-case-study` — real
design decisions observed on real sites, organized by category (hero,
navigation, footer, pricing, forms, motion, and others).

When using `patterns/`:

1. Search the relevant category before designing that surface.
2. Inspect the pattern's context, register, and stated boundary
   (`patterns/README.md`'s "When NOT to use").
3. Determine whether those assumptions match this site's register.
4. Adapt the underlying principle.
5. Do NOT blindly reproduce the pattern.

A pattern sourced from one register or context must not automatically
be reused in another. An empty category is expected, not an error —
`patterns/` only grows as real case studies populate it.

---

# PHASE 1 — REQUIREMENTS

Do not implement anything before this phase.

Ask directly, in one message:

### 1. Primary Conversion Goal

What is the primary site-wide conversion?

Examples:

* trial signup
* demo request
* newsletter/content capture
* direct purchase
* contact sales
* booking

There should be a clearly defined primary conversion.

---

### 2. Visitor Intents

What are the 2–3 most important visitor intents?

Examples:

* evaluating us against competitors
* discovering the product through content
* ready to buy and checking pricing
* researching credibility
* validating whether the product fits their workflow
* existing customer looking for resources

Do not create pages without a visitor intent.

---

### 3. Navigation

Determine:

* top-level item count
* dropdown requirements
* mega-menu requirements
* CTA placement
* documentation relationship
* app relationship

Do not assume:

> logo left + links + CTA right.

Navigation must be derived from the information architecture.

---

# STRUCTURED REQUIREMENTS

Use `AskUserQuestion`.

## Pages Required

Multi-select:

* Home
* Product / Features
* Pricing
* About
* Blog / Resources
* Customers / Case Studies
* Docs
* Careers
* Contact

The user must be able to select only the pages currently needed.

Do not treat the list as a default sitemap.

Every selected page must have a job.

---

## Product Argument

The load-bearing question of this phase. What does this product
actually win on — what does the site have to *prove*?

Options:

* Evidence — proof, data, benchmarks, track record
* Instrument — its own behavior, shown working
* Expertise — judgment or knowledge only this team has
* Craft — how it's made: materials, process, provenance

Not a closed set. If the real argument is access, relief, speed, or
something else specific to this product, name that instead.

An aesthetic answer — "premium," "modern," "clean," "high-end" — is
**not acceptable here**. Per `CLAUDE.md` §2 those name evaluations of
finished work, not directions to work toward, and accepting one at
this step is exactly how every later decision defaults to the
trained-in median. `63-design-territories` diverges on this answer, so
a vague one produces vague territories.

---

## Register

How it should *feel*, on `01-design-philosophy` §3's axes. Secondary to
the argument above — a site can land the right feeling and still be
interchangeable with any competitor's.

Options:

* Serious & restrained
* Bold & expressive
* Clinical & precise
* Warm & informal

"Premium" is deliberately not an option here. It names an outcome, not
a feeling that can be designed toward.

Both the argument and the register become site-wide constraints.

---

## Existing Brand

Options:

* Full brand system — use it
* Partial — logo / colors only
* None — design from scratch

---

## Content Readiness

Options:

* All copy final
* Mixed — some pages need drafting
* Nothing written yet

Never fabricate missing product claims.

---

# PHASE 1B — SITE RELATIONSHIP

Ask:

> Is this standalone, or does it live alongside an existing app?

If an existing app exists, establish:

* shared header
* shared authentication
* shared design tokens
* shared components
* shared account/app entry point
* shared terminology

This determines whether the site starts with a new design foundation
or inherits the existing product system.

---

# PHASE 1C — PAGE PURPOSE

Every selected page must answer:

> What visitor intent does this page serve?

Create:

| Page         | Visitor Intent      | Primary Job                | Primary CTA   |
| ------------ | -------------------- | --------------------------- | -------------- |
| Home         | Discovery            | Establish product argument  | Start trial    |
| Pricing      | Purchase evaluation  | Reduce pricing uncertainty  | Start trial    |
| Case Studies | Risk reduction        | Establish proof             | Talk to sales  |

Do not proceed until every selected page has a job.

---

# PHASE 1D — INFORMATION ARCHITECTURE

Before visual design, establish:

* hierarchy
* navigation
* page relationships
* URL structure
* CTA hierarchy
* internal linking
* content hierarchy

Navigation must be derived from the sitemap.

Do not design the navigation first and then force the sitemap into it.

---

# PHASE 2 — SHARED DESIGN FOUNDATION

Decide the following ONCE:

* emotional register
* typography
* color system
* spacing
* grid
* radius
* borders
* elevation
* motion
* icon language
* button personality
* form personality

Route:

`design-philosophy`
→ `experience-strategist` (`CLAUDE.md` §0 — run `/experience-design`
first if `experience-model.md` doesn't exist yet: site-wide journey,
category experience model, cross-page section-job map — decided once,
shared the same way tokens are, not re-derived per page)
→ `design-territories` (§1.4 — see the four required steps below)
→ `design-tokens`
→ `layout-system`
→ `typography`
→ `color-system`
→ `component-design`

These decisions are shared by every marketing page.

Do not redefine them per page.

## The `design-territories` stage, in full

Site-wide, decided once, and binding on every page below. Four steps,
in order — none optional:

**1. Category Default Analysis** (`63-design-territories` §5.3), run
*before* any territory exists. Name the product's real category and
list the 5 most common visual strategies currently used in it.
Territories get generated knowing the genre's median, not audited
against it afterward. Slop is genre-dependent — escaping the AI-SaaS
defaults (dark, gradient, glow) by landing on the luxury-goods ones
(beige, serif, oversized whitespace) is the same failure in different
clothes.

**2. Generate ≥3 territories, divergent on two independent measures.**
The aesthetic axes (§6.1's ≥3-axis rule) **and** the thesis (§3) — no
two territories may make the same argument about what the product wins
on. Three territories that look entirely different while all arguing
"this product wins on proof" are one territory rendered three times,
and the axis count cannot detect it.

**3. Score and select**, running the Anti-Bias Check (§6.3). If the
whole set converged on one lightness strategy — all dark *or* all
light, flagged on identical terms — state why (§6.1).

**4. Write `design-dna.md` with its Evidence Binding table filled
FIRST** (§5.2), before the philosophy sections rather than back-filled
to explain them. Every major decision — base surface, accent,
typeface, composition, imagery, motion — cites an input that existed
*before* the decision: `business-context.md`, `product-spec.md`,
`experience-model.md`, user research, a brand asset, a documented
behavior. Citing `design-dna.md`, `design-territories.md`, "the
register," or "best practice" is circular and rejected.

This is the difference between claimed and evidenced specificity. "The
asymmetric layout reflects the product's non-linear workflow" satisfies
every prose rule in this command and is worth nothing if no such
workflow exists — and a sentence like that can be generated for any
decision, after the fact. A citation either resolves against a file
already on disk or it doesn't; `validators/specificity-scan.sh`
resolves them automatically on write.

Then run `64-ai-aesthetic-detector` §4/§5 against the *selected*
territory before building anything on it. A genericness verdict reopens
selection — it is never resolved by adjusting a gradient, radius, or
font on the same structure (`CLAUDE.md` §1.4).

A multi-page site raises the stakes on all of this rather than
lowering them: a weak direction chosen once is then repeated across
every page in the sitemap.

---

# PHASE 2A — PATTERN RESEARCH

Before designing shared components, search the relevant `patterns/`
categories:

* `hero/` — for Home's hero
* `navigation/` — for the shared nav
* `footer/` — for the shared footer
* `pricing/` — if a Pricing page was selected
* `forms/` — for Contact and any lead-capture forms
* `motion/` — for the shared motion system

For every candidate pattern found: identify its source, context,
register, and stated boundary, then adapt the principle rather than
copying the implementation (see PATTERN DISCIPLINE above).

An empty category means no case study has populated it yet — proceed
through the design skills below without one, don't invent a pattern to
fill the gap.

---

# PHASE 2B — SHARED COMPONENTS

Identify components that genuinely need to be shared:

* navigation
* footer
* CTA
* buttons
* forms
* logo treatment
* announcement/banner
* breadcrumbs
* content containers
* typography primitives

Build the shared primitives first.

Do not duplicate the same component across pages.

---

# PHASE 2C — NAVIGATION

Check `patterns/navigation/` first (see PHASE 2A).

Before implementation, run:

`landing-page-design §3`

Navigation Anatomy.

Explicitly decide:

* item count
* hierarchy
* CTA pairing
* chrome weight
* sticky vs non-sticky
* top navigation vs sidebar
* dropdown behavior
* mobile transformation

The result must fit the site's register.

If another project has an identical navigation structure and only the
colors are different:

STOP.

Re-evaluate the navigation.

---

# PHASE 2D — FOOTER

Check `patterns/footer/` first (see PHASE 2A).

Before implementation, run:

`landing-page-design §3`

Footer Anatomy.

Decide:

* column count
* sitemap depth
* grouping
* CTA presence
* legal links
* social links
* product links
* resource links
* visual weight
* interaction
* mobile behavior

The footer must continue the site's visual language.

Do not allow it to become:

> generic sitemap chrome.

---

# PHASE 2E — MOTION SYSTEM

Check `patterns/motion/` first (see PHASE 2A).

Motion must be shared across the site.

Route through:

`motion-principles`

Every recurring animation must have a purpose.

Examples:

* state change
* spatial relationship
* attention direction
* hierarchy
* feedback
* progressive disclosure

Do not add animation merely because it looks impressive.

For any page routed through `scroll-storytelling` (Phase 4), that
skill's Scroll Storyboard, Narrative Payload, and Asset Sufficiency
Check (§7.1–§7.3) are produced before that page's implementation
starts — this shared motion system doesn't substitute for the
per-page storyboard, it's the site-wide vocabulary the storyboard then
draws from.

---

# PHASE 3 — PAGE STRATEGY

Before building each page, define its argument.

Every page receives:

### Visitor

Who is arriving?

### Intent

What are they trying to determine?

### Objection

What might prevent conversion?

### Argument

What must this page convince them of?

### Evidence

What proof supports that argument?

### Primary CTA

What should they do next?

---

# PAGE ARGUMENT FORMAT

Use:

```
Visitor:
[who]

Intent:
[what they need]

Objection:
[what they doubt]

Argument:
[what they must believe]

Evidence:
[proof]

Primary CTA:
[next action]
```

Do not design the page before this exists.

---

# PHASE 3A — HOME

Home must establish:

* product identity
* primary value proposition
* core differentiation
* appropriate proof
* next action

Do not automatically create:

hero
→ logos
→ features
→ testimonials
→ pricing
→ FAQ
→ footer.

Section selection must follow the argument.

---

# HERO RULES

Check `patterns/hero/` first (see PHASE 2A).

Route through:

`landing-page-design §3 — Hero Anatomy`

Evaluate:

* badge / eyebrow
* headline length
* CTA count
* CTA pairing
* visual type
* layout split
* proof placement
* visual interruption

The eyebrow pill defaults to OFF.

Do not add it merely because:

> SaaS landing pages use one.

The hero CTA defaults to one primary action.

A second CTA requires a different user question.

Check rendered headline line breaks at every breakpoint.

Use deliberate line breaks where required.

---

# PHASE 3B — PRODUCT / FEATURES

The page should explain:

* what the product does
* how it works
* why the difference matters
* which user problem it solves

Do not create feature grids merely to fill space.

Each feature section must contribute to the page argument.

Choose:

* screenshots
* demonstrations
* diagrams
* interaction
* narrative
* comparison

based on the product.

---

# PHASE 3C — PRICING

If Pricing exists, check `patterns/pricing/` first (see PHASE 2A), then
run:

`landing-page-design §3 — Pricing Anatomy`

before implementation.

Evaluate:

* pricing model
* number of tiers
* featured tier
* visual hierarchy
* feature presentation
* billing frequency
* decision complexity
* trust
* objection handling

Do not automatically use:

> three cards + Recommended pill + checkmarks.

The pricing design must fit:

Product → Buyer → Purchase context → Register.

---

# PHASE 3D — CASE STUDIES / CUSTOMERS

Case studies should reduce risk.

Prioritize:

* customer problem
* context
* intervention
* measurable result
* evidence
* credibility

Do not fabricate:

* customers
* metrics
* quotes
* logos
* results

Use only verified information.

---

# PHASE 3E — ABOUT

About should answer why the company deserves trust.

Possible arguments:

* expertise
* mission
* people
* history
* credibility
* unique approach

Do not automatically create a generic:

> Mission → Team → Values → Timeline

page.

Select sections based on visitor intent.

---

# PHASE 3F — BLOG / RESOURCES

Determine whether the resource section serves:

* SEO
* education
* product discovery
* customer enablement
* thought leadership
* conversion

Establish:

* category architecture
* article hierarchy
* internal linking
* related content
* CTA strategy

Avoid creating a content library without a purpose.

---

# PHASE 3G — DOCS

If docs are part of the marketing ecosystem:

Determine whether docs are:

* marketing-led
* product-led
* developer-led
* support-led

Docs may require a different information architecture while still
sharing the product's design language.

Do not force a marketing layout onto technical documentation.

---

# PHASE 3H — CONTACT

Determine:

* who needs to contact the company
* why
* what information is necessary
* what happens after submission

Check `patterns/forms/` first (see PHASE 2A).

Route forms through:

`forms`

Audit:

* field necessity
* validation timing
* errors
* success
* loading
* accessibility

Do not ask for unnecessary information.

---

# PHASE 4 — PAGE ROUTING

Every selected marketing page uses — per `CLAUDE.md` §1's "New
product / landing page / marketing site" row:

(`product-strategist` → `ux-researcher` → `information-architect`, if
not already established in Phase 1/1D above)
→ `design-philosophy`
→ `experience-strategist` (already run once in Phase 2 above — reuse
the same `experience-model.md`'s site-wide journey and per-page section
jobs, do not re-derive per page)
→ `design-territories` (already run once in Phase 2 above — reuse the
same `design-dna.md`, do not re-select per page)
→ `art-director`
→ `design-tokens`
→ `layout-system`
→ `landing-page-design`
→ `scroll-storytelling` (if this page's scroll drives a sequence or
story — typically Home or a case-study/product page, not FAQ/docs)
→ `typography`
→ `color-system`
→ `component-design`
→ `copywriting`
→ `asset-management` (if the page adds/reorganizes images, icons, or
fonts)
→ `staff-frontend-engineer`
→ `accessibility-specialist`
→ `seo`
→ `performance-engineer`

Not every step runs every time — the router determines applicability.
Register and token decisions from Phase 2 are shared, not re-derived
per page.

Additional routing:

Pricing:

→ `pricing`

Forms:

→ `forms`

Motion:

→ `motion-principles`

Technical documentation:

→ appropriate documentation / information-architecture skill

Implementation, browser verification, and review are Phase 10 and
Phase 11 below — not folded into this chain.

---

# PHASE 5 — COPY SYSTEM

Copy must remain consistent across pages.

Establish:

* terminology
* product naming
* CTA vocabulary
* capitalization
* tone
* sentence style
* technical vocabulary
* proof language

Do not call the same feature different names across pages.

---

# PHASE 5A — CTA HIERARCHY

Define:

### Primary CTA

The main site-wide conversion.

### Secondary CTA

A genuinely different action.

### Contextual CTA

An action specific to a page's intent.

Do not place multiple competing CTAs everywhere.

---

# PHASE 5B — CROSS-PAGE JOURNEY

Map the highest-value journeys.

Example:

Home
→ Product
→ Pricing
→ Signup

Another:

Blog
→ Product
→ Case Study
→ Demo

Another:

Case Study
→ Pricing
→ Signup

The site must support visitor intent rather than forcing everyone
through the same funnel.

---

# PHASE 6 — RESPONSIVE DESIGN

Every page must be intentionally designed for:

* desktop
* tablet
* mobile

Do not simply shrink desktop.

Evaluate:

* navigation transformation
* content priority
* section ordering
* CTA behavior
* image cropping
* typography
* tables
* pricing
* forms
* footer

---

# PHASE 7 — ACCESSIBILITY

Every page must satisfy the project's accessibility floor.

Check:

* semantic HTML
* heading hierarchy
* landmarks
* keyboard navigation
* focus
* contrast
* accessible names
* form labels
* errors
* motion preferences
* touch targets
* screen readers

Route to:

`accessibility-specialist`

---

# PHASE 8 — SEO

A multi-page marketing site requires explicit SEO review.

Route to:

`seo`

Audit:

* metadata
* titles
* descriptions
* canonical URLs
* sitemap
* robots
* structured data
* headings
* internal links
* indexability
* URL structure
* content discoverability

Do not allow visual redesign to accidentally damage SEO.

---

# PHASE 9 — PERFORMANCE

Route to:

`performance-audit`

Evaluate:

* Core Web Vitals
* images
* fonts
* JavaScript
* animation
* third-party scripts
* page weight
* rendering
* lazy loading
* network requests

Premium visual design is not an excuse for poor performance.

---

# PHASE 10 — IMPLEMENTATION

Implementation order:

1. shared tokens
2. shared typography
3. shared components
4. navigation
5. footer
6. highest-value page
7. remaining pages
8. responsive behavior
9. motion
10. optimization

Do not implement every page independently.

---

# PHASE 11 — REVIEW

Run:

`/aesthetic-gate`

against EVERY page — its closed loop (browser verification → parallel
review → reconcile per `CLAUDE.md` §3's priority hierarchy → fix →
browser verification again → re-review → sign-off) is what actually
proves a page done, not a single design-review pass. This subsumes
`design-review`, `accessibility-specialist`, `performance-audit`,
`seo`, and `code-review` per page — do not re-run lighter inline
versions of those here.

On Home and the highest-intent conversion page, run the full loop
including §24's Award-Caliber Review (both `awwwards-judge` and
`apple-judge`, dispatched blind and reconciled) and, if either page
uses scroll storytelling, §23's Storytelling Surface Check.

On every other page, `apple-judge`'s reduction pass (§24.1, §24.7)
still applies — every page earns the "is everything here actually
necessary" question, including About and Contact — but §24.2–§24.6's
wow-moment/genre-comparison checks can be skipped; not every page
needs to compete for a spectacle score, only the ones a stranger's
first impression actually rides on.

Product correctness, accessibility, performance, and engineering
correctness (`/aesthetic-gate` §1, §15, §16, §18) are never optional,
on any page, regardless of that page's award-caliber scope — per
`CLAUDE.md` §3's priority hierarchy, those tiers sit above aesthetic
quality and spectacle on every single page.

Then, once every page individually passes, run:

`ux-review`

once, across the cross-page journey — this is the one thing no
single-page `/aesthetic-gate` run can catch, since it depends on more
than one page.

---

# PHASE 11B — CROSS-PAGE CONSISTENCY

Check:

* typography
* color
* buttons
* navigation
* footer
* spacing
* radius
* icons
* motion
* terminology
* CTA language

The pages must feel related.

But do not make every page visually identical.

Each page has a different argument.

---

# PHASE 12 — FINAL AUDIT

Before declaring completion:

## Strategy

Every page has a defined visitor intent.

## Information Architecture

Navigation follows the sitemap.

## Design

The register is consistent.

## Product Specificity

The site communicates this specific product.

## Conversion

The primary conversion is clear.

## UX

Cross-page journeys are coherent.

## Accessibility

WCAG AA floor is addressed.

## Performance

Critical performance issues are addressed.

## SEO

Important indexed pages are protected.

## Engineering

Code review is complete.

---

# FINAL REPORT

Return:

## Site Strategy

* primary conversion
* visitor intents
* register

## Sitemap

List every built page and its purpose.

## Information Architecture

Explain:

* navigation
* hierarchy
* URL structure
* CTA hierarchy

## Shared Design System

* typography
* color
* spacing
* grid
* radius
* motion
* component language

## Page Arguments

For every page:

* visitor
* intent
* objection
* argument
* evidence
* CTA

## Pattern Sources

List verified patterns used.

Do not fabricate sources.

## Cross-Page Journeys

List the major visitor paths.

## Launch Gate

Report `/aesthetic-gate`'s Release Status, score table, and any
blocking/high-priority issues per page — this covers design review,
accessibility, performance, SEO, code review, and (where run)
Awwwards/Apple judge scores. Point to each page's actual report rather
than restating it. If any page hasn't been through `/aesthetic-gate`
yet, say so explicitly.

## UX Review

Report cross-page findings.

## Remaining Risks

List unresolved issues honestly.

---

# DEFINITION OF DONE

The marketing site is complete when:

1. Site-wide conversion is defined.
2. Visitor intents are defined.
3. Every page has a purpose.
4. Information architecture is established before visual design.
5. Shared design tokens are established once.
6. Navigation is intentionally designed.
7. Footer is intentionally designed.
8. Every page has a distinct argument.
9. Generic section templates were rejected where inappropriate.
10. Patterns from `patterns/` were adapted to this site's register,
    never reproduced blindly — and no pattern source was fabricated.
11. Copy terminology is consistent.
12. Responsive behavior is intentional.
13. Every page has been through `/aesthetic-gate`'s full closed loop
    — not a lighter, hand-rolled substitute — and returned `RELEASED`.
14. Home and the highest-intent conversion page's `/aesthetic-gate`
    run included the full Award-Caliber Review; every other page's
    run at minimum included the Apple judge reduction pass.
15. Cross-page UX was reviewed.
16. The complete site feels like one product, not a collection of
    unrelated generated pages.

The objective is not:

> More pages.

The objective is:

> The smallest marketing site capable of serving the required visitor
> intents and moving the right visitors toward the primary conversion.
