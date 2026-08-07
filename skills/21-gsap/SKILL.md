---
name: gsap
description: Use this skill when implementing complex animation sequences, timelines, or scroll-driven effects using GSAP (GreenSock), especially ScrollTrigger. Governs timeline-based orchestration, context-scoped cleanup in React, and when GSAP is the right choice over Framer Motion or CSS. Trigger whenever GSAP, ScrollTrigger, or complex sequenced/scroll-driven animation is involved.
---

# Skill 21 — GSAP

**Role modeled:** Senior Frontend Engineer, complex animation/timeline
specialist
**Consulted:** for multi-step sequenced animation, scroll-driven effects,
or animation complexity beyond component-level state transitions
**Depends on:** `19-motion-principles`, `22-scroll-storytelling`
**Feeds into:** `29-performance-engineer`

---

## 1. Purpose

GSAP is the right tool when animation complexity exceeds what
component-level state-driven libraries (Framer Motion) handle
comfortably: precise multi-element timelines, scroll-scrubbed sequences,
and fine-grained sequencing control. This skill governs using it
correctly — timeline-based, properly scoped and cleaned up in a React
lifecycle, and reserved for the complexity tier that actually needs it.

---

## 2. Philosophy

**GSAP is for orchestration complexity, not simple state transitions.**
A button hover or a modal fade doesn't need GSAP — that's Framer
Motion's or CSS's job (see Decision Tree 6.1). GSAP earns its inclusion
(and its bundle-size cost) when a project needs precise multi-element
timelines or scroll-scrubbed narrative sequences that state-driven
libraries handle awkwardly.

**Timelines over ad hoc tweens.** A sequence of related animations should
live in one `gsap.timeline()`, not a scattered set of independent
`.to()` calls with manually-calculated delays — timelines make sequencing,
retiming, and reversing trivial; scattered tweens make them fragile.

**React and GSAP's imperative model need an explicit bridge.** GSAP
directly manipulates the DOM outside React's render cycle — without
disciplined scoping (`gsap.context()` / `useGSAP()`) and cleanup on
unmount, animations leak, target stale DOM nodes, or double-fire on
re-render.

