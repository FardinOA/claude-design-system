---
name: motion-craft
description: Use this skill whenever the actual implementation-level craft of an animation or micro-interaction is being decided or reviewed — exact duration, easing curve, spring config, transform-origin, clip-path technique, gesture/drag physics, or the performance cost of an animated property. Governs the layer beneath `19-motion-principles`' "why does this animate": frequency-gated animation (never animate keyboard-triggered actions), a concrete duration/easing decision tree, spring vs. duration-based motion, CSS transform and clip-path techniques, drag/gesture momentum and damping, and the specific properties/patterns that keep animation off the main thread. Also defines this plugin's Before/After/Why review-table format for critiquing motion code. Trigger on requests like "does this animation feel right," "review this transition," "what easing should I use," "make this button feel responsive," "this animation feels janky," or any code-level animation/gesture implementation — even if the user doesn't name this skill directly. Never let an animation ship whose duration, easing, and triggering frequency weren't each a deliberate decision.
---

# Skill 50 — Motion Craft

**Role modeled:** Design Engineer — the craft/polish layer between
`19-motion-principles`' "why does this animate" and `20-framer-motion`/
`21-gsap`'s "which library" — the exact numbers, curves, and CSS/DOM
techniques that separate a technically-working animation from one that
feels right
**Consulted:** after `19-motion-principles` has established that an
animation is justified, when the actual implementation values (duration,
easing, spring config) or techniques (clip-path, transform-origin,
gesture physics) are being chosen or reviewed
**Depends on:** `19-motion-principles` (the "why" this skill's "how"
serves), `09-component-design` (states this skill adds feedback motion
to), `23-microinteractions` (the trigger/rules/feedback/loop structure
this skill supplies exact values for)
**Feeds into:** `20-framer-motion`, `21-gsap` (implementation), `29-
performance-engineer` (the transform/opacity-only discipline), `30-
accessibility-specialist` (`prefers-reduced-motion`), `35-code-review`
(this skill's review-table format for motion-specific findings)

---

## 1. Purpose

`19-motion-principles` decides *whether* and *why* something should
animate. This skill governs everything after that decision is already
made: the exact duration, the specific easing curve, whether to use a
spring or a fixed-duration transition, which CSS property actually
moves, and the dozen small implementation choices (transform-origin,
clip-path, pointer capture, stagger timing) that determine whether the
result feels engineered or merely functional.

Most of what separates polished software from merely-working software
lives here, in details nobody consciously notices. That's the point —
when every one of these choices is correct, the interface simply feels
right, and the user never has to think about why.

---

## 2. Philosophy

**Taste is trained, not innate.** Good taste is a trained instinct —
the ability to recognize what elevates an interface, developed by
studying great work, reverse-engineering why it feels the way it does,
and practicing relentlessly. It is not a fixed personal preference, and
it is not optional for this skill's work.

**Unseen details compound.** Most of what's governed here — a
transform-origin that matches its trigger, a tooltip that skips its
delay on the second hover, a button that scales 3% on press — is never
consciously noticed individually. That's exactly the goal: when a
detail matches what someone already assumes should happen, they proceed
without a second thought. As Paul Graham put it, "all those unseen
details combine to produce something that's just stunning, like a
thousand barely audible voices all singing in tune." Every rule below
exists because the aggregate of invisible correctness is what people
actually respond to.

**Beauty is leverage.** In a market where most software is functionally
good enough, the interaction quality is a real, measurable
differentiator in what people choose to keep using — not a decorative
afterthought applied after the product works.

---

## 3. Mental Models

**Frequency Gates Animation.** The single most important question
before writing any animation code is *how often will a user see this*
— not whether it would look good in isolation:

| Frequency | Decision |
|---|---|
| 100+ times/day (keyboard shortcuts, command-palette toggle) | No animation. Ever. |
| Tens of times/day (hover effects, list navigation) | Remove, or drastically reduce |
| Occasional (modals, drawers, toasts) | Standard animation |
| Rare / first-time (onboarding, feedback forms, celebrations) | Delight is affordable here |

A command palette used hundreds of times a day is *faster* with zero
open/close animation — that absence is the correct, deliberate choice,
not a missing feature.

**Perceived Performance Is Not the Same as Actual Performance.** A
faster-spinning spinner makes a load feel quicker at an identical
actual load time. A 180ms select animation feels more responsive than
a 400ms one running the same logic. Skipping a tooltip's delay (and its
entrance animation) on the second-and-later hover, once one tooltip is
already open, makes an entire toolbar feel faster. Easing amplifies
this further — `ease-out` at 200ms *feels* faster than `ease-in` at
200ms, because the user sees movement immediately instead of waiting
through the slow start, at exactly the moment they're watching closest.

