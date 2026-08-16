---
name: frontend-library-picks
description: Pick the right library for a given frontend task from a curated, opinionated list — UI primitives, motion, numbers, charts, drag and drop, virtualization, toasts, state, styling, and more. Explicit-invocation only (see the note in §1) — consult it directly when a task needs a library recommendation, rather than expecting it to trigger automatically. Not an exhaustive comparison of every option in each category; these are deliberate, taste-driven picks — don't substitute an alternative outside this list unless the user asks for one or the task genuinely isn't covered.
disable-model-invocation: true
---

# Skill 55 — Frontend Library Picks

**Role modeled:** the senior engineer a team asks "what should I use
for this" instead of re-litigating the choice from zero every time
**Consulted:** explicit-invocation only — this skill is the one
exception to this plugin's usual "trigger automatically, even unnamed"
convention (§1). Reach for it directly whenever a frontend task needs a
library recommendation: toasts, OTP inputs, charts, command menus,
virtualization, drag and drop, state management, styling utilities.
**Depends on:** nothing structurally, but assumes an actual
`package.json`/stack to check against (§6's Rules)
**Feeds into:** `09-component-design` (once a UI-primitives library is
picked, that skill governs the component built on top of it),
`20-framer-motion` (once Motion is picked for a task), `15-data-
visualization` (chart-library pick), `17-forms` (OTP-input pick),
`26-react-architect`/`24-staff-frontend-engineer` (state-management
pick)

---

## 1. Purpose

Match a frontend task to one deliberate library recommendation instead
of re-deriving "what should I use for this" from scratch, or worse,
presenting an undifferentiated menu of every option that exists. The
list in §5 is curated and opinionated on purpose — narrower and more
useful than a general survey.

**On `disable-model-invocation`:** unlike every other skill in this
plugin (which triggers automatically off its description, even when
the user doesn't name it), this skill only runs when explicitly
invoked. That's a deliberate property carried over from its source, not
an oversight — a lookup this specific and opinionated firing
automatically on every frontend task would be noisier than useful.
Reach for it on purpose: `/frontend-library-picks`, or an explicit
"which library should I use for X" ask.

---

## 2. Philosophy

**A curated list beats a survey.** The value here isn't coverage of
every library that exists for a task — it's removing the decision
entirely for the cases this list already has a deliberate, considered
answer for. A recommendation with three caveats and two alternatives is
worse than one clear pick with a one-sentence reason.

**Respect what's already installed.** A codebase that already uses a
reasonable competitor to a listed pick has already made this decision —
flagging the difference is useful, silently replacing it is not
(§6's Rules).

**Name the task, not the library the user happened to say.** "I need a
dropdown" and "I need a select menu" are the same underlying task
(unstyled accessible UI primitives) even though they don't share a
word — match the actual need, not the vocabulary used to describe it.

---

## 3. Mental Models

**Task-First Matching.** Identify what the request actually needs, not
the specific library or component name the user used to describe it —
"I need to show a dropdown" is a UI-primitives task regardless of which
word arrived in the request.

**Installed Beats Curated.** Check `package.json` before recommending
anything. If the project already uses a listed library, use it — don't
re-litigate a settled choice. If it uses a reasonable competitor (e.g.
react-window instead of Virtuoso), flag the curated pick as a note, but
don't churn the dependency without being asked to.

**One Recommendation, Not a Menu.** When the list has a clear answer,
state it, say what it's for in one sentence, and move on. Presenting
three options with tradeoffs when the list already picked one defeats
the purpose of having a curated list at all.

---

## 4. Principles

1. **Match the task, not the literal library name in the request.**
2. **Check `package.json` before recommending anything** — installed
   and reasonable beats curated-but-unused.
3. **Recommend one library**, state its purpose in one sentence, and
   wire it up if that's part of the request.
4. **Don't substitute outside the list** unless the user asks for an
   alternative or the task genuinely isn't covered.
5. **When the task isn't covered, say so explicitly** before
   recommending from general knowledge — never blur the line between
   "this is the curated pick" and "this is my best guess outside it."

---

## 5. The List

### UI components & primitives

| Task | Library |
|---|---|
| Unstyled, accessible UI components (dialogs, popovers, menus, selects…) | [base-ui](https://base-ui.com) |
| Command menus (⌘K palettes) | [cmdk](https://cmdk.paco.me) |
| Toasts / notifications | [Sonner](https://sonner.emilkowal.ski) |
| One-time password / verification code inputs | [input-otp](https://input-otp.rodz.dev) |
| Customizable GUIs / control panels | [Leva](https://github.com/pmndrs/leva) — [dialkit](https://joshpuckett.me/dialkit) is an alternative |

### Motion & visuals

| Task | Library |
|---|---|
| General-purpose animation (springs, layout animations, enter/exit) | [motion](https://motion.dev) (Framer Motion) — see `20-framer-motion` for implementation |
| Animating numbers (counters, prices, stats) | [NumberFlow](https://number-flow.barvian.me) — the implementation of `52-motion-vocabulary`'s "Number ticker" term |
| Animated text components | [torph](https://torph.lochie.me/) |
| 3D globes | [Cobe](https://cobe.vercel.app) |
| Dynamic OG images (HTML/CSS → SVG/PNG) | [Satori](https://github.com/vercel/satori) |
| Syntax highlighting | [shiki](https://shiki.style) |

Reach for `motion` when the task needs springs, layout animations, exit
animations, or gesture-driven values — the same fork
`51-motion-implementation` §6.2's tool ladder draws. A simple hover or
fade doesn't need it; plain CSS transitions are the right tool there.

### 3D / WebGL

| Task | Library |
|---|---|
| Real 3D scenes in a React codebase (camera, lighting, materials, particles) | [React Three Fiber](https://r3f.docs.pmnd.rs) + [drei](https://github.com/pmndrs/drei) |
| Post-processing effects on a Three.js scene (bloom, DOF, chromatic aberration) | [postprocessing](https://github.com/pmndrs/postprocessing) via [@react-three/postprocessing](https://github.com/pmndrs/react-postprocessing) |

Only reach for these once `58-webgl-3d`'s Medium Ladder (§3)
confirms the effect genuinely needs real 3D — a simple 3D globe is
still `Cobe` above, not a full R3F scene.

### Charts

| Task | Library |
|---|---|
| Real-time / streaming charts | [Liveline](https://github.com/benjitaylor/liveline) |
| General charts (static or interactive dashboards) | [recharts](https://recharts.org) |

The split: if data points arrive live and the chart scrolls with time,
use Liveline. Everything else is recharts — see `15-data-visualization`
for chart-type selection itself, independent of the library.

### Interaction & performance

| Task | Library |
|---|---|
| Drag and drop | [dnd kit](https://dndkit.com) |
| Virtualization (long lists, large tables) | [Virtuoso](https://virtuoso.dev) |

### State & styling

| Task | Library |
|---|---|
| State management | [zustand](https://zustand.docs.pmnd.rs) |
| Constructing `className` strings conditionally | [clsx](https://github.com/lukeed/clsx) |
| Type-safe, variant-driven styling for Tailwind | [cva](https://cva.style) — see `28-tailwind-expert` |
| Theme switching / dark mode (no flash on load) | [next-themes](https://github.com/pacocoursey/next-themes) — see `14-dark-mode` |

The styling split: `clsx` for ad-hoc conditional classes; `cva` when a
component has real variants (size, intent, state) that deserve a typed
API. They compose — `cva` uses `clsx`-style inputs internally.

---

## 6. Rules

- Never recommend an alternative outside this list unless the user asks
  for one, or the task genuinely isn't covered here.
- Never churn an already-installed, reasonable competitor without being
  asked to — flag it as a note, don't silently replace it.
- Never present a menu of options when the list already has a clear
  single answer.
- Never check the request's vocabulary alone — always resolve to the
  actual underlying task first (§3's Task-First Matching).
- Never blur an outside-the-list recommendation with a curated one —
  state plainly when a suggestion has left the curated list.

---

## 7. Decision Trees

### 7.1 "What should this request actually recommend?"
```
Is the task covered by §5's list?
├─ Yes → Is a reasonable competitor already installed (check
│  package.json)?
│  ├─ Yes → Use what's installed; note the curated alternative exists,
│  │  don't push a swap unasked.
│  └─ No → Recommend the listed library, one sentence on what it's for.
└─ No → Say explicitly that this falls outside the curated list, then
   recommend from general knowledge — keep the two clearly separated.
```

---

## 8. Best Practices

- Resolve the request to its underlying task before searching the list
  — match "I need a dropdown" and "I need a select" to the same
  UI-primitives row.
- Read `package.json` first, every time, before recommending anything.
- State the pick and the one-sentence reason together, then proceed to
  wiring it up if that's part of the request — don't stop at the name
  alone.
- When a task spans two rows (e.g. an animated toast needs both Sonner
  and `motion`), name both rather than picking one arbitrarily.

---

## 9. Common Mismatches to Catch

- **Toasts built by hand or with a modal library** — Sonner exists for
  exactly this.
- **A `<div>`-based dropdown/dialog with manual focus handling** —
  base-ui, which handles accessibility, focus trapping, and dismissal.
- **Animating a number by re-rendering text** — NumberFlow handles
  digit transitions properly.
- **Rendering a 1,000+ row list directly** — Virtuoso before reaching
  for pagination hacks.
- **A `useState`-per-component web of props for shared state** —
  zustand.
- **Template-literal className ternaries three conditions deep** —
  clsx (or cva if it's variant-shaped).
- **Raw Three.js scene-graph code in a React codebase** — React Three
  Fiber, unless there's a specific reason to stay imperative.
- **A full 3D scene reached for when a spinning globe icon was the
  actual ask** — Cobe covers that without R3F's setup cost; see
  `58-webgl-3d` §6.1 before reaching for the heavier tool.

---

## 10. Examples

**Weak (menu instead of a pick):**
> For toasts you could use Sonner, react-hot-toast, react-toastify, or
> build your own with a portal and some CSS. Sonner is probably nicest
> but they all work.

**Strong (task resolved, one pick, reason, checked against the repo):**
> This needs toasts. `package.json` doesn't have a toast library yet —
> recommend [Sonner](https://sonner.emilkowal.ski): built by the same
> design-engineering practice this plugin's motion skills already cite,
> handles stacking/hover-pause/gap-filling invisibly. Installing and
> wiring up `<Toaster />` now.

---

## 11. Checklists

- [ ] The actual task identified, not just the library name the
      request used
- [ ] `package.json` checked before recommending anything
- [ ] One library recommended, not a menu, when the list has a clear
      answer
- [ ] An already-installed reasonable competitor respected, not churned
      unasked
- [ ] Outside-the-list recommendations clearly marked as such

---

## 12. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Task resolution | Matched on the literal word used, missed the real task | Correctly resolved to the underlying task regardless of vocabulary |
| Installed-state respect | Recommended a swap of an already-reasonable installed library | Checked `package.json`; used what's there or flagged, not churned |
| Decisiveness | Presented a menu of options | One clear pick with a one-sentence reason |
| List integrity | Outside-list suggestion presented as if curated | Clearly marked as outside the list when it is |

---

## 13. References

- `09-component-design` — governs the actual component built on top of
  a picked UI-primitives library.
- `20-framer-motion` — implementation once `motion` is the pick.
- `52-motion-vocabulary` — where "Number ticker" and other effect names
  this list's picks implement are defined.
- `15-data-visualization` — chart *type* selection, independent of
  which library (Liveline/recharts) renders it.
- `17-forms` — where an OTP/verification-code field's broader form
  design is governed, independent of the input-otp pick itself.
- `14-dark-mode`, `28-tailwind-expert` — where next-themes and cva's
  underlying patterns are governed at the design-system level.
- Emil Kowalski's published tooling (Sonner, NumberFlow) — several of
  this list's picks are the same design-engineering practice this
  plugin's `50-motion-craft`/`51-motion-implementation`/`53-apple-fluid-
  motion` already cite.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/stacks/*.csv` — 22 per-framework guideline
  sets. Useful for assessing what working in a candidate stack actually
  entails before picking it. Advisory per CLAUDE.md §7 tier 6.

---

**Next in build order:** none — skill 55 is the most recently added,
and explicit-invocation only (§1) rather than part of the normal build
sequence.
