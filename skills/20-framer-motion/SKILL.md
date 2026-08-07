---
name: framer-motion
description: Use this skill when implementing animations in React using Framer Motion (motion/react). Governs variants-over-inline-props, layout animation usage, AnimatePresence for exit animations, and performance-conscious animated-property choices. Trigger whenever Framer Motion, motion.div, or React animation implementation is involved — even if the library isn't named explicitly, if the stack is React and animation is requested.
---

# Skill 20 — Framer Motion

**Role modeled:** Senior Frontend Engineer, motion implementation
specialist
**Consulted:** for any Framer Motion / React animation implementation
**Depends on:** `19-motion-principles` (what to animate and why),
`26-react-architect`
**Feeds into:** `29-performance-engineer`

---

## 1. Purpose

`19-motion-principles` decides *what* should animate and *why*. This
skill governs *how* to implement it correctly in Framer Motion — using
variants for maintainability, `AnimatePresence` for exit animations, and
GPU-friendly properties for performance.

---

## 2. Philosophy

**Variants over inline animate props.** Defining `initial`, `animate`,
`exit` as named variant objects (not inline per-component objects)
keeps animation definitions reusable, testable, and consistent with the
component-type consistency rule in `19-motion-principles` §5.

**Animate compositable properties, not layout properties, by default.**
`transform` (scale, translate, rotate) and `opacity` run on the GPU
compositor and stay smooth under load. Animating `width`, `height`,
`top`, `left`, or other layout-triggering properties forces the browser
to recalculate layout every frame — the single most common cause of janky
React animations. Use Framer's `layout` prop for the rare cases where an
actual layout-affecting animation is needed; let it handle the
FLIP-technique complexity rather than hand-animating layout properties.

**Exit animations require `AnimatePresence`.** React unmounts components
immediately by default — without wrapping conditionally-rendered content
in `AnimatePresence`, exit animations silently never fire. This is the
most common Framer Motion bug in practice.

**`whileHover`/`whileTap`/drag default to spring, not `duration`.**
Framer Motion's default transition for value changes is already a
spring — the common mistake is *overriding* it with an explicit
`duration`/`ease` transition out of habit (carried over from CSS
thinking) on exactly the interactions that most need spring's
interruptibility. Per `19-motion-principles`' Spring vs. Duration+Easing
model, leave `whileHover`/`whileTap`/drag-release transitions on spring
— pull the specific preset (`design-tokens` §5.7) rather than the
library default when you need it to match the rest of the product.

---

## 3. Mental Models

**Variants as the Single Source of Truth.** A `variants` object
(`{ hidden: {...}, visible: {...} }`) referenced by name
(`initial="hidden" animate="visible"`) rather than inline objects means
the same motion definition can be reused across every instance of a
component type — directly enforcing `19-motion-principles`'s
consistency-per-component-type rule at the code level.

**The Compositor-Only Property Set.** `opacity`, `transform` (`x`, `y`,
`scale`, `rotate`) — these are cheap. Everything else
(`width`/`height`/`top`/`left`/`margin`) is expensive and should be
avoided in favor of `transform`-equivalent alternatives or the `layout`
prop.

**Orchestration via `staggerChildren` and `delayChildren`.** For group
animations (a list of cards appearing in sequence), define stagger at the
parent variant level rather than hand-calculating individual delays per
child — keeps timing centralized and easy to tune.

**Spring Presets as Reusable Transition Objects, Parameterized by
Register.** `design-tokens` §5.7 crosses a size tier (stiffness) with a
register-driven damping ceiling (controlled vs. energetic) — build the
transition objects the same way, as a small helper rather than one
fixed table, and pick the product's ceiling once at the top of the
shared file instead of re-deciding it per component:

```ts
const damping = (stiffness: number, ratio: number, mass = 1) =>
  Math.round(ratio * 2 * Math.sqrt(stiffness * mass));

const tiers = { snappy: 500, default: 300, gentle: 170 } as const;

// controlled ≈0.85 (quiet/premium/clinical) or energetic ≈0.6
// (loud/playful/accessible) — set once for the product, per
// design-philosophy §3's register, never mixed per-instance.
const ratio = 0.85; // controlled — swap to 0.6 for an energetic register

export const springs = Object.fromEntries(
  Object.entries(tiers).map(([name, stiffness]) => [
    name,
    { type: "spring", stiffness, damping: damping(stiffness, ratio), mass: 1 },
  ])
) as Record<keyof typeof tiers, { type: "spring"; stiffness: number; damping: number; mass: number }>;

// usage — same call site regardless of which ceiling the product picked
<motion.button whileTap={{ scale: 0.98 }} transition={springs.snappy} />
```

---

## 4. Principles

1. **Define motion as named variants**, not inline per-instance
   objects.
2. **Animate `transform`/`opacity` by default**; use the `layout` prop
   for genuine layout animations rather than hand-animating
   width/height/position.
3. **Wrap conditionally-rendered exit animations in `AnimatePresence`**,
   always.
4. **`whileHover`/`whileTap`/drag transitions use a shared spring
   preset** (`design-tokens` §5.7 via the `springs` object), never an
   inline duration override.
5. **Centralize stagger/orchestration** at the parent level via
   `staggerChildren`.
6. **Respect `prefers-reduced-motion`** via Framer's `useReducedMotion`
   hook or a global `MotionConfig reducedMotion="user"`.

