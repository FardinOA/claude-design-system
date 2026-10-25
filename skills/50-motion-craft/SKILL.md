---
name: motion-craft
description: Use this skill when the implementation-level craft of an animation or micro-interaction is decided or reviewed: duration, easing, spring config, transform-origin, clip-path, gesture physics, animated-property cost. Trigger on "does this animation feel right," "review this transition," "what easing should I use," "make this button feel responsive," "this animation feels janky."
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

**Satellite files** — every-invocation gates stay here (frequency table,
rules, §6 trees with §7's curve values, §9 review format, §10-§11):

| File | Holds | Read when |
|---|---|---|
| `css-techniques.md` | §7: press, popover origin, tooltip delay-skip, transitions vs. keyframes, blur crossfade, `@starting-style`, transforms, `clip-path` | implementing/reviewing one of those patterns |
| `gestures-and-springs.md` | §7: drag momentum, damping, pointer capture; spring config | §6.4 says Spring, or drag/swipe/dismiss |
| `performance-stagger-accessibility.md` | §7: compositor-only, CSS-var thrash, Framer shorthand, WAAPI; stagger; reduced-motion/hover-gate code | load-sensitive motion, a staggered list, or writing the fallback |
| `component-building-and-debugging.md` | §7: Sonner principles; debugging | building a reusable motion component, or motion feels off |
| `philosophy.md` | §2 | defending a rule's rationale |
| `anti-patterns.md` | §8 | naming a failure mode in findings |
| `references.md` | §12 | another motion skill may own the task, or citing the source |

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

→ moved to `philosophy.md`. Read it when explaining or defending the rationale behind a craft rule.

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
### Popovers are origin-aware; modals are not
### Tooltips skip delay after the first is open
### Transitions over keyframes for anything interruptible
### Use blur to mask an imperfect crossfade
### `@starting-style` for entry animation without JS
### CSS transform mastery
### `clip-path` as an animation tool, not just a shape tool

→ the eight subsections above moved to `css-techniques.md`. Read it when implementing or reviewing one of those patterns.

### Gesture and drag interactions
### Spring configuration

→ moved to `gestures-and-springs.md`. Read it when §6.4 lands on Spring or the work involves drag/swipe/dismiss.

### Performance
### Stagger
### Accessibility

→ moved to `performance-stagger-accessibility.md`. Read it when motion is load-sensitive, a list entrance is staggered, or the reduced-motion/hover-gate fallback is written.

### The Sonner principles (building a component people keep using)
### Debugging

→ moved to `component-building-and-debugging.md`. Read it when building a reusable motion component or debugging motion that feels off.

---

## 8. Anti-patterns

→ moved to `anti-patterns.md`. Read it when writing up findings and naming the failure mode; §5's rules gate each one.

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

→ moved to `references.md` (with the build-order note). Read it when deciding whether a neighbouring motion skill owns the task, or citing the source.
