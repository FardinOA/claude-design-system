# Custom-Property Entrance Stagger

**Category:** motion
**Source:** Blake Cyze (cyze.dev), inspiration study dated 2026-09-08
**Page/section studied:** homepage — the "Index" grid's entrance
animation.
**Evidence type:** DOM-source evidence — nine distinct `--entrance-delay`
values (`0ms`, `40ms`, `60ms`, `80ms`, `110ms`, `140ms`, `170ms`,
`180ms`, `210ms`) and an `@keyframes entrance-cascade` block were read
directly from the inlined stylesheet.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Expressing the stagger as data on the
item rather than as an index computed in JavaScript makes the cascade
survive server rendering, sorting, filtering and view transitions, and
turns the delay values into reviewable design tokens.
**Reuse this when:** a group of elements enters together and the sequence
matters.

## Purpose
Staggering a group entrance without coupling the animation to a
JavaScript-computed list index.

## Why it works
The conventional implementation multiplies a per-item index by a step
inside a component (`delay: i * 40`). That binds the stagger to the render
tree: it breaks when the list is re-sorted, is unavailable during server
rendering, and is invisible to anyone reviewing the design, because the
timing lives in application code rather than in the stylesheet.

Authoring the delay as a custom property on each element inverts the
dependency. The animation is pure CSS; the sequence is markup; and the
delay values become a reviewable set — you can look at
`0/40/60/80/110/140/170/180/210` and see that the source is not using a
uniform step but a *decelerating* one, with tighter gaps early and wider
gaps later. That is a design decision, and it is legible precisely because
it is not buried in a loop.

## When to use
Any group entrance — grids, nav items, list rows, hero sub-elements —
especially in server-rendered or static output where the animation should
run before hydration.

## When NOT to use
Sequences whose order genuinely changes at runtime and must re-stagger
each time. Very long lists, where a fixed per-item step makes the last
item arrive absurdly late (cap the delay, or reset it per viewport-visible
batch).

## Failure modes
An uncapped linear step turns a 40-item list into an eight-second
entrance. Delays applied to elements below the fold run while nobody is
watching, so the effect is spent — pair with an `IntersectionObserver` or
scroll-driven trigger rather than firing everything on load. If the
stagger is applied to the same property that a hover transition uses, the
entrance delay leaks into subsequent interactions.

## Transferability
★★★★★ Highly reusable. **Works especially well for:** static and
server-rendered sites, design-system components, anything where the
timing should be reviewable as part of the design rather than as part of
the code. **Requires:** the ability to author an inline custom property
(or a small set of utility classes carrying the values).
**Does not work well for:** fully runtime-generated sequences.
**Why:** the mechanism's value is that the sequence is data, and data can
be authored, reviewed, versioned and server-rendered.

## Confidence
SOURCE-SUPPORTED. The nine delay values and the `entrance-cascade`
keyframe were read from the shipped stylesheet; the animation was never
seen running, so its appearance, duration and easing pairing are
`Unknown`.

## Retrieval metadata
Product category: any. Audience: any. Register: any. Primary UX problem:
sequencing a group entrance without runtime index computation. Surface:
any collection or group. Interaction type: page load / scroll reveal.
Complexity: Low. Motion intensity: low. Keywords: stagger, entrance,
custom-properties, css-animation-delay, cascade, ssr-safe-animation.

## Implementation notes
```html
<article class="index-item" style="--entrance-delay: 110ms">
```

```css
@media not (prefers-reduced-motion: reduce) {
  .index-item {
    animation: entrance-cascade var(--dur-base) var(--ease-out-sharp)
               var(--entrance-delay, 0ms) both;
  }
}
```

Always provide the `0ms` fallback in `var()`. Cap the maximum delay
(`min(calc(var(--i) * 40ms), 240ms)`) rather than letting it grow
linearly. Use `both` as the fill mode so the pre-delay state is the
keyframe's `from`, not the element's default — otherwise every item flashes
at full opacity before its delay elapses. Use a decelerating rather than
uniform step if the group has a clear reading order; the source's
`0/40/60/80/110/140/170/180/210` is one such curve.

## Accessibility considerations
Gate the whole animation on `prefers-reduced-motion` — and prefer a
*substitution* over removal, per
`patterns/motion/reduced-motion-decision-model.md`: an instant appearance
with no delay is the correct reduced-motion path here, not a slower
version of the same cascade. Never let the delay gate interaction: the
elements must be focusable, clickable and readable from the first frame,
with the animation affecting only their painted appearance. A stagger long
enough that a keyboard user can tab to an element that has not yet
appeared is a defect.