---

## 5. Rules

- Never animate `width`, `height`, `top`, `left`, or `margin` directly —
  use `scale`/`translate` (`x`/`y`) or the `layout` prop instead.
- Never define exit animations without wrapping the conditional render in
  `AnimatePresence` — the exit animation will not fire otherwise.
- Never inline duplicate `animate`/`transition` objects across multiple
  instances of the same component — extract to a shared variants object.
- Never ignore `useReducedMotion` — check it and either skip the
  animation or substitute an instant/opacity-only transition.
- Never nest `AnimatePresence` unnecessarily or apply it to components
  that never unmount — it adds overhead with no exit-animation benefit.
- Never override `whileHover`/`whileTap`/drag's transition with a
  `duration`/`ease` object out of CSS-transition habit — leave it on
  spring (`19-motion-principles`' Spring vs. Duration+Easing model).
- Never inline `{ type: "spring", stiffness: N, damping: N }` with
  hand-picked numbers — reference the shared `springs` preset object.
- Never set the damping `ratio` in the shared `springs` helper to
  "controlled" by default without checking the product's register
  (`design-philosophy` §3) — a loud/playful product should set it to
  the energetic ratio instead (`19-motion-principles`' Damping Ceiling
  model).

---

## 6. Decision Trees

### 6.1 "Should I use CSS transitions or Framer Motion for this?"
```
Does the animation depend on React state/props, need orchestration
(stagger, sequencing), or need an exit animation on unmount?
├─ Yes → Framer Motion.
└─ No, it's a simple, static hover/focus CSS pseudo-class effect →
   Plain CSS transition is lighter-weight and sufficient
   (28-tailwind-expert).
```

### 6.2 "Layout prop or transform-based animation?"
```
Is an element's actual box size/position changing in a way driven by
content or reflow (e.g., an accordion expanding, a list reordering)?
├─ Yes → Use the `layout` prop (or `layoutId` for shared-element
│        transitions) and let Framer handle the FLIP calculation.
└─ No, it's a simple appear/scale/slide with a fixed target →
   Standard `animate` with transform/opacity variants.
```

---

## 7. Best Practices

- Centralize common variants (fade, slide-up, scale-in) in a shared
  `motion-variants.ts` file so every component references the same
  definitions, enforcing product-wide motion consistency.
- Use `layoutId` for shared-element transitions (e.g., a card expanding
  into a detail view) rather than manually coordinating two separate
  animated elements.
- Set a global `MotionConfig` with `reducedMotion="user"` at the app root
  so reduced-motion handling doesn't need to be repeated per component.
- Keep `AnimatePresence mode="wait"` for sequential exit-then-enter
  transitions (e.g., page transitions) where both elements shouldn't be
  visible simultaneously.

---

## 8. Anti-patterns

- **Animating layout properties.** `animate={{ width: 300 }}` triggering
  layout recalculation every frame instead of using `layout` or a
  transform-based equivalent.
- **Missing `AnimatePresence`.** Conditionally rendering
  `{show && <motion.div exit={...}>}` without wrapping in
  `AnimatePresence` — the exit prop is silently ignored.
- **Inline duplicated animation objects.** The same `{ opacity: 0, y:
  20 }` object copy-pasted across a dozen components instead of a shared
  variant.
- **Ignoring reduced motion.** Shipping every animation at full intensity
  regardless of the user's OS-level motion preference.
- **Over-orchestrating simple cases.** Using complex `staggerChildren`
  configuration for a two-item list where a simple sequential delay would
  suffice.
- **CSS-habit duration on interactive feedback.** `whileTap={{ scale:
  0.98 }}` paired with `transition={{ duration: 0.15, ease: "easeOut" }}`
  — works fine until the button is tapped rapidly, then visibly snaps
  instead of continuing smoothly. Spring avoids this by construction.

---

## 9. Checklists

- [ ] Motion defined via shared, named variants — no duplicated inline
      objects
- [ ] Only `transform`/`opacity` animated, or `layout`/`layoutId` used
      for genuine layout changes
- [ ] Every exit animation wrapped in `AnimatePresence`
- [ ] `useReducedMotion` / `MotionConfig` respected globally
- [ ] Stagger/orchestration centralized at the parent variant level
- [ ] `whileHover`/`whileTap`/drag use a shared spring preset, not an
      inline duration/ease override
- [ ] Rapid re-triggering (fast hover on/off, repeated taps) tested and
      doesn't snap or restart visibly

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Maintainability | Inline, duplicated animation objects | Centralized, reusable named variants |
| Performance | Animating layout properties | Transform/opacity-only, or `layout` prop used correctly |
| Correctness | Exit animations silently not firing | `AnimatePresence` correctly wraps all exit cases |
| Accessibility | No reduced-motion handling | Global reduced-motion respected |
| Interruptibility | Interactive feedback snaps/restarts on rapid re-trigger | Spring preset used, continues naturally |

---

## 11. References

- Framer Motion official docs — variants, `AnimatePresence`, `layout`
  prop reference.
- `19-motion-principles` — the "what and why" decisions this skill
  implements.
- `29-performance-engineer` — the broader runtime-cost lens this skill's
  compositor-only-property rule serves.

---

**Next in build order:** `21-gsap`.
