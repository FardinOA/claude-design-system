---
name: motion-principles
description: Use this skill whenever animation, transitions, hover effects, loading states, or page/state changes are being designed — after components exist, since motion is applied to things that already exist rather than designed in isolation. Governs the requirement that every animation answers "why," the motion language (fade, scale, blur, slide, parallax, stagger, spring, depth), microinteraction defaults (hover, focus, loading, page transition), and reduced-motion accessibility. Trigger on requests like "animate this," "add a transition," "make this feel more alive," "add a loading state," "how should this page change," or any front-end work involving movement or timing — even if the user doesn't say "motion" explicitly. Never add animation that isn't answering a specific communicative question.
---

# Skill 19 — Motion Principles

**Role modeled:** Motion Director
**Consulted:** after components exist, whenever movement, transition, or
timing decisions are needed
**Depends on:** `02-design-tokens` §5.7 (duration/easing tokens),
`09-component-design`
**Feeds into:** `20-framer-motion`, `21-gsap`, `22-scroll-storytelling`,
`23-microinteractions`

---

## 1. Purpose

Motion is a communication tool — it explains relationships (this came
from there), state changes (this became that), and hierarchy (this
matters more, look here now). This skill sets the rule that gates every
animation decision: it must answer a specific "why," or it doesn't ship.

---

## 2. Philosophy

**Motion explains, it doesn't decorate.** Every animation should answer a
question the interface would otherwise leave ambiguous: where did this
element come from, what changed, what should I look at next. An animation
that doesn't answer one of those is decoration, and per
`design-philosophy` §8, decoration without function is noise.

**Motion has physics, even in a flat UI.** Real-world objects don't
instantly appear, don't move at constant velocity, and don't stop
abruptly — they accelerate and decelerate. Easing curves
(`design-tokens` §5.7) exist to borrow that physical plausibility, which
is why linear easing (constant velocity) almost always feels robotic and
wrong for UI motion.

**Restraint is the default; motion earns its place per instance.** The
question for every potential animation isn't "would this look nice
animated" — nearly everything does — it's "does the interface become
clearer or worse without this animation." If removing it loses nothing,
cut it.

---

## 3. Mental Models

**The Motion Vocabulary.** A closed set of motion types, each with a
communicative purpose: **fade** (appearance/disappearance, low-emphasis),
**scale** (emphasis, response to direct interaction like a button press),
**slide** (spatial relationship — this panel came from off-screen right),
**blur** (depth/focus shift, background de-emphasis), **stagger**
(sequential relationship among a group of items), **spring** (the
default *mechanism* for anything interactive — see below, not a niche
"playful" option), **parallax/depth** (spatial layering, mostly for
marketing/storytelling contexts). Picking from this vocabulary
deliberately, matched to what's being communicated, beats defaulting to
one favorite effect everywhere.

**Origin and Destination.** Every entrance/exit animation should visually
imply where the element came from or is going to (a modal scales up from
the button that triggered it; a toast slides in from the edge it will
also exit toward) — motion without a coherent origin/destination reads as
arbitrary.

**Duration Scales with Distance/Size, not a Fixed Number.** A small
icon's state change should be faster (`duration-instant`/`fast`) than a
full-screen panel transition (`duration-slow`/`deliberate`) — see
`design-tokens` §5.7's duration scale, chosen per the scale of what's
moving, not one duration reused everywhere.

**Spring vs. Duration+Easing — the single biggest lever on "premium"
vs. "generic."** These aren't interchangeable flavors of the same
thing; they answer different questions. **Duration+easing** (a fixed
time, a fixed curve) is right when the endpoint and timing themselves
need to be predictable and orchestrated — a page transition, a
staggered list, a scroll-triggered reveal, anything sequenced against
other animations. **Spring** (physics — stiffness, damping, mass) is
right for anything *interactive and interruptible* — hover, press,
drag, a toggle flip — because a spring naturally continues from
whatever position and velocity it's currently at when re-triggered,
where a duration-based tween has to be re-started or hard-cut. This is
the actual, mechanical reason products like Linear, Stripe, and Apple's
own interfaces feel different from a generic tutorial site: interactive
feedback defaults to spring there, almost without exception. Use
`design-tokens` §5.7's closed size tiers
(`spring-snappy`/`spring-default`/`spring-gentle`) the same way the
duration scale is used — picked from the set, never hand-tuned per
instance. Which *damping ceiling* to apply to that tier is a separate,
register-driven decision — see below.

