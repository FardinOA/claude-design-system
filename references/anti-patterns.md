# Reference — Consolidated Anti-Patterns

Every one of the 67 skills already has its own §8 Anti-patterns section
— this document doesn't replace those. It's a cross-cutting index of
the anti-patterns that recur most often, organized by category instead
of by skill, so "does this fall into a known trap" can be checked in
one pass instead of hunting across 67 files. Each entry links to the
skill with the full explanation, rules, and fix.

Not exhaustive by design — see the source skill's own §8 for its
complete list.

---

## Decoration & Visual Excess

- **Gradient/glow as a substitute for hierarchy.** Adding visual noise
  to make something "pop" instead of fixing its actual size, weight, or
  position. → `01-design-philosophy` §8
- **Shadow-as-decoration.** A shadow with no real elevation/stacking
  relationship behind it, applied because it "looks nice." →
  `02-design-tokens` §9
- **Glass/blur applied by trend, not register.** Glassmorphism,
  neumorphism, or heavy depth treatments used because they're currently
  common, without checking them against the product's actual register.
  → `45-art-director` §8
- **Trend-chasing over earned metaphor.** A visual style or motif
  chosen for appeal rather than because it traces to something true
  about the product — fails the swapped-logo test. → `45-art-director`
  §6.2, `11-landing-page-design` §6.3

## Layout & Structure

- **The centered template.** Hero, three feature cards, testimonial
  carousel, pricing table, FAQ, footer — in that order, regardless of
  what the content needs to say. → `01-design-philosophy` §8,
  `03-layout-system` §8
- **The recolored hero / nav / footer.** Two products with different
  registers producing identical *structure* — badge/headline/CTA
  pattern, nav item count and weight, footer column layout — with only
  the palette changed. → `03-layout-system` §3 (Every Recurring Section
  Is a Decision), `11-landing-page-design` §8
- **The eyebrow pill.** A rounded-border chip above the headline,
  present on both a loud-consumer register and a calm-enterprise one —
  the single most reached-for individual hero element right now,
  regardless of register. Defaults to off; needs a stated reason beyond
  "it fits." → `11-landing-page-design` §3 (concrete alternatives:
  fold into the headline, plain unboxed text, an inline accent, unboxed
  icon+label)
- **The template pricing table.** Side-by-side cards, the same rounded
  "Recommended"/"Most Popular" pill on the featured tier, a checkmark
  bullet list — shipped with no check against register or tone. Worst
  case: an urgency-red badge and a stark dark theme on a product about
  something personal (coaching, health, relationships), actively
  undercutting the trust the rest of the product built. →
  `11-landing-page-design` §3 (Pricing Anatomy table + pill
  alternatives: scale/elevation, a background difference, a
  benefit-driven line, or no signal at all)
- **Nested cards.** A card inside a card inside a card, each adding a
  border/shadow/padding layer with no distinct grouping purpose —
  usually a sign two of the "cards" should be one component
  (`09-component-design` §6.1) or that borders were reached for instead
  of spacing (`11-landing-page-design`/`design-tokens` "use fewer
  borders" pattern).
- **Density mismatch.** A dashboard with landing-page whitespace, or a
  landing page with dashboard density. → `03-layout-system` §8

## Typography & Color

- **Tiny typography.** Type sized for visual density rather than actual
  reading comfort — often a symptom of trying to fit too much onto one
  screen instead of using progressive disclosure. →
  `04-typography` §8, `43-information-architect` §3
- **Low contrast.** Text/background pairs that fail WCAG AA, frequently
  introduced by an overly-subtle gray chosen for "elegance." →
  `05-color-system` §8, `30-accessibility-specialist` §8
- **Mid-clause line breaks.** A display headline wrapping wherever the
  container width forces it instead of at a phrase boundary — a line
  isolating an incomplete clause reads as accidental, not composed. →
  `04-typography` §8
- **Eyeballed color ramps.** Individually-picked hex values instead of
  a systematically generated ramp, producing visible unevenness. →
  `05-color-system` §8

## Motion

- **Animation overload.** Multiple simultaneous or competing animations
  with no single communicative purpose, or motion applied because a
  screen "felt static" rather than to answer a specific "why." →
  `19-motion-principles` §8
- **Motion with no reduced-motion fallback.** Any non-trivial animation
  shipped without checking `prefers-reduced-motion`. →
  `19-motion-principles` §8, `30-accessibility-specialist` §8

## Immersive Experience

- **Immersion by default.** Cinematic/scroll-driven/spatial treatment
  reached for because a brief said "premium" or "award-winning," with
  no stated business reason. → `57-immersive-experience` §8
- **Scroll hijacking applied by default.** Native scroll overridden "to
  make scrolling feel more controlled," with no narrative reason that
  genuinely requires it. → `57-immersive-experience`'s
  `scroll-experience.md`
- **Cursor-dependent navigation.** An interactive element discoverable
  only via a custom cursor's hover state, with no keyboard or static
  affordance. → `60-immersive-accessibility` §8
- **Fake 3D depth.** Flat imagery or CSS layering presented with false
  perspective/lighting cues that don't survive interaction (parallax
  that breaks on resize, a "3D" card with no actual depth response) —
  the immersive-specific case of `01-design-philosophy`'s general
  decoration-vs-substance check. → `57-immersive-experience`'s
  `spatial-composition.md`
