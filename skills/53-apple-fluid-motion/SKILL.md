---
name: apple-fluid-motion
description: Apple-style spring physics for gesture-driven web UI (WWDC 2018): interruptible springs, velocity handoff, momentum projection, rubber-banding, translucent materials, reduced-motion/transparency/contrast. Use for drag, swipe, sheets; standard UI motion is 50/51. Trigger on "make this drag feel like iOS," "add momentum to this swipe," "feels stiff when I interrupt it," "glassmorphism nav bar."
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

**Satellite files** — rules, the three decision trees, the spring
parameter table (§7), checklist and rubric stay here:

| File | Holds | Read when |
|---|---|---|
| `direct-manipulation.md` | §7: pointer response, spatial consistency, gesture design details, frame-level smoothness | wiring pointer input, gesture recognition, or enter/exit paths |
| `velocity-and-momentum.md` | §7: velocity handoff, momentum projection, rubber-banding | writing gesture release, flick snapping, or boundary drag |
| `materials-and-depth.md` | §7: translucent materials, layering, vibrancy | building a blurred/translucent surface |
| `typography.md` | §7: optical sizing, tracking by scale | setting type under this system |
| `multimodal-and-process.md` | §7: sound/haptic rules; prototyping process | adding sound/haptics, or planning prototyping/testing |
| `examples.md` | §9: fixed-duration vs. interruptible sheet | a reference implementation is needed |
| `references.md` | §12 | routing to a neighbouring skill, or citing the source |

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

→ moved to `direct-manipulation.md`. Read it when wiring pointer input.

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
### Momentum projection
### Rubber-banding

→ moved to `velocity-and-momentum.md`. Read it when writing gesture release, flick snapping, or boundary drag.

### Spatial consistency and hinting
### Gesture design details
### Frame-level smoothness

→ moved to `direct-manipulation.md`. Read it when wiring gesture recognition, enter/exit paths, or per-frame smoothness.

### Materials and depth

→ moved to `materials-and-depth.md`. Read it when building a blurred/translucent surface.

### Typography — optical sizing and scale-specific tracking

→ moved to `typography.md`. Read it when setting type under this system.

### Multimodal feedback
### Process

→ moved to `multimodal-and-process.md`. Read it when adding sound/haptics, or planning prototyping/testing.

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

→ moved to `examples.md`. Read it when a reference implementation of an interruptible sheet is needed.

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

→ moved to `references.md` (with the build-order note). Read it when routing to a neighbouring skill or citing the source.