**Asymmetric Enter/Exit Timing.** Slow where the user is deciding, fast
where the system is responding. A hold-to-delete interaction can take
2 full seconds of deliberate, linear press-and-hold — but the moment
the user releases (whether completing or aborting the action), the
response must be fast (≈200ms, `ease-out`). Matching entrance and exit
speed is a default, not a decision — it should be justified same as
any other timing choice.

**Cohesion Over Isolated Correctness.** An individually well-tuned
animation can still feel wrong if it doesn't match the personality of
the thing it's attached to. Sonner's toast animation is intentionally
slightly slower than typical UI motion and uses `ease` rather than
`ease-out`, because that's what reads as elegant for that specific
component's register — a playful component can be bouncier, a
professional dashboard should be crisp and fast. Tune motion to the
component's register (`01-design-philosophy` §3), not to a single
universal "good" timing value.

**Springs vs. Duration-Based Motion.** A spring simulates real physics
and settles based on physical parameters (stiffness, damping) rather
than a fixed clock — it's the right tool for drag interactions with
momentum, anything that should feel "alive," and any gesture that can
be interrupted mid-motion, because springs retain velocity through an
interruption while CSS transitions/keyframes restart from zero. A
fixed-duration transition is the right tool for everything else —
predictable, deterministic UI state changes where "settles naturally"
isn't the goal, "arrives on schedule" is.

---

## 4. Principles

1. **Animation frequency, not animation quality, is the first gate** —
   a beautifully-tuned animation on a 100×/day action is still wrong.
2. **Every animation answers a specific "why"** (state indication,
   spatial consistency, feedback, explanation, preventing a jarring
   change) — `19-motion-principles`' rule, restated at the
   implementation level: if the honest answer is "it looks cool" and
   the element is seen often, don't build it.
3. **Only `transform` and `opacity` animate by default** — anything
   else (`padding`, `margin`, `height`, `width`) costs layout and paint,
   not just compositing.
4. **UI animation duration stays under 300ms**; marketing/explanatory
   motion is the deliberate exception, not the default.
5. **Custom easing curves are used, not the built-in CSS defaults** —
   the standard `ease`/`ease-in`/`ease-out` lack the punch that reads as
   intentional.
6. **Interruptible interactions use CSS transitions, not keyframes** —
   anything that can be triggered rapidly (toasts, rapid toggles) needs
   to retarget smoothly, not restart from zero.
7. **Nothing animates from or to a fully-collapsed state** — `scale(0)`
   or true `0` opacity-from-nothing reads as materializing from
   nowhere; start from a visible-but-faint state instead.
8. **`prefers-reduced-motion` reduces motion, it doesn't remove all
   animation** — opacity/color transitions that aid comprehension stay;
   movement and position animation goes.

---

## 5. Rules

- Never animate a keyboard-initiated action that fires 100+ times/day —
  no exceptions for how good the animation looks.
- Never use `ease-in` for a UI animation — it delays the initial
  movement exactly when the user is watching most closely, and makes
  an identical duration feel slower than `ease-out`.
- Never animate an element in from `scale(0)` — combine a visible
  starting scale (`0.9`–`0.95`) with `opacity: 0` instead.
- Never leave `transform-origin: center` on a popover anchored to a
  trigger — bind it to the trigger's position. **Modals are the
  explicit exception**: they're not anchored to a trigger, so centered
  origin is correct for them.
