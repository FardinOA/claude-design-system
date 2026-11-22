# Award-Winning Launch Gate

The final quality gate for every production surface.

This is not a suggestion list.

This is a release gate.

A surface is NOT considered complete because it:

* looks polished
* compiles
* passes automated tests
* feels premium
* has impressive animation
* received a single design review

It is complete only when the applicable gates below have been
executed, evidence has been collected, failures have been fixed, and
the relevant checks have been re-run.

---

# PREREQUISITE — BUILD-LAYER SWEEP

Before running this gate, `67-markup-defect-sweep` should have been run
against the surface and its blocking set cleared.

The reason is economy of attention, not ceremony. A surface arriving
here with a headline collapsed to five lines, a hole in a grid, a
label unreadable on one of its variants, or a sideways scroll will
consume this gate's reviewers — and `design-review`, `apple-judge`, and
`awwwards-judge` in particular — on build noise, and their findings
will read as design criticism of defects that no design decision
caused.

If the sweep has not been run, run it first and return. If it was run
and findings remain open, list them here as known build-layer failures
so no reviewer spends a finding on them.

Run `validators/asset-sufficiency.sh <surface-dir>` as part of the sweep.
Every unlabeled placeholder, empty media source or random-image URL it
lists is a build-layer failure to record here. An Image Direction role
it reports as unsourced is not build noise at all — it is a
`design-dna.md` gap that returns to `63-design-territories` (CLAUDE.md
§2, "no source → no imagery"), and no judge below should spend a
distinctiveness finding on a slot the DNA never sourced.

Run `validators/render-capture.sh <url> render-captures/` now as well
(§22.1 describes it). The capture set is an input to §6, §24 and §25,
so it must exist before the first agent is dispatched — not after the
author has already formed a view of the page from its source.

A cleared sweep is **not** a partial pass of this gate. It says the
build no longer obscures the design; every check below is unaffected
by it.

---

# OPERATING PRINCIPLE

Run this gate top-to-bottom.

For every check, report one of:

* `PASS` — verified
* `FAIL` — verified problem
* `BLOCKED` — could not be tested
* `N/A` — genuinely not applicable

Never silently skip a check.

Never convert:

> "I think this is fine"

into:

> PASS

Never claim a measurement, test, review, or browser check that was not
actually performed.

---

# EVIDENCE RULE

Every important PASS must have evidence.

Evidence may be:

* file/path
* test output
* measured value
* screenshot
* browser observation
* review score
* code inspection
* accessibility test result
* performance measurement

If evidence cannot be produced:

> `BLOCKED`

not:

> `PASS`

Every piece of evidence carries a basis:

* `OBSERVED` — seen rendered, at a stated breakpoint, or measured
* `SOURCE-DERIVED` — read from markup, tokens, or documents; says a
  thing is implemented, not that it renders or behaves that way
* `SUPPLIED` — the user stated it
* `NOT VERIFIED` — the check was not performed; the row is `BLOCKED`

A review score the author gives its own work in this context is
`SELF-REVIEW`. It is preparation, never evidence. The scores this gate
records for design review (§25), genericness (§6), reduction and
spectacle (§24) come from the dispatched agents — `design-reviewer`,
`genericness-detector`, `apple-judge`, `awwwards-judge` — each given
the surface and the product documents, none given this conversation.

---

# SEVERITY

Every failure receives:

### BLOCKING

Must be fixed before release.

### HIGH

Should be fixed before release unless explicitly accepted.

### MEDIUM

Should be fixed before the next iteration.

### LOW

Polish opportunity.

For this launch gate:

> Accessibility, security, data-loss risk, broken core flows,
> severe performance regressions, and critical UX failures are always
> BLOCKING.

---

# 0 — FOUNDATION

Before touching implementation, verify:

### Emotional Register

* [ ] Serious ↔ playful explicitly defined
* [ ] Quiet ↔ loud explicitly defined
* [ ] Understated ↔ expressive explicitly defined
* [ ] Warm ↔ clinical explicitly defined

Note there is deliberately no "premium ↔ accessible" axis — see
`01-design-philosophy` §3. Premium names an evaluation of finished
work, not a direction, and having it on an axis pointed every ambitious
product at the same trained-in median before any product fact was
consulted.

### Product Argument

* [ ] What the product *wins on* is stated (evidence / instrument /
  expertise / craft / something specific to it), not an aesthetic
  adjective — `01-design-philosophy` §3's Product Argument.
* [ ] The selected territory's thesis matches that argument, and no two
  explored territories shared a thesis (`63-design-territories` §3).

### Product Position

* [ ] One sentence explains what this product should feel like
  compared with its closest relevant competitor.
* [ ] The sentence is specific enough to influence design decisions.

### Attention Budget

Rank:

1. first 5 seconds
2. core product moment
3. conversion moment
4. high-stakes interaction
5. edge cases

Assign craft budget accordingly.

Do not spend 80% of craft on a decorative hero while the actual
product experience remains generic.

### Design Tokens

* [ ] Every required token exists.
* [ ] No arbitrary inline design values were introduced.
* [ ] New tokens have documented reasons.
* [ ] Token names communicate semantic intent.
* [ ] `validators/token-scan.sh` run against the changed surface and
  exits clean (0) — any leak it reports is triaged per
  `prompts/token-leak-audit.md`'s check 4 (swap in an existing token,
  or propose a new one) before this section passes.

### Experience Model

* [ ] `experience-model.md` exists (`65-experience-strategist`) for
  any marketing-facing surface `CLAUDE.md` §0.1 names — if it doesn't,
  that's `BLOCKED`, not `N/A`. For a confirmed utility surface
  (`65-experience-strategist` §4), record that gate's answer instead —
  `N/A` is correct there, but only after the gate was actually run and
  stated, not assumed.
* [ ] The journey, category experience model (and its stated
  adaptations — kept/cut/reordered), and Section Job Model table all
  exist as real documents, not reconstructed from the shipped page
  after the fact.
* [ ] Every shipped section traces to a row in that table with a named
  job — any section that doesn't is a §2 (Structure & IA) finding.

### Design Territories / Design DNA