- **Uniform maximum intensity.** Every section built at "wow"
  spectacle with no quiet/build/release rhythm — reads as noise, not
  immersion. → `57-immersive-experience`'s `wow-budget.md`
- **WebGL without purpose.** A 3D scene or particle field added
  because it's technically impressive, not because a lighter medium
  (CSS/SVG/Canvas2D) genuinely can't deliver the effect. →
  `58-webgl-3d` §8
- **The unconditioned seam.** A chained clip generated from the source
  still, or from a fresh render of the same description, instead of
  from the neighbouring clip's actual extracted frame — the join pops
  at exactly the moment the effect is meant to be invisible. →
  `66-cinematic-scroll-experience`'s `seam-law.md`
- **Trusting the crossfade.** A dissolve used to hide a content
  mismatch rather than the sub-pixel drift it exists for. →
  `66-cinematic-scroll-experience` §9
- **The rendered chain with no story.** Long, beautiful continuous
  travel across beats carrying no narrative payload — beautiful
  emptiness with a bigger download. →
  `66-cinematic-scroll-experience` §9, `22-scroll-storytelling` §7.6
- **The crop passed off as the mobile version.** A wide cinematic
  chain centre-cropped for phones and shipped without saying so — the
  visitor sees the middle third of a composition made for a different
  frame. → `66-cinematic-scroll-experience`'s `portrait-chain.md`

## Buttons & Interactive Elements

- **Floating buttons everywhere.** Every action promoted to a floating/
  sticky affordance, so nothing is actually prioritized over anything
  else — the interactive-element version of `01-design-philosophy`'s
  "more than one thing can't be most important." → `08-visual-hierarchy`
  §8, `40-apple-judge` §8 (minimalism theater's inverse — decoration
  posing as prominence)
- **CTA competition.** Two calls-to-action given equal visual weight,
  forcing the visitor to make a decision the page should have made for
  them. → `11-landing-page-design` §8, `41-product-strategist` §5

## Reduction & Simplicity

- **Minimalism theater.** A visually sparse interface hiding a
  genuinely complicated flow underneath — fewer visible elements, same
  number of actual decisions. → `40-apple-judge` §8
- **Reduction that strips a safeguard.** Removing a delete-confirmation
  or required validation step "to reduce clicks," trading real
  protection for a lower step count. → `40-apple-judge` §5

## Trust & Persuasion

- **Fabricated urgency.** Fake countdown timers, fake low-stock claims,
  fake "X people viewing this" — a trust violation the moment it's
  noticed, not a growth tactic. → `44-product-psychology` §8
- **Buried cancellation.** A downgrade/cancel path requiring
  meaningfully more effort to find than the upgrade path. →
  `44-product-psychology` §5, sourced from NNG's user-control-and-
  freedom heuristic (`references/nng.md`)
