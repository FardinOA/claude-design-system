# Design Reference Index

The accumulating output of `39-website-case-study`'s deep, single-
reference studies (as distinct from `patterns/`, which holds the
individual reusable patterns *extracted* from these studies — see
`patterns/README.md`). Each subdirectory here is one reference:

- `reference.md` — provenance + Observation Capability Check
- `analysis.md` — the full case study (see `39-website-case-study` §7
  for why this stays as one document per reference rather than being
  fragmented across separate top-level directories)
- `card.md` — the compact retrieval unit: YAML front-matter (the sole
  input to `validators/inspiration-index.sh`) plus a one-screen prose
  summary that points back at `analysis.md`

The `card.md` front-matter carries the controlled taxonomy tags and the
eight per-dimension preference fields (`dim_*`); for the bundled seed
these are all `neutral` (no per-user preference). Sources ingested via
`/inspiration-add` add `observations.md` / `implications.md` /
`preferences.md` / `screenshots/` as well — these seed studies predate
that split and keep everything in `analysis.md`, which the card points
back to.

Before starting a new study, check here first — a close match to an
already-studied reference gets cross-referenced rather than
re-researched from zero, per `39-website-case-study` Decision Tree 6.4.

This directory is the **bundled seed tier** of the inspiration library
(`/inspiration-add`, `/inspiration-search`,
`docs/inspiration-library-architecture.md`); `_index/` holds the
controlled tag taxonomy and, once built, the query index. The two other
tiers a search merges in — the persistent user library at
`~/.claude/sudo-designer/inspiration/` and an optional per-project
`inspiration/` — are not in this repo, and the merged built index lives
in the user tier. This prose index (the sections below) stays
hand-maintained for humans; `_index/` is what retrieval actually
queries.

---

## Huly

**Directory:** `huly/`
**Category:** B2B SaaS / productivity / project management /
collaboration / developer tooling / open-source software
**Studied:** 2026-08-08

**Best references for:**
- multi-capability consolidation-SaaS positioning (naming named
  competitors credibly)
- mapping a breadth claim to falsifiable, per-area proof sections
- honest roadmap/TBD labeling on a pricing page
- a claim-tied tactile interaction (spatial/drag), not decorative
  motion
- a live-product CTA in place of a gated demo

**Use when building:** project-management SaaS, productivity SaaS,
collaboration SaaS, developer-facing SaaS, all-in-one/consolidation
SaaS, open-source-first products deciding their pricing/positioning
register.

**Do NOT use as:** a generic landing-page template; a default dark-
theme reference (dark-theme-primary is a category convention here, not
a differentiator — see `huly/analysis.md` §22); a default pricing-
tier-naming reference (the gaming-loot-rarity names are a False
Friend — see `huly/analysis.md` §27, requires an already-informal
brand register); a default competitor-naming reference (requires
audience recognition + a credible claim, not a general positioning
technique); a validated "no social proof needed" reference (the
absence of customer logos/testimonials on Huly's own site is flagged
as an unresolved weakness, not a pattern to copy — see
`huly/analysis.md` §38).

Full study: `huly/analysis.md`. Extracted patterns: `patterns/hero/
named-competitor-substitution-framing.md`, `patterns/layout/
competitor-mapped-capability-sections.md`, `patterns/pricing/
honest-roadmap-labeling.md`, `patterns/motion/
claim-tied-tactile-interaction.md`, `patterns/conversion/
live-product-cta.md`.

---

## Frosty Delight (ice-cream D2C landing page)

**Directory:** `frosty-delight-icecream-landing/`
**Category:** D2C food / e-commerce landing page
**Studied:** 2026-08-08

**Best references for:** a consistent, disciplined playful-illustrated
visual system (organic blob fields, per-product saturated color
coding, a layered trust cluster bound spatially to the product photo
rather than a disconnected logo strip); an organic background shape
bridging two adjacent sections into one continuous field.

**Use when building:** D2C/consumer food or snackable-product landing
pages needing a warm, playful, indulgent register.

**Do NOT use as:** an information-architecture reference — the
underlying page structure (nav, section sequence, promo banner,
footer) is flagged in the study as a generic e-commerce template
underneath the illustrated skin, not something to learn IA from.

Full study: `frosty-delight-icecream-landing/analysis.md`.

---

## Aceternity "Schedule Marketing Template"

**Directory:** `aceternity-schedule-marketing-template/`
**Category:** dev tooling / UI component-and-template marketplace
(primary); simulated content layer — B2B SaaS / scheduling & booking
software
**Studied:** 2026-08-08

**Important:** this is a purchasable UI **template**, reskinned with
fictional placeholder branding ("Shape AI") — not a real company. Its
value to this library is component/layout-level and process-level
(reskin hygiene), not real-product positioning or trust strategy — see
`aceternity-schedule-marketing-template/reference.md`'s framing note
before treating anything in this study as evidence about a real
scheduling-SaaS product.

**Best references for:**
- a component-showcase bento grid (varied widget cards demonstrating
  visual/component range, for template/portfolio marketing)
