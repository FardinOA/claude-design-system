# Overshoot-Bounce Button Micro-Interaction

**Category:** buttons
**Source:** MANA Yerba Maté (en.manayerbamate.com), case study dated
2026-08-08
**Page/section studied:** site-wide button/interactive-element
styling — two confirmed CSS `@keyframes` (`bounceSpe`, `bounceSpe2`)
in the compiled stylesheet, applied via a `.bounce2:hover span`
trigger; a related shadow-depth button style (`.btnOmbre`, French for
"shadow button") with its own hover-triggered translate effect.
**Evidence type:** CSS-source evidence (keyframe definitions, trigger
classes, and transform values read directly via `curl`).

## Purpose
Gives a button or small interactive element tactile, "pressable"
hover/press feedback via a brief scale overshoot — the element grows
slightly past 100%, then settles slightly under, before returning to
rest — rather than a flat, linear hover-state change.

## Why it works
A pure scale-up (or no scale change at all) reads as static; a scale
animation that briefly exceeds and then undershoots its resting size
mimics the physical behavior of a spring or a soft, compressible
material, which is what makes it feel "pressable" or tactile rather
than merely decorative. The source implementation confirms two
calibrated intensities (a milder ~3%/97% swing and a more pronounced
~5%/96% swing), suggesting intensity can be matched to an element's
size or importance rather than applying one universal bounce value
everywhere.

## When to use
Buttons, icons, or small interactive elements on a warm, playful, or
craft-forward consumer product wanting tactile hover/press feedback —
particularly effective paired with a shadow-depth button treatment
(see the companion `.btnOmbre` shadow-button technique in the source
reference) for a layered, physical feel.

## When NOT to use
Clinical, enterprise, financial, or high-stakes transactional
interfaces, where a playful bounce can undercut the seriousness or
trustworthiness the interface needs to project. Also avoid applying it
universally across every interactive element on a page — reserved,
selective use is what keeps it reading as a deliberate touch rather
than a distracting tic.

## Failure modes
An overshoot value that's too large (a large percentage scale swing)
reads as toy-like, distracting, or even nauseating with repeated
triggering, rather than polished — the technique depends on restraint
(the source implementation's values stay within a 3-5% scale swing).
Applied to too many elements simultaneously or too frequently
triggered, it also risks becoming visual noise rather than a
noticeable, intentional detail.

## Transferability
★★★★☆ Reusable with adaptation — Works especially well for: playful,
warm, consumer-facing products wanting tactile button/icon feedback.
Requires: modest, calibrated overshoot values and selective, not
universal, application. Does not work well for: clinical/enterprise/
financial interfaces, or any context wanting a more restrained,
serious register. Why: the technique's "premium/tactile" read depends
entirely on restraint — the same mechanism pushed too far reads as
juvenile or gimmicky instead.

## Confidence
OBSERVED (keyframe definitions and trigger classes read directly via
`curl`). Confidence: HIGH on the exact scale values and structure;
`Unknown` on live timing/feel and on which specific elements each
variant (`bounceSpe` vs. `bounceSpe2`) is applied to beyond the one
confirmed trigger class (`.bounce2:hover span`) — no renderer was
available this session.

## Retrieval metadata
Product category: D2C/consumer products, playful or warm-register
brands, any product wanting tactile micro-interaction polish.
Audience: any. Business model: any. Register: playful, warm, tactile
— explicitly not clinical/enterprise. Primary UX problem: giving a
button or small interactive element a "pressable," physical-feeling
hover/press state rather than a flat transition. Surface: buttons,
icons, small interactive elements. Pattern category: buttons / motion.
Interaction type: hover/press-triggered. Complexity: Low (a CSS
keyframe animation, no JS library required). Keywords:
overshoot-bounce, squash-and-stretch, tactile-button-feedback,
cubic-bezier-overshoot, hover-microinteraction.

## Implementation notes
Define the bounce as a 3-keyframe sequence: rest state (100% scale) →
an overshoot peak (e.g. 103-105% scale) at roughly 40% through the
animation → an undershoot dip (e.g. 96-97% scale) at roughly 80%
through → settle back to rest. Trigger via `:hover` (or `:active` for
a press-specific variant) with a short duration (the source
implementation uses `.3s` with an `ease` timing function on the
animation property itself). Calibrate intensity to element size —
smaller or less prominent elements can carry a slightly more
pronounced bounce without feeling excessive; larger or more central
elements should stay more restrained.

## Accessibility considerations
Provide a `prefers-reduced-motion` fallback that disables or
significantly dampens the bounce for users who've indicated a motion
sensitivity preference — not confirmed present in the source
implementation and flagged as a requirement to add, not an assumption
it's already handled, per `19-motion-principles` §5 and
`30-accessibility-specialist`.
