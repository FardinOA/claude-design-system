# View-Transition Circular Theme Reveal

**Category:** motion
**Source:** Parth Sharma (parthh.in), inspiration study dated 2026-09-08
**Page/section studied:** the compiled stylesheets — the theme-toggle
animation.
**Evidence type:** DOM-source evidence — `@keyframes circle-expand` and
`@keyframes theme-circle-expand` were read directly, alongside 21
`view-transition` references and a theme-swapped custom cursor
(`--app-cursor: url(/cursor.svg) 6 5, auto` /
`url(/cursor-dark.svg) 6 5, auto`).

## At a glance
**Classification (A–E):** B — Category convention (animated theme
toggles) executed with the platform primitive rather than with per-element
transitions.
**Why this works, in one sentence:** A theme switch is one whole-page
state change, so animating it as a single clip-path reveal from the
toggle's own position is both cheaper and more legible than transitioning
every element's colour independently.
**Reuse this when:** a two-theme product has a visible toggle and the
switch currently produces a flash or a ragged multi-element transition.

## Purpose
Making a theme change read as one deliberate event, originating from the
control the user pressed.

## Why it works
The common implementation puts `transition: background-color, color` on a
broad selector. Every element then animates independently: text, borders,
shadows and images cross-fade on their own schedules, images and
non-transitionable properties (`background-image`, SVG fills, shadows in
some engines) snap instantly, and the result is a few hundred milliseconds
of incoherence. It is also expensive — a paint on nearly every element.

The View Transitions API instead snapshots the old page, applies the new
theme, and animates *between the two snapshots*. Because it is one
composited animation over two bitmaps, everything on the page changes in
lockstep — including the properties that could never have been
transitioned. Expanding a circular `clip-path` from the toggle's
coordinates gives the change an origin, so the user reads it as "I did
that" rather than as the page reacting on its own.

Swapping the cursor asset with the theme, as the source does, is the same
idea extended to the pointer: the one element that is definitionally
outside the page snapshot still participates in the change.

## When to use
Two-theme products with an explicit toggle, on browsers where View
Transitions are available, as a progressive enhancement over an instant
switch.

## When NOT to use
Where the switch must be instant for accessibility reasons, and on any
theme change that is *not* user-initiated (a `prefers-color-scheme` change
at sunset should not animate — nobody pressed anything). Also skip it if
the product has more than two themes and the reveal would have to encode
which direction the change went.

## Failure modes
A slow reveal is the main one: anything past ~400ms makes a settings
change feel like a transition sequence, and repeated toggling becomes
unpleasant. Fixed-origin reveals (always from a corner) lose the whole
benefit, since the connection to the control is the point. Because the
animation runs over snapshots, anything mid-animation at capture time is
frozen in the snapshot, so a page with a running marquee or video will
show a visible seam. And without a `@supports`/feature check, browsers
without the API get no switch behaviour at all if the theme change was
coupled to the transition callback rather than performed unconditionally.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** personal
sites, documentation, developer tools — products whose audience toggles
themes deliberately. **Requires:** the API (with an unconditional instant
fallback), the toggle's coordinates, a short duration, and a
reduced-motion path that switches instantly. **Does not work well for:**
non-user-initiated theme changes, three-plus theme systems. **Why:** the
mechanism's value is attributing a global change to a specific press,
which requires there to have been a press.

## Confidence
SOURCE-SUPPORTED. The two keyframes, the view-transition references and
the paired cursor assets were read directly from the shipped stylesheets.
The animation was never seen running, so its duration, easing and origin
behaviour are inferences from the keyframe names, and no
`prefers-reduced-motion` handling was found in the three stylesheets
fetched — flagged as a probable gap in that source, not as part of this
pattern.

## Retrieval metadata
Product category: personal sites, documentation, developer tools, any
two-theme product. Audience: any. Register: any. Primary UX problem:
making a whole-page theme change read as one attributable event. Surface:
whole page, originating at the toggle. Interaction type: click/tap on a
control. Complexity: Low-Medium. Motion intensity: low, single event.
Keywords: view-transitions, theme-toggle, dark-mode, clip-path-reveal,
circle-expand, progressive-enhancement, custom-cursor.

## Implementation notes
Perform the theme change unconditionally; wrap only the *animation* in the
API, so a browser without it still switches:

```js
function setTheme(next, event) {
  const apply = () => root.dataset.theme = next;
  if (!document.startViewTransition ||
      matchMedia('(prefers-reduced-motion: reduce)').matches) return apply();

  root.style.setProperty('--tx', `${event.clientX}px`);
  root.style.setProperty('--ty', `${event.clientY}px`);
  document.startViewTransition(apply);
}
```

```css
@keyframes theme-circle-expand {
  from { clip-path: circle(0 at var(--tx) var(--ty)) }
  to   { clip-path: circle(150% at var(--tx) var(--ty)) }
}
::view-transition-new(root) {
  animation: theme-circle-expand 320ms var(--ease-out-sharp);
}
::view-transition-old(root) { animation: none }
```

Keep the duration in the 250–400ms band. Pause any continuously-animating
element for the duration of the capture to avoid a seam. Swap themed
assets — cursor, icons — as part of the same state change
(`patterns/tokens/paired-theme-token-authoring.md`) so nothing lags a
frame behind.

## Accessibility considerations
Return the instant switch under `prefers-reduced-motion: reduce` — a
large expanding shape is exactly the kind of full-viewport motion that
preference exists to prevent. Query the preference at call time, not once
at load, since it can change mid-session. Never make the animation a
prerequisite for the theme actually changing: if `startViewTransition` is
absent or throws, the theme must still switch. Ensure the toggle
communicates its state to assistive technology (`aria-pressed`, or a
label that names the target theme) — the animation conveys the change to
sighted users only.