- a lightweight, mock-data hero widget as an interim product-preview
  technique (with an explicit sunset condition — replace with
  `huly/`'s live-product-CTA pattern once a real UI exists)
- a concrete, real example of unaudited template-reskin metadata/copy
  leftovers (title, meta description, FAQ, footer nav) — a cautionary
  process reference
- the template's own placeholder copy functioning, unusually, as a
  self-naming index of common SaaS-marketing anti-patterns (decoy
  pricing, hollow testimonials, padded stats) — useful for what to
  avoid, in the vendor's own words

**Use when building:** a component library, design template, or
portfolio/showcase site; or as a reskin-hygiene checklist reference
when adapting any third-party template for a real launch.

**Do NOT use as:** a real-product positioning, trust-strategy, or
copy-voice reference — there is no real business behind "Shape AI";
the self-aware comedic copy, the hollow trust-logo strip, the
unsourced stats, and the admitted decoy pricing are all explicitly
flagged as things to avoid on a real product, not to emulate (see
`aceternity-schedule-marketing-template/analysis.md` §28, §37).

Full study: `aceternity-schedule-marketing-template/analysis.md`.
Extracted patterns: `patterns/layout/component-showcase-bento-grid.md`,
`patterns/hero/widget-style-product-preview.md`.

---

## Aceternity "Proactiv Marketing Template"

**Directory:** `aceternity-proactiv-marketing-template/`
**Category:** dev tooling / UI component-and-template marketplace
(primary); simulated content layer — B2B SaaS / marketing automation,
social-media management
**Studied:** 2026-08-08

**Important:** another purchasable UI **template**, reskinned with
fictional placeholder branding ("Proactiv") — not a real company. Its
metadata (title/meta description) *is* properly customized, unlike the
Schedule Marketing Template study — a useful contrast case. Its main
value to this library is as a **content-QA cautionary reference**: a
competently executed dark, glassy visual system paired with several
concrete, checkable content errors (a repeated product-name typo
across every FAQ question, two internally inconsistent unsourced user-
count stats, an image `alt` attribute mismatched to what it actually
shows, an off-vertical HIPAA compliance claim) — see
`aceternity-proactiv-marketing-template/reference.md`'s framing note.

**Best references for:**
- a glassy inset-highlight dark-card shadow treatment (a reusable
  "premium" dark-surface recipe)
- a concrete content-QA checklist derived directly from this
  template's own gaps: cross-page stat consistency, product-name
  accuracy in generated/bulk content, alt-text accuracy after an asset
  swap, and compliance-claim vertical-applicability
- a second, independent (unadmitted, more realistic) instance of the
  hollow/synthetic-testimonial anti-pattern first found in the
  Schedule Marketing Template study — see
  `aceternity-proactiv-marketing-template/analysis.md` §30 for the
  cross-study connection

**Use when building:** a dark-themed, premium-register B2B SaaS
product (for the shadow technique); or run through this study's
content-QA checklist as part of any launch's pre-ship review,
regardless of category.

**Do NOT use as:** a real-product positioning, trust-strategy, or
proof-content reference — the testimonials, stats, and compliance
claims are all flagged as unverified/inconsistent, not validated copy
to reuse (see
`aceternity-proactiv-marketing-template/analysis.md` §28, §37).

Full study: `aceternity-proactiv-marketing-template/analysis.md`.
Extracted patterns: `patterns/layout/
glassy-inset-highlight-dark-card.md`.

---

## Aceternity "Startup Landing Page Template"

**Directory:** `aceternity-startup-landing-page-template/`
**Category:** dev tooling / UI component-and-template marketplace
(primary); simulated content layer — dev tooling / hosting &
deployment infrastructure
**Studied:** 2026-08-08

**Important:** the third Aceternity template studied here — same
template-not-real-product framing as the other two. This one directly
confirms (word-for-word) that the Schedule Marketing Template study's
leftover metadata came from this exact template, and — combined with
an identical "27,000+" placeholder stat also found in the Proactiv
study — establishes, at three data points, that this vendor reuses
literal placeholder content (not just structural boilerplate) across
its template family. See `aceternity-startup-landing-page-template/
analysis.md` §30 for the full synthesis, and a recommendation (not yet
actioned) to promote "unaudited templated/bulk content" as a new
`references/anti-patterns.md` entry.

**Best references for:**
- a rotated (diagonal) grid hero background built from a parametric,
  CSS-custom-property-driven dashed/faded line technique, with small
  traveling gradient-spark accents — reconstructed in unusual depth
  (this session confirmed, via the compiled stylesheet, that the
  accent motion is very likely JS-driven rather than CSS-driven)
- a literal CLI-command visual as a category-honest proof device for
  genuinely CLI-driven developer products
- a method for confirming an animation's CSS-vs-JS mechanism without a
  renderer (checking the compiled stylesheet directly for
  `@keyframes`)

**Use when building:** a technical/developer-facing hero needing a
distinctive-but-legible background treatment (feeds directly into
`45-art-director`'s Background Decision Stack, §3, as a concrete,
sourced implementation of its existing "a beam" motion-element option)
— never for content-dense sections or non-technical registers.

**Do NOT use as:** a real-product positioning or copy-voice reference
— the specific pricing numbers, the meme-literate copy voice, and the
exact rotation/color values are all explicitly flagged as not-for-
reuse (see `aceternity-startup-landing-page-template/analysis.md`
§37).

Full study: `aceternity-startup-landing-page-template/analysis.md`.
Extracted patterns: `patterns/backgrounds/
rotated-grid-traveling-beam.md`.

---

## Aceternity "Nodus Agent Template" (branded "Notus")

**Directory:** `aceternity-notus-agent-template/`
**Category:** dev tooling / UI component-and-template marketplace,
Pro tier (primary); simulated content layer — AI/developer tooling,
agentic workflow orchestration
**Studied:** 2026-08-08

**Important:** the fourth Aceternity template studied here, and the
first at the vendor's Pro tier. The marketplace listing calls it
"Nodus"; the live deployment brands the product "Notus" — itself the
first finding of this study. Directly answers a specific question
this study was commissioned to check: **does this template reuse the
Startup Landing Page Template's rotated-grid-plus-beam hero
background? No** — this hero has no grid/beam/particle layer at all;
this template's background/motion craft goes into three different,
purpose-matched techniques instead (a canvas-rendered pixelated
texture, a likely-Framer-Motion-driven text shimmer, and CSS-keyframe-
confirmed orbiting icons) — see `aceternity-notus-agent-template/
analysis.md` §13/§16 for the full comparison. This study also pushes
this vendor's shared-placeholder-content finding to a fourth
independent data point (the "69,420" placeholder number recurs here
verbatim; a running "Fight Club" in-joke connects directly to the
Proactiv study's "Tyler Durden" placeholder name) and surfaces this
library's most consequential content-QA finding yet across any
Aceternity study — an implied Gartner (the real analyst firm)
endorsement with no basis, and a testimonial attributed to
"Aceternity" (the vendor) rather than the simulated product.

**Best references for:**
- a low-opacity, canvas-rendered pixelated texture (`image-rendering:
  pixelated`) as a Reveal-layer background for a multi-step "how it
  works" explainer, paired with an auto-advance progress-bar
- direct, source-level confirmation that different animated effects on
  one page can and should use different underlying mechanisms (CSS
  keyframes confirmed for one effect, JS/Framer Motion inferred with
  unusually high confidence for another, via a component literally
  named `MotionComponent`)
- independent confirmation that `45-art-director`'s Background
  Decision Stack layers are genuinely separable choices — this
  template invests in the Reveal layer where the Startup template
  invested in the Motion-element layer

**Use when building:** any product needing a multi-step process
explainer (feeds directly into `45-art-director`'s Background
Decision Stack, §3, as a concrete implementation of its existing
Reveal-layer option) — never for a section whose actual job is proving
product legitimacy, where a real screenshot or `patterns/hero/
widget-style-product-preview.md` does more credibility work.

**Do NOT use as:** a trust-signal reference — the implied Gartner
endorsement and the misattributed testimonial are both explicitly
flagged as anti-patterns, not techniques to emulate (see
`aceternity-notus-agent-template/analysis.md` §28); nor as a copy-
voice or branding reference (the Fight Club injokes, the specific
pricing numbers).

Full study: `aceternity-notus-agent-template/analysis.md`. Extracted
patterns: `patterns/backgrounds/pixelated-canvas-reveal.md`.

---

## Aceternity "Productized Agency Template"

**Directory:** `aceternity-productized-agency-template/`
**Category:** dev tooling / template marketplace (as sold); design-
and-development agency services (as content — see the framing note
below)
**Studied:** 2026-08-08

**Important — this study differs from this library's other four
Aceternity studies:** its content (a first-person founder bio from
"Manu," Aceternity's real founder; a real footer company name and
contact email; testimonials naming Cal.com, Google, Raycast,
Microsoft, and Adobe) is strong evidence this is Aceternity's own real
agency-services page, not a fictional demo product — the first such
case in this library. See `aceternity-productized-agency-template/
reference.md` and `analysis.md` §3 for the full reasoning and the
caveats this session's static-source evidence can't resolve
(individual testimonial authenticity specifically).

**Best references for:**
- a layered, additively-blended SVG "glow" hero background (three
  overlapping shapes at independently-tuned Gaussian-blur radii,
  composited with `mix-blend-mode: plus-lighter`, warm orange/yellow/
  amber) — a third, distinct Aceternity hero-background technique,
  directly compared in `analysis.md` §13 against the Startup Landing
  Page Template's rotated grid and the Nodus/Notus Agent Template's
  pixelated canvas / no-hero-layer approach
- an "Us vs. Them" comparison table for services/agency
  differentiation against generic incumbent behavior, distinct from
  Huly's named-competitor mapping
- this library's clearest single content-bleed finding yet: verbatim
  FAQ questions leaked from the unrelated Nodus/Notus Agent Template

**Use when building:** a creative/design agency, consultancy, or
premium consumer product needing a warm, organic hero atmosphere
(feeds directly into `45-art-director`'s Background Decision Stack,
§3, as a third concrete Motion-element implementation, this time of
its "an ambient gradient blob" option); or any services business
wanting an honest, non-named-competitor differentiation table.

**Do NOT use as:** a source for the specific SVG color values, case-
study content, founder biography, or comparison-table wording — all
explicitly flagged as not-for-reuse (see `aceternity-productized-
agency-template/analysis.md` §37); nor as evidence that Aceternity
templates are generally fictional — this one is the exception.

Full study: `aceternity-productized-agency-template/analysis.md`.
Extracted patterns: `patterns/backgrounds/
layered-additive-blend-glow.md`, `patterns/conversion/
us-vs-them-comparison-table.md`.

---

## Lusion

**Directory:** `lusion/`
**Category:** creative/digital agency, 3D & WebGL specialization
(portfolio/showcase, awards-circuit register)
**Studied:** 2026-08-08

**Important:** the most capability-constrained study in this library.
Lusion is a real, WebGL/Three.js-driven creative studio site (confirmed
directly via compiled shader code in its JS bundle) — meaning most of
what makes it distinctive (the 3D scenes, scroll-driven choreography,
any WebGL-rendered button effects) is rendered at runtime inside a
`<canvas>` and could not be observed with this session's tools. See
`lusion/reference.md` and `analysis.md` §13/§16 for exactly what could
and couldn't be confirmed — technology stack: high confidence; visual/
behavioral execution: almost entirely `Unknown`, reported honestly
rather than guessed at.

**Best references for:**
- a persistent, full-page WebGL canvas architecture (one canvas for
  the whole site, not per-section) for products needing 3D content
  continuity across scroll/navigation
- background-color section alternation (black/white) as a robust,
  content-independent narrative "chapter" signal
- a scoped custom-cursor swap for a specific interactive context
  (video-overlay dismissal), rather than a site-wide cursor replacement
- a rare, well-evidenced example of a category (portfolio-as-proof)
  where minimizing conventional trust signals is the *right* call —
  contrast directly with this library's SaaS studies, where the same
  omission was flagged as a weakness

**Use when building:** a creative/3D-forward studio or portfolio site
(for the canvas architecture); any narrative/storytelling page needing
a clear chapter-signal device (for the background alternation,
independent of whether WebGL is involved at all).

**Do NOT use as:** evidence of what Lusion's actual 3D scenes or
animations look like — none of that was observed, and `analysis.md`
is explicit throughout about the difference between confirming a
technology and confirming its behavior; nor as a trust-signal-
minimization reference for SaaS or regulated products, where the same
omission is a liability, not a strength (see `lusion/analysis.md` §27
False Friend).

Full study: `lusion/analysis.md`. Extracted patterns: `patterns/
backgrounds/persistent-full-page-canvas.md`, `patterns/storytelling/
background-color-section-alternation.md`, `patterns/motion/
custom-cursor-contextual-swap.md`.

---

## MANA Yerba Maté

**Directory:** `mana-yerba-mate/`
**Category:** D2C functional/energy beverage, e-commerce (Shopify);
storytelling-driven brand site
**Studied:** 2026-08-08

**Important:** a direct counterpoint to the Lusion study — this site's
scroll-storytelling and micro-interaction layer is confirmed built on
a standard, fingerprint-able stack (GSAP + ScrollTrigger + Lenis, all
found directly in the compiled JS), making it meaningfully more
reconstructible from static source than Lusion's WebGL/shader
approach. The richest Motion Intelligence reconstruction in this
library to date. See `mana-yerba-mate/reference.md` and `analysis.md`
§13/§16 for the full detail, including a confirmed horizontal-scroll
"steps" sequence and a bespoke per-card SVG-mask hover-reveal system.

**Best references for:**
- a bounded horizontal-scroll "steps" narrative interlude within an
  otherwise vertically-scrolling page (GSAP ScrollTrigger horizontal-
  pin technique, STRONG INFERENCE from confirmed library presence +
  matching CSS structure)
- a bespoke, per-card SVG clip-path mask hover reveal (a uniquely-
  shaped mask per product, not one shape reused) paired with an
  overshoot-eased (`cubic-bezier(.65,0,.09,1.38)`) dual-CTA reveal —
  exactly the "card hover" technique this study was asked to check
- a calibrated overshoot-bounce button micro-interaction (two
  confirmed intensity variants via distinct CSS keyframes)
- a footer mini-game Easter egg, with a confirmed separate mobile
  trigger alongside the keyboard-dependent desktop one

**Use when building:** a D2C/consumer brand wanting warm, craft-
conscious scroll storytelling; a small curated product catalog needing
distinctive card-hover treatment; any product wanting a validated,
reconstructible example of a GSAP/ScrollTrigger/Lenis scroll-
storytelling stack.

**Do NOT use as:** a source for this brand's specific copy voice,
color values, SVG mask shapes, or footer-game mechanics — all
explicitly flagged as not-for-reuse; nor should the bespoke-per-card-
mask technique be applied to a large e-commerce catalog (see
`mana-yerba-mate/analysis.md` §27 False Friend — it doesn't scale
past a small, curated catalog).

Full study: `mana-yerba-mate/analysis.md`. Extracted patterns:
`patterns/storytelling/horizontal-scroll-steps-sequence.md`,
`patterns/hero/bespoke-card-svg-mask-hover-reveal.md`, `patterns/
buttons/overshoot-bounce-microinteraction.md`, `patterns/footer/
footer-delight-easter-egg.md`.

---

## Noomo "The Future of Extended Reality"

**Directory:** `noomo-xr/`
**Category:** creative-agency showcase, editorial scroll-narrative
microsite (XR/immersive-tech thought-leadership content)
**Studied:** 2026-08-08

**Important:** a real agency showcase piece (Noomo), not a client
product or template. This study benefited from an unusually strong
evidence source — Webflow's native Interactions system exposes every
animated element's exact pre-animation state as fallback CSS, and
several bespoke, non-minified inline scripts were readable directly —
producing one of the richest Motion Intelligence reconstructions in
this library despite no confirmed third-party scroll-animation
library. See `noomo-xr/reference.md` and `analysis.md` §13/§16.

**Best references for:**
- a numbered-sequence narrative device (scroll stages explicitly
  labeled `2sec` through `10sec`, directly mirroring the piece's own
  subject matter — time, immediacy, presence) — a stronger, more
  literal alternative to MANA Yerba Maté's horizontal-scroll-steps
  device for the same general narrative need
- a bespoke, hand-written JavaScript technique for keeping a CSS mask
  synced to a separate, independently-moving/resizing reference
  element's live bounding box (no animation library required)
- a short, deliberately-scoped forced intro scroll lock, with its
  real tradeoff (visitor-control friction vs. guaranteed intro
  exposure) named explicitly
- a third independent confirmation (after Lusion and, more loosely,
  this library's other portfolio-adjacent studies) that a well-
  evidenced Webflow IX2 fallback-CSS block can substitute for
  component metadata as a static-analysis evidence source

**Use when building:** a creative-agency showcase or editorial scroll-
narrative (for the numbered-sequence device); any product needing a
reveal effect that tracks a moving/resizing element (for the mask-sync
technique); a single-visit portfolio/campaign page considering a
brief intro scroll lock.

**Do NOT use as:** a source for this piece's specific vignette copy,
typeface choices, or the mask/reveal's exact visual content (never
observed); nor should the forced-scroll-lock technique be applied to
a frequently-revisited product (see `noomo-xr/analysis.md` §27 False
Friend).

Full study: `noomo-xr/analysis.md`. Extracted patterns: `patterns/
storytelling/numbered-sequence-narrative-device.md`, `patterns/motion/
live-synced-css-mask-bounding-box.md`, `patterns/motion/
forced-intro-scroll-lock.md`.

---

## Pioneer "Corn Revolution" (built by Resn)

**Directory:** `pioneer-corn-revolution/`
**Category:** agricultural biotechnology / seed science brand
campaign (built by Resn, a real WebGL production studio)
**Studied:** 2026-08-08

**Important:** the most capability-constrained study in this
library's entire research so far — this site has **no non-WebGL
fallback content at all** (contrast directly with the Lusion study,
which degrades to a full DOM site). The initial HTML is ~15KB with
zero page content; everything was reconstructed from string literals
and code patterns inside the compiled JS bundle. See
`pioneer-corn-revolution/reference.md` for the full methodology and
`analysis.md` §13 for the specific, direct answer this study reached
on the requested "text hover effect" question: not confirmed as CSS
(only 2 unrelated `:hover` rules exist in the whole bundle), but
strong code evidence (`Raycast` + `setColor`) points to a WebGL/
JavaScript-driven mechanism instead — a real, honest technical answer,
not a visual recipe.

**Best references for:**
- a process-demonstration narrative arc — structuring a marketing
  narrative around a product's actual real-world multi-stage process
  (genetic screening → refinement → field testing), reconstructed
  from UI-copy strings recovered directly from the JS bundle
- a personalized condition/scenario proof selector (choose a relevant
  scenario, see real sourced data for it) as a stronger alternative to
  one aggregate performance claim
- a direct, informative architectural contrast against the Lusion
  study: a hard WebGL gate with zero fallback vs. Lusion's full-DOM-
  with-WebGL-enhancement approach — worth reading together when
  deciding how to build any WebGL-forward experience

**Use when building:** a science/process-driven B2B product needing a
credible, interactive proof strategy; any team weighing a hard-
technology-gate architectural decision (read alongside the Lusion
study's opposite choice before deciding).

**Do NOT use as:** a source for this campaign's specific statistics,
color values, or any assumed (never observed) visual/animation
behavior; nor as validation that a hard WebGL gate with no fallback is
a safe default — see `pioneer-corn-revolution/analysis.md` §27 False
Friend and §18/§22's accessibility-risk discussion.

Full study: `pioneer-corn-revolution/analysis.md`. Extracted patterns:
`patterns/storytelling/process-demonstration-narrative-arc.md`,
`patterns/conversion/personalized-scenario-proof-selector.md`.

---

## Nicolai's Template Club

**Directory:** `nicolai-palmkvist-template-club/`
**Category:** creator/design-tool commerce (Elementor template
marketplace)
**Studied:** 2026-08-08

**Important:** the domain currently hosts a template-selling business
(50+ Elementor templates), not a minimal personal portfolio — flagged
explicitly in case an earlier version of the site was the reference in
mind. This study was scoped specifically to color, typography, and
background/foreground color ratio, per request, and benefited from an
unusually direct evidence source: Elementor (the WordPress page
builder) compiles each page's exact colors and fonts into dedicated,
inspectable CSS files, which this session fetched in full (all six
referenced on the homepage) and quantitatively analyzed.

**Best references for:**
- a small, systematic color palette (a blue family + a green family)
  reused consistently across text, border, and — less often —
  background roles at a 50+-item catalog scale, rather than one-off
  colors per item
- a precise, quantitative answer to "background vs. foreground color
  ratio": text-color CSS rules outnumber background-color rules
  roughly 4:1, and — the more interesting nuance — white text is the
  single most common text color despite the page's dominant canvas
  being light, because many small saturated micro-surfaces (buttons,
  badges, cards) each pair a colored background with white text
  against that light macro-canvas
- a real, documented case of a page-builder's "official" global design
  tokens (colors and fonts) being left at factory defaults while a
  separate, real custom system does the actual work — a concrete
  design-token-hygiene anti-pattern worth checking for in any
  page-builder-based audit
- a restrained, DM-Sans-dominant, medium/semibold-weight type system
  topping out at 44px — a deliberately non-maximalist scale

**Use when building:** any large, visually-varied product catalog
needing color-system coherence at scale; any page-builder-based site
being audited for design-token hygiene.

**Do NOT use as:** a source for this business's specific hex values,
typeface choices, or catalog content/copy — all explicitly flagged as
not-for-reuse; nor should the "leave default tokens unused" pattern be
read as a harmless shortcut — see
`nicolai-palmkvist-template-club/analysis.md` §27/§28.

Full study: `nicolai-palmkvist-template-club/analysis.md`. Extracted
patterns: `patterns/layout/small-systematic-catalog-palette.md`.

---

## Nicolai Palmkvist's Portfolio (Live Demo)

**Directory:** `nicolai-palmkvist-portfolio/`
**Category:** personal/professional design-and-development portfolio
(dual-purposed as the Template Club's own "Portfolio" template demo)
**Studied:** 2026-08-08

**Important:** this is a companion study to `nicolai-palmkvist-
template-club/` — same designer, confirmed *identical* underlying
Elementor Kit (the same design-token source file), studied specifically
to compare against the marketplace homepage's color/typography system.
This resolves the ambiguity flagged in that sibling study: this page,
not the marketplace homepage, is the personal-portfolio-register
reference most likely intended if an earlier version of the site was
in mind.

**Best references for:**
- a direct, quantitatively-confirmed **register-matching** finding:
  the same brand's core values (DM Sans, a specific blue `#2F7FFE`, a
  warm-peach accent `#FFBC7D`) reused across both pages, while scale,
  weight, and light/dark canvas balance shift deliberately — large
  (up to 84px), regular-weight, near-evenly-split light/dark here vs.
  restrained (max 44px), medium/semibold, light-canvas-dominant on the
  sibling marketplace page
- an opacity-graded monochrome text hierarchy (white at ~6 distinct
  opacity levels building primary → secondary → muted → ghost text
  roles) — a genuinely distinct technique from the sibling study's
  separate-named-hex-values approach
- a worked example of comparing two pages sharing *confirmed identical*
  design tokens as an analytical method, isolating deliberate register
  choices with unusual confidence

**Use when building:** a personal/professional portfolio needing a
dark-capable, expressive type system; any multi-product brand deciding
how much visual consistency vs. per-context adaptation to apply across
its pages (read alongside the sibling Template Club study for the
direct comparison).

**Do NOT use as:** a source for this designer's specific hex values,
exact type scale, or project case-study content; personal/contact
information encountered during research is deliberately not reproduced
anywhere in this study.

Full study: `nicolai-palmkvist-portfolio/analysis.md`. Extracted
patterns: `patterns/layout/opacity-graded-monochrome-text-hierarchy.md`.

---

# Batch: 14 independent designer / studio / service sites (2026-09-08)

Added in one `/inspiration-add` run from 14 supplied URLs. Unlike the
studies above, these use the `/inspiration-add` file split —
`source.md` (provenance + Observation Capability Check),
`observations.md` (eight dimensions, each finding carrying Evidence /
Evidence type / Confidence), `implications.md` (Level 3 transferable
principles with boundaries) and `card.md` (the retrieval unit). None was
run with `--deep`, so none has an `analysis.md`.

**Observation limits that apply to the whole batch.** Every study is
source-derived: HTML plus, where externally linked, the compiled
stylesheets, fetched with `curl`. **No site was rendered, screenshotted,
scrolled, hovered, clicked or measured.** Every claim about motion,
interaction, responsive behaviour or performance is therefore either
absent or explicitly marked `Unknown`. Three method cautions came out of
the batch and are recorded in the individual cards:

- **Site-builder output distorts frequency counts.** `rgb(0, 153, 255)`
  appears 805 times on `lakshya-sangwani-portfolio` and 195 times on
  `uiflip-studio` — it is Framer's own default `#09f`, not a design
  decision. Identify the builder before reading a palette off compiled
  CSS.
- **Framer emits one DOM subtree per breakpoint variant.** Headings and
  body copy appear two to four times in source. Text counts are variant
  counts, and the duplication is itself a defect
  (`references/anti-patterns.md` § Build & Emitted Markup).
- **Webflow's stylesheet is external.** On `quick14-studio` and
  `nawaz-shaikh-portfolio` the visual system was not retrievable, so
  those two entries are scoped to copy, IA and emitted markup only.

Two of the fourteen are kept primarily as **category-default records**
rather than as directions — `taste-skill-landing` and `fangs-vfx-studio`
each land on clusters `CLAUDE.md` §4 names, and are useful to
`63-design-territories` §5.3's Category Default Analysis for exactly that
reason.

## Blake Cyze — Product Engineer portfolio

**Directory:** `blake-cyze-portfolio/`
**Category:** personal site / portfolio / developer tools
**Studied:** 2026-09-08

**Best references for:**
- sorting and filtering a rendered collection with no client-side layout
  runtime (`--order-newest` / `--order-oldest` per item, consumed by CSS
  `order`)
- per-item aspect ratio (`--card-aspect`, eight values in one grid) as a
  signal that a collection is heterogeneous
- entrance stagger as per-item data (`--entrance-delay` in 20–40ms steps)
- naming theme roles after a world metaphor (`--c-horizon`,
  `--c-night-ground`, `--sky-bleed-*`) rather than after lightness
- OKLCH authored end to end, with a hand-built ~20-step single-hue ramp
  shipped as literal values
- reduced motion as **substitution** (`reduced-fade-in` /
  `reduced-fade-out` keyframes) rather than removal
- gating hover motion on input capability (`(hover:hover)`,
  `(pointer:fine)`, `(pointer:coarse)`) separately from viewport width

**Use when building:** catalogues, archives, changelogs, documentation
indexes, portfolios — anything needing sort/filter over a large static
collection; also any design system deciding how to name theme roles or
write a reduced-motion policy.

**Do NOT use as:** a conversion reference (there is no CTA anatomy on the
page at all); a source of specific colour values (the OKLCH ramp is tuned
to this site's sky metaphor and transfers as a method only); evidence of
how the motion, grain or the four direction-aware view-transition wipes
actually look — none was observed.

Card: `blake-cyze-portfolio/card.md`. Extracted patterns:
`patterns/layout/custom-property-sort-order.md`,
`patterns/layout/per-item-aspect-ratio-index.md`,
`patterns/motion/custom-property-entrance-stagger.md`,
`patterns/motion/reduced-motion-decision-model.md`.

## Christopher Cherupil — Creative Developer portfolio

**Directory:** `christopher-cherupil-portfolio/`
**Category:** personal site / portfolio / creative software
**Studied:** 2026-09-08

**Best references for:**
- **the immersive reference of this batch** — nine claim-named sections
  (`pixel-perfect`, `animation`, `interactive`, `accessible`,
  `dimensions`), each containing the artefact that proves its claim
- the still layer as a deliverable: six authored PNG fallbacks per
  animated section (3 breakpoints × 2 DPR), `<noscript>`-wrapped where
  lazy-loaded
- per-beat rendering medium selection — `getContext("2d")` ×4 and
  `getContext("webgl")` ×1 across eight canvases, a production instance
  of `58-webgl-3d` §6.1's Medium Ladder
- a scroll spine that is one continuous sentence across nine beats,
  per-word wrapped
- accessibility built into an immersive layer from the markup outward
  (`aria-hidden` on all eight canvases, a `tabindex="-1"` skip target,
  reduced motion handled globally *and* at `max-width:799px`)
- scroll choreography offsets declared in markup (`data-focus`)

**Use when building:** creative-developer, studio or creative-software
portfolios where the medium is the proof; any immersive or scroll-driven
build deciding what its still / reduced-motion / no-JS layer must
contain; any Level 3–5 build choosing technology per beat.

**Do NOT use as:** a source for what the animations look like (no canvas
was observed drawing, and whether `interactive-game` is playable is
`Unknown`); a colour-token reference (there are none — 45KB of CSS
contains four custom properties, none of them a colour); a structure for
products whose claims cannot be performed in a browser.

Card: `christopher-cherupil-portfolio/card.md`. Extracted patterns:
`patterns/storytelling/claim-named-section-demonstration.md`,
`patterns/storytelling/single-sentence-scroll-spine.md`,
`patterns/backgrounds/authored-still-layer-per-canvas.md`,
`patterns/motion/per-beat-rendering-medium.md`.

## Sreenidhi — Designer portfolio

**Directory:** `sreenidhi-designer-portfolio/`
**Category:** personal site / portfolio / design tools
**Studied:** 2026-09-08

**Best references for:**
- the most disciplined token-naming scheme in this library: every colour
  token named for an optical material — `chrome-*` (ink/edge/contour/
  deep/rim/shadow), `glass-*` (clear/sky, each with `-strong`),
  `bloom-*` (soft/mid/deep), `line-*` (bright/edge)
- colours stored as bare RGB triplets with the solid derived and every
  translucent form composed at the point of use
- alpha promoted to its own token where it is a design decision
  (`rgba(255,255,255,var(--chrome-rim, .4))`)
- three type families with strictly enforced role separation — serif on
  every `--display-*`, sans on intro/UI, mono on exactly eight small
  chrome selectors
- reduced motion decided **per effect** in separate blocks, plus an
  explicit `scroll-behavior:auto` reset for the Lenis hijack
- `Work` / `Craft` / `Play` as three equal registers, with experiments
  labelled by technique

**Use when building:** any design system deciding how to name colour
tokens or store colours needing many opacities; two- or three-family type
systems needing enforced roles; a per-effect reduced-motion policy;
portfolio IA that must give unpaid experiments real evidential weight.

**Do NOT use as:** a palette source (one blue-navy hue band, tuned to
this site); a typeface decision to copy — **the display face ships as a
trial file** (`merakitrial-regular.otf`), a licensing exposure and a
performance cost; a radius scale (`3/4/6/8/10/29/36px` is
component-measured and unteachable); a source for the arrow-glyph and
small-mono chrome, which are `CLAUDE.md` §4 Cluster 8 tells and are
flagged as such in the study.

Card: `sreenidhi-designer-portfolio/card.md`. Extracted patterns:
`patterns/tokens/material-named-color-vocabulary.md`,
`patterns/tokens/rgb-triplet-alpha-composition.md`,
`patterns/motion/reduced-motion-decision-model.md`.

## Parth Sharma — developer / freelancer / founder portfolio

**Directory:** `parth-sharma-portfolio/`
**Category:** personal site / portfolio / developer tools
**Studied:** 2026-09-08

**Best references for:**
- the most complete two-theme authoring discipline in this library —
  every colour, **shadow strength**, cursor asset, icon file and even the
  *existence* of an effect declared as a light/dark pair
- an accent ramp that changes hue between themes (`--chili-400/500`),
  matched to the ground rather than held constant
- effects tokenised as `none` in one theme (`--skill-text-shadow`,
  `--skill-flower-overlay`) so the absence is a recorded decision
- the "guardrail": page margin as a designed, bordered, patterned rail
  (`clamp(36px, 4.4vw, 72px)` with a `max(0px, …)` offset guard)
- a View Transitions circular theme reveal, with a matching cursor swap
- nav items carrying a description each ("Uses → My gear & software",
  "Guestbook → Sign my wall")

**Use when building:** two-theme design systems; ultrawide layout
behaviour outside a max content width; theme-toggle motion; nav IA where
the labels are conventions rather than descriptions.

**Do NOT use as:** any kind of typographic reference — **eight-plus
families ship on one page** (Cabinet Grotesk, Clash Display, Nyght Serif,
Outfit, Fjalla One, Agile, Helvetica, plus three script faces) with no
readable role assignment, and this is the study's largest weakness; a
radius or spacing scale (25 distinct radii, no scale); a reduced-motion
reference (none found in the three stylesheets fetched, alongside GSAP,
Lenis and three continuous loops); a source for the ALL-CAPS one-word
section headings, which are Cluster 8 chrome.

Card: `parth-sharma-portfolio/card.md`. Extracted patterns:
`patterns/layout/patterned-page-guardrail.md`,
`patterns/tokens/paired-theme-token-authoring.md`,
`patterns/motion/view-transition-theme-reveal.md`, plus a second-source
variation appended to `patterns/motion/custom-cursor-contextual-swap.md`.

## Quick14 — web design studio

**Directory:** `quick14-studio/`
**Category:** agency / studio / productized service
**Studied:** 2026-09-08

**Best references for:**
- a complete productized-service offer IA in eleven named sections
- two-tier pricing with **no "Most Popular" pill**, differentiated by a
  buyer-situation line, with turnaround stated as a line item inside each
  tier
- testimonials distributed singly at the section seams, each attributed
  to a named CEO with company, *before* the reviews section itself
- objections pre-empted at the point of friction ("Book a 15-minute
  call… No BS, no sales pitch") and an FAQ that answers four purchase
  objections rather than product questions
- a thin portfolio explained rather than padded ("While new projects are
  loading… check out some of our non-NDA projects")
- four near-identical warm creams separating sections without spending
  contrast, and one saturated colour (`#FF6800`) reserved entirely for
  SVG ornament and the logo
- a keyboard shortcut as the nav CTA ("Press B to Book a Call")

**Use when building:** productized-service and agency landing pages —
offer sequencing, pricing anatomy without template chrome, objection-led
FAQ, testimonial placement.

**Do NOT use as:** any visual-system reference (Webflow's external
stylesheet was not fetched — type, spacing, geometry and the rendered use
of the creams are all `Unknown`); a responsive reference (Webflow's three
defaults only); **and specifically not** as a source for the "4 Spots
left" scarcity counter or the struck higher price beside each tier — both
fail `44-product-psychology`'s real-versus-fabricated urgency test as
presented, and both are flagged in the study as parts not to transfer.

Card: `quick14-studio/card.md`. Extracted patterns:
`patterns/pricing/no-recommended-badge-two-tier.md`,
`patterns/conversion/seam-distributed-testimonials.md`,
`patterns/layout/near-identical-ground-sequence.md`.

## Framer Lab — Framer development agency

**Directory:** `framer-lab-agency/`
**Category:** agency / studio / B2B SaaS services
**Studied:** 2026-09-08

**Best references for:**
- a quantitative claim rendered as its own scale — a `0.5D`…`15.0D` day
  ladder directly above "Launch in Days, Not Months"
- differentiators stated as specific, falsifiable **removals** ("No
  juniors, no subcontracting"; "no account managers in the middle")
- a proof number placed above the `<h1>` so the headline can stay about
  the offer
- case studies tagged by discipline (`DESIGN & DEVELOPMENT`, `MIGRATION`,
  `MOTION DESIGN`) rather than by client industry
- one service page per migration **source** (`figma-to-framer`,
  `webflow-to-framer`, `wix-to-framer`, `wordpress-to-framer`)
- dark-surface elevation built from a five-step lightness ladder plus one
  border alpha (1361 uses), with no shadow

**Use when building:** agency and productized-service positioning;
migration-service IA; dark-ground elevation systems.

**Do NOT use as:** a markup-quality or accessibility reference — Framer
emits a separate DOM subtree per breakpoint, so the `<h1>` ships twice
and every benefit card three times; a typography reference (20+ hashed
woff2 behind a `--framer-font-family` chain ending in Inter — the
rendered families are `Unknown`); a motion reference (zero CSS keyframes,
runtime-generated easing, one `prefers-reduced-motion` reference in
770KB).

Card: `framer-lab-agency/card.md`. Extracted patterns:
`patterns/conversion/removal-shaped-differentiators.md`,
`patterns/conversion/quantity-scale-as-graphic.md`,
`patterns/layout/per-source-migration-service-pages.md`,
`patterns/layout/closed-device-band-responsive.md` (with Gabe Abadilla as
the second source).

## UI Flip — SaaS product & web design studio

**Directory:** `uiflip-studio/`
**Category:** agency / studio / design services
**Studied:** 2026-09-08

**Best references for:**
- a failure-first subhead that names a cost the buyer is *already
  paying* ("You shipped without a designer. Now it's costing you
  growth.")
- the offer priced against the specific alternative hire, naming **both**
  of its costs ("without the headcount and the equity")
- ROI argued in the buyer's own accounting, with the mechanism spelled
  out ("more signups, more retained users, and less churn")
- an FAQ that answers **commitment mechanics** — pausing, spot
  retention, request limits, scope exclusions — rather than product
  questions
- a trust row of five **named founders** instead of a company logo wall
- emphasis applied inside a long testimonial to steer a skimmer

**Use when building:** retainer, subscription and embedded-service
positioning; deciding between a logo wall and named individuals as trust
proof.

**Do NOT use as:** a typography reference (six families including a
handwriting face, no role assignment); a colour-system reference (three
saturated accents on one page, one of which is Framer's `#09f` default);
a geometry reference (Framer emits hashed per-node variables); a markup
or accessibility reference — **the hero subtree ships four times**, one
per breakpoint variant, putting four `<h1>`s in the accessibility tree.

Card: `uiflip-studio/card.md`. Extracted patterns:
`patterns/conversion/failure-first-subhead.md`,
`patterns/conversion/named-alternative-cost-framing.md`,
`patterns/conversion/commitment-mechanics-faq.md`.

## Lakshya Sangwani — designer & creative director

**Directory:** `lakshya-sangwani-portfolio/`
**Category:** portfolio / studio / media
**Studied:** 2026-09-08

**Best references for:**
- total commitment to the work carrying the argument: one `<h1>`
  sentence, zero other headings, four nav items and thirteen links across
  1.7MB of page
- one crop ratio (~16:9) across an entire body of work, from source
  assets of widely differing native dimensions — curation performed at
  the crop
- `Playground` at top level beside `Information`, giving experiments the
  same navigational weight as the biography
- **a method caution**: `rgb(0, 153, 255)` appears 805 times and is
  Framer's own default, not a design decision

**Use when building:** visual-practice portfolios (art direction, brand,
photography) where the work is self-evidently the argument; crop-ratio
discipline; portfolio nav minimalism.

**Do NOT use as:** a reference for any product that must explain itself,
convert, or argue a service; a performance reference — every image is
served at 3840px with `lossless=1` from sources up to 7510×4224, and
`will-change` is used **729 times**, the highest count in this batch by an
order of magnitude; a type, geometry or token reference (nothing is
inspectable as a system).

Card: `lakshya-sangwani-portfolio/card.md`. Extracted pattern:
`patterns/layout/single-crop-ratio-portfolio.md`.

## Gabe Abadilla — Design Director

**Directory:** `gabe-abadilla-portfolio/`
**Category:** portfolio / personal site / agency-adjacent
**Studied:** 2026-09-08

**Best references for:**
- the library's **attribution discipline** reference: every project
  states what the designer personally led, then who they did it with,
  then which disciplines it exercised — with the contribution verb
  varying by actual depth ("I led the design of…" on four projects, "I
  provided website design concepts for…" on two)
- per-project discipline lists that differ in length and content, so each
  list is evidence rather than a fixed skills section
- a `<h1>` that is a two-sentence paragraph and a `<h2>` that is a
  credibility sentence with a duration in it
- 22 colour values, essentially monochrome, with exactly one saturated
  colour used once — the client work carries all the colour
- five **closed device bands** with paired min *and* max queries, plus
  `@media print`
- desktop and mobile frame pairs per case study, systematically named

**Use when building:** portfolio and case-study writing; senior-
practitioner positioning where specificity replaces slogan; a
closed-device-band responsive model (read its costs first); restraint in
portfolio chrome.

**Do NOT use as:** a typography reference (faces live behind Adobe
Typekit; the site's own CSS declares no `font-family`); a motion or
accessibility reference (GSAP + ScrollTrigger with **no**
`prefers-reduced-motion` anywhere); a modern build reference — Modernizr
2.6.2 and an HTML5-Boilerplate "activate Google Chrome Frame" notice
still ship, referring to a product retired in 2014.

Card: `gabe-abadilla-portfolio/card.md`. Extracted patterns:
`patterns/layout/contribution-credit-discipline-template.md`,
`patterns/layout/closed-device-band-responsive.md` (with Framer Lab as
the second source).

## Ayushi Sharma — product, brand & visual designer

**Directory:** `ayushi-sharma-portfolio/`
**Category:** portfolio / personal site / fintech + AI project context
**Studied:** 2026-09-08

**Best references for:**
- a compressed case-study template applied across five projects: problem
  sentence → action sentence naming the mechanism → labelled result rows
- **result-row labels that change per project** (`Conversions` / `CTR` /
  `Creatives tested` / `Grade` / `Token variables`), so the label itself
  says what kind of work this was
- the same labelled-row component reused to render a *system's output*
  (a persona spec: `Name: Miara`, `Insight: Bone Health Risk`,
  `Linked to: Vitamin D genes`, `Action: DEXA scan`)
- motion queried in **both** directions — `prefers-reduced-motion:
  reduce` and `no-preference` — making animation opt-in at the platform
  level
- a handwriting face confined to an annotation layer over a neutral
  interface type system

**Use when building:** portfolio case-study structure; results components
reused for system output; a reduced-motion policy gated on
`no-preference`; an annotation layer with one job.

**Do NOT use as:** a type-system reference (seven families, no legible
role assignment beyond the handwriting layer); a radius or spacing scale
(25 radii including exported measurements like `14.451px` and `28.4px`);
**or a model for the metrics row as shipped** — `User Satisfaction:
Strong!` and `Grade: 4.3 GPA` sit in the same slot as `Conversions: +12%`,
and one unfalsifiable value invites the reader to discount the measured
ones. The study records this as the pattern's failure mode, not as part
of it.

Card: `ayushi-sharma-portfolio/card.md`. Extracted patterns:
`patterns/layout/problem-action-result-case-study.md`,
`patterns/motion/reduced-motion-decision-model.md`.

## Minh Pham — multidisciplinary designer

**Directory:** `minh-pham-portfolio/`
**Category:** portfolio / personal site / creative software
**Studied:** 2026-09-08

**Best references for:**
- **link gloss labels** — every social link labelled by what it actually
  contains rather than by the platform ("Serious me", "Random
  tutorials", "Mostly dog stories", "The Jurassic Park")
- capability descriptions that undercut the capability, each specific to
  the skill being described
- a headline pair whose second version reframes the first ("making good
  shit since 2009" / "Hiding bad shit since 2009")
- six enterprise client names as bare headings, with no supporting prose
- `NOW` as a timeline's current-year marker

**Use when building:** copywriting and voice work — link glosses,
capability descriptions, timeline markers, headline pairs; deciding when
client names should stand alone.

**Do NOT use as:** any visual, layout, typographic, colour or motion
reference — **the visual system is entirely unobservable** (no linked
stylesheet, zero `font-family` declarations, three colour values, zero
media queries, zero keyframes; everything is injected by the JS bundle);
a register to copy onto a practice whose competence is not already
evidenced on the same page — this study flags the self-deprecating voice
as **the most context-dependent finding in this library**.

Card: `minh-pham-portfolio/card.md`. Extracted pattern:
`patterns/navigation/link-gloss-labels.md`.

## Nawaz Shaikh — freelance web designer & Webflow developer

**Directory:** `nawaz-shaikh-portfolio/`
**Category:** portfolio / personal site / freelance service
**Studied:** 2026-09-08

**Best references for:**
- a hero **path split phrased as the visitor's own self-identification**
  ("you need a designer" / "you need a developer")
- reframe-shaped positioning: "You don't just need a website / you need a
  website that performs. That's the difference between a visitor and a
  customer."
- two-sentence service blocks — one promise, one delivery, no filler
- work items tagged only with the build platform and linking to the live
  site rather than to a case study

**Use when building:** two-audience freelance or agency hero sections;
reframe copy for symptom-level buyer requests.

**Do NOT use as:** any visual, typographic or colour reference (Webflow's
external stylesheet was not fetched; exactly one colour value appears in
the document); **a markup-quality model — it is the batch's clearest
markup anti-example**: a decorative marquee is emitted as **nine
duplicate `<h2>` elements**, nine of the page's fourteen h2s, and the
`<h1>` is the incomplete fragment "Web designer &". Every image ships
with an export-tool default filename (`Group 1 (9).svg`,
`erasebg-transformed (26).png`).

Card: `nawaz-shaikh-portfolio/card.md`. Extracted pattern:
`patterns/hero/self-identification-path-split.md`.

## Taste Skill — "the anti-slop frontend framework for AI agents"

**Directory:** `taste-skill-landing/`
**Category:** developer tools / AI product
**Studied:** 2026-09-08

**Kept in the library for two reasons**, and the second is the more
useful: it is the closest **direct peer** to this plugin — same problem,
same claim, different implementation — and it is a documented case of a
product whose stated purpose is escaping generic AI aesthetics landing on
two of `CLAUDE.md` §4's named escape-clusters at once.

**Best references for:**
- distribution-shaped IA for an open-source developer tool: sponsors →
  "Works with every agent" → current skills → what's new in v2 →
  projects built with it → contributor wall. Compatibility *is* the value
  proposition; there is no benefits ladder
- version honesty at the artefact — each distributed skill states its
  install name, its status, and when you would still choose the legacy
  one
- an argument for a deliberately tiny token set (six colours, one radius,
  three font stacks, all in one `:root` line)
- a hero with its own ground token rather than a section modifier
- sponsors as readable one-line descriptions; a 16-handle contributor
  wall that doubles as its own "Join the wall" CTA
- **`63-design-territories` §5.3 Category Default Analysis** for
  AI-tooling and developer-tool products — this is the category's current
  stock answer, named and evidenced

**Use when building:** open-source developer-tool landing pages; a
deliberately small token layer; a category-default analysis for AI
tooling.

**Do NOT use as:** a visual-direction reference. Its token set matches
Cluster 5 (warm cream canvas `#f4efe6` + Playfair Display) in the hero
*and* Cluster 6 (near-black `#0e1011` + a single vermilion accent
`#ff6b00` at 61 uses doing every job) in the body, with Cluster 8 chrome
in the `01`/`02`/`03` agent markers — adopting it would fail
`64-ai-aesthetic-detector` on three clusters simultaneously. Also not a
reference for showing a visual product's output: no screenshots,
illustration or photography were found in the fetched HTML.

Card: `taste-skill-landing/card.md`. No patterns extracted — the
transferable findings are IA-level and recorded in the card and
`implications.md`.

## Fangs VFX — video editor & VFX artist

**Directory:** `fangs-vfx-studio/`
**Category:** portfolio / personal site / media / solo creator service
**Studied:** 2026-09-08

**Kept primarily as a category-default record.** This is the most
convention-bound reference in the batch: measured against `CLAUDE.md` §4
it lands on Cluster 6 with three Cluster 8 chrome tells, and its accent
ramp is Tailwind's stock `red-500`/`red-700`/`red-800`/`red-900` rather
than a chosen one.

**Best references for:**
- attention-first CTA ordering — "Watch The Work" before "Hire Me"
- a work grid derived from YouTube IDs at runtime (`thumbUrl(item.id)`)
  rather than from hosted images
- depth built from one accent at 19 distinct alpha levels, with almost no
  compositing
- `prefers-reduced-motion: reduce` shipping on the smallest site in the
  batch, where several much larger ones omit it
- `63-design-territories` §5.3 Category Default Analysis for solo-creator
  VFX/editing services

**Use when building:** media-portfolio CTA ordering; platform-derived
thumbnail grids; alpha-ladder depth systems; a category-default analysis
for solo creative services.

**Do NOT use as:** a visual-direction reference (see the cluster
exposure above); a performance or build reference (Tailwind's play CDN
compiles the stylesheet in the browser on every load); an accessibility
reference — testimonials ship as PNG screenshots
(`testemonial1.png`, `testemonial2.png`) and a hero statistic renders as
`0` in the served HTML ("0 / Views"), so the page's only quantitative
proof shows zero whenever the count-up does not run.

Card: `fangs-vfx-studio/card.md`. Extracted pattern:
`patterns/conversion/attention-first-cta-order.md`.

---

## Owner's SaaS templates — palette cards (color only)

**Directories:** one `<name>-palette/` per template:
`apsis`, `arterial`, `atomika`, `cairn`, `cento`, `cusp`, `gnomon`,
`heddle`, `kerr`, `kiln`, `kurenai`, `oddloaf`, `orrery`, `plinth`,
`portfolio` (product: Juno), `scrim`, `serein`, `sinopia`, `sorrel`,
`specimen`, `strait` (also covers `vireo`) and `virga`
**Category:** various. These are the 23 landing-page templates in the
owner's `~/Desktop/creation/saas/` folder that have a git repository
(the finished, published ones)
**Added:** 2026-10-25/26

**What these are:** palette references, and only that. Every card sets
`dim_color: use-only`, so the index never surfaces the layout, type,
motion or imagery of these templates. Each card records the hex values
*and* the role each value was bound to in that template's
`design-dna.md`. The second part is what transfers. A retrieved card can
hand a brief a principle such as "split the accent into a fill value and
a text value" (`cento-palette`), "a rare fourth ink means look here"
(`atomika-palette`) or "the accent is reserved for what is alive"
(`cusp-palette`). It never hands it a hex to reuse.

**Read the Limitations before using one.** These templates were built
with this plugin, so the set carries the plugin's own convergence, and
the cards say so case by case. As a set:

- **Ten of the 23 sit on a warm paper or off-white ground**: atomika,
  cusp, gnomon, heddle, kiln, kurenai, oddloaf (kraft), plinth,
  portfolio and sorrel. Several carry two of Cluster 5's three markers.
  Portfolio matches it outright.
- **The white-plus-one-saturated-accent structure** recurs in apsis,
  cairn, orrery, scrim and serein, and only the hue changes.
- **Cluster 6 (near-black + one red/acid accent)** fits specimen and
  sinopia by name, and arterial nearly.
- **Cluster 8's accented headline word or phrase** shows up in about
  half of the renders.
- **Shared values:** strait and vireo have byte-identical tokens, so
  they get one card. Apsis keeps Strait's neutrals and swaps the
  primary. Heddle's `thread` and scrim's `silk` ramps match from step
  200 to 950.
- **Most palettes were fixed by a client reference**, not derived from
  the product. Every card that applies says so.
- **The render often contradicts the DNA**: an accent used beyond its
  bound job, or a ground the DNA never names. Every card records what
  was seen.

A retrieval landing on a warm-paper card should therefore count as a
reason to check the attractor declaration (`63-design-territories`
§5.5), not as evidence for that ground.

**Not a house-style catalog** (`docs/architecture.md` §1.5). These
cards are retrieved by task profile through `/inspiration-search`, one
role each, never averaged. Mode B (no retrieval) remains the default
when nothing matches.

**Left out:** bellows, fanlight, ondine, press-start and tain (no git
repository), plus `test`, `vela` and `x-header` (no palette).

**Confidence:** `observed` (a Contra cover render was viewed) for 21
cards. `source-derived` (DNA + CSS only) for oddloaf, which has no
cover.