- Never animate `padding`, `margin`, `width`, or `height` for anything
  performance-sensitive — animate `transform`/`opacity` and simulate
  size changes with `scale`/`clip-path` instead.
- Never set a CSS custom property on a parent purely to drive a
  per-frame animated value read by many children — it triggers a style
  recalculation across the whole subtree. Set `transform` directly on
  the element that's actually moving.
- Never rely on Framer Motion's shorthand `x`/`y`/`scale` props where
  hardware acceleration matters under load — they run through
  `requestAnimationFrame` on the main thread; use the full `transform`
  string for GPU compositing.
- Never gate a hover animation without `@media (hover: hover) and
  (pointer: fine)` — touch devices fire hover-on-tap and produce false
  positives otherwise.
- Never let a drag gesture ignore additional touch points after it's
  already started — switching fingers mid-drag without this guard
  makes the element jump.
- Never block user interaction while a stagger sequence is still
  playing — stagger is decorative, not a gate.
- Never ship a scroll-reactive or otherwise non-trivial animation
  without a `prefers-reduced-motion` fallback (`30-accessibility-
  specialist`).

---

## 6. Decision Trees

### 6.1 "Should this even animate?"
```
How often will a user encounter this specific animation?
├─ 100+ times/day (keyboard shortcuts, palette toggle) → No animation.
├─ Tens of times/day (hover, list nav) → Remove, or drastically reduce.
├─ Occasional (modal, drawer, toast) → Standard animation is fine.
└─ Rare/first-time (onboarding, celebration) → Delight is affordable.

Then, regardless of frequency: does it answer state-change, spatial
consistency, feedback, explanation, or "prevents a jarring change"?
├─ Yes → Proceed to 6.2/6.3.
└─ No, the honest reason is "it looks cool" → Don't build it if the
   element is seen often (19-motion-principles' "why" gate).
```

### 6.2 "What easing should this use?"
```
Is the element entering or exiting the screen/DOM?
├─ Yes → ease-out (starts fast, reads as responsive).
└─ No →
   Is it moving/morphing while already on screen?
   ├─ Yes → ease-in-out (natural accelerate/decelerate).
   └─ No →
      Is it a hover or color change?
      ├─ Yes → ease.
      └─ No →
         Is it constant motion (marquee, progress bar)?
         ├─ Yes → linear.
         └─ Default → ease-out.

Always substitute the built-in CSS curve for a stronger custom
cubic-bezier (see §7's curve values) — the defaults read as weak.
```

### 6.3 "How long should it run?"
```
| Element                    | Duration      |
|----------------------------|---------------|
| Button press feedback      | 100–160ms     |
| Tooltips, small popovers   | 125–200ms     |
| Dropdowns, selects         | 150–250ms     |
| Modals, drawers            | 200–500ms     |
| Marketing/explanatory      | can be longer |

Rule of thumb: UI animation stays under 300ms. A faster duration on an
identical action reads as more responsive even when nothing else
changed.
```

### 6.4 "Spring or fixed duration?"
```
Can the interaction be interrupted mid-motion by further user input
(drag, rapid re-trigger), or does it need to feel physically "alive"
(momentum, Dynamic-Island-style presence)?
├─ Yes → Spring — it retains velocity through interruption; CSS
│  transitions/keyframes restart from zero and will visibly stutter.
└─ No, it's a deterministic state change with no physical metaphor →
   Fixed-duration transition with the curve from 6.2.
```

---

## 7. Best Practices

### Custom easing curves

The built-in CSS easings are too weak to read as intentional. Use
stronger custom variants:

```css
/* Strong ease-out for UI interactions */
--ease-out: cubic-bezier(0.23, 1, 0.32, 1);

/* Strong ease-in-out for on-screen movement */
--ease-in-out: cubic-bezier(0.77, 0, 0.175, 1);

/* iOS-like drawer curve (from Ionic Framework) */
--ease-drawer: cubic-bezier(0.32, 0.72, 0, 1);
```

