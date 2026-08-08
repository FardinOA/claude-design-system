---
name: motion-implementation
description: Use this skill when actually writing the code for an animation or micro-interaction — not deciding whether motion is justified (that's `19-motion-principles`) and not reviewing motion that already exists (that's `34-design-review`/`35-code-review` applying `50-motion-craft`'s rubric). Runs a strict build sequence in order — should this animate at all, what's the purpose, which tool is cheapest that works, which properties/curve/duration or spring, how does it exit, does reduced-motion/hover-gating ship with it — and writes the implementation directly rather than presenting options. Ships with `RECIPES.md`, ready-to-adapt implementations for the cases that come up most (button press, dropdown, tooltip, modal, drawer, toast, accordion, stagger, hold-to-confirm, tab indicator, scroll reveal, drag-to-dismiss). Trigger on requests like "animate this," "add a transition," "make this component feel alive," "build a drawer/toast/dropdown" — even if the user doesn't name this skill directly. Never present motion options as a menu — make the call, state the reasoning in one line, write the code. And never skip the gate: producing zero lines of animation code is a legitimate, frequent, correct outcome of this skill, not a failure to find something to build.
---

# Skill 51 — Motion Implementation

**Role modeled:** Senior Design Engineer, writing the animation
themselves — the construction counterpart to `50-motion-craft`'s
reference tables, the same way `11-landing-page-design` builds what
`33-awwwards-judge`/`34-design-review` judge
**Consulted:** whenever an actual animation, transition, or gesture
needs to be implemented, after `19-motion-principles` has already
established that motion belongs here at all
**Depends on:** `19-motion-principles` (the "why" this skill's build
sequence assumes is already answered), `50-motion-craft` (the source of
truth for every duration/easing/spring value this skill's steps apply
— cited throughout, never re-derived), `09-component-design` (when the
request actually needs a whole component, not just an animation)
**Feeds into:** `20-framer-motion`, `21-gsap` (for React/complex-
timeline implementation specifically), `29-performance-engineer`,
`30-accessibility-specialist`

---

## 1. Purpose

`19-motion-principles` decides whether and why something should
animate. `50-motion-craft` is the reference — the tables of exact
values a correct implementation draws from. This skill is what
actually turns a request into working code: a strict, ordered sequence
of decisions (should this animate at all → what's the purpose → which
tool → which properties → which curve/duration or spring → how does it
exit → does it ship with reduced-motion and hover-gating), followed by
the implementation itself, not a menu of options for someone else to
choose from.

Two failure modes exist here, and the first is worse than the second:
**animating something that shouldn't animate at all** (the gate in §6.1
exists specifically to produce zero lines of code sometimes — that's a
success, not a dodge), and **animating the right thing with the wrong
ingredients** (`ease-in` on an entrance, `scale(0)`, keyframes on a
toast, a duration that makes a dropdown feel sluggish).

`RECIPES.md`, alongside this file, has ready-to-adapt implementations
for the cases that come up most often — start from the recipe, don't
rebuild from a blank file.

---

## 2. Philosophy

**Zero lines of code is a legitimate outcome.** The gate in §6.1 isn't
a formality to clear before writing an animation — it's a real
decision point, and "this shouldn't animate" is exactly as valid an
answer as any specific curve/duration would be. Producing that answer
plainly, and offering the non-motion alternative (an instant state
change, a static affordance) instead, is the skill working correctly.

**Make the call; don't hand back a menu.** A request for an animation
is a request for a decision, not a request for a list of options with
tradeoffs to weigh. State the reasoning in one line and write the
code — the same discipline `01-design-philosophy` expects of every
other design decision in this plugin, applied here at the
implementation level.

**Cheapest tool that works, every time.** Reaching for a motion library
for a hover fade is the same category of mistake as reaching for a
state-management library for one boolean — solve the actual problem
with the least machinery that does it correctly.

---

## 3. Mental Models

