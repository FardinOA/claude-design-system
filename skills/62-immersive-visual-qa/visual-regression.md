# Visual Regression

Catching unintended visual drift when shared tokens, components, or
underlying libraries change — immersive surfaces are particularly
exposed here because a Storyboard tuned against specific spacing/
timing/token values can silently break when those values change
elsewhere in the codebase for unrelated reasons.

## Why immersive surfaces are more exposed than typical UI

A scroll-driven sequence's beats are often tuned against specific
pixel/scroll-distance values (`22-scroll-storytelling` §7.1's interval
percentages, translated into actual scroll-distance math). A change to
a section's height, a token's spacing value, or a component's default
size elsewhere in the codebase can silently shift where a beat
triggers relative to scroll position — a regression that a typical
component-level visual-regression test wouldn't catch, since the
component itself may be unchanged; it's the sequence's *timing*
relative to layout that broke.

## What to check after a shared-dependency change

- Design-token changes (spacing, type scale, color) — re-verify
  composition (`cinematic-composition.md`'s primary/secondary/
  background assignment) still holds, and re-check Scroll Storyboard
  beat positions if section heights shifted.
- Shared component changes — if a component used inside an immersive
  sequence changes size/behavior, re-walk the sequence
  (`scroll-state-testing.md`, `interaction-testing.md`) rather than
  assuming the change was isolated to wherever else the component is
  used.
- Motion library or framework version updates — re-verify motion
  quality (`motion-review.md`) since easing/timing defaults can shift
  between versions.

## Practical approach

- Re-capture screenshots (`screenshot-testing.md`) at the same
  Experience Map states after any shared-dependency change and diff
  visually against the prior baseline.
- Re-run `scroll-state-testing.md`'s beat verification specifically
  when any layout-affecting value changes, even if the change wasn't
  made inside the immersive surface itself.

## Rule

A design-system-level change (tokens, shared components, library
versions) is not considered complete until immersive surfaces that
depend on it have been re-verified, not just the components
immediately touched by the change.