- **Price bait-and-switch.** A number shown early in a flow that
  differs from what's shown at the actual commitment point. →
  `44-product-psychology` §5

## Engineering & Code Quality

- **Derived state stored and manually synced**, instead of computed
  during render. → `24-staff-frontend-engineer` §8
- **Type-based folders** instead of colocated feature folders. →
  `24-staff-frontend-engineer` §8
- **Reinventing what this plugin already owns** — re-deriving
  typography/color/motion/accessibility analysis from scratch instead
  of citing and applying the actual skill. → `39-website-case-study` §8

## Accessibility

- **Hue-only state signaling.** Error/success/active states
  communicated by color alone, with no icon/shape/text backup. →
  `05-color-system` §8, `30-accessibility-specialist` §8
- **Invisible or default focus states.** Relying on the unstyled
  browser-default outline, or removing it entirely. →
  `09-component-design` §8, `30-accessibility-specialist` §8

## Localization

- **Asked, not rendered.** "Does this support RTL?" answered by reading
  the component code instead of rendering real bidirectional content
  and checking it. → `61-localization-stress-test` §8
- **Blanket RTL flip.** `direction: rtl` applied globally with no
  per-element audit of what should and shouldn't mirror — media
  controls and logos end up mirrored along with everything else. →
  `61-localization-stress-test` §3, §8
- **Raw key leakage.** A missing translation surfaces as a raw i18n key
  or a blank string instead of a defined fallback. →
  `61-localization-stress-test` §8

## Redesign & Migration

- **The reskin masquerading as a reimagine.** New colors/fonts on the
  same generic hero/nav/footer/pricing/button/background structure —
  cosmetic change with none of the underlying rethink. →
  `49-reimagine` §8
- **The undiagnosed rebuild.** Deciding what to redo from a first
  impression instead of running `design-review`/`code-review`/
  `accessibility-specialist`/`performance-audit`/`seo` against the
  current state first. → `49-reimagine` §8
- **The fence torn down blind.** Removing an existing component or
  design element without checking why it was there, discovering the
  reason only after production breaks or a metric drops. →
  `49-reimagine` §8
- **The big-bang cutover on a live, conversion-critical flow.**
  Replacing checkout/signup in one irreversible deploy with no flag, no
  monitoring, no rollback plan. → `49-reimagine` §8
- **The silently broken URL structure.** Changing indexed page paths as
  part of a redesign with no redirect plan, forfeiting accumulated
  search ranking. → `49-reimagine` §8, `46-seo`

## Build & Emitted Markup

The gap between a decision and the markup emitted for it — none of
these is an aesthetic disagreement, and all of them survive a design
that was decided correctly. → `67-markup-defect-sweep` §8

- **Measure collapse.** A heading rendering over far more lines than
  its role can carry, because the container it landed in is narrower
  than its type scale assumes — then "fixed" by shrinking the type,
  which is one of the three terms that could be wrong. →
  `67-markup-defect-sweep` §6.1
- **A fixed line-count law.** Applying "never more than N lines" to an
  editorial deck, producing a worse page than the wrap did. The role
  sets the target. → `67-markup-defect-sweep` §8
- **Dead cells left to chance.** A grid void that is neither repaired
  nor recorded as intentional negative space — and its sibling, the
  filler card added to plug it, which ships an element with no job. →
  `67-markup-defect-sweep` §6.2
- **Page-root clipping as an overflow fix.** The scrollbar disappears,
  the offending element still overflows and is now invisible, and
  anything that legitimately needs to escape a container is clipped
  too. → `67-markup-defect-sweep` §5, `detection-procedures.md` §4
- **The invisible label.** A label correct on the surface it was
  designed against and unreadable on another surface the same
  component renders on — one token defect appearing in six places. →
  `67-markup-defect-sweep` §10
- **Chrome mistaken for content.** Enumerated section labels and
  counters that survive from the outline stage into the build; removing
  them loses nothing. → `67-markup-defect-sweep` §3
- **Art direction acquired during a sweep.** "While fixing the wrap I
  also gave it a gradient" — a verification pass supplying a visual
  default with no product evidence behind it. →
  `67-markup-defect-sweep` §8, `CLAUDE.md` §1.9