* [ ] `design-territories.md` exists and records at least 3 genuinely
  divergent territories (`63-design-territories` §6.1), not one
  direction with two strawmen — each capable of carrying the journey
  `experience-model.md` defines.
* [ ] `design-dna.md` exists, every section reasoned (not
  adjective-only), and has governed the tokens/components above —
  if it doesn't exist for this surface, that's `BLOCKED`, not `N/A`,
  for any surface `CLAUDE.md` §1's routing table sends through
  `design-territories`.
* [ ] No unresolved `DESIGN DNA CONFLICT` (`63-design-territories`
  §6.4) between what was built and what the DNA specifies.

---

# 1 — PRODUCT CORRECTNESS

Before visual quality, verify that the product actually works.

* [ ] Primary user problem is clearly defined.
* [ ] Primary user is clearly defined.
* [ ] Primary action is functional.
* [ ] Primary user journey works end-to-end.
* [ ] Important content is accurate.
* [ ] Product claims are not fabricated.
* [ ] Placeholder content is removed or intentionally marked.
* [ ] Fake metrics, testimonials, logos, users, and results are absent.

A beautiful interface that communicates a false product promise FAILS.

---

# 2 — STRUCTURE & INFORMATION ARCHITECTURE

From:

`03-layout-system`

`43-information-architect`

For every surface:

* [ ] Content argument is understood.
* [ ] Information hierarchy is intentional.
* [ ] Primary focal point is identified.
* [ ] Attention flow is deliberate.
* [ ] Section order follows the user's questions.
* [ ] Navigation follows information architecture.
* [ ] No section exists merely to fill vertical space.

For conversion pages:

* [ ] Objection map exists.
* [ ] Each major section answers an objection or advances the primary
  conversion.
* [ ] Above-the-fold communicates:
  - what
  - who
  - why it matters
  - what's next

---

# 3 — NAVIGATION & FOOTER

Both are decided explicitly, before implementation — neither defaults
to whatever shape was fastest to build.

## Navigation

Evaluate against the established emotional register (§0):

* [ ] number of items
* [ ] information architecture it reflects
* [ ] CTA pairing
* [ ] chrome weight
* [ ] sticky vs. non-sticky behavior
* [ ] desktop vs. mobile behavior
* [ ] top navigation vs. an alternative navigation model

Do not default to:

> logo left + centered links + CTA right

If that structure is selected anyway, the reason it fits *this*
product must be stated — "it's standard" is not a reason.

The navigation must derive from the sitemap and visitor intent (§2).
It does not determine the sitemap; if the nav shape is driving what
pages/sections exist, the causality is backwards.

## Footer

Evaluate:

* [ ] column count
* [ ] sitemap depth reflected
* [ ] grouping logic
* [ ] CTA presence
* [ ] visual weight
* [ ] brand expression
* [ ] mobile structure

Do not allow the footer to become generic sitemap chrome — a
wow-moment hero followed by a boilerplate multi-column footer is an
internal contradiction (`33-awwwards-judge`).

### Footer Swapped-Logo Test

> If the product logo were removed, would this footer still clearly
> feel designed for this product?

If not:

`FAIL` — redesign it before continuing.

---

# 4 — SECTION-BY-SECTION JUSTIFICATION

Before implementation, produce:

| Section | Purpose | User Question Answered | Objection Addressed | Why It Exists |
| ------- | ------- | ----------------------- | -------------------- | -------------- |

Every section must have a concrete reason to exist. Remove any section
that cannot justify itself in this table.

Do not add a section merely because it is common on SaaS websites.
Specifically challenge:

* logo clouds
* generic feature grids
* testimonial sections
* pricing sections
* FAQ sections
* newsletter sections
* decorative separators
* repeated CTA blocks

> "Competitors have this section" is not a justification.

---

# 5 — PRODUCT-SPECIFICITY GATE

This is a mandatory anti-generic gate.

Ask:

> Could this design belong to a competitor if the logo were replaced?

Test:

* hero
* typography
* imagery
* navigation
* feature presentation
* interaction
* pricing
* footer

If replacing the logo leaves the design conceptually unchanged:

`FAIL`

The design must communicate something specific about:

* product
* audience
* workflow
* technology
* personality
* positioning
* business model

A palette change does NOT count as product specificity.

---

# 6 — ANTI-AI / ANTI-TEMPLATE GATE

Dispatch the `genericness-detector` subagent against the shipped,
rendered surface, blind: give it the surface (paths, and the
`render-captures/` set §22.1 produced — the agent Reads the PNGs),
`design-dna.md`, `design-territories.md`, `experience-model.md`
and the product documents — not this conversation, not the author's
own cluster scores. It applies `64-ai-aesthetic-detector` in full;
this section does not keep its own copy of the pattern list. The
agent writes its own cold attractor before reading the design,
scores the attractor match (§5 Q9) and the Swappable Design Test
before any cluster, and a clean cluster score alone never yields
PASS. If the author already ran the detector inline, that result is
recorded as `SELF-REVIEW` and is not the verdict here. Fallback
dispatch as in `/design-gate` Phase 2 (a `general-purpose` agent
executing `agents/genericness-detector.md` verbatim, read-only).

From the agent's report, confirm:

* [ ] Section A (Combination Signature) run — scored per cluster, not
  as isolated element flags. The presence of one pattern (a dark
  surface, a gradient, a rounded card) is never automatically a
  failure; the combination is. §4.1's Intentional vs. Generic
  Application test is run on every expressive/material member before
  it's counted toward any cluster.
* [ ] Section B (Visual Diversity Evaluation) run — all 8 questions
  answered with an actual comparison (§7's evidence sources:
  `design-territories.md`'s rejected alternatives, genre comparison,
  session cross-check), not asserted from impression.