**Interruptibility Is the Real Premium Tell.** Rapidly hover on and off,
or spam-click a toggle, and watch what happens. An animation that snaps
to its start state or restarts jarringly on interruption reads as cheap
immediately, no matter how good the original easing curve looked in
isolation — most people never consciously test this, which is exactly
why it's such a reliable signal when they don't. A spring-based
animation handles this for free (it's already tracking current
position/velocity); a duration-based tween needs the interruption case
explicitly considered, or spring should be used instead.

**The Damping Ceiling — "Apple-smooth" is a register, not a default.**
`design-tokens` §5.7 defines two damping ceilings: **controlled**
(ratio ≈0.85, minimal-to-no overshoot — Apple/SwiftUI's own default
spring is calibrated almost exactly here) and **energetic** (ratio
≈0.6, a real, visible bounce). Which one a product uses is a register
decision, the same way `color-system` §3 gates saturation ceiling by
register — **not a universal upgrade to apply everywhere.** A calm,
premium, professional product (enterprise SaaS, a finance app) genuinely
should reach for the controlled ceiling — that restraint *is* what
reads as premium there. A loud, playful, physical product (a karaoke
mic app, a fitness app, anything energetic by nature) should reach for
the energetic ceiling instead — flattening its motion to Apple's
restraint wouldn't make it feel more premium, it would make it feel
like a mismatched, generic imitation of a different product's
personality. This is exactly the failure this plugin has already
caught for hero/nav/footer/pricing — the same recolored-template
genericism, this time in how something *moves* instead of how it's
*laid out*.

**Gesture-Driven Interruption (Rubber-Band Resistance).** The single
most recognizable "feels like a native app" technique, and it's
under-used on the web: when a user drags something past its natural
limit (an overscroll, a swipe-to-dismiss dragged too far, a pull-to-
refresh), resist the drag progressively — the further past the limit,
the more resistance — rather than either hard-stopping or allowing free
movement. On release, hand the gesture's actual velocity into a spring
that completes or reverses the action, rather than snapping to a fixed
endpoint over a fixed duration. This is register-independent as a
*mechanism* (any product benefits from it wherever it has draggable/
dismissible content) even though the damping ceiling applied to the
release spring still follows the register decision above.

---

## 4. Principles

1. **Every animation answers a specific "why"** — relationship, state
   change, or attention direction. No "why" answer, no animation.
2. **Motion uses the token duration/easing/spring scale** (`design-tokens`
   §5.7), never arbitrary per-instance timing or hand-tuned physics.
3. **Entrances and exits imply origin and destination.**
4. **Duration scales with the size/distance of what's moving.**
5. **Interactive, interruptible feedback defaults to spring** — hover,
   press, drag, toggles. Duration+easing is for orchestrated, predictable
   sequences, not direct interaction response.
6. **Every animation respects `prefers-reduced-motion`** — no exceptions.
7. **Motion is consistent across the product** for the same interaction
   type (all modals enter the same way, all toasts the same way).

---

## 5. Rules

- Never ship an animation without being able to state, in one sentence,
  what it communicates.
- Never use linear easing for UI motion — use the token easing curves
  (`ease-standard`, `ease-decelerate`, `ease-accelerate`).
- Never animate purely decoratively (e.g., a constant idle bounce on a
  static icon with no state change to communicate).
- Never skip `prefers-reduced-motion` support — provide a reduced or
  instant alternative for every non-trivial animation.
- Never use a different entrance/exit style for the same component type
  in different parts of the product (e.g., modals sliding in on one
  screen, fading in on another).
- Never let decorative motion (parallax, background animation) interfere
  with reading or interaction — it should never compete with content for
  attention.