**GSAP's "premium feel" lever is overshoot eases, not spring physics.**
`19-motion-principles`' Spring vs. Duration+Easing model treats spring
as the default for *interruptible* interaction feedback — GSAP tweens
are duration-based and don't have Framer's continuous-velocity
interruption handling. For orchestrated sequences (GSAP's actual job),
the equivalent lever for a natural, non-mechanical settle is an
overshoot ease — `back.out(1.7)` or `elastic.out(1, 0.3)` — instead of
a plain `power2.out`. For anything that genuinely needs to be
interrupted mid-animation by rapid user input (a hover state, a
draggable), that's a sign the interaction belongs in Framer Motion or
CSS, not a GSAP timeline (Decision Tree 6.1).

---

## 3. Mental Models

**Timeline as a Score.** Think of a `gsap.timeline()` like a music score
— each animation is placed at a specific time position (absolute, or
relative to the previous animation via position parameters like `"-=0.2"`
for overlap). This is what makes complex, precisely-timed sequences
maintainable instead of a pile of manually-coordinated `setTimeout`s.

**ScrollTrigger as a Scrubber.** `ScrollTrigger` maps scroll position to
animation progress — either triggering a timeline once at a scroll
threshold, or `scrub`-linking animation progress directly to scroll
position for a fully scroll-controlled sequence. The choice between
trigger-once and scrub changes the felt experience significantly (see
`22-scroll-storytelling`).

**Context Scoping for React.** `gsap.context()` (or the `useGSAP()` hook
from `@gsap/react`) scopes selector-based animations to a specific DOM
subtree and provides automatic cleanup (`ctx.revert()`) on unmount —
the React-safe equivalent of manually tracking and killing every tween.

---

## 4. Principles

1. **Reach for GSAP only when timeline/scroll complexity justifies it**
   — not for simple state-driven UI transitions (Framer Motion's job).
2. **Sequences live in a `gsap.timeline()`**, not scattered independent
   tweens.
3. **Every GSAP animation in React is scoped and cleaned up**
   (`useGSAP()`/`gsap.context()`), no exceptions.
4. **`ScrollTrigger` usage is deliberate about trigger-once vs. scrub**,
   matched to the intended narrative pace (`22-scroll-storytelling`).
5. **Animate transform/opacity properties primarily**, same
   performance rule as `20-framer-motion` §2 — GSAP doesn't exempt a
   project from layout-thrashing costs.

---

## 5. Rules

- Never use GSAP for a simple, single-element hover/focus/toggle
  animation — use CSS transitions or Framer Motion instead (Decision
  Tree 6.1).
- Never create GSAP animations in a React component without
  `useGSAP()`/`gsap.context()` scoping and cleanup — unscoped animations
  leak on unmount and can target stale/removed DOM nodes.
- Never build a multi-step sequence as independent `.to()` calls with
  manual delay math — use a timeline with position parameters.
- Never leave a `ScrollTrigger` instance uncleaned on component unmount —
  it continues listening to scroll events against a dead component.
- Never animate layout-triggering properties (`width`, `height`, `top`)
  in a scroll-scrubbed animation — scrub animations run every scroll
  frame, making layout thrashing especially costly here.

---

## 6. Decision Trees

### 6.1 "GSAP, Framer Motion, or CSS?"
```
Does this need scroll-scrubbed timing, or a complex multi-element
timeline with precise sequencing/overlap control?
├─ Yes → GSAP (with ScrollTrigger if scroll-driven).
└─ No → Is it a React-state-driven transition (mount/unmount, prop
   change) needing orchestration (stagger, exit animations)?
   ├─ Yes → Framer Motion (20-framer-motion).
   └─ No, it's a simple hover/focus/active pseudo-class effect →
      Plain CSS transition.
```

### 6.2 "Should this ScrollTrigger be trigger-once or scrubbed?"
```
Is the goal a one-time reveal as the user scrolls to this section, or a
continuous animation tied directly to scroll position (parallax,
scroll-controlled narrative)?
├─ One-time reveal → `toggleActions`, trigger once, no `scrub`.
└─ Continuous, scroll-controlled → `scrub: true` (or a number for
   smoothing), tying animation progress directly to scroll.
```

---

## 7. Best Practices

- Wrap GSAP usage in components with `useGSAP()` from `@gsap/react`,
  which handles context scoping and cleanup automatically and re-runs
  correctly on dependency changes.
- Use timeline position parameters (`"<"`, `"-=0.3"`, labels) to build
  overlapping, musically-timed sequences rather than guessing absolute
  delay values.
- Batch `ScrollTrigger.refresh()` calls and avoid triggering it on every
  resize event directly — debounce, or rely on GSAP's built-in resize
  handling.
- Keep scroll-driven sections short and purposeful — `22-scroll-storytelling`
  governs how much scroll-hijacked content a page can carry before it
  becomes fatiguing rather than delightful.
- For an entrance that should feel tasteful-bouncy rather than
  mechanical (a hero element settling into place, a card landing at the
  end of a sequence), reach for `back.out(1.7)` over the default
  `power2.out` — a small, deliberate overshoot reads as considered the
  same way a spring's natural overshoot does in Framer Motion.

---

## 8. Anti-patterns

- **GSAP for a button hover.** Massive orchestration tool reached for on
  a trivial single-property transition that CSS handles for free.
- **Unscoped, uncleaned animations.** GSAP tweens created directly in a
  `useEffect` with manual selectors, never killed on unmount — memory
  leaks and stale-target bugs in a React SPA.
- **Manual delay math instead of timelines.** A sequence of five related
  animations as five separate `.to()` calls with hand-calculated
  `delay` values instead of one timeline.
- **Scroll-scrubbed layout animation.** Animating `height` or `top`
  inside a `scrub: true` ScrollTrigger, causing continuous layout
  thrashing on every scroll frame.
- **Orphaned ScrollTrigger instances.** Scroll listeners still active
  and firing against components that have already unmounted.

---

## 9. Checklists

- [ ] GSAP reserved for genuine timeline/scroll complexity, not simple
      transitions
- [ ] All React usage wrapped in `useGSAP()`/`gsap.context()` with
      cleanup
- [ ] Multi-step sequences built as timelines, not independent tweens
- [ ] `ScrollTrigger` trigger-once vs. scrub choice matches intended
      pacing
- [ ] Only transform/opacity animated in scroll-scrubbed sequences

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Tool selection | GSAP used for trivial transitions | Reserved for genuine orchestration/scroll complexity |
| React integration | Unscoped, leaking animations | Properly scoped via useGSAP/context, cleaned up |
| Sequencing | Manual delay-based tweens | Timeline-based, position-parameter sequencing |
| Performance | Layout properties animated in scrub | Transform/opacity-only, even under scroll scrub |

---

## 11. References

- GSAP official docs — Timeline, ScrollTrigger, `useGSAP()` reference.
- `22-scroll-storytelling` — the narrative-pacing rules governing
  ScrollTrigger usage decisions.
- `29-performance-engineer` — the runtime-cost lens applied to all
  animation work, GSAP included.

---

**Next in build order:** `22-scroll-storytelling`.
