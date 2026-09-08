# Design Implications: Christopher Cherupil — Creative Developer portfolio

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | Section class, canvas id and copy all name the same claim (`pixel-perfect` → `pixel-grid` → "I'm a pixel perfectionist") | When a product's claim is about a capability, the section making the claim should *be* an instance of it — the demonstration replaces the adjective, and the adjective can then be deleted | Claims that cannot be performed in the medium (security, uptime, compliance, price) — there a demonstration is theatre and evidence is what's needed |
| hierarchy | The "accessible" claim is cashed out by markup, not by a canvas: `tabindex="-1"` skip target, `aria-hidden` on all 8 decorative canvases, `<noscript>` stills | A claim about invisible quality is demonstrated by the artefact being inspectable, not by a visual — build it so the checker can verify it and say nothing more about it | Audiences who will never read source; there the claim needs an external signal (audit, statement, certification) |
| typography | One continuous sentence broken across nine scroll beats, per-word wrapped with `&nbsp;` joins | A scroll spine can be one sentence whose clauses are the beats; scrolling becomes reading, and no beat can be dropped without breaking grammar — which is a much harder structural constraint than "each section needs a headline" | Reference/utility content where users scan and jump; a sentence that only parses in order punishes non-linear reading |
| imagery | Every canvas ships six still fallbacks (3 breakpoints × 2 DPR) as production assets, `<noscript>`-wrapped when lazy | The still frame of an animated section is a **deliverable**, authored and shipped at every breakpoint and density — not a degraded state you accept, and not a screenshot taken at the end | Sections whose canvas is genuinely decorative and can simply be absent; a still there is dead weight |
| motion | 4× `getContext("2d")` and 1× `getContext("webgl")` across 8 canvases | Choose the rendering medium per beat against what that beat needs; a site can be canvas-driven throughout and still reach for WebGL exactly once, where real 3D is the point | Scenes needing one persistent 3D world across beats — there per-beat contexts fight each other and a single persistent canvas is correct |
| motion | Reduced motion handled globally *and* at `max-width:799px` specifically | Reduced-motion handling can be breakpoint-scoped: what a small device with the preference set needs is not always what a desktop with it set needs | Simple motion systems — a second scoped query is complexity with nothing behind it |
| motion | 26 `will-change` uses against 1 CSS keyframe; 72 `scroll` refs, 9 `requestAnimationFrame`, 1 `IntersectionObserver` | When motion is canvas-driven, CSS's remaining job is compositor hints and layout; don't split the same animation across both systems | CSS-animatable work — reaching for canvas there adds a rendering pipeline for nothing |
| color | Three hue families each present as tint / mid / deep (`#EAF4FE`/`#AEE8FA`/`#68BDE7`, `#ECFEEF`/`#A2F6CF`/`#6BD490`, `#FBE7E6`/`#F5C0B2`/`#D66761`) over a near-monochrome base, with no colour custom properties at all | A narrative site can give each beat its own hue family while the base stays monochrome — the colour *is* the chapter marker; it does not need a token system when the palette is bound to a fixed set of scenes | Any product with themes, user-configurable colour, or components reused across contexts — literal hex there is a maintenance failure, not a simplification |
| geometry | Radii mix `8/12/16/20/32px` with `2vw`/`4vw` | Viewport-relative radius on large surfaces keeps the corner's *visual weight* constant across screen sizes, where a fixed radius reads sharper as the surface grows | Small components — a vw radius on a button is unstable and unpredictable |
| layout | `data-focus="0|25|50|72|112|150"` declared per section | Declare scroll choreography offsets in markup so the storyboard is readable in the DOM rather than buried in a bundle | Choreography derived from measured element geometry, which cannot be authored as constants |

## Strengths
- **The claim/demonstration identity.** Nine sections, each named for
  the claim it makes, each containing the artefact that proves it. The
  copy can then be plain, because the page is the argument.
- **The still layer is a first-class deliverable.** Six authored PNG
  fallbacks per animated section, at three breakpoints and two pixel
  densities, `<noscript>`-wrapped where lazy — the no-JS, slow-connection
  and pre-init paths all get a designed frame.
- **Per-beat medium selection.** Canvas2D four times, WebGL exactly
  once, across eight canvases — the expensive medium is spent only where
  the beat is about dimensionality.
- **Accessibility built into the immersive layer, not bolted on.** Every
  decorative canvas `aria-hidden="true"`, a `tabindex="-1"` skip target
  on the work section, and reduced-motion handling at two scopes.
- **One typeface, three easing curves, no colour tokens.** The system is
  deliberately small so the canvases carry the variety.

## Limitations
- **The canvases were not observed.** Eight canvas ids, their contexts
  and their fallbacks are confirmed; what any of them draws, how the
  scroll choreography paces, and whether `interactive-game` is playable
  are all `Unknown`.
- **Zero colour custom properties in 45KB of CSS.** Legitimate for a
  fixed narrative site; it means the palette cannot be themed, reused
  across components, or dark-mode-switched without a rewrite.
- **The structure is portfolio-shaped and hard to lift.** "Every section
  demonstrates its own claim" is only available to products whose claims
  are performable in the browser.
- **No performance evidence.** Eight canvases with a WebGL context is a
  real cost; nothing about frame rate, battery, or load strategy was
  measurable this session.

## Best used for
- Creative-developer, studio and creative-software portfolios where the
  medium *is* the proof.
- Any immersive or scroll-driven build deciding what its still /
  reduced-motion / no-JS layer should contain.
- Deciding the rendering medium beat by beat instead of adopting one
  engine for a whole site.
- Writing accessibility into an immersive build from the markup outward.

## Unsuitable for
- Products whose claims are not demonstrable in the browser — the
  structure inverts into decoration.
- A source of what the animations look like; none was observed.
- A colour-token reference — there are none.
- Content-dense or utility surfaces; this is a nine-beat linear read.