- **Randomizing to create variety.** Seeding or rotating a layout,
  typeface, or component selection so the output differs — a decision
  made by something other than the product. → `CLAUDE.md` §8.3
- **Breakpoint-duplicated DOM.** One subtree emitted per responsive
  variant, so the same `<h1>` and body copy ship two, three or four
  times — repeated headings in the accessibility tree and duplicated
  indexable text. Observed in two site-builder-generated references
  (`references/inspiration/framer-lab-agency/`, where the `<h1>` ships
  twice and every benefit card three times;
  `references/inspiration/uiflip-studio/`, where the hero subtree ships
  four times). If a build emits variants this way, the inactive ones
  must be removed or hidden from assistive technology. →
  `67-markup-defect-sweep` §10, `30-accessibility-specialist`
- **A decorative marquee emitted as headings.** Repeating ornamental
  text marked up as `<h2>`, so a screen-reader user navigating by
  heading hits the same string nine times — observed at
  `references/inspiration/nawaz-shaikh-portfolio/`, where nine of
  fourteen `<h2>`s are one repeated marquee string. Decorative repeating
  text is non-heading markup with `aria-hidden` on the duplicates. →
  `67-markup-defect-sweep` §3, `30-accessibility-specialist`
- **A fragmentary `<h1>`.** The document's top-level heading left as an
  incomplete phrase because the visual composition continues into a
  sibling element — observed at
  `references/inspiration/nawaz-shaikh-portfolio/` (`<h1>` = "Web
  designer &"). The heading outline, search snippet and social preview
  all inherit the fragment. → `67-markup-defect-sweep` §3, `46-seo`
- **A statistic that renders as its animation's start value.** A hero
  counter served as `0` and animated up on load, so every path where
  the script does not run — no JS, slow connection, reduced motion —
  shows the page's only quantitative proof as zero. Observed at
  `references/inspiration/fangs-vfx-studio/` ("0 / Views"). Server-render
  the real value and animate as an enhancement. →
  `67-markup-defect-sweep` §5, `29-performance-engineer`
- **Text shipped as a screenshot.** Testimonials, quotes or spec tables
  delivered as raster images — unreadable to a screen reader,
  unsearchable, untranslatable, and unscalable under zoom. Observed at
  `references/inspiration/fangs-vfx-studio/` (`testemonial1.png`,
  `testemonial2.png`). → `30-accessibility-specialist`, `61-localization-stress-test`
- **Export-tool default asset filenames.** `Group 1 (9).svg`,
  `Frame 2 (13).png`, `erasebg-transformed (26).png` shipped as
  production paths — unmaintainable, uninformative in the DOM, and a
  visible tell that no handoff step existed. Observed at
  `references/inspiration/nawaz-shaikh-portfolio/`. →
  `48-asset-management`
- **Compositor hints applied indiscriminately.** `will-change` declared
  hundreds of times across a page (729 uses observed at
  `references/inspiration/lakshya-sangwani-portfolio/`, 151 at
  `references/inspiration/uiflip-studio/`), which over-promotes layers
  and can *cost* the performance the property exists to buy. →
  `29-performance-engineer`, `38-performance-audit`
- **A play-CDN compiler in production.** Shipping a framework's
  browser-side compiler (`cdn.tailwindcss.com`) so every visitor
  recompiles the stylesheet on load. Observed at
  `references/inspiration/fangs-vfx-studio/`. →
  `28-tailwind-expert`, `29-performance-engineer`
- **A trial font file in production.** A display face shipped as its
  trial download (`merakitrial-regular.otf`, observed at
  `references/inspiration/sreenidhi-designer-portfolio/`) — a licensing
  exposure, and `.otf` rather than `.woff2` is a payload cost on top.
  Resolve the licence before it ships. → `CLAUDE.md` §1, `04-typography`

---

## References

- Every skill's own §8 Anti-patterns section — the full-detail source
  for every entry above.
- `checklists/award-winning-launch-checklist.md` — the sequential gate
  these anti-patterns should already be caught by, before this
  reference is needed as a last-pass check.