Don't invent curves from scratch — [easing.dev](https://easing.dev/)
and [easings.co](https://easings.co/) have stronger, tested variants of
the standard curves.

### Buttons must feel responsive

```css
.button {
  transition: transform 160ms ease-out;
}
.button:active {
  transform: scale(0.97); /* keep the range subtle: 0.95–0.98 */
}
```

Applies to any pressable element, not just `<button>`.

### Popovers are origin-aware; modals are not

```css
.popover {
  transform-origin: var(--transform-origin); /* set to the trigger */
}
```

`transform-origin: center` is wrong for almost every trigger-anchored
popover — but correct, and the explicit exception, for modals, which
aren't anchored to a specific trigger.

### Tooltips skip delay after the first is open

Delay before the *first* tooltip's appearance prevents accidental
activation. Once one tooltip is open, adjacent tooltips should open
instantly, no animation, no delay — it reads as faster without
defeating the original delay's purpose.

```css
.tooltip {
  transition: transform 125ms ease-out, opacity 125ms ease-out;
  transform-origin: var(--transform-origin);
}
.tooltip[data-starting-style],
.tooltip[data-ending-style] {
  opacity: 0;
  transform: scale(0.97);
}
.tooltip[data-instant] {
  transition-duration: 0ms; /* subsequent tooltips */
}
```

### Transitions over keyframes for anything interruptible

```css
/* Interruptible — retargets smoothly, good for UI */
.toast {
  transition: transform 400ms ease;
}

/* Not interruptible — restarts from zero, avoid for dynamic UI */
@keyframes slideIn {
  from { transform: translateY(100%); }
  to { transform: translateY(0); }
}
```

### Use blur to mask an imperfect crossfade

When two states crossfade and no combination of easing/duration makes
it feel clean, add `filter: blur(2px)` during the transition — it
blends the two overlapping states into one perceived transformation
instead of two objects visibly swapping. Keep blur under ~20px; it's
expensive, especially in Safari.

```css
.button-content {
  transition: filter 200ms ease, opacity 200ms ease;
}
.button-content.transitioning {
  filter: blur(2px);
  opacity: 0.7;
}
```

### `@starting-style` for entry animation without JS

```css
.toast {
  opacity: 1;
  transform: translateY(0);
  transition: opacity 400ms ease, transform 400ms ease;

  @starting-style {
    opacity: 0;
    transform: translateY(100%);
  }
}
```

Replaces the `useEffect(() => setMounted(true), [])` + `data-mounted`
pattern where browser support allows; fall back to that pattern
otherwise.

### CSS transform mastery

- **Percentage `translate()` is relative to the element's own size** —
  `translateY(100%)` moves an element by its own height regardless of
  actual pixel dimensions (how Sonner positions toasts, how Vaul hides
  a drawer pre-entrance). Prefer this over hardcoded pixel offsets.
- **`scale()` scales children too** — unlike `width`/`height`, scaling
  a button on press proportionally scales its icon and label content.
  This is a feature: it reinforces that the whole element responded.
- **3D transforms create real depth** — `rotateX()`/`rotateY()` with
  `transform-style: preserve-3d` produce genuine 3D effects (orbiting,
  coin-flips) without JavaScript or a canvas library.

### `clip-path` as an animation tool, not just a shape tool

`clip-path: inset(top right bottom left)` defines a rectangular
clipping region; each value "eats" into the element from that side.

```css
.overlay {
  clip-path: inset(0 100% 0 0); /* fully hidden from the right */
  transition: clip-path 200ms ease-out;
}
.button:active .overlay {
  clip-path: inset(0 0 0 0); /* fully revealed */
  transition: clip-path 2s linear; /* slow, deliberate hold */
}
```

Reusable techniques built on this primitive:

- **Perfect-color tab transitions** — duplicate the tab list, style the
  copy as "active" (different background/text color), clip the copy so
  only the active tab shows, animate the clip on tab change. Produces a
  seamless color transition timing individual color transitions can't
  match.
- **Hold-to-delete** — `inset(0 100% 0 0)` → `inset(0 0 0 0)` over 2s
  `linear` on `:active`; snap back with 200ms `ease-out` on release
  (the Asymmetric Enter/Exit Timing model, §3). Pair with
  `scale(0.97)` on the button itself.
- **Scroll-triggered image reveals** — start `inset(0 0 100% 0)`
  (hidden from bottom), animate to `inset(0 0 0 0)` on viewport entry
  via `IntersectionObserver` or `useInView({ once: true, margin:
  "-100px" })`.
- **Comparison sliders** — overlay two images, clip the top one with
  `inset(0 50% 0 0)`, drive the right-inset value from drag position.
  No extra DOM elements, fully hardware-accelerated.

### Gesture and drag interactions

- **Momentum, not just distance, triggers dismissal.** Compute
  `velocity = Math.abs(dragDistance) / elapsedTime`; dismiss if
  velocity exceeds roughly `0.11`, regardless of whether the distance
  threshold was crossed — a quick flick should be enough on its own.
- **Damping at boundaries, not a hard stop.** Dragging past a natural
  boundary (a drawer already at its top) should move less the further
  it's pulled, not stop dead — friction reads as physical, a hard wall
  doesn't.
- **Pointer capture once dragging starts**, so the drag continues even
  if the pointer leaves the element's bounds.
- **Ignore additional touch points after the drag begins** — without
  this, switching fingers mid-drag makes the element jump to the new
  touch's position.

### Spring configuration

```js
// Apple's approach — easier to reason about
{ type: "spring", duration: 0.5, bounce: 0.2 }

// Traditional physics — more control
{ type: "spring", mass: 1, stiffness: 100, damping: 10 }
```

Keep `bounce` subtle (0.1–0.3) when used at all; avoid bounce in most
UI contexts, reserve it for drag-to-dismiss and explicitly playful
interactions. Spring-based mouse-tracking (`useSpring` interpolating
raw pointer position) is legitimate specifically because it's
decorative — never apply the same technique to a functional data
visualization, where no animation beats an artificially-smoothed one.

### Performance

- **Only `transform` and `opacity` skip layout and paint** — everything
  else costs a rendering step animating `padding`/`margin`/`height`/
  `width` doesn't.
- **A CSS custom property set on a parent recalculates every child** —
  in a list with many items, updating a shared `--offset` variable on
  the container is expensive; set `transform` directly on the one
  element that's actually moving.
- **Framer Motion's `x`/`y`/`scale` shorthand is not hardware-
  accelerated** — it runs via `requestAnimationFrame` on the main
  thread and drops frames when that thread is busy (page load,
  script execution). Use the full `transform: "translateX(100px)"`
  string for GPU compositing.
- **CSS animations survive main-thread load better than JS-driven
  ones** — use CSS for predetermined animations, reserve JS-driven
  motion for genuinely dynamic/interruptible cases.
- **WAAPI gives JS control with CSS performance** when programmatic
  control is actually needed:
  ```js
  element.animate(
    [{ clipPath: 'inset(0 0 100% 0)' }, { clipPath: 'inset(0 0 0 0)' }],
    { duration: 1000, fill: 'forwards', easing: 'cubic-bezier(0.77,0,0.175,1)' }
  );
  ```

### Stagger

```css
.item:nth-child(1) { animation-delay: 0ms; }
.item:nth-child(2) { animation-delay: 50ms; }
.item:nth-child(3) { animation-delay: 100ms; }
```

Keep delays short (30–80ms between items) — longer reads as slow, not
elegant. Stagger is decorative: never block interaction while it plays.

### Accessibility

```css
@media (prefers-reduced-motion: reduce) {
  .element {
    animation: fade 0.2s ease; /* comprehension-aiding transitions stay */
    /* no transform-based movement */
  }
}
```
```jsx
const shouldReduceMotion = useReducedMotion();
const closedX = shouldReduceMotion ? 0 : '-100%';
```

Gate hover-only motion behind `@media (hover: hover) and (pointer:
fine)` — touch devices fire hover-on-tap and produce false positives
without it.

### The Sonner principles (building a component people keep using)

1. **Minimal developer friction** — no hooks, no context, no setup
   ceremony; one mount point, call from anywhere. Adoption friction is
   real cost.
2. **Good defaults matter more than options** — most consumers never
   customize; the shipped default has to already be excellent.
3. **Handle edge cases invisibly** — pause timers on a hidden tab, fill
   visual gaps between stacked elements to preserve hover state,
   capture pointer events during drag. Nobody notices these when
   they're right, which is exactly correct.
4. **Transitions over keyframes for anything added rapidly** —
   restated from §4/§7 because it's the single most load-bearing
   implementation choice for list-like dynamic UI.
5. **Match motion to the component's register** — see Cohesion, §3.

### Debugging

- **Play in slow motion** (2–5×) to catch what's invisible at full
  speed: colors overlapping instead of blending, easing that starts or
  stops abruptly, a `transform-origin` anchored to the wrong point,
  multiple animated properties drifting out of sync.
- **Step frame-by-frame** in the browser's animation inspector for
  timing issues between coordinated properties.
- **Test gesture interactions on a real device**, not only a simulator
  — touch/drag physics on a simulator routinely feel different from
  hardware.
- **Review with fresh eyes the next day** — imperfections that were
  invisible during implementation are often obvious 24 hours later.

---

## 8. Anti-patterns

- **Animating a 100×/day keyboard action.** A command-palette toggle or
  shortcut-triggered action with any entrance/exit animation at all —
  no duration is short enough to make this correct; remove it.
- **`ease-in` on a UI element.** Delays visible movement exactly when
  the user is watching closest, making an objectively equal duration
  feel slower.
- **Entering from `scale(0)`.** Reads as materializing from nothing
  instead of a natural entrance.
- **`transform-origin: center` on a trigger-anchored popover.** Scales
  from the wrong point; the one legitimate exception is a modal.
- **Animating layout-triggering properties** (`padding`, `margin`,
  `width`, `height`) for anything performance-sensitive.
- **A shared CSS custom property driving many children's per-frame
  motion** — cheap-looking code, expensive style recalculation.
- **Framer Motion `x`/`y`/`scale` shorthand relied on for a heavy,
  load-sensitive animation** — drops frames under main-thread pressure;
  use the full `transform` string.
- **All list items appearing at once**, with no stagger, on any
  meaningful list-entrance moment.
- **Identical enter and exit speed** by default, with no stated reason
  — see Asymmetric Enter/Exit Timing, §3.
- **Hover animation with no `(hover: hover) and (pointer: fine)`
  gate** — false-positive triggers on every touch tap.
- **A scroll-reactive or otherwise non-trivial animation shipped with
  no `prefers-reduced-motion` fallback.**

---

## 9. Examples

**Review output format (required for this skill's findings):** a single
markdown table with `Before | After | Why` columns — one row per issue,
not a bulleted "Before: / After:" list. This is the format `35-code-
review` should render motion-specific findings in when this skill's
rules are the ones being applied:

| Before | After | Why |
|---|---|---|
| `transition: all 300ms` | `transition: transform 200ms ease-out` | Specify exact properties; avoid `all` |
| `transform: scale(0)` | `transform: scale(0.95); opacity: 0` | Nothing in the real world appears from nothing |
| `ease-in` on dropdown | `ease-out` with a custom curve | `ease-in` feels sluggish; `ease-out` gives instant feedback |
| No `:active` state on button | `transform: scale(0.97)` on `:active` | Buttons must feel responsive to press |
| `transform-origin: center` on popover | `transform-origin: var(--transform-origin)` | Popovers scale from their trigger (modals are the exception — they stay centered) |

**Weak review (unusable — no table, no "why"):**
> The transition uses `all` which is bad. Also the scale animation
> starts from 0 which looks weird.

**Strong review (this skill's actual required shape):** the table
above, every row naming the specific property/value changed and the
mechanism (not just "looks weird") behind the fix.

---

## 10. Checklists

**Review checklist — apply to any animation/interaction code:**
- [ ] `transition: all` narrowed to exact properties
- [ ] `scale(0)` entrance replaced with `scale(0.9–0.95)` + `opacity: 0`
- [ ] No `ease-in` on a UI (non-marketing) element
- [ ] Popover `transform-origin` bound to its trigger (modals excepted)
- [ ] No animation on a keyboard-triggered, 100+/day action
- [ ] UI animation duration ≤ ~300ms, matched against §6.3's table
- [ ] Hover animation gated behind `(hover: hover) and (pointer: fine)`
- [ ] Rapidly-retriggered elements use transitions, not keyframes
- [ ] Framer Motion heavy/load-sensitive motion uses full `transform`
      string, not the `x`/`y`/`scale` shorthand
- [ ] Enter and exit speeds are a deliberate choice, not accidentally
      identical
- [ ] List-entrance moments are staggered (30–80ms), not simultaneous
- [ ] `prefers-reduced-motion` fallback present for any non-trivial
      motion
- [ ] Drag/gesture interactions handle momentum-based dismissal,
      boundary damping, pointer capture, and multi-touch protection

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Frequency gating | Animation present on a 100+/day action | Frequency checked first; high-frequency actions animate minimally or not at all |
| Timing & easing | Default/built-in easing, arbitrary duration | Custom curve matched to §6.2's tree, duration matched to §6.3's table |
| Spatial awareness | `transform-origin`/`clip-path` unused or default | Popovers origin-aware, transformations use `clip-path`/`transform` deliberately |
| Performance | Animates layout-triggering properties, or unnecessary CSS-var thrashing | Only `transform`/`opacity` animate; heavy motion off the main thread |
| Interruptibility | Keyframes on rapidly-retriggered elements | Transitions used wherever interruption/retargeting can occur |
| Accessibility | No `prefers-reduced-motion` or hover-gate handling | Reduced-motion fallback present; hover gated to fine-pointer devices |
| Craft cohesion | Motion identical regardless of component register | Timing/easing/bounce tuned to match the specific component's personality |

---

## 12. References

- `19-motion-principles` — the "why" layer this skill's "how" serves;
  every animation this skill helps implement must already have passed
  that skill's purpose test.
- `51-motion-implementation` — the construction skill that actually
  writes the code, running a build sequence that cites this skill's
  tables rather than re-deriving them; consult that skill when the task
  is "build this animation," not "what value should I use."
- `52-motion-vocabulary` — the reverse-lookup glossary for naming an
  effect described in feel rather than technical terms; consult that
  skill when the task is "what is this called," not "what value should
  I use."
- `20-framer-motion`, `21-gsap` — the library-specific implementation
  skills this one supplies exact duration/easing/spring values for.
- `53-apple-fluid-motion` — the deeper, gesture-specific layer for
  anything a user can grab mid-flight (drag, swipe, sheets); this skill
  covers standard, non-interruptible UI motion, that one covers springs
  as the default, velocity handoff, and momentum projection.
- `54-motion-opportunity-audit` — the read-only sweep that finds
  candidates for this skill's tables to begin with; it gates every
  candidate against this skill's frequency/duration model before
  reporting it.
- `/improve-animations` (`commands/improve-animations.md`) — audits
  already-shipped motion across a codebase; every one of its 8 audit
  categories cites this skill's values rather than re-deriving them.
- `23-microinteractions` — the trigger/rules/feedback/loop structure;
  this skill is where that structure's actual timing values come from.
- `09-component-design` — states (hover/focus/active/loading) this
  skill's button/popover/tooltip techniques attach motion to.
- `29-performance-engineer` — the transform/opacity-only and
  off-main-thread discipline this skill enforces at the CSS/JS level.
- `30-accessibility-specialist` — `prefers-reduced-motion` and
  touch/hover gating requirements this skill's Rules restate at the
  implementation level.
- `35-code-review` — where this skill's Before/After/Why table format
  is the expected shape for any motion-specific finding.
- Sourced from Emil Kowalski's published design-engineering practice
  (Sonner; Vercel) — the frequency-gating model, the easing/duration
  tables, the clip-path and gesture techniques, and the Sonner-specific
  component-building principles in §7 all originate there.

---

**Next in build order:** none — skill 50 is the most recently added.
Consult it alongside `19-motion-principles`, `20-framer-motion`/
`21-gsap`, and `23-microinteractions` rather than in strict sequence;
see `CLAUDE.md`'s Animation row for where it sits in the routing chain.
