---
name: staff-frontend-engineer
description: Use this skill whenever writing, reviewing, or refactoring frontend code — React components, TypeScript, application architecture, or state management — especially for production code intended to scale, not throwaway scripts. Enforces a Staff Engineer's bar for maintainability, readability, and correctness over cleverness, with concrete rules for architecture, folder structure, naming, React patterns, state management, error boundaries, and the API layer. Trigger on requests like "build this component," "review this code," "set up this feature," "how should I structure this," or any React/TypeScript/frontend-architecture work — even if the user doesn't ask for a review explicitly.
---

# Skill 24 — Staff Frontend Engineer

**Role modeled:** Staff Frontend Engineer
**Consulted:** for any non-trivial frontend code — architecture,
components, state management
**Depends on:** `09-component-design` (what to build)
**Feeds into:** `26-react-architect`, `27-typescript-expert`,
`35-code-review`

---

## 1. Purpose

This is the implementation-layer counterpart to the design skills — how
code gets built once the design is decided. It sets the bar a Staff
Engineer holds production frontend code to: maintainable architecture,
predictable patterns, and correctness that survives the codebase growing
and changing hands.

---

## 2. Philosophy

**Code is read far more than it's written.** Optimize for the next
person (often a future version of the same author) reading this code
without full context, not for minimizing keystrokes today. Clever,
compressed code that requires re-deriving intent is a liability, not a
flex.

**Boring is a compliment.** The best production code uses well-understood
patterns applied consistently, so a new contributor can predict how
something works before reading it. Novelty in architecture should be rare
and well-justified — most problems have a boring, proven solution.

**Derived state is a bug waiting to happen.** Any value that can be
computed from existing state/props shouldn't be stored as its own state
— stored derived state drifts from its source the moment one update path
is missed. Effects synchronize external systems; they don't compute
values.

**Composition beats configuration**, the same principle as
`09-component-design` §3, extended to code architecture broadly — small,
composable pieces over large, heavily-configured monoliths.

---

## 3. Mental Models

**Server Components First.** In a framework that supports it (Next.js
App Router), default every component to a Server Component; promote to a
Client Component only when it genuinely needs interactivity, browser
APIs, or local state — see `25-nextjs-architect` §3 for the specific
boundary rules.

**Effects Synchronize, They Don't Compute.** `useEffect` exists to keep
a React tree in sync with an external system (DOM, subscription,
non-React widget) — not to calculate a value from other state. If an
effect's only job is `setDerivedValue(compute(otherState))`, that's a
render-time calculation masquerading as a side effect, and it should be
computed directly during render instead.

**State Machines over Boolean Soup.** A component with `isLoading`,
`isError`, `isSuccess`, `isEmpty` booleans that can theoretically combine
into impossible states (loading AND error simultaneously) should instead
model its state as a single enum/discriminated union
(`'idle' | 'loading' | 'error' | 'success'`) that makes impossible states
unrepresentable.

**Context Isn't Global State.** React Context is for passing data through
a tree without prop drilling (theme, current user, locale) — it is not a
general-purpose global state management replacement, and using it for
high-frequency-updating state causes broad, hard-to-diagnose re-renders
across every consumer.

**The Feature Folder.** Every feature gets one folder, colocating
everything that folder needs to be understood and used without hunting
across the codebase: its component(s), styles, tests, docs, and a single
`index.ts` that is its entire public API. Genuinely cross-feature
reusable components (the ones that clear `09-component-design`'s six
required properties and are actually used by more than one feature) live
in a separate `shared/ui/` tree, one folder per component, in the same
shape:

```
src/
├── features/
│   └── checkout/
│       ├── index.ts              # public API — the ONLY thing other
│       │                         #   code is allowed to import from
│       ├── README.md             # what this feature does, key decisions
│       ├── Checkout.tsx          # main component(s)
│       ├── Checkout.module.css   # styles
│       ├── Checkout.test.tsx     # tests
│       ├── components/           # feature-local sub-components —
│       │   └── CheckoutSummary.tsx  #   NOT imported by other features
│       ├── hooks/
│       │   └── useCheckout.ts
│       ├── types.ts
│       └── docs/                 # longer-form docs beyond the README,
│           └── payment-flow.md   #   if the feature is complex enough
│                                 #   to need them
└── shared/
    └── ui/
        └── Button/                # one folder per shared component
            ├── index.ts
            ├── Button.tsx
            ├── Button.module.css
            ├── Button.test.tsx
            └── README.md
```