* [ ] Attractor match reported, both attractors (the DNA's declaration
  and the agent's cold one), `N/7` each — ≥ 4/7 is `FAIL` whatever the
  clusters scored.
* [ ] Framework match reported against the Output Ledger (§5 Q10,
  agent §2.1): the entries used, `open M/7`, and every `forced` tag the
  agent found did not hold. Open ≥ 3/7 is `FAIL`. "No prior entries"
  from a query that ran is `open 0/7`; only a query that could not run is
  `NOT VERIFIED`. On `FAIL`, the open dimensions' Evidence Gaps rows go to
  the user before any re-selection.
* [ ] Swappable Design Test reported with the five substitutes named and
  which survived — all five surviving is `FAIL`.
* [ ] Every finding carries OBSERVED / SOURCE-DERIVED / NOT VERIFIED.
* [ ] Verdict recorded in `design-critique.md`, per that skill's §6.3,
  with the agent's report attached — not a summary of it.

**Coherence & Intentionality Check** — answer these against the shipped
surface, not from impression:

1. Does the design have a coherent visual direction?
2. Are the color relationships intentional (`05-color-system` §3, §6)?
3. Does the composition have hierarchy?
4. Are expressive techniques (gradient, glow, glass, dark surface,
   saturated color) controlled — defined role, consistent application?
5. If gradient/glow is used, does it strengthen the visual direction?
6. Do multiple effects compete with content, or with each other?
7. Does the design rely on a default where a product-specific decision
   was needed — this is the actual target, not the technique used to
   express it?
8. Are repeated patterns (section shapes, card styles) deliberate or
   automatic?
9. Does the rendered output feel internally consistent?
10. Can the major visual decisions be explained, with a reason that
    traces to the product?

None of the following is, on its own, a finding: "gradient," "glow,"
"glassmorphism," "dark UI," "saturated color," "large type," "rounded
corners." These are neutral tools this system must be able to reach
for — judge execution and context (questions 1-10 above), never
presence alone. A finding here always names which question failed and
why, not which technique was used.

If the combined verdict (`64-ai-aesthetic-detector` §6.1) is REJECT:

`FAIL` — and do not resolve it here. Go to §29's Fix loop, which routes
a genericness `FAIL` specifically through Decision Tree 6.2 (structure
vs. surface) rather than the generic fix-and-rebuild sequence — see
that skill's §6.2 for the patch-vs-reimagine test and its worked
BAD/GOOD example (changing a gradient's hue vs. actually rebuilding
against a different territory).

### Experience-Layer Check (independent of the above)

Per `CLAUDE.md` §0.2, this is a *separate* check from everything above
in this section — a surface can pass the visual-pattern combination
check completely and still fail here, because the failure is in the
journey, not the palette.

Run `65-experience-strategist` §9 in full against the shipped, rendered
surface:

* [ ] The eleven-lens critique table (Product/UX/Narrative/Brand/Visual/
  Originality/Specificity/Craft/Motion/Accessibility/Performance) run
  with evidence, not impression. The Specificity lens runs the
  Swappable Design Test against the *journey*; the lens formerly named
  "Premium" is now "Craft," since its question was always craft-to-
  positioning fit.
* [ ] The Final Quality Test's six questions answered explicitly against
  the shipped result, not the plan.
* [ ] If question 6 ("does this feel like the same AI-generated premium
  site seen hundreds of times") is `yes`, or any other question fails:
  `FAIL`, and `65-experience-strategist` §9.1 (patch-vs-re-imagine at
  the experience layer) is run before returning to §29 — a
  journey/structure-level finding here goes back to that skill's §5-§6,
  never to `63-design-territories` (that's the wrong layer for this
  specific failure, even though both ultimately route through §29).

---

# 7 — CONTENT & COPY INTEGRITY

Before implementation, verify that copy supports the actual product.

Do not invent:

* customer logos
* customer names
* testimonials
* performance statistics
* revenue claims
* security certifications
* adoption numbers
* awards
* integrations that do not exist
* fabricated social proof

If proof is unavailable, design the section without fabricated
evidence — an honest, sparser section beats a persuasive, fabricated
one. This is the same rule as §1's "fake metrics/testimonials/logos"
check, applied at the copy level rather than the product-claims level.

Copy must communicate:

1. what the product does
2. who it is for
3. why the existing approach is insufficient
4. how this product is different
5. what happens after the CTA

Avoid generic AI/SaaS language. Do not use a phrase merely because it
sounds premium — every line should survive "would this sentence be
true and specific if you swapped in a competitor's product?"

## Localization Stress Test

Applies whenever `business-context.md` §2 declares more than one
supported region/locale, or the surface explicitly claims multi-language
or RTL support. Per `61-localization-stress-test`:

* [ ] Pseudo-localized or real translated content rendered in the
  actual layout — not assessed by reading the code.
* [ ] At least one long-word locale (e.g. German) checked for
  truncation/overflow on every string-bound element.
* [ ] If RTL is claimed: a real RTL locale (Arabic or Hebrew) rendered
  end to end, with icons/media controls checked against the Mirror
  Line (`61-localization-stress-test` §3) rather than mirrored by
  default.
* [ ] Dates, currency, numbers, and plurals verified per locale via
  locale-aware formatting APIs.
* [ ] Missing-translation fallback verified — no raw i18n key reachable
  in the rendered UI.

Single-locale products: confirm that's a recorded decision in
`business-context.md` §2, then skip the rest of this subsection.

---

# 8 — COMPONENT QUALITY

From:

`09-component-design`

Every reusable component must have:

* [ ] documented purpose
* [ ] usage context
* [ ] alternative/when-not-to-use
* [ ] closed variant matrix
* [ ] responsive behavior

### State Model

Every interactive component needs an explicit state model — never
leave state behavior to accidental browser defaults on a custom
component. At minimum consider:

* default
* hover
* focus-visible
* active
* disabled
* loading
* success
* error
* empty
* selected

Not every component needs every state, but which states are
applicable must be an explicit decision, not an omission. For each
applicable state, specify:

* [ ] visual treatment
* [ ] interaction behavior
* [ ] accessibility behavior
* [ ] motion behavior

Do not create speculative variants. Do not build:

> ButtonPrimary
> ButtonSecondary
> ButtonTertiary
> ButtonGhost
> ButtonSoft
> ButtonMinimal
> ButtonSubtle
> ButtonPremium

unless the product genuinely requires those distinctions.

---

# 9 — VISUAL HIERARCHY

From:

`08-visual-hierarchy`

Perform with real content.

### Squint Test

* [ ] Most visually dominant element is actually most important.

### Five-Second Test

A new viewer should correctly identify:

* what this is
* who it is for
* what matters
* what action to take

### Hierarchy

* [ ] No accidental competing focal points.
* [ ] Contrast supports hierarchy.
* [ ] Typography supports hierarchy.
* [ ] Spacing supports hierarchy.
* [ ] Mobile hierarchy remains intentional.

---

# 10 — TYPOGRAPHY

From:

`04-typography`

Verify:

* [ ] Display hierarchy
* [ ] Body hierarchy
* [ ] Font weights
* [ ] Line height
* [ ] Measure
* [ ] Tracking
* [ ] Responsive scale
* [ ] Deliberate line breaks

Check actual rendered text — see §22 for the browser pass this
requires. Do not judge typography from CSS declarations alone.

Verify at:

* desktop
* tablet
* mobile

A headline that accidentally wraps into an awkward fragment FAILS.

---

# 11 — COLOR

From:

`05-color-system`

Verify:

* [ ] Semantic color roles
* [ ] Primary action
* [ ] Secondary action
* [ ] Background hierarchy
* [ ] Surface hierarchy
* [ ] Border hierarchy
* [ ] Interactive states
* [ ] Error/success/warning states
* [ ] Dark/light behavior where applicable
* [ ] Palette passes the Palette Relationship Test — swapping the brand
  hue would actually break something (`05-color-system` §6.4)
* [ ] Any gradient/glow effect has a stated purpose and role, not just
  a presence (`05-color-system` §7's Atmospheric Effects Specification)

Do not use color as decoration without hierarchy or semantic purpose.
Do not reject a color decision for being dark, saturated, or gradient-
based — reject it only for lacking a coherent, product-specific reason
(`05-color-system` §3).

---

# 12 — SPACING & LAYOUT

From:

`03-layout-system`

`06-spacing-system`

Verify:

* [ ] Grid is intentional.
* [ ] Container widths are intentional.
* [ ] Section rhythm is intentional.
* [ ] Alignment is consistent.
* [ ] Whitespace supports hierarchy.
* [ ] Density matches the product.
* [ ] Desktop composition works.
* [ ] Mobile composition works.

Do not solve every section with:

> centered container + max-width + same vertical padding.

---

# 13 — MOTION & INTERACTION

From:

`19-motion-principles`

Every meaningful animation must answer:

> Why does this move?

Allowed purposes include:

* state change
* spatial relationship
* attention direction
* feedback
* hierarchy
* progressive disclosure
* continuity

For every significant animation, record:

| Animation | Trigger | Purpose | User Meaning | Reduced Motion |
| --------- | ------- | ------- | ------------- | --------------- |

Reject animations whose only justification is aesthetic novelty. A
memorable animation is valuable only when it strengthens the product
story — not merely because it looks impressive.

For each row also check:

* [ ] timing
* [ ] easing
* [ ] interruption behavior
* [ ] sequencing
* [ ] performance cost
* [ ] whether motion reinforces spatial relationships, not just decorates

Do not use:

> fade in on scroll

as a sufficient motion specification.

Also verify:

* [ ] hover
* [ ] focus
* [ ] active
* [ ] loading
* [ ] success
* [ ] error
* [ ] menu transitions
* [ ] modal transitions
* [ ] page transitions where applicable

---

# 14 — RESPONSIVE COMPOSITION

Responsive design is not:

> desktop layout + smaller widths.

For every major section, explicitly determine:

* [ ] desktop composition
* [ ] tablet composition
* [ ] mobile composition
* [ ] typography changes
* [ ] spacing changes
* [ ] visual hierarchy changes
* [ ] interaction changes
* [ ] navigation changes
* [ ] content visibility changes

If an element exists on desktop but not mobile, state why. If content
order changes on mobile, state why — an unexplained reorder is a
regression waiting to be found, not a design decision.

Also verify, across the same breakpoints as §22:

* [ ] navigation transformation
* [ ] content ordering
* [ ] imagery
* [ ] CTA placement
* [ ] touch targets
* [ ] forms
* [ ] pricing
* [ ] tables
* [ ] footer
* [ ] motion

The design should remain intentional at every major breakpoint, and
actual rendered line breaks must be checked, not assumed from CSS.

---

# 15 — ACCESSIBILITY

From:

`30-accessibility-specialist`

This is a BLOCKING gate.

* [ ] Keyboard-only flow works.
* [ ] Focus is visible.
* [ ] Focus order is logical.
* [ ] Semantic HTML is used.
* [ ] Semantic headings exist and nest correctly.
* [ ] Landmarks are present.
* [ ] Buttons are buttons.
* [ ] Links are links.
* [ ] Form controls have labels.
* [ ] Form errors are announced, not only shown visually.
* [ ] Icon-only controls have accessible names.
* [ ] No information depends on color alone.
* [ ] Contrast meets WCAG AA.
* [ ] Touch targets are sized appropriately.
* [ ] Custom widgets follow appropriate keyboard patterns.
* [ ] Reduced motion is respected.
* [ ] Screen-reader behavior was tested where applicable.
* [ ] Automated accessibility testing was performed (axe, Lighthouse,
  or equivalent).

Run both:

1. automated testing
2. manual testing

Automated testing alone is insufficient — do not report an automated
pass as proof the interface is fully accessible.

---

# 16 — ENGINEERING QUALITY

From:

`35-code-review`

Review:

* [ ] architecture
* [ ] component boundaries
* [ ] state management
* [ ] types
* [ ] error handling
* [ ] maintainability
* [ ] duplication
* [ ] dependency choices — no unnecessary dependencies introduced
* [ ] styling architecture
* [ ] responsive implementation
* [ ] performance-sensitive code

Route through the appropriate specialist skills.

Never accept:

> It works, therefore the implementation is done.

---

# 17 — SECURITY

If the surface touches:

* authentication
* payments
* user input
* uploads
* personal data
* external integrations

run:

`31-security-review`

This is BLOCKING.

Verify:

* [ ] input handling
* [ ] authorization
* [ ] authentication
* [ ] sensitive data handling
* [ ] upload validation
* [ ] dependency risks
* [ ] client/server boundaries

Do not skip because the change is small.

---

# 18 — PERFORMANCE

From:

`38-performance-audit`

Performance must be measured, not assumed.

Where applicable measure:

* LCP
* INP
* CLS
* bundle size
* image weight
* font loading
* JavaScript execution
* third-party scripts
* network requests
* animation/rendering cost

Test under realistic conditions. Do not use:

> local machine feels fast

as evidence.

Classify every finding explicitly as one of:

* **Measured** — an actual number was captured.
* **Observed** — seen in the browser but not instrumented.
* **Potential risk** — inferred from source, not yet checked.

Never present a potential performance problem as a measured result.

If a metric exceeds the project's budget:

1. identify cause
2. fix cause
3. re-measure

## WebGL / 3D Surfaces

Applies only if the surface uses `58-webgl-3d`:

* [ ] GPU budget (draw calls, particle count, texture memory) stated
  and profiled on real mid-tier hardware, not just a dev machine.
* [ ] Fallback path tested: `prefers-reduced-motion`,
  WebGL-unavailable, and context-loss all render something usable, not
  a blank area.
* [ ] Medium Ladder (`58-webgl-3d` §3) was actually climbed
  deliberately — CSS/SVG/Canvas2D ruled out first, not skipped.

---

# 19 — CONVERSION QUALITY

For marketing / landing / conversion surfaces:

Verify:

* [ ] primary CTA is obvious
* [ ] CTA answers the user's next question
* [ ] CTA hierarchy is clear
* [ ] unnecessary CTAs removed
* [ ] objections are addressed
* [ ] proof appears where needed
* [ ] friction is minimized
* [ ] forms ask only necessary information
* [ ] post-action state is clear

The page should not merely persuade. It should make the next action
obvious.

---

# 20 — SEO

From:

`46-seo`

For public, indexable marketing pages only — `N/A` for dashboards,
internal tools, and authenticated app surfaces.

Verify:

* [ ] title
* [ ] meta description
* [ ] canonical URL
* [ ] heading hierarchy
* [ ] crawlability
* [ ] robots directives
* [ ] sitemap
* [ ] internal linking
* [ ] structured data where appropriate
* [ ] image metadata
* [ ] indexability

Do not optimize SEO by damaging the UX or stuffing copy with
keywords — a page that ranks but fails §9's five-second test has
solved the wrong problem.

---

# 21 — EMPTY / LOADING / ERROR STATES

From:

`01-design-philosophy`

Every important asynchronous or stateful area must receive design
attention.

Verify:

* [ ] first-use empty state
* [ ] zero-results state
* [ ] cleared state
* [ ] loading
* [ ] partial loading
* [ ] error
* [ ] retry behavior
* [ ] success
* [ ] disabled

Do not use:

> spinner

as a complete loading-state strategy. Do not use:

> Something went wrong.

without actionable recovery guidance where recovery is possible — for
every error, state what the user should do next.

---

# 22 — BROWSER & INTERACTION VERIFICATION

After implementation, inspect the actual rendered application. Do not
call the implementation complete based solely on static source
inspection — anything judged in §9–§14 that depends on rendered
appearance must actually be re-checked here, in a browser.

## 22.1 Rendered-State Check

Capture first, then verify. Run

```sh
validators/render-capture.sh <url> render-captures/   # --tablet · --scroll 8 · --mobile-app
```

before anything below. It writes one PNG per breakpoint (full-page,
plus reduced-motion variants and optional scroll frames when Playwright
is available) and a `manifest.md` stating what each capture is and is
not evidence for. That directory is what §6, §24.1 and §25 hand to the
dispatched agents — not a description of the page. If it reports
`NO RENDERER`, record that here; every rendered-appearance row below is
`BLOCKED`, not inferred from markup, until a renderer exists. A capture
is evidence for composition, hierarchy, wrapping, density, empty slots
and overflow at its breakpoint. It is not evidence for hover, focus,
states or motion — those are still walked by hand in §22.2.

Verify at minimum:

**Desktop** — 1440px, 1280px
**Mobile** — 390px, 375px
**Mobile app surfaces** (CLAUDE.md §1's mobile row) — `--mobile-app`:
375×812 and 430×932 at 3×, plus safe areas, the keyboard-open state and
the largest dynamic type size checked on a device or simulator, which
the script cannot emulate

Check:

* [ ] first paint
* [ ] hero hierarchy
* [ ] headline wrapping
* [ ] CTA visibility
* [ ] navigation
* [ ] scrolling
* [ ] sticky behavior
* [ ] section transitions
* [ ] hover states
* [ ] focus states
* [ ] buttons
* [ ] links
* [ ] forms
* [ ] loading states
* [ ] error states
* [ ] animations
* [ ] reduced-motion behavior
* [ ] footer
* [ ] horizontal overflow
* [ ] viewport clipping

## 22.2 Interaction Audit

Treat the page as a real user would. Walk the primary journey:

1. arrive
2. understand
3. explore
4. interact
5. decide
6. convert

For every interaction along the way, ask:

> Did the interface clearly communicate what just happened?

Check:

* [ ] hover feedback
* [ ] click feedback
* [ ] transitions
* [ ] state changes
* [ ] focus movement
* [ ] validation
* [ ] success feedback
* [ ] error recovery

Interact with the page — click important controls, scroll through the
entire experience. No interaction should exist purely because it looks
impressive.

---

# 23 — STORYTELLING SURFACE CHECK

Applicable only where `22-scroll-storytelling` applies — scroll drives
a sequence, reveal, or story, not just a normal scrolling page. `N/A`
otherwise.

This runs against the shipped, rendered result from §22 — not the
storyboard on paper. A storyboard that looked right in planning can
still fail here if beats got compressed, cut, or watered down between
plan and build.

## Narrative

* [ ] Narrative arc documented (`22-scroll-storytelling` §7.1 Scroll
  Storyboard actually exists, not reconstructed after the fact)
* [ ] Beginning / transformation / resolution identifiable
* [ ] Every major scroll interval introduces meaningful change
* [ ] Scroll distance is justified by narrative progression (§7.6) —
  no section is empty relative to the space it claims

## Visual

* [ ] Visual states are materially different, not the same composition
  restated
* [ ] Space is intentionally composed, not merely empty — classify per
  `34-design-review` §6.3 (intentional negative space / narrative
  silence / unresolved emptiness / decorative emptiness); only the
  first two pass
* [ ] Visual metaphor is product-specific (swapped-logo test, §5)
* [ ] At least one transformation is memorable

## Interaction

* [ ] Scroll progress communicates progression
* [ ] User remains in control — normal scroll/back behavior works
* [ ] Fast scrolling remains understandable
* [ ] Slow scrolling does not become tedious
* [ ] Keyboard navigation remains functional

## Content

* [ ] Every major visual state has a Narrative Payload
  (`22-scroll-storytelling` §7.2) — communication, discovery, visual,
  motion, and next-scroll motivation all answered concretely
* [ ] Text and visual reinforce each other
* [ ] No section exists only because the template expects it (§4)

## Frame Test

Run `22-scroll-storytelling` §7.7's Scroll Frame Test against the
actual rendered page: divide the experience into frames and record,
for each — what's visible, what's changed, what did the user learn,
why continue?

At minimum, review frames at 0%, 20%, 40%, 60%, 80%, 100%. If two
adjacent frames are visually and narratively equivalent, that interval
fails — reduce the scroll distance or redesign the transition (§7.6),
don't average it away as "probably fine."

```text
FAIL example:
Frame 01 → title      Frame 04 → 02 Handling
Frame 02 → title      Frame 05 → empty
Frame 03 → 02 Handling  Frame 06 → empty
```

## Boredom Test

Run `22-scroll-storytelling` §7.5 at 0/10/20/.../100% against the
shipped result. An answer in the shape of "same background, different
text" at any interval is a finding, not a pass with a note.

---

# 24 — AWARD-CALIBER REVIEW

Only applicable to:

* landing pages
* marketing sites
* portfolios
* launch experiences
* first-impression surfaces

NOT:

* dashboards
* internal tools
* utility interfaces

Before running this:

`design-review`

must already PASS, and §22's browser pass must already be complete —
this review depends on having actually seen the rendered surface, not
just its source.

## 24.1 Dispatch

Dispatch the `apple-judge` and `awwwards-judge` subagents in parallel,
blind to each other's findings — neither bar should anchor the other.
Give both the same context (the surface under review, the §22.1
capture set, its register from §0, its scope from §2). If either returns `N/A` (out of scope —
e.g. this is a dashboard), record that and skip the rest of this
section for that judge.

Their full reports feed §27 (Multi-Judge Reconciliation) directly; do
not summarize away disagreement between them here.

## 24.2 Genre Comparison

Review 5–10 current relevant sites. Do not rely on memory alone — if
current references genuinely aren't available, say so explicitly
rather than inventing named competitors (`33-awwwards-judge`).

Ask:

> What does this project do that its genre normally does not?

Identify:

* composition
* typography
* interaction
* storytelling
* visual system
* motion
* product demonstration

If there is no identifiable difference:

`FAIL`

## 24.3 Wow Moment

There must be at least one memorable moment. It may be:

* interaction
* product demonstration
* transition
* composition
* typography
* storytelling
* visual reveal
* unusual navigation

But it must reinforce the product — not decoration for decoration's
sake.

## 24.4 Screenshot Test

Ask:

> If someone screenshots one moment from this site, what moment would
> they choose?

If the answer is:

> the hero because it is big

that is insufficient. The moment must demonstrate craft or product
specificity.

## 24.5 Swapped-Logo Test

Replace the brand mentally with a competitor. If the experience still
makes equal sense:

`FAIL`

## 24.6 Mobile Award Test

The award-worthy idea must survive mobile. A desktop-only spectacle
does not qualify.

## 24.7 Reduction Check

From `apple-judge`'s dispatch in §24.1: is every element, screen, step,
and word in this experience actually necessary? A visually striking
page that is also carrying unnecessary weight does not get a pass here
merely because it's memorable — see §27 when this disagrees with
§24.3's wow-moment finding.

---

# 25 — FINAL DESIGN REVIEW

Dispatch the `design-reviewer` subagent, blind: the surface, the
product documents, `design-dna.md`, `experience-model.md` — not this
conversation, not the author's scores, not `design-critique.md`. It
applies `34-design-review`'s rubric and returns ten scores, each with
a basis (OBSERVED / SOURCE-DERIVED / NOT VERIFIED → BLOCKED) and the
rule it rests on. Any pass the author ran inline is `SELF-REVIEW` and
is not recorded here. Fallback dispatch as in `/design-gate` Phase 2.

The agent's ten categories, and the bar:

| Category          | Minimum |
| ----------------- | ------: |
| Hierarchy         |       9 |
| Layout             |       9 |
| Typography        |       9 |
| Color             |       9 |
| Spacing           |       9 |
| Component Quality |       9 |
| Motion            |       9 |
| Accessibility     |       9 |
| Content / Copy    |       9 |
| Distinctiveness   |       9 |

Every score must be explicit. Every score must have evidence and a
basis. A category the agent marked NOT VERIFIED is `BLOCKED` in this
gate — give it what it needs to observe (the §22.1 capture set from
`validators/render-capture.sh`, a running build, a breakpoint) and
re-dispatch; do not fill the number in from source.

No:

> looks good

No:

> feels premium

No:

> polished

---

# 26 — UX REVIEW

Run:

`37-ux-review`

Evaluate the complete user journey. Not just individual screens.

For example:

```text
Landing
   ↓
Product explanation
   ↓
Pricing
   ↓
Signup
   ↓
Onboarding
   ↓
Core product
```

Identify:

* expectation gaps
* friction
* dead ends
* unclear transitions
* unnecessary steps
* inconsistent terminology
* broken mental models

---

# 27 — MULTI-JUDGE RECONCILIATION

Run the applicable judges independently — at minimum, for an
award-driven surface:

1. Design Reviewer (§25, dispatched)
2. Genericness Detector (§6, dispatched)
3. Apple Judge (§24.1, §24.7)
4. Awwwards Judge (§24.1–§24.6)
5. Accessibility (§15)
6. Performance (§18)
7. Code Review (§16)

The four dispatched judges are blind to each other and to this
conversation; the three checks after them may be run inline but carry
the same basis vocabulary. Do not let one judge's findings silently
overwrite another's. Collect every finding into one table:

| Finding | Source | Basis | Severity | Conflict | Action |
| ------- | ------ | ----- | -------- | -------- | ------ |

When judges disagree — most commonly Apple Judge wanting to cut
something Awwwards Judge flagged as the wow-moment — do not resolve it
by averaging scores. Instead:

1. identify the underlying user/product goal each recommendation
   protects
2. determine whether the conflict can be solved through
   simplification (a version of the moment that is both reduced and
   distinctive)
3. if not, preserve the stronger product-specific decision and remove
   the unnecessary complexity elsewhere
4. re-test after applying the resolution

This is the same conflict-reporting shape both judges already produce
individually (`apple-judge` §5, `awwwards-judge` §10) — this section is
where those two individual reports actually get reconciled into one
decision, per `CLAUDE.md` §3.

---

# 28 — FINAL CROSS-SYSTEM REVIEW

Check whether these layers agree:

```text
Product
   ↓
Strategy
   ↓
Narrative
   ↓
Information Architecture
   ↓
Visual Design
   ↓
Interaction
   ↓
Motion
   ↓
Engineering
   ↓
Accessibility
   ↓
Performance
```

A beautiful visual layer cannot compensate for a broken product layer.

A fast product cannot compensate for a confusing experience.

A technically correct product can still fail the distinctiveness gate.

The final experience must work as one system.

---

# 29 — FIX → VERIFY → RE-REVIEW LOOP

A review is not complete when a problem is documented.

If ANY blocking gate fails:

```text
FIND
 ↓
DIAGNOSE
 ↓
FIX
 ↓
BROWSER VERIFY (§22)
 ↓
REVIEW AGAIN
 ↓
CHECK FOR REGRESSION
 ↓
CONTINUE
```

Never simply record:

> Known issue — ship anyway.

**Exception to the FIND → DIAGNOSE → FIX shape above:** if the failing
gate is §6's visual-pattern check (Anti-AI/Anti-Template) with a REJECT
verdict, DIAGNOSE means running `64-ai-aesthetic-detector` §6.2
specifically — is the finding structural or surface-only? A structural
finding does not go to FIX in place. It goes to `63-design-territories`:
select a different territory already on record in
`design-territories.md`, or generate a genuinely new one, then rebuild
the affected sections against the (re)selected `design-dna.md` before
returning to BROWSER VERIFY. Only a genuinely surface-only finding
(§6.2's second branch — one component used a raw value inconsistent
with an otherwise-sound, already-distinct structure) follows the
normal FIX-in-place loop below.

If instead the failing gate is §6's Experience-Layer Check, DIAGNOSE
means running `65-experience-strategist` §9.1 — is the finding in a
section's execution, or in the journey/structure itself? An
execution-level finding follows the normal FIX-in-place loop. A
journey/structure-level finding does not go to FIX in place either — it
returns to `65-experience-strategist` §5-§6 (rebuild the journey and
section-job map, not just a section's copy or visuals) before returning
to BROWSER VERIFY. This is upstream of, and independent from, the
territory-level exception above — per `CLAUDE.md` §0.2, a structural
experience failure can exist even when the selected territory is
genuinely original, and re-selecting a territory will not fix it.

Both exceptions above are hard stops, not severities to negotiate
down — treat them the same as a `SPEC CONFLICT` or `DESIGN DNA
CONFLICT`.

Blocking issues must be fixed before completion. After every fix,
re-check adjacent areas — changing one system can create new problems
elsewhere:

* typography fix → re-check hierarchy (§9) and responsive wrapping (§14)
* animation fix → re-check performance (§18) and reduced motion (§15)
* layout fix → re-check mobile (§14)
* component fix → re-check accessibility (§15)
* navigation fix → re-check information architecture (§2)
* footer fix → re-check sitemap and visual consistency (§3)

---

# 30 — FINAL SIGN-OFF

Before declaring the work complete, verify every applicable box below.
This replaces a flat pass/fail with the actual shape of what "done"
means — a beautiful page that skips a category here is not done, it's
unaudited.

## Product

* [ ] The product's actual value is immediately understandable.
* [ ] The primary CTA is obvious.
* [ ] The next step after conversion is clear.

## Design

* [ ] Emotional register is consistent.
* [ ] Visual hierarchy is intentional.
* [ ] No generic SaaS composition survived accidentally.
* [ ] Product-specific visual language exists.
* [ ] Hero passes the swapped-logo test (§5).
* [ ] Footer passes the swapped-logo test (§3).
* [ ] Navigation was deliberately designed (§3).
* [ ] Footer was deliberately designed (§3).
* [ ] At least 3 divergent territories were generated and scored
  before this direction was selected (`design-territories.md` exists
  and is not a single direction with strawmen).
* [ ] `64-ai-aesthetic-detector`'s combined verdict (§6) is PASS, and
  if it was ever REJECT during this build, the resolution was a
  return to `63-design-territories` — not a surface-value patch.
* [ ] `experience-model.md` exists (or the utility gate's `N/A` was
  explicitly recorded) and `65-experience-strategist`'s Experience-
  Layer Check (§6) is PASS — if it was ever REJECT, the resolution
  traced correctly to either execution-level fix-in-place or a return
  to that skill's §5-§6, per §9.1.

## Content

* [ ] No fabricated proof (§7).
* [ ] No unsupported claims.
* [ ] Copy supports the product argument.
* [ ] Sections exist for reasons, not convention (§4).

## Components

* [ ] Applicable states are complete (§8).
* [ ] Responsive behavior is intentional (§14).
* [ ] Accessibility behavior is defined.
* [ ] Motion behavior is defined.

## Accessibility

* [ ] Keyboard flow works.
* [ ] Focus is visible.
* [ ] Semantic HTML is used.
* [ ] Contrast passes.
* [ ] Reduced motion works.
* [ ] Manual and automated checks completed.

## Performance

* [ ] Core Web Vitals measured, not assumed (§18).
* [ ] Bundle cost checked.
* [ ] Image/font cost checked.
* [ ] Major performance risks resolved.
* [ ] Performance re-measured after fixes.

## Engineering

* [ ] Architecture reviewed.
* [ ] TypeScript reviewed.
* [ ] Component boundaries reviewed.
* [ ] Duplication reviewed.
* [ ] Security reviewed where applicable.
* [ ] No unnecessary dependencies introduced.

## Award Quality

* [ ] Genre comparison completed (§24.2).
* [ ] Specific wow moment identified (§24.3).
* [ ] Wow moment is product-specific.
* [ ] Usability floor passes.
* [ ] Apple reduction test passes (§24.7).
* [ ] Awwwards test passes (§24).
* [ ] Any conflict between the two was reconciled, not silently
  dropped (§27).

## Storytelling

`N/A` if `22-scroll-storytelling` doesn't apply to this surface.
Otherwise:

* [ ] Scroll Storyboard existed before implementation, not
  reconstructed after (§23, `22-scroll-storytelling` §7.1).
* [ ] Every section's scroll distance matches its narrative density —
  no unresolved emptiness (§23, `34-design-review` §6.3).
* [ ] Scroll Frame Test passes against the shipped result (§23).
* [ ] Boredom Test passes against the shipped result (§23).
* [ ] Narrative Craft scored, not left blank, in the Awwwards review
  (§24).

`N/A` unless scroll scrubs a pre-rendered camera chain
(`66-cinematic-scroll-experience`). Otherwise, additionally:

* [ ] Every join conditioned on an extracted neighbour frame, with the
  boundary frames archived as evidence (`seam-law.md`) — never on a
  still or a re-render.
* [ ] Every join verified at the shipped page in both scroll
  directions (same instant, same camera, same direction of travel).
* [ ] Scrub tracks scroll continuously; no freeze on a fast flick with
  a throttled phone decoder.
* [ ] First paint is a poster, not a blank frame, and the clip takes
  over without a composition flash.
* [ ] Phones get a natively-composed vertical chain, or the crop
  stopgap was explicitly agreed with the user (`portrait-chain.md`).
* [ ] Reduced motion shows the still layer and fetches no video; the
  story is legible in that layer alone.

## Verification

* [ ] Desktop browser verification completed (§22.1).
* [ ] Mobile browser verification completed (§22.1).
* [ ] Capture set produced by `validators/render-capture.sh` and handed to
      §6 / §24 / §25 — or `NO RENDERER` recorded and the affected rows
      BLOCKED.
* [ ] Primary user journey completed manually (§22.2).
* [ ] Important interactions tested.
* [ ] Final fixes re-reviewed (§29).
* [ ] No known blocking issues remain.

---

# FINAL REPORT

Return:

## Release Status

`RELEASED` / `BLOCKED`

## Scores

| Gate             | Result | Score | Evidence |
| ---------------- | ------ | ----: | -------- |
| Product          | PASS   |     — | ...      |
| UX               | PASS   |   ... | ...      |
| Design           | PASS   |   ... | ...      |
| Accessibility    | PASS   |   ... | ...      |
| Performance      | PASS   |   ... | ...      |
| SEO              | PASS   |   ... | ...      |
| Engineering      | PASS   |   ... | ...      |
| Distinctiveness  | PASS   |   ... | ...      |
| Experience Layer | PASS   |   ... | ...      |
| Apple Judge      | PASS   |   ... | ...      |
| Awwwards Judge   | PASS   |   ... | ...      |
| Storytelling     | PASS   |   ... | ...      |

Each row's evidence names its basis (OBSERVED / SOURCE-DERIVED /
SUPPLIED). A row that would need NOT VERIFIED is not PASS — it is
`BLOCKED`, listed below. Design, Distinctiveness, Apple Judge and
Awwwards Judge rows cite the dispatched agents' reports; a SELF-REVIEW
score in any of them is a reporting error.

## Blocking Issues

List every unresolved blocking issue.

If none:

> None.

## High Priority Issues

List unresolved HIGH issues.

## Measurements

Report actual:

* LCP
* INP
* CLS
* bundle size
* other relevant metrics

Do not invent measurements.

## Design Review

Report all ten category scores.

## Award Review

If applicable, report:

* genre comparison
* originality
* wow moment
* product specificity
* interaction quality
* mobile quality
* apple-judge's reduction findings
* any judge conflict and how §27 resolved it

## Storytelling Review

`N/A` if not applicable. Otherwise report: the Scroll Storyboard's
narrative purpose, Scroll Frame Test result, Boredom Test result, and
Narrative Craft finding (motion carrying the narrative vs. compensating
for a missing Narrative Payload) — see §23. For a pre-rendered camera
chain, also report per-join seam verification (both directions) and the
reduced-motion/still-layer result.

## Final Recommendation

One of:

### RELEASE

All applicable blocking gates passed.

### RELEASE WITH ACCEPTED RISKS

Only if explicitly authorized and no non-negotiable gate is failing.

### BLOCKED

One or more blocking gates failed.

---

# NON-NEGOTIABLE RULE

The purpose of this checklist is not to make every project perfect.

The purpose is to prevent the system from declaring something finished
because it is merely:

> beautiful, functional, or technically correct.

The standard is:

> Product-correct + intentional + accessible + performant +
> maintainable + distinctive + genuinely useful.

For award-oriented surfaces:

> Add memorable craft without sacrificing any of the above.

```text
REQUIREMENTS
    ↓
DESIGN SYSTEM
    ↓
IMPLEMENTATION
    ↓
BROWSER VERIFICATION
    ↓
ACCESSIBILITY
    ↓
PERFORMANCE
    ↓
DESIGN REVIEW
    ↓
APPLE JUDGE ──────┐
    ↓              │
AWWWARDS JUDGE ────┤
    ↓              │
RECONCILIATION ←───┘
    ↓
FIX
    ↓
BROWSER VERIFICATION
    ↓
RE-REVIEW
    ↓
FINAL LAUNCH CHECKLIST
    ↓
DONE
```

If a blocking gate fails, the workflow continues at FIX — it does not
stop, and it does not convert the failure into a warning to finish
faster.