**The Two Failure Modes, Ranked.** Animating something that shouldn't
animate is worse than animating the right thing with imprecise values
— the first actively harms a high-frequency interaction (per `50-
motion-craft` §3's Frequency Gates Animation model), the second is a
craft defect that a review catches and fixes. Always resolve the first
question before touching the second.

**The Tool Ladder.** Walk down and stop at the first tool that
satisfies the need — CSS transition → CSS `@starting-style` → CSS
animation → WAAPI → Motion (library) — never reach further down the
ladder than the specific need requires (§6.2).

**Gates Compound, They Don't Average.** §6.1 (should this animate) and
the purpose check are hard gates, not inputs to a weighted score — a
failure at either one stops the build entirely, regardless of how
correct every downstream ingredient would have been.

---

## 4. Principles

1. **Run the sequence in order** — §6.1 and the purpose check gate
   everything downstream; don't select a curve before confirming the
   animation should exist at all.
2. **No approximated values** — every curve, duration, and spring
   config traces to `50-motion-craft`'s tables (Decision Trees 6.2–6.4
   there), never invented because it "looks about right."
3. **Extend the codebase's existing motion tokens, never fork a
   parallel system** — if `--ease-out` or a duration scale already
   exists in the project, use it.
4. **Reduced motion and pointer/hover gating ship with the animation**,
   in the same change, not as a follow-up task.
5. **The cheapest tool that satisfies the need wins** — never install a
   dependency for what a CSS transition already does.
6. **Output is code first, prose second** — a few lines of gate
   result / ingredients / feel-check, never a padded report (§7's
   Output discipline).

---

## 5. Rules

- Never skip straight to picking a curve or duration before confirming,
  explicitly, that the animation clears `50-motion-craft`'s frequency
  gate and has a stated purpose.
- Never invent a `cubic-bezier(...)` value — every curve comes from
  `50-motion-craft` §7's token set or the project's own existing motion
  tokens.
- Never add a second, parallel easing/duration token system alongside
  one that already exists in the codebase — extend it.
- Never treat `prefers-reduced-motion` or hover-gating as a follow-up
  PR — they ship in the same change as the animation itself.
- Never reach for a heavier tool (a full motion library) when a CSS
  transition or `@starting-style` already satisfies the need (§6.2).
- Never present two or three animation "options" for the user to
  choose from when a call can be made — state the reasoning in one
  line and implement it.