A component belongs in `features/<x>/components/` until a second,
unrelated feature genuinely needs it — at that point it graduates to
`shared/ui/`, with its own six-property spec (see
`templates/component-spec-template.md`), not before. Promoting
something to shared before it has a second real consumer is speculative
abstraction; see `09-component-design` §6.1 for the same judgment call
applied to variants vs. new components.

---

## 4. Principles

1. **Never store derived state** — compute it during render, or memoize
   if the computation is expensive.
2. **Effects synchronize with external systems; they never compute
   values that could be derived.**
3. **Server Components by default**, client boundaries drawn
   deliberately.
4. **Model state as a discriminated union when multiple flags can
   conflict** — make impossible states unrepresentable.
5. **Composition over configuration** — small composable components and
   functions over large, heavily-prop-configured ones.
6. **Memoization is a measurement tool, not a default habit** — apply
   `useMemo`/`useCallback` in response to a measured problem, not
   preemptively everywhere.
7. **Colocate by feature, not by file type** — a feature's component,
   styles, tests, and docs live together in one folder; only genuinely
   cross-feature components live in `shared/ui/`.

---

## 5. Rules

- Never store a value in state that can be derived from existing
  state/props during render.
- Never use `useEffect` purely to compute and set a value from other
  state — compute it inline during render instead.
- Never model mutually-exclusive states as independent booleans — use a
  discriminated union / enum.
- Never reach for Context as a substitute for a proper state management
  solution when the state updates frequently or is needed by unrelated
  parts of the tree — evaluate `26-react-architect`'s state-placement
  guidance first.
- Never wrap every component in `useMemo`/`React.memo` preemptively —
  profile first, then memoize the specific bottleneck (see
  `29-performance-engineer`).
- Never let a component grow past a single clear responsibility — split
  when a component is doing data-fetching, business logic, and complex
  rendering simultaneously.
- Never import a file directly from inside another feature's folder
  (e.g. `features/checkout/components/CheckoutSummary`) — import only
  from that feature's `index.ts`. If something needs to be used outside
  its feature, that's the signal to promote it to `shared/ui/`, not to
  reach past the boundary.
- Never ship a feature folder or a `shared/ui/` component folder missing
  its `index.ts` or `README.md` — an undocumented public API is exactly
  as incomplete as an unspecified component state
  (`09-component-design` §2).

---

## 6. Decision Trees

### 6.1 "Should this be its own state, or derived?"
```
Can this value be calculated from existing state/props whenever it's
needed?
├─ Yes → Derive it during render (memoize only if the calculation is
│        measurably expensive). Do not store it as separate state.
└─ No, it genuinely originates from user input or an external source →
   Store it as state.
```

### 6.2 "Do I need a useEffect here?"
```
Is this synchronizing React with something outside React (DOM API,
subscription, third-party widget, browser event)?
├─ Yes → useEffect is appropriate.
└─ No, it's computing/transforming data already available in
   props/state → Compute it directly during render instead.
```

### 6.3 "Boolean flags or a state machine?"
```
Can more than one of these boolean flags theoretically be true at the
same time in a way that shouldn't be possible (loading AND error)?
├─ Yes → Model as a discriminated union/enum instead.
└─ No, the flags are genuinely independent and all combinations are
   valid → Separate booleans are fine.
```

### 6.4 "Does this component belong in `features/<x>/components/` or `shared/ui/`?"
```
Does a second, unrelated feature actually need this right now — not
"might need it later"?
├─ No → Keep it in the owning feature's components/ folder. It isn't
│       exported from the feature's index.ts.
└─ Yes → Promote it to shared/ui/, give it its own folder and README,
   and verify it clears 09-component-design's six required properties
   first — a shared component gets held to a higher completeness bar
   than a feature-local one, since more callers now depend on it.
```

---

## 7. Best Practices

- Structure folders by feature/domain, not by file type, for anything
  beyond a small app — see the Feature Folder mental model (§3) for the
  concrete shape. A global `components/`, `hooks/`, `types/` split
  scales badly past a handful of features; colocation doesn't.
