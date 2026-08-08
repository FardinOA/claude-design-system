---
name: apple-fluid-motion
description: Apple's gesture-driven, spring-physics approach to interface motion (Designing Fluid Interfaces, WWDC 2018), translated for the web — springs and interruptibility as the default rather than fixed-duration CSS, velocity handoff between drag and animation, momentum projection, rubber-banding, and the translucent-materials/depth system that goes with it. Use when building or reviewing gesture-driven UI — drag, swipe, sheets, pull-to-refresh, anything a user can grab mid-motion — not for standard, non-gesture UI motion, which `50-motion-craft`/`51-motion-implementation` already cover. Also governs Apple's optical-sizing typography discipline and the three independent reduced-motion/transparency/contrast accessibility signals. Trigger on requests like "make this drag feel like iOS," "add momentum to this swipe," "this animation feels stiff when I interrupt it," "glassmorphism nav bar," or any spring/gesture/translucency implementation — even if the user doesn't name Apple directly. Never use a fixed-duration CSS transition for anything a user's pointer can interrupt mid-flight.
---

# Skill 53 — Apple Fluid Motion

**Role modeled:** the design-engineering discipline behind Apple's own
interfaces — gesture and spring physics specifically, not general UI
motion
**Consulted:** for gesture-driven, interruptible, physically-simulated
motion — drag, swipe, sheets, pull-to-refresh, anything a pointer can
grab mid-flight; not consulted for standard fixed-duration UI motion
(hover, dropdown, modal, toast), which stays with `50-motion-craft`/
`51-motion-implementation`
**Depends on:** `references/apple-hig.md` (the philosophical foundation
— Clarity/Deference/Depth, and the register caveat that Apple's own
critically-damped default is *Apple's* register, not a universal
spec), `52-motion-vocabulary` (spring/damping/momentum/velocity/
interruptible are defined there; this skill applies them at
implementation depth, not redefines them)
**Feeds into:** `20-framer-motion` (spring config implementation),
`51-motion-implementation` (routes here when the tool-ladder decision
lands on "gesture, needs a spring"), `30-accessibility-specialist`
(the three reduced-motion/transparency/contrast signals), `04-typography`
(optical sizing extends its leading/tracking model)

---

## 1. Purpose

`50-motion-craft` and `51-motion-implementation` cover general UI
motion — fixed durations, CSS easing curves, the cheapest tool that
works. This skill is the deeper, more specialized layer underneath
anything a user's pointer can actually grab: gesture-driven interfaces
where a fixed-duration transition is the wrong tool by construction,
because it can't be smoothly interrupted, redirected, or handed a live
velocity. Apple's own material — chiefly *Designing Fluid Interfaces*
(WWDC 2018) — is the source, distilled and translated to the web
platform (CSS, Pointer Events, `requestAnimationFrame`, spring
libraries like Motion/Framer Motion).

The through-line: an interface feels alive when motion starts from the
*current* on-screen value, inherits the user's velocity, projects
momentum forward, and can be grabbed and reversed at any instant.
Springs are the tool that makes this possible, because they are
inherently interruptible and velocity-aware — a fixed-duration
animation, no matter how well-tuned its easing curve, cannot do this.

---

## 2. Philosophy

**"When we align the interface to the way we think and move, something
magical happens — it stops feeling like a computer and starts feeling
like a seamless extension of us."** An interface is fluid when it
behaves like the physical world: things respond instantly, move
continuously, carry momentum, resist at boundaries, and can be
redirected mid-motion.

**Design serves four human needs: safety/predictability, understanding,
achievement, and joy.** Every rule in this skill traces back to one of
these — response and predictable boundaries serve safety; spatial
consistency and hinting serve understanding; momentum and low-latency
feedback serve achievement; materials, typography, and multimodal
feedback serve joy. (The fuller eight-principle design philosophy this
sits inside — Purpose, Agency, Responsibility, Familiarity,
Flexibility, Simplicity, Craft, Delight — lives in
`references/apple-hig.md`, not here; this skill is the motion/gesture
application of it, not the philosophy itself.)

