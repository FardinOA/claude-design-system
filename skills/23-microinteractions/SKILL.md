---
name: microinteractions
description: Use this skill when designing small, high-frequency feedback moments — button presses, toggles, form field feedback, loading indicators, success confirmations, hover states. Governs the four-part microinteraction structure (trigger, rules, feedback, loop/mode) and defaults for the most common cases. Trigger on requests like "add feedback when this is clicked," "make this feel responsive," "add a loading indicator," "hover state" — even if not explicitly named.
---

# Skill 23 — Microinteractions

**Role modeled:** Interaction Designer, feedback-moment specialist
**Consulted:** for any small, frequently-repeated interactive feedback
moment
**Depends on:** `19-motion-principles`, `09-component-design` (states
property)
**Feeds into:** `09-component-design`, `26-react-architect`

---

## 1. Purpose

Microinteractions are the small, high-frequency moments — a button
press, a toggle flip, a save confirmation — that a user experiences
dozens or hundreds of times per session. Because of that frequency, they
have outsized influence on how "responsive" and "polished" a product
feels, disproportionate to their individual size.

---

## 2. Philosophy

**Frequency amplifies quality and amplifies flaws equally.** A slightly
janky one-time onboarding animation is forgotten quickly. A slightly
janky button press, experienced hundreds of times a day, becomes a
constant low-grade irritant. Microinteractions deserve disproportionate
craft attention relative to their visual size, precisely because of how
often they're experienced (`design-philosophy` §3, "core loop" craft
allocation).

**Every microinteraction has four parts.** Trigger (what starts it),
rules (what happens), feedback (how the user perceives it happened), and
loop/mode (does it repeat, and does it change the system's state
going forward). Missing the feedback part — an action with no
perceptible confirmation — is the most common microinteraction failure.

**Feedback should be immediate, even if the real result is delayed.**
A button press should show *some* immediate feedback (a press state)
even if the actual server response takes 800ms — the immediate feedback
confirms the input was received; the eventual state change confirms the
result.

---

## 3. Mental Models

**The Four-Part Structure.** Trigger → Rules → Feedback → Loop/Mode.
Designing a microinteraction means deciding all four explicitly:
what starts it (click, hover, data change), what logic governs it
(single-fire vs. toggle vs. rate-limited), how the user perceives it
(visual/haptic/audio change), and whether/how it repeats or changes
future behavior (a "liked" state persisting, a toggle remembering its
position).

**Immediate-Acknowledgment, Delayed-Result.** Split feedback into two
beats: instant acknowledgment (press state, spinner start) that fires
the moment input is received, and eventual result feedback (success
checkmark, error message) that fires when the real outcome is known —
never make a user wait through silence for both.

**Default Feedback Library.** A small, consistent set of feedback
patterns reused throughout the product: press/active state (scale or
color shift), hover state (subtle color/elevation shift), loading
(spinner or skeleton, per context), success (checkmark or brief color
flash), error (per `05-color-system` §5, color + icon + text).

---

## 4. Principles

1. **Every interactive element has a defined press/active feedback
   state** — no exceptions, since these are experienced constantly.
2. **Every action gets immediate acknowledgment**, even before the real
   result is known.
3. **Design all four parts (trigger, rules, feedback, loop/mode)**
   explicitly, not just the visual feedback.
4. **Feedback patterns are reused consistently** across the product —
   one "success" pattern, one "loading" pattern, not a different style
   per feature.
5. **Craft scales with frequency** — the most-used interactions
   (primary buttons, form fields) deserve the most tuning attention.

---

## 5. Rules

- Never ship an interactive element with no visible press/active state.
- Never make a user wait through complete silence between action and
  result — provide immediate acknowledgment feedback even if the real
  result is delayed.
- Never invent a new visual pattern for "success" or "error" per feature
  — reuse the product's defined feedback library.
- Never let a loading state persist with no indication of progress or
  expected duration for anything taking longer than ~1 second.
- Never design only the visual feedback without deciding the loop/mode
  — does this toggle persist? does repeating the action do something
  different the second time?

---