- Never pad the output into a written report — the code is the
  deliverable (§7's Output discipline).

---

## 6. Decision Trees

### 6.1 "Should this animate at all?"
```
Apply 50-motion-craft §3's Frequency Gates Animation model directly:
100+/day → no animation, stop here. Tens/day → near-imperceptible only
(fast/subtle, or nothing). Occasional → standard animation. Rare/
first-time → delight is affordable.

Keyboard-initiated actions are a disqualifier, not a judgment call,
regardless of tier — a command-palette toggle used hundreds of times a
day is correct with zero animation.

If this fails the gate: say so plainly, offer the non-motion
alternative (instant state change, static affordance), and stop. Do
not continue to §6.2.
```

### 6.2 "Which tool is cheapest that still works?"
```
Walk down; stop at the first row that fits the actual need.

| Need                                                          | Tool                |
|-----------------------------------------------------------------|----------------------|
| Hover/press/color/a state toggle driven by a class or attribute | CSS transition       |
| Entry animation on mount, no JS state needed                    | CSS `@starting-style`|
| Predetermined motion that must stay smooth under page-load load | CSS animation (off main thread) |
| Programmatic control, CSS-grade performance, no library         | WAAPI (`element.animate()`) |
| Springs, layout animation, exit animations, gesture-driven values | Motion (motion.dev) |

If the actual need is a whole component (toast, drawer, command menu,
dropdown) rather than a single animation, stop here — check
`55-frontend-library-picks` for whether a curated library already
covers it (Sonner for toasts, base-ui for dropdowns/dialogs, cmdk for
command menus), then route to `09-component-design`. Hand-rolling the
component to get one animation is how focus management and semantics
get skipped.
```

### 6.3 "What are the ingredients?"
```
Apply 50-motion-craft directly, cited not re-derived:
- Properties: §5/§7's transform-and-opacity-only rule (clip-path is the
  sanctioned exception; height is tolerated only for accordions).
- Easing: §6.2's decision order (entering/exiting → ease-out; moving on
  screen → ease-in-out; hover/color → ease; constant motion → linear).
- Duration: §6.3's table (button feedback 100–160ms; tooltips/small
  popovers 125–200ms; dropdowns/selects 150–250ms; modals/drawers
  200–500ms; UI stays under 300ms as a rule of thumb).
- Spring vs. duration: §6.4 — spring for drag/momentum, "alive" motion,
  interruptible/reversible gestures, decorative mouse-tracking; fixed
  duration for everything else.
```

### 6.4 "How does it exit?"
```
Does the animation need to be interrupted or re-triggered rapidly
(toasts, toggles, anything fireable twice in a second)?
├─ Yes → CSS transitions, not keyframes (retarget from current value
│  instead of restarting from zero) — or a spring if it's a gesture.
└─ No →

Exit the way it entered — a toast sliding in from the bottom leaves
through the bottom; symmetric paths are what make the motion legible
as one coherent gesture rather than two unrelated animations.

Is the user actively deciding during part of this interaction (a
hold-to-confirm press)?
├─ Yes → Asymmetric timing: slow/deliberate on the decision phase, fast
│  (≈200ms ease-out) the instant the system responds to release.
└─ No → Symmetric timing is fine.
```

---

## 7. Best Practices

- **State the gate result before writing anything** — the frequency
  tier and the named purpose, in one line each, even when the answer
  is "this doesn't animate."
- **Start from `RECIPES.md`** for the common cases (button press,
  dropdown, tooltip, modal, drawer, toast, accordion, stagger,
  hold-to-confirm, tab indicator, scroll reveal, drag-to-dismiss) —
  adapt the recipe's tokens/timing to the project's actual values
  rather than rebuilding the same shape from a blank file.
- **Check for existing motion tokens before writing new ones** — grep
  the codebase for an existing `--ease-out`/duration-scale/spring
  config before introducing `50-motion-craft`'s reference values as new
  tokens; extend what's there.
- **Drag/gesture builds get all four physical details**, not just the
  headline momentum check: pointer capture on drag start, multi-touch
  protection (ignore new touch points once dragging), damping (not a
  hard stop) past a natural boundary, and a spring (not a duration) on
  settle so an interrupted drag keeps its velocity — see `RECIPES.md`'s
  Drag to Dismiss recipe for the concrete implementation.
- **When a crossfade won't settle** despite correct easing/duration,
  reach for the blur-mask technique (`RECIPES.md`) before spending more
  time tuning timing values that were never the actual problem.
- **Test on a real device for anything gesture-driven** — simulator
  drag physics routinely feel different from actual hardware.

**Output discipline.** Write the code, then in at most a few lines:
the gate result (frequency tier and named purpose, or which part was
rejected and the non-motion alternative offered instead); the
ingredients (tool, properties, curve, duration or spring config, one
line each, each traceable to `50-motion-craft`); and what to
feel-check (anything that depends on rendered feel and can't be judged
from source — a crossfade, a spring's bounce, an opacity/height
balance in an entering list — named, with how to check it: play at
2–5× duration or step frame-by-frame in DevTools, test gestures on
real hardware, look again the next day). Don't pad this into a report
— the code is the deliverable, the same economy `09-component-design`
and every build-oriented skill in this plugin expects.

---

## 8. Anti-patterns

- **Skipping the gate.** Writing curve/duration code before confirming
  the animation clears `50-motion-craft`'s frequency check — see 6.1.
- **Approximated values.** A `cubic-bezier(0.4, 0, 0.2, 1)` chosen
  because it "looks familiar" instead of sourced from `50-motion-craft`
  §7 or the project's existing tokens.
- **Forking a parallel token system.** Adding a second easing/duration
  scale alongside one that already exists in the codebase.
- **Reduced motion as a follow-up.** Shipping the animation now,
  planning to add the `prefers-reduced-motion` fallback "later."
- **Reaching past the cheapest tool.** Installing or reaching for
  Motion/GSAP for a hover-state fade a CSS transition already handles.
- **Presenting a menu.** "You could use ease-out at 200ms, or
  ease-in-out at 300ms, or a spring — which do you prefer?" instead of
  making the call.
- **A written report instead of code.** Padding the output into prose
  explaining the animation instead of shipping the implementation with
  a few lines of gate-result/ingredients/feel-check (§7's Output
  discipline).

---

## 9. Examples

**Weak (presents a menu, no call made):**
> This could use `ease-out` at 200ms for a snappy feel, or
> `ease-in-out` at 300ms for something smoother. Let me know which you
> prefer and I'll implement it.

**Strong (gate stated, call made, code shipped):**
> Gate: occasional (modal open), purpose = preventing a jarring change.
> Ingredients: CSS transition, `transform`+`opacity`, `--ease-out`
> (`50-motion-craft` §7), 250ms, `transform-origin: center` (modal —
> exempt from trigger-anchoring).
> ```css
> .modal {
>   transform-origin: center;
>   transition: opacity 250ms var(--ease-out), transform 250ms var(--ease-out);
> }
> .modal[data-starting-style],
> .modal[data-ending-style] { opacity: 0; transform: scale(0.96); }
> ```
> Feel-check: the backdrop's opacity transition should be tuned
> alongside this so both read as one surface — worth a slow-motion
> pass once both are in.

---

## 10. Checklists

- [ ] Frequency gate applied first (§6.1) — including the explicit
      "this shouldn't animate" outcome when that's the honest answer
- [ ] Purpose named in one word (feedback / spatial consistency / state
      indication / preventing a jarring change / explanation / delight)
- [ ] Cheapest tool on the ladder (§6.2) selected, not reached past
- [ ] Only `transform`/`opacity` animate (clip-path exception noted;
      height only for accordions)
- [ ] Curve and duration/spring sourced from `50-motion-craft`, not
      approximated
- [ ] Existing project motion tokens checked and extended, not forked
- [ ] Exit path matches the entrance path; asymmetric timing applied
      only where the user is genuinely deciding
- [ ] `prefers-reduced-motion` and hover-gating shipped in the same
      change
- [ ] Output is gate result + ingredients + feel-check, not a report
- [ ] Started from `RECIPES.md` if the request matches a covered case

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Gate discipline | Curve/duration chosen before confirming the animation should exist | Frequency gate and purpose resolved first; "shouldn't animate" treated as a valid outcome |
| Ingredient precision | Approximated curve/duration values | Every value traced to `50-motion-craft` or an existing project token |
| Tool economy | Reaches for a library where CSS already works | Cheapest tool on the ladder (§6.2) actually used |
| Accessibility-by-default | Reduced-motion/hover-gating missing or deferred | Both ship in the same change as the animation |
| Output economy | Padded prose report | Code first; gate/ingredients/feel-check in a few lines |
| Decisiveness | Options presented as a menu | A call made, reasoning stated in one line |

---

## 12. References

- `50-motion-craft` — the source of truth for every duration, easing
  curve, spring config, and CSS technique this skill's build sequence
  applies; cited throughout, never re-derived here.
- `19-motion-principles` — the "why" gate this skill's §6.1 assumes has
  already been answered before implementation starts.
- `20-framer-motion`, `21-gsap` — reach for these specifically once the
  tool ladder (§6.2) selects Motion or a complex sequenced/scroll-
  driven case beyond this skill's CSS/WAAPI-first scope.
- `09-component-design` — where a request that actually needs a whole
  component (not just an animation on an existing one) gets routed.
- `52-motion-vocabulary` — reach for this when the request is naming an
  effect ("what's it called when…") rather than building one; this
  skill assumes the effect is already identified.
- `29-performance-engineer`, `30-accessibility-specialist` — the
  performance and reduced-motion/hover-gating disciplines this skill's
  Rules restate at build time.
- `53-apple-fluid-motion` — where §6.1's tool ladder routes when the
  actual need is a spring-driven, interruptible gesture (drag, swipe, a
  sheet) rather than a standard fixed-duration UI animation.
- `54-motion-opportunity-audit` — the read-only skill that finds
  candidates and hands them here to actually be built; each row in its
  report is a ready-made input to this skill's build sequence.
- `55-frontend-library-picks` — checked whenever §6.2 finds the actual
  need is a whole component (toast, dropdown, command menu), not just
  an animation on one that already exists; explicit-invocation only.
- `RECIPES.md` (this skill's companion file) — ready-to-adapt
  implementations for the cases that come up most; start there before
  building a covered case from scratch.
- This skill and `50-motion-craft` both trace to Emil Kowalski's
  published design-engineering practice (Sonner; Vercel). A fuller
  sibling family — dedicated skills for reviewing an existing motion
  diff, auditing a whole codebase's animation, and finding missing
  animation opportunities — exists in that source material but isn't
  yet part of this plugin; until/unless added, `34-design-review` and
  `35-code-review` are where this skill's rules get enforced against
  already-written code.

---

**Next in build order:** none — skill 51 is the most recently added.
Consult it alongside `50-motion-craft` (reference) and `19-motion-
principles` (the why-gate); see `CLAUDE.md`'s Animation row for where
it sits in the routing chain.