**Apple's specific numbers are Apple's register, not a universal
spec.** A critically-damped, no-overshoot default is calibrated to
Apple's own quiet/restrained/"it just works" character
(`references/apple-hig.md`'s Motion section makes this explicit). A
louder, more playful product has no obligation to converge on it —
matching it regardless of register is the same genericism
`apple-judge`/`awwwards-judge` watch for elsewhere.

---

## 3. Mental Models

**Interruptibility Is the Central Principle, Not a Feature.** "The
thought and the gesture happen in parallel." A user must be able to
grab a moving element mid-flight and reverse it without waiting for the
animation to finish — a closing sheet the user grabs again should
follow the finger, not finish closing first and then reopen. Every
other rule in this skill exists in service of this one.

**Animate From the Presentation Value, Never the Target.** On
interrupt, read the element's *live on-screen* transform and start the
new animation from there. Starting from the logical/target value
instead causes a visible jump — this is the single most common way a
"spring-based" interface still feels janky.

**Behavior, Not a Pre-Scripted Animation.** "Think of animation as a
conversation between you and the object, not something prescribed by
the interface." A fixed-duration animation can't respond to new input
mid-flight; a spring can — new input just changes the target, and the
motion stays continuous.

**Velocity Handoff Is the Seam Between Drag and Animation.** When a
gesture ends, the animation must continue at the finger's exact
velocity, so there's no visible seam between dragging and animating.
This single detail is what most separates "fluid" from "fine."

**Momentum Projection: Animate to Where the Gesture Is Going, Not
Where It Ended.** "Take a small input and make a big output." Don't
snap to the nearest boundary from the release point — project the
resting position from velocity (exactly like scroll deceleration), then
snap to the target nearest *that* projected point. This is what makes a
flick feel like it throws the element.

**Rubber-Banding: Soft Boundaries, Not Hard Stops.** At an edge, resist
progressively instead of stopping dead. A hard stop reads as "frozen";
continuous, increasing resistance reads as "responsive, but there's
nothing more here."

---

## 4. Principles

1. **Respond on pointer-down, not on release** — the moment lag
   appears, directness "falls off a cliff."
2. **Feedback is continuous during the interaction, not just at the
   end** — a drag, slider, or drawer updates 1:1 with the pointer the
   whole way through.
3. **Never lock out input during a transition.**
4. **Every gesture-driven animation starts from the presentation
   value**, never the target value, on interrupt.
5. **Springs, not fixed-duration CSS/keyframes, for anything a user can
   touch** — they're interruptible and velocity-aware by construction.
6. **Decompose 2D motion into independent X and Y springs** — a single
   spring on a 2D distance desyncs when the two axes have different
   velocities.
7. **Enter and exit along the same path** — asymmetric spatial paths
   read as disconnected, not as two intentional moments.
8. **Rubber-band at boundaries; never hard-stop a drag.**
9. **Motion, sound, and haptic feedback fire on the same frame** — any
   latency between them destroys the illusion of one causal event.
10. **Reduced motion, reduced transparency, and increased contrast are
    three independent signals** — each gets its own gentler-but-present
    treatment, never a single blanket "disable everything."

---

## 5. Rules

- Never use a fixed-duration CSS transition or `@keyframes` for
  anything the user's pointer can grab mid-flight — they can't be
  smoothly retargeted; use a spring.
- Never animate an interrupt from the target/logical value — always
  read and animate from the live presentation value.
- Never hard-cut velocity on a gesture reversal — blend it through the
  re-target, or the motion hits a visible "brick wall."
- Never drive 2D gesture motion with a single spring — decompose into
  independent X/Y springs.
- Never snap directly to the release point on a flick — project the
  resting position from velocity first (§7), then snap to the nearest
  target from *that* projected point.
- Never let a panel/sheet/menu exit along a different path than it
  entered, without a stated reason.
- Never stack two translucent surfaces on top of each other —
  legibility collapses.
- Never place flat gray text directly over a blurred/translucent
  surface — raise contrast, weight, and tracking slightly, or put color
  on a solid layer underneath instead.
- Never apply one fixed `letter-spacing` value across every text size —
  large display text wants negative tracking, small text wants
  slightly positive tracking.
- Never treat `prefers-reduced-motion` as "delete the animation" — swap
  to a short opacity cross-fade or static transition; keep
  comprehension-aiding opacity/color changes.
- Never treat `prefers-reduced-transparency` or `prefers-contrast` as
  the same signal as reduced motion — each needs its own explicit
  handling (§7).

---

## 6. Decision Trees

### 6.1 "Does this need a spring, or is a CSS transition fine?"
```
Can the user grab, interrupt, or redirect this motion mid-flight (drag,
swipe, a sheet that can be re-opened while closing)?
├─ Yes → Spring. A fixed-duration transition cannot be smoothly
│  retargeted from an arbitrary interrupted state.
└─ No, it's a deterministic, non-interruptible state change → Use
   `51-motion-implementation`'s tool ladder (§6.2 there) instead — CSS
   transition, @starting-style, CSS animation, or WAAPI, whichever is
   cheapest for that case.
```

### 6.2 "Critically damped, or should it bounce?"
```
Did the gesture that produced this motion carry real momentum (a flick,
a throw, a drag release)?
├─ Yes → Slight bounce is appropriate — damping ≈ 0.8. Overshoot on
│  something that was physically flicked feels right.
└─ No, it's programmatic (a menu fading in, a value updating) →
   Critically damped, damping 1.0, no overshoot. Overshoot on something
   that wasn't physically set in motion feels wrong, not delightful.
```

### 6.3 "Which accessibility signal applies, and how?"
```
Which of the three independent signals is active?
├─ prefers-reduced-motion: reduce → Replace slides/springs/parallax
│  with a short opacity cross-fade or static transition. Drop
│  elastic/overshoot. Keep opacity/color changes that aid comprehension
│  — this is "gentler," not "zero."
├─ prefers-reduced-transparency: reduce → Raise background opacity,
│  drop the blur — make translucent surfaces frostier/solid.
└─ prefers-contrast: more → Move to near-solid backgrounds with a
   defined, contrasting border.

These can co-occur. Handle each independently — satisfying one is not
a substitute for the others.
```

---

## 7. Best Practices

### Response and direct manipulation

```css
/* Feedback lives on the press, and it's instant */
.button:active {
  transform: scale(0.97);
  transition: transform 100ms ease-out;
}
```

- Audit every latency on the input path — debounces, artificial
  timers, transition waits, the legacy ~300ms tap delay. Anything not
  essential is a regression against directness.
- Use Pointer Events with `setPointerCapture` so tracking continues
  even once the pointer leaves the element's bounds, and respect the
  offset from *where the user grabbed it* — snapping to the element's
  center on grab breaks the illusion immediately.

```js
el.addEventListener('pointerdown', (e) => {
  el.setPointerCapture(e.pointerId);
  const grabOffset = e.clientY - el.getBoundingClientRect().top; // respect where they grabbed
  // ...track position + timestamp history for velocity
});
```

Track a short velocity/position history (the last few `pointermove`
events), not just the current point — velocity at release is what
feeds §7's Velocity Handoff.

### Spring parameters — damping and response, not mass/stiffness/damping

Apple deliberately replaced the physics triplet with two
designer-friendly parameters:

- **Damping ratio** — controls overshoot. `1.0` = critically damped, no
  bounce. `< 1.0` = overshoots and oscillates; lower is bouncier.
- **Response** — how quickly the value reaches the target, in seconds.
  Lower is snappier. This is *not* duration — a spring has no fixed
  duration; settle time emerges from the parameters.

| Interaction | Damping | Response |
|---|---|---|
| Move / reposition (e.g. picture-in-picture) | `1.0` | `0.4` |
| Rotation | `0.8` | `0.4` |
| Drawer / sheet | `0.8` | `0.3` |

```js
import { animate } from 'motion';

// Critically damped default (no overshoot)
animate(el, { y: 0 }, { type: 'spring', bounce: 0, duration: 0.4 });

// Momentum interaction — a little bounce, only because a flick preceded it
animate(el, { y: target }, { type: 'spring', bounce: 0.2, duration: 0.4 });
```

Motion/Framer Motion's `bounce` + `duration` spring API maps closely to
damping + response. A safe house style: `damping: 1.0` springs
everywhere by default; reserve bounce for momentum-driven, physical
interactions (Decision Tree 6.2).

### Velocity handoff

Pass the pointer's release velocity as the spring's initial velocity.
Some spring APIs want *relative* velocity, normalized by the remaining
distance to the target:

```
relativeVelocity = gestureVelocity / (targetValue − currentValue)
```

Example: element at `y=50`, target `y=150` (100px to go), finger moving
50px/s → initial spring velocity = `50 / 100 = 0.5`. Motion/Framer
Motion take absolute px/s velocity directly (`velocity` option), so you
usually hand it the raw value.

### Momentum projection

Apple's exact projection function, from the *Designing Fluid
Interfaces* sample code:

```js
// decelerationRate — 0.998 for normal scroll feel; 0.99 for snappier
function project(initialVelocity /* px/s */, decelerationRate = 0.998) {
  return (initialVelocity / 1000) * decelerationRate / (1 - decelerationRate);
}

const projectedEndpoint = currentPosition + project(releaseVelocity);
const target = nearestSnapPoint(projectedEndpoint);      // choose target from the projection
animateSpringTo(target, { velocity: releaseVelocity });  // then hand off velocity (above)
```

The physics-textbook `v²/(2·decel)` form is *not* what Apple ships —
use the exponential-decay form above. This is the standard behavior in
good bottom-sheets and carousels (Vaul, Embla).

### Rubber-banding

```js
// The further past the bound, the less the element follows — real things slow before they stop
function rubberband(overshoot, dimension, constant = 0.55) {
  return (overshoot * dimension * constant) / (dimension + constant * Math.abs(overshoot));
}
```

### Spatial consistency and hinting

- Anchor interactions to their source — a menu, popover, or sheet
  should originate from the element that triggered it (`transform-
  origin` bound to the trigger), the same origin-awareness
  `51-motion-implementation`'s recipes apply to popovers generally.
- Mirror the easing on reversible transitions so the outbound path
  matches the return path.
- Intermediate motion should telegraph the outcome, not just
  interpolate blindly toward it — Control Center modules "grow up and
  out toward your finger" rather than simply fading in place.

### Gesture design details

- **Tap:** highlight on touch-down (instant), commit on touch-up. Add
  ~10px of hysteresis/hit padding, and allow cancel-by-dragging-away.
- **Drag/swipe:** require a small movement threshold (~10px hysteresis)
  before committing to a direction, then track 1:1.
- **Detect all plausible gestures in parallel from the first move**,
  then cancel the losers once intent is clear. Avoid recognizers that
  only report a final state (`swipeleft`-type events) — they discard
  the continuous tracking feedback needs.
- **Minimize disambiguation delays** — double-tap detection
  unavoidably delays single-tap response; only pay that cost where
  double-tap genuinely exists.

### Frame-level smoothness

- Keep the per-frame positional change below the perception threshold
  to avoid strobing.
- For very fast motion, a subtle motion blur/stretch encodes speed
  better than a hard, sharp streak.
- Animate only compositor-friendly properties (`transform`, `opacity`)
  and hint with `will-change` where motion is imminent — the same
  discipline `50-motion-craft` §5 enforces for standard UI motion.

### Materials and depth

Translucent materials act as a floating functional layer that brings
structure without stealing focus — a deliberate depth-treatment choice
(`45-art-director` §3's Depth & Materiality model), specified here at
implementation depth:

```css
.toolbar {
  background: rgba(255, 255, 255, 0.6);
  backdrop-filter: blur(20px) saturate(180%);
  border-top: 1px solid rgba(255, 255, 255, 0.4); /* bright top edge = light catching the material */
}
```

- Build nav/toolbars/sheets as translucent layers with content
  scrolling underneath — not opaque bars that consume a fixed strip.
- Material weight encodes hierarchy: darker/heavier materials separate
  structural regions (sidebars); lighter materials draw attention to
  interactive elements (buttons). Never stack a light translucent
  surface on another.
- Bigger surfaces read as thicker: stronger blur + a deeper shadow than
  small chips; consider context-aware shadow (heavier over busy/text
  content, lighter over plain backgrounds).
- Dim to focus, separate to keep flow: a modal task pairs the surface
  with a dimming scrim and pushes the background back; a parallel,
  non-blocking panel uses translucency and offset *without* a scrim.
  For stacked sheets, progressively dim and push back each parent
  layer.
- Vibrancy keeps text legible over changing backgrounds — don't use
  flat gray text on a translucent surface; use higher contrast,
  slightly heavier weight, a small letter-spacing bump, and put actual
  color on a solid layer, not the translucent foreground.
- Fade a small blur/gradient mask where floating chrome overlaps
  content, instead of a hard 1px divider under a sticky header.
- Materialize, don't just fade: animate blur radius and scale together
  on enter/exit so the surface reads as a real material arriving.

### Typography — optical sizing and scale-specific tracking

`04-typography` §3 already covers leading scaling inversely with size
— apply that model here unchanged. This skill adds what's specific to
Apple's system: **optical sizing** — the letterforms themselves
reshape at different sizes (stroke weight, spacing), not merely scale
uniformly — and a **systematic tracking-by-scale mapping**, not just
the "don't tighten small text" boundary `04-typography` §5 already
states:

- Large display text wants *negative* tracking — letters read too far
  apart as they grow. Small text wants slightly *positive* tracking for
  legibility. A single fixed `letter-spacing` value is wrong somewhere
  on the scale.
- Build hierarchy from weight + size + leading as a set, not size
  alone — emphasize with weight; it adds presence without taking more
  space.
- Respect the user's text-size setting (Dynamic Type) — scale layout
  *with* the text (spacing in `rem`/`em`, not fixed px) so a larger
  font doesn't break the layout.
- Default to the platform's system font before a custom face — it
  already ships optical sizing, tracking tables, and legibility tuning
  the way this section describes; override only with a stated reason.

```css
:root { font: 100%/1.5 system-ui, sans-serif; } /* body: system font, comfortable leading */

.display {
  font-size: clamp(2rem, 5vw, 4rem);
  line-height: 1.05;        /* tight leading for large text — 04-typography's inverse-scale model */
  letter-spacing: -0.02em;  /* negative tracking as size grows */
  font-optical-sizing: auto;
}
```

### Multimodal feedback

Three rules for combining motion, sound, and haptics (from *Designing
Audio-Haptic Experiences*):

1. **Causality** — it must be obvious what caused the feedback; trigger
   it on the actual causal event and match its character to the
   action's physicality.
2. **Harmony** — visual, sound, and haptic fire on the *same frame*;
   latency between them destroys the illusion of one event.
3. **Utility** — add feedback only where it earns its place; reserve
   haptics/sound for meaningful moments (success, error, commit, snap).
   Over-feedback trains people to ignore all of it.

### Process

- Prototype interactively — a working, interactive demo surfaces
  problems "a million static designs" can't, and sets a concrete bar
  that prevents a mediocre final implementation.
- Design interaction and visuals together — motion is not a layer
  added after the pixels are settled.
- Test with real people in real context, and review motion with fresh
  eyes: play it in slow motion or frame-by-frame to catch what's
  invisible at full speed (the same discipline `51-motion-implementation`
  §7 applies to standard UI motion).

---

## 8. Anti-patterns

- **Snapping to the target value on interrupt.** Restarting from the
  logical end-state instead of the live presentation value — the most
  common cause of a "spring-based" interface that still feels janky.
- **Locking out input during a transition.** The interface ignores the
  user's next gesture until the current animation finishes.
- **The velocity "brick wall."** Hard-cutting from one animation to
  another on a gesture reversal instead of blending velocity through
  the re-target.
- **A single 2D spring.** Driving both X and Y from one spring value,
  which desyncs the moment the two axes have different velocities.
- **Snapping to the release point instead of the projected point.**
  Skipping momentum projection entirely and just animating to wherever
  the finger happened to be at release.
- **Asymmetric enter/exit paths with no reason.** A panel that enters
  from the right and exits through the bottom.
- **Stacked translucent surfaces.** Two blurred/semi-transparent panels
  layered on each other, collapsing legibility.
- **Flat gray text on a blurred surface.** Skipping the vibrancy
  adjustment (contrast, weight, tracking) that translucent backgrounds
  require.
- **One fixed tracking value at every size.** The same `letter-spacing`
  applied to a hero headline and a caption.
- **Reduced Motion treated as "delete the animation."** An abrupt cut
  instead of a gentler cross-fade equivalent; or handling reduced
  motion but ignoring reduced transparency and increased contrast as if
  they were the same signal.
- **Disambiguation delay applied where there's no ambiguity.** Adding a
  double-tap detection window on a control that has no double-tap
  behavior, needlessly delaying every single tap.

---

## 9. Examples

**Weak (fixed-duration, non-interruptible):**
```css
.sheet {
  transition: transform 300ms ease-out;
}
.sheet.open { transform: translateY(0); }
.sheet.closed { transform: translateY(100%); }
```
Grabbing the sheet mid-close and dragging it back up either fights the
running CSS transition or requires manually canceling and restarting
it from the wrong value — there's no live velocity to hand off.

**Strong (interruptible spring, presentation-value aware):**
```js
import { animate, useMotionValue } from 'motion';

const y = useMotionValue(0); // presentation value — always the live, current position

function onDragEnd(releaseVelocity) {
  const target = nearestSnapPoint(y.get() + project(releaseVelocity));
  animate(y, target, { type: 'spring', damping: 0.8, duration: 0.3, velocity: releaseVelocity });
}
// A subsequent pointerdown mid-animation reads y.get() — the live value — and starts the
// next spring from there, never from whatever the previous target was.
```

---

## 10. Checklists

- [ ] Feedback fires on pointer-down, not on release
- [ ] Drag/slider/drawer feedback updates 1:1 with the pointer
      throughout, not only on completion
- [ ] Input is never locked out during a running transition
- [ ] Any gesture-driven motion uses a spring, not a fixed-duration
      CSS transition or keyframes
- [ ] Interrupts animate from the live presentation value, never the
      logical target value
- [ ] 2D gesture motion uses independent X/Y springs, not one combined
      spring
- [ ] Release handles momentum projection (project → pick nearest
      target → hand off velocity), not a direct snap to the release point
- [ ] Enter and exit paths match; any asymmetry is a stated choice
- [ ] Boundaries rubber-band; nothing hard-stops a drag
- [ ] Translucent surfaces never stack two deep; text over blur has a
      vibrancy adjustment, not flat gray
- [ ] Tracking is scale-specific — negative on large display type,
      slightly positive on small text, never one fixed value
- [ ] `prefers-reduced-motion`, `prefers-reduced-transparency`, and
      `prefers-contrast` are each handled independently
- [ ] Motion, sound, and haptic feedback (where present) fire on the
      same frame

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Interruptibility | Animation locks input or restarts from the target value on interrupt | Fully interruptible; always animates from the live presentation value |
| Velocity fidelity | Gesture end and animation start have a visible seam | Release velocity handed off directly into the spring; momentum projected, not snapped |
| Spring calibration | Bounce/damping arbitrary or copied without reason | Damping 1.0 default; bounce reserved for momentum-carrying gestures (6.2) |
| Spatial consistency | Enter/exit paths mismatched with no reason | Symmetric paths; origin-anchored triggers |
| Materials mechanics | Translucent surfaces stacked or text illegible over blur | Layering, vibrancy, and blur-scaling rules followed |
| Accessibility signals | Reduced motion/transparency/contrast collapsed into one on/off toggle | All three handled independently, each with a present-but-gentler treatment |

---

## 12. References

- `references/apple-hig.md` — the philosophical foundation (Clarity/
  Deference/Depth) and the explicit caveat that Apple's own damping
  register is Apple's register, not a universal spec; also where the
  broader eight-principle design philosophy (Purpose, Agency,
  Responsibility, Familiarity, Flexibility, Simplicity, Craft, Delight)
  lives, outside this skill's motion-specific scope.
- `52-motion-vocabulary` — spring, damping, momentum, velocity, and
  interruptible animation are defined there; this skill applies them at
  implementation depth rather than redefining them.
- `50-motion-craft`, `51-motion-implementation` — standard, non-
  gesture UI motion; this skill's Decision Tree 6.1 is the actual fork
  between "consult this skill" and "consult those."
- `04-typography` §3 — the leading-scales-inversely-with-size model
  this skill's Typography section builds on rather than restates.
- `45-art-director` §3 — the register-level "is depth/materiality the
  right choice here" decision this skill supplies implementation
  mechanics for.
- `30-accessibility-specialist` — full accessibility discipline; this
  skill's Rules restate the three motion/transparency/contrast signals
  specifically.
- `40-apple-judge` — the reduction/inevitability bar that Apple's own
  "fewer, more capable controls" instinct feeds.
- Apple, *Designing Fluid Interfaces* (WWDC 2018) and *Designing Audio-
  Haptic Experiences* (WWDC) — primary source material for this
  skill's gesture/spring/multimodal content.

---

**Next in build order:** none — skill 53 is the most recently added.
Consult it alongside `50-motion-craft`/`51-motion-implementation` (the
fork is Decision Tree 6.1: gesture-driven and interruptible → here;
standard UI motion → there) and `references/apple-hig.md` (the
philosophy this skill's motion techniques serve).