- Write the feature's `README.md` as you build it, not retroactively —
  it should answer "what does this do and why" for someone who has
  never opened the folder, the same standard `09-component-design`
  holds a component's spec to.
- Keep a feature's `index.ts` as its only public export surface —
  reviewers should be able to tell a feature's entire contract by
  reading one short file.
- Name things for what they are, not how they're implemented
  (`useCurrentUser`, not `useUserContextValue`).
- Keep components focused on one responsibility — extract data-fetching
  into hooks, business logic into plain functions, and keep the
  component itself primarily about rendering.
- Wrap logical error-prone boundaries (route segments, risky
  third-party-widget embeds) in error boundaries with a real fallback UI,
  not a blank screen.
- Centralize API calls in a dedicated data layer (hooks or a query
  library) rather than scattering `fetch` calls through components.

---

## 8. Anti-patterns

- **Derived state stored and synced via effect.** `const [fullName,
  setFullName] = useState(''); useEffect(() => setFullName(first + ' ' +
  last), [first, last])` instead of just computing `fullName` inline.
- **Boolean soup.** `isLoading`, `isError`, `hasData` as independent
  flags that can contradict each other, instead of one state enum.
- **God components.** A single component simultaneously fetching data,
  managing complex local state, and rendering a large, deeply nested UI
  tree.
- **Context for high-frequency state.** Using Context for
  frequently-changing values (e.g., mouse position, form field values on
  every keystroke), causing every consumer to re-render on each update.
- **Preemptive memoization everywhere.** `useMemo`/`useCallback` wrapped
  around every value and function "for performance" with no measured
  bottleneck, adding complexity without benefit.
- **Type-based folders.** A global `components/`, `hooks/`, `utils/`
  split where understanding one feature means jumping between three
  unrelated top-level folders, instead of one colocated feature folder.
- **Reaching across a feature boundary.** Importing
  `features/checkout/components/CheckoutSummary` directly from a
  different feature instead of through `checkout`'s `index.ts` — or,
  worse, instead of promoting the component to `shared/ui/` once it's
  genuinely needed in two places.
- **Premature promotion to `shared/ui/`.** Moving a component out of its
  feature folder "in case it's useful elsewhere" before a second real
  consumer exists — speculative shared components drift out of sync
  with the one feature that actually uses them.

---

## 9. Checklists

- [ ] No derived state stored separately from its source
- [ ] `useEffect` used only for synchronization with external systems
- [ ] Mutually-exclusive state modeled as a discriminated union
- [ ] Components have a single clear responsibility
- [ ] Error boundaries present around risky UI boundaries
- [ ] Data-fetching centralized, not scattered inline
- [ ] Every feature folder has an `index.ts` (its only public API) and a
      `README.md`
- [ ] No cross-feature import reaches past a feature's `index.ts`
- [ ] Every `shared/ui/` component clears `09-component-design`'s six
      required properties, not just "it works"

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| State correctness | Derived state stored and manually synced | All derivable values computed, not stored |
| Effect discipline | Effects used to compute values | Effects used only for external synchronization |
| State modeling | Boolean soup with possible contradictions | Discriminated unions where states are exclusive |
| Component focus | God components with mixed responsibilities | Each component has one clear responsibility |
| Architecture predictability | Novel, inconsistent patterns per file | Consistent, boring, well-understood patterns |
| Folder structure | Type-based split, no clear public API per feature | Colocated feature folders, `index.ts` is the only import surface |

---

## 11. References

- Dan Abramov, "A Complete Guide to useEffect" — the effects-synchronize
  mental model in its original, most thorough form.
- `26-react-architect` — deeper React-specific pattern rules building on
  this skill's foundation.
- `27-typescript-expert` — the type-system rules that reinforce the
  state-modeling principles here.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/stacks/*.csv` — per-framework implementation
  guidelines for 22 stacks, each entry carrying Do/Don't, good and bad
  code, severity, a `Docs URL`, and a `Verified At` date. Covers
  frameworks this plugin has no skill for at all (SwiftUI, Flutter,
  Jetpack Compose, Three.js, Angular, Laravel, WPF, WinUI, Avalonia,
  Uno, UWP, JavaFX) as well as ones it does. Advisory per CLAUDE.md §7
  tier 6 (framework conventions) — consulted during implementation,
  and it never reaches back into a design decision already made.

---

**Next in build order:** `25-nextjs-architect`.