- Never default interactive feedback (hover, press, drag, toggle) to a
  duration+easing tween when a spring token would serve it better — that
  default is backwards from how premium interfaces are actually built.
- Never hand-tune spring stiffness/damping per instance — pick the size
  tier from `design-tokens` §5.7's three closed presets, same discipline
  as the duration scale.
- Never ship an interactive animation without checking what happens on
  interruption (rapid hover on/off, repeated toggling) — a visible snap
  or restart on re-trigger is a real defect, not a minor detail.
- Never apply the controlled (Apple-calibrated) damping ceiling to a
  product by default — it's the right choice for a quiet/premium/
  clinical register, not a universal "more premium" setting. Check
  `design-philosophy` §3's register before picking a ceiling, the same
  way `color-system` §3 requires checking register before picking a
  saturation ceiling.

---

## 6. Decision Trees

### 6.1 "Should this element be animated?"
```
Does the animation clarify a relationship, state change, or where
attention should go, that would otherwise be ambiguous or abrupt?
├─ Yes → Animate it, using the appropriate motion-vocabulary type.
└─ No → Skip it. "It would look nice" is not a yes
         (design-philosophy §6.1 applies to motion too).
```

### 6.2 "Which motion type fits this interaction?"
```
What is being communicated?
├─ Appearance/disappearance, low emphasis → Fade
├─ Direct response to a click/tap → Scale (subtle, e.g., 0.98→1)
├─ Spatial origin (panel/drawer/modal from an edge or trigger) → Slide
├─ Shifting focus/depth (background de-emphasis) → Blur
├─ A group of items appearing in relation to each other → Stagger
├─ Direct, interruptible interaction feedback (hover, press, drag,
│  toggle) → Spring — see Decision Tree 6.4 for which preset
└─ Marketing/storytelling spatial depth → Parallax (sparingly, see
   22-scroll-storytelling)
```

### 6.3 "How long should this animation take?"
```
Refer to design-tokens §5.7:
Small state change (hover, toggle, icon) → duration-instant/fast
Standard UI transition (dropdown, tooltip) → duration-default
Larger surface change (modal, drawer) → duration-slow
Page-level/hero/scroll-triggered → duration-deliberate
```

### 6.4 "Spring or duration+easing — which size tier, which damping ceiling?"
```
Does this need to be interrupted mid-animation by rapid re-triggering
(hover on/off, repeated clicks/toggles, a drag gesture)?
├─ Yes → Spring. Two independent choices (design-tokens §5.7):
│  │
│  ├─ Size tier — what's moving?
│  │  ├─ Press/active/toggle state → spring-snappy
│  │  ├─ Hover feedback, drag-release, small entrances → spring-default
│  │  └─ A larger element entering (a card, a panel) → spring-gentle
│  │
│  └─ Damping ceiling — what register is this product?
│     ├─ Quiet / premium / clinical (enterprise SaaS, finance, health) →
│     │  controlled (ratio ≈0.85, Apple/SwiftUI-calibrated, minimal
│     │  overshoot)
│     └─ Loud / playful / accessible / physical (consumer, fitness,
│        entertainment, anything energetic by nature) → energetic
│        (ratio ≈0.6, visible bounce is the point)
│     Default to whichever register `design-philosophy` §3 already
│     established for this product — never pick controlled by habit.
│
└─ No, the timing/endpoint itself needs to be predictable and
   orchestrated (a page transition, a staggered sequence, a
   scroll-triggered reveal) → duration+easing (6.3), not spring.
```

---

## 7. Best Practices

- Default all interactive components to the same entrance/exit pattern
  per component type, defined once in `09-component-design`'s Motion
  property, not re-decided per instance.
- Build and test the `prefers-reduced-motion` fallback alongside the
  primary animation, not as a separate later pass.
- Use stagger sparingly and with a short per-item delay (40–80ms) —
  long staggers on large lists feel slow rather than delightful.
- Preview animations at actual production speed repeatedly, not just
  once — timing that feels right on first view can feel slow on the
  20th repeated use (a real concern for frequently-triggered UI
  animations).

---

## 8. Anti-patterns