## 6. Decision Trees

### 6.1 "What feedback does this action need?"
```
How long does the real result take to arrive?
├─ Near-instant (<300ms, typical client-side toggle) → A single
│  feedback beat (press/active state transitioning directly to result)
│  is enough.
└─ Noticeably delayed (network request, processing) → Two beats:
   immediate acknowledgment (press state / spinner start) at trigger
   time, then distinct result feedback (success/error) when the real
   outcome is known.
```

### 6.2 "Does this interaction need a loop/mode decision?"
```
Can the same trigger be activated again, or does it change future
behavior (a toggle, a "saved" state, a rate-limited action)?
├─ Yes → Explicitly design the repeated/changed-state behavior, not
│        just the first-activation feedback.
└─ No, it's a one-shot action with no persisted state → Feedback design
   alone is sufficient.
```

---

## 7. Best Practices

- Build a small shared feedback-pattern library (a `Toast`/`Spinner`/
  press-state utility) referenced by every feature, rather than each
  feature inventing its own success/error visual treatment.
- Default every button/interactive element's press state to a subtle
  scale-down (e.g., 0.98) driven by `design-tokens` §5.7's
  `spring-snappy` size tier, not a duration-based tween — per
  `motion-principles`' Spring vs. Duration+Easing model, this is exactly
  the interruptible-on-rapid-repeat case spring exists for (a fast
  double-click shouldn't visibly snap). Which damping ceiling
  `spring-snappy` settles with (controlled or energetic) follows the
  product's register (`motion-principles`' Damping Ceiling model) — a
  press state is exactly the kind of high-frequency moment where the
  wrong ceiling is most noticeable, so don't default it to Apple's
  restraint on a loud, playful product. A plain color-shift can still
  use a short token duration (`duration-instant`) since color has no
  meaningful "interruption" to handle.
- For actions with meaningfully delayed results (>1s), show a
  determinate progress indicator when possible, an indeterminate spinner
  otherwise — never leave a control simply frozen with no feedback at
  all.
- Test microinteractions at actual production latency (throttled
  network), not just on a fast local connection where delays are
  invisible during design review.

---

## 8. Anti-patterns

- **Dead buttons.** No visible press/active state — a click that doesn't
  visually acknowledge it was received, leaving the user unsure if it
  worked.
- **Silent waiting.** An action triggered with zero feedback until the
  eventual (possibly slow) result appears — the user doesn't know if
  their input registered.
- **Per-feature bespoke feedback patterns.** A different success-toast
  style in every feature area instead of one consistent, recognizable
  pattern.
- **Undefined repeat behavior.** A "like" button whose second click
  behavior was never actually decided/tested (does it unlike? does it
  do nothing? is that intentional?).
- **Frozen controls during long operations.** A button that just sits
  disabled with no spinner or progress indication during a multi-second
  operation.

---

## 9. Checklists

- [ ] Every interactive element has a defined press/active state
- [ ] Immediate acknowledgment feedback present for any delayed-result
      action
- [ ] Feedback patterns (success/error/loading) reused from a shared
      library, not reinvented per feature
- [ ] Loop/mode (repeat behavior, persisted state) explicitly decided,
      not left undefined
- [ ] Press/active state uses a spring preset, not a duration tween —
      verified it doesn't snap under rapid repeated triggering
- [ ] Tested at realistic (throttled) latency, not just local-fast
      conditions

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Feedback presence | Dead/silent interactions | Every action has clear, immediate feedback |
| Consistency | Bespoke pattern per feature | Shared, recognizable feedback library reused |
| Completeness | Only visual feedback considered | All four parts (trigger/rules/feedback/loop) designed |
| Realistic testing | Only tested on fast local connections | Verified under realistic latency conditions |

---

## 11. References

- Dan Saffer, *Microinteractions* — the trigger/rules/feedback/loop
  framework this skill is built on.
- `09-component-design` §3 — the States property this skill's feedback
  design fulfills at the component level.

---

**Motion phase complete (19–23).** Next in build order: `24-staff-frontend-engineer`, opening the Engineering phase.
