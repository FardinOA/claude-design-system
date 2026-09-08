# Design Implications: Framer Lab

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | A numeric day-ladder (`0.5D` … `15.0D`) rendered above "Launch in Days, Not Months" | When the claim is about a *quantity*, render the quantity's scale as the graphic; the reader calibrates the promise against a visible range instead of accepting an adjective | Claims without a natural unit, or where publishing the scale exposes an unflattering range |
| hierarchy | Three of six differentiators stated as removals ("No juniors, no subcontracting", "no account managers in the middle") | In a category where the buyer has been burned, the strongest differentiator is often what you have taken *out*; name the specific thing removed, not its absence in general ("senior-led" is weaker than "no juniors, no subcontracting") | New categories where the buyer has no prior bad experience to name — a removal there describes nothing |
| hierarchy | The proof number sits above the `<h1>` ("50+ Successful Framer Sites Launched") | A single countable proof placed *before* the positioning line lets the headline stay about the offer instead of carrying credibility too | Numbers too small to help, and audiences for whom volume is a negative signal (bespoke, high-touch work) |
| hierarchy | Case-study cards tagged by discipline (`DESIGN & DEVELOPMENT`, `MIGRATION`, `MOTION DESIGN`) rather than by client industry | Tagging work by the capability it exercised turns a portfolio grid into a capability matrix a buyer can scan for their own need | Portfolios sold on client prestige, where the industry or logo is the asset |
| hierarchy | One service page per migration source (`figma-to-framer`, `webflow-to-framer`, `wix-to-framer`, `wordpress-to-framer`) | A migration service should have one page per source platform, not one "migrations" page: the buyer searches their current platform's name, and the page can then speak to that platform's specific pain | Services with one obvious source, or teams that cannot maintain genuinely distinct content per page — near-duplicate pages are worse than one |
| color | Elevation as a five-step near-black surface ladder (`rgb(21,21,21)` → `rgb(51,52,53)`), with `rgba(255,255,255,0.2)` doing almost all border work | On a near-black ground, elevation reads better as small lightness steps plus a consistent low-alpha white border than as shadow, which has almost nothing to fall on | Light grounds, where lightness steps run out fast and shadow is the honest depth cue |
| color | A four-step orange accent ramp plus a 6%-alpha brown for accent-tinted surfaces | An accent needs its own ramp *and* a very low-alpha tint member, so accent-tinted surfaces don't require a second colour decision | Single-accent systems where a tint would introduce an unmanaged value |
| layout | Five exact breakpoint bands with paired min/max and `.98px` bounds | Non-overlapping bands make each layout a discrete, reviewable design rather than a cascade of overrides — you can point at exactly one rule set per width | Fluid/intrinsic layouts, where discrete bands throw away the continuous behaviour that is the point |

## Strengths
- **The day-ladder.** A claim about speed rendered as its own numeric
  scale.
- **Differentiators as named removals**, specific enough to be
  falsifiable.
- **Discipline-tagged case studies** turning a portfolio into a
  capability matrix.
- **One page per migration source** — an IA decision that matches how
  the buyer searches.
- **Near-black elevation done with lightness steps and one border
  alpha**, not shadow.

## Limitations
- **Breakpoint-duplicated DOM.** Framer emits a separate subtree per
  breakpoint variant, so the `<h1>` ships twice and every benefit card
  three times. In the accessibility tree that is repeated headings and
  repeated content; for SEO it is duplicated body copy. Anything built
  this way needs the duplicates hidden from assistive technology, and
  this reference is **an anti-example** on that point, not a model. See
  `references/anti-patterns.md` § Build & Emitted Markup.
- **One `prefers-reduced-motion` reference in 770KB**, alongside Rive,
  runtime easing and 65 `will-change` declarations.
- **Typography is unreadable from source** — 20+ hashed woff2 files
  behind a `--framer-font-family` fallback chain ending in Inter.
- **Zero CSS keyframes**: all motion is runtime, so nothing about the
  motion design is inspectable or portable.
- Platform-shaped throughout: the layout, breakpoints and DOM are
  Framer's, not decisions this reference made.

## Best used for
- Agency and productized-service positioning: proof-number placement,
  removal-shaped differentiators, discipline tagging, migration-service IA.
- Dark-surface elevation systems built from lightness steps.
- Rendering a quantitative claim as its own scale.

## Unsuitable for
- A markup-quality or accessibility reference — the breakpoint
  duplication is a defect to avoid.
- A typography reference.
- A motion reference — nothing is inspectable.