- **Decoration-only motion.** Idle bouncing icons, constant background
  movement, or animation on elements with no actual state change to
  communicate.
- **Linear easing.** Constant-velocity movement that reads as mechanical
  and unnatural.
- **Inconsistent entrance/exit per component type.** Modals that slide in
  on one screen and fade in on another.
- **No reduced-motion fallback.** Full animation forced on every user
  regardless of vestibular sensitivity or explicit OS-level preference.
- **Duration mismatch.** A full-screen panel transition using the same
  100ms duration as a button hover, feeling abrupt; or a small icon
  toggle taking 600ms, feeling sluggish.
- **Motion competing with content.** Parallax or background animation
  strong enough to distract from the actual text/content the user is
  trying to read.
- **Duration+easing on interactive feedback.** A hover or press state
  built as a fixed-duration tween instead of a spring — technically
  fine in isolation, but snaps or restarts visibly on rapid
  re-triggering, the exact interruptibility failure that reads as
  cheap.
- **Hand-tuned spring physics.** A one-off `stiffness: 412, damping:
  27` picked by eye per component instead of one of the closed size
  tiers — the spring equivalent of an arbitrary Tailwind bracket
  value (`design-tokens` §9).
- **A uniform "premium" spring feel regardless of register.** Shipping
  every product with the same controlled, minimal-overshoot damping
  because it's calibrated to Apple's own default — the exact recolored-
  template failure this plugin already caught for hero/nav/footer/
  pricing, just expressed as motion instead of layout. A loud, playful
  product flattened to Apple's restraint reads as a mismatched, generic
  imitation, not as "more premium."

---

## 9. Checklists

- [ ] Every animation has a stated communicative purpose
- [ ] Duration/easing/spring values come from the token scale — no
      hand-tuned physics
- [ ] Interactive, interruptible feedback (hover/press/drag/toggle)
      uses a spring, not a duration+easing tween
- [ ] Interruption tested explicitly (rapid hover on/off, repeated
      toggling) — no visible snap or restart
- [ ] Damping ceiling (controlled vs. energetic) checked against
      `design-philosophy` §3's register, not defaulted to controlled
- [ ] Entrance/exit consistent per component type across the product
- [ ] `prefers-reduced-motion` fallback implemented and tested
- [ ] No animation competes with content for attention

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Purposefulness | Decorative, unexplainable animation | Every animation answers a specific "why" |
| Physical plausibility | Linear/robotic easing | Token-based, naturalistic easing curves |
| Interruptibility | Interactive feedback snaps/restarts on rapid re-trigger | Spring-based, continues naturally from current state |
| Register fit | Damping ceiling defaulted to Apple-smooth regardless of product | Controlled vs. energetic ceiling matches the product's actual register |
| Consistency | Different motion per instance of same component | Consistent motion language per component type |
| Accessibility | No reduced-motion support | Full reduced-motion fallback implemented |

---

## 11. References

- `02-design-tokens` §5.7 — the duration/easing/spring token scale this
  skill applies, including the size-tier × damping-ceiling model.
- `05-color-system` §3 — the saturation-ceiling model the damping-ceiling
  concept is directly mirrored from; both gate a "how much" dial by
  product register instead of a single universal default.
- `01-design-philosophy` §3 — the register axes (serious↔playful,
  quiet↔loud, understated↔expressive, warm↔clinical) that decide which
  damping ceiling a product should use.
- Material Design motion guidelines — origin/destination and duration
  principles.
- Disney's 12 Principles of Animation — the classical basis for
  easing/anticipation/overshoot concepts adapted to UI motion, and the
  reasoning underlying the spring-vs-duration split.
- Framer Motion's spring model (stiffness/damping/mass) — the reference
  physics model `design-tokens` §5.7's spring presets and
  `20-framer-motion` §implementation are built on.
- Apple/SwiftUI's default spring (`response: 0.3, dampingFraction:
  0.825`) — the real-world calibration point for the *controlled*
  damping ceiling specifically, not a universal target (`references/apple-hig.md`
  Motion section).

---

**Next in build order:** `20-framer-motion`.
