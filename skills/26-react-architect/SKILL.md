---
name: react-architect
description: Use this skill whenever making React-specific architecture decisions — where state should live, hook design, composition patterns, and component tree structure. Trigger whenever building React components/hooks or deciding state placement, regardless of meta-framework.
---

# Skill 26 — React Architect

**Role modeled:** Staff Engineer specializing in React architecture and
state design
**Consulted:** for state-placement, hook design, and composition
decisions within React specifically
**Depends on:** `24-staff-frontend-engineer`
**Feeds into:** `20-framer-motion`, `27-typescript-expert`,
`32-testing`

---

## 1. Purpose

`24-staff-frontend-engineer` sets the general engineering bar. This
skill is React-specific: where state should physically live in the
component tree, how to design hooks that are genuinely reusable, and
which composition pattern (children, render props, compound components)
fits a given situation.

---

## 2. Philosophy

**State lives as close to where it's used as possible, and no closer to
global than it needs to be.** The default instinct should be local
`useState` in the component that needs it; lift state up only when a
sibling genuinely needs to share it; reach for a global store only when
truly cross-cutting, app-wide state is involved. Premature lifting
creates unnecessary re-render surface and coupling.

**A custom hook should be extractable because of reuse, not just to
"clean up" a component.** Extracting logic into a hook is justified when
the same logic is genuinely needed in more than one place, or when it
meaningfully clarifies a component by separating a distinct concern
(e.g., data-fetching logic from rendering logic) — not merely to reduce a
component's line count.

**Composition patterns are chosen for the shape of the flexibility
needed, not by default habit.** Children/slots for simple content
injection, compound components for internally-coordinated multi-part
UIs (a `Tabs`/`Tab` pair sharing implicit state), render props/hooks for
sharing stateful logic without prescribing markup.

---

## 3. Mental Models

**The State Placement Ladder.** Local component state → lifted to
nearest common parent (for sibling sharing) → Context (for
deep-but-infrequently-changing shared data like theme/auth) → external
store (for genuinely global, frequently-accessed, cross-cutting state).
Climb this ladder only as far as actually needed — most state belongs on
the first or second rung.

**Compound Components for Implicit Coordination.** When multiple
sub-components need to share state without the consumer manually wiring
it (`<Tabs><Tab/><Tab/></Tabs>` where `Tab` knows which one is active),
compound components (via Context internally) let the consumer's JSX stay
declarative while the coordination happens invisibly underneath.

**Hooks Encapsulate "What," Not "How Many Times."** A well-designed
custom hook (`useDebounce`, `usePagination`, `useCurrentUser`)
encapsulates a specific behavior with a clear input/output contract —
it should be understandable from its name and signature without reading
its implementation, the same way a well-named function is.

---

## 4. Principles

1. **Default state to local; lift only as far as actually necessary**
   (State Placement Ladder).
2. **Extract a hook when logic is reused or represents a genuinely
   separable concern**, not just to shorten a component.
3. **Choose composition pattern by the flexibility shape needed** —
   children for simple injection, compound components for coordinated
   multi-part UI, hooks for shared stateful logic.
4. **Keep prop interfaces small and specific**; avoid components that
   accept a dozen loosely-related optional props (`09-component-design`
   §6.2 composition-over-configuration, applied at the code level).
5. **A component's public interface (props) should be stable even as its
   internals change** — internal refactors shouldn't ripple outward.

---

## 5. Rules

- Never lift state to a global store or top-level Context when only two
  sibling components actually need to share it — lift to their nearest
  common parent instead.
- Never extract a custom hook for logic used in exactly one place with no
  clear separable concern — inline it until a second real use case
  appears.
- Never build a compound component's internal coordination via prop
  drilling when Context would make the consumer's usage genuinely
  simpler and more declarative.
- Never design a component prop interface with more than a handful of
  boolean flags controlling structurally different rendering — that's a
  signal for composition instead (`09-component-design` §6.2).
- Never let a component's internal implementation details (internal
  state shape, internal helper functions) leak into its public prop
  interface.

---

## 6. Decision Trees

### 6.1 "Where should this state live?"
```
Is it needed by only one component?
├─ Yes → Local useState in that component.
└─ No → Is it needed by a small number of sibling/nearby components?
   ├─ Yes → Lift to their nearest common parent.
   └─ No → Is it deep in the tree, but changes infrequently (theme,
            current user, locale)?
      ├─ Yes → Context.
      └─ No, it's frequently changing and needed broadly across the
         app → External state management store, scoped as narrowly as
         possible.
```

### 6.2 "Should this become a custom hook?"
```
Is this exact logic needed in more than one component, OR does
extracting it meaningfully separate a distinct concern (e.g.,
data-fetching from rendering) even in a single use?
├─ Yes → Extract to a custom hook with a clear name and signature.
└─ No → Keep it inline; extracting now is premature abstraction.
```

### 6.3 "Which composition pattern fits?"
```
Does the consumer need to pass arbitrary content into a slot?
├─ Yes → children / slot props.
└─ No, do multiple sub-components need to implicitly coordinate shared
   state (active tab, open/closed)?
   ├─ Yes → Compound components (Context internally).
   └─ No, it's stateful logic that needs to be shared across different
      UI shapes → Custom hook, consumed by whatever markup each context
      needs.
```

---

## 7. Best Practices

- Keep custom hooks' return values explicit and typed (an object with
  named keys, or a clearly-ordered tuple like `useState`'s) rather than a
  loosely-shaped value the caller has to infer.
- Co-locate a hook with the single feature that uses it until a second
  consumer emerges, then promote it to a shared location.
- When building a compound component, expose a clear, minimal public API
  (`Tabs`, `Tabs.List`, `Tabs.Tab`, `Tabs.Panel`) and keep the
  coordination Context internal/unexported.
- Periodically audit Context usage for update frequency — a Context
  value that changes on every keystroke is a sign it should be a
  narrower-scoped store or local state instead.

---

## 8. Anti-patterns

- **Global store for two-sibling state.** Reaching for Redux/Zustand/a
  top-level Context to share state between two adjacent components that
  a simple lift-to-parent would solve.
- **Premature hook extraction.** Pulling single-use logic into
  `useThing()` purely to shrink a component's visual line count, adding
  an indirection layer with no reuse benefit.
- **Prop-interface sprawl.** A component with 12+ optional boolean props
  controlling fundamentally different rendering paths, instead of
  composition.
- **Context churn.** A Context value that updates on every render/
  keystroke, causing every consumer across the tree to re-render
  unnecessarily.
- **Leaky internals.** A component's props exposing internal
  implementation details (e.g., an internal cache key) that couples
  consumers to internals that should be free to change.

---

## 9. Checklists

- [ ] State placed at the lowest level that satisfies all consumers
      (State Placement Ladder)
- [ ] Every custom hook has a genuine reuse case or clear separable
      concern
- [ ] Composition pattern chosen deliberately (children / compound /
      hook) per the flexibility actually needed
- [ ] Prop interfaces stay small and specific; no boolean-flag sprawl
- [ ] Context usage audited for update frequency

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| State placement | Over-lifted to global/Context unnecessarily | Lives at the lowest sufficient level |
| Hook design | Premature, single-use extractions | Extracted only for genuine reuse/separable concerns |
| Composition fit | Wrong pattern for the flexibility needed | Pattern matches the actual coordination need |
| Interface stability | Leaky, sprawling prop interfaces | Small, stable, well-defined public props |

---

## 11. References

- React official docs — "Thinking in React," "You Might Not Need an
  Effect," Context documentation.
- `24-staff-frontend-engineer` — the general engineering principles this
  skill specializes for React.
- Kent C. Dodds' writing on custom hooks and compound components — widely
  referenced patterns this skill formalizes.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/stacks/react.csv` — React-specific guidelines
  with good/bad code, severity, and docs links. Advisory per CLAUDE.md
  §7 tier 6; this skill's rules take precedence where they disagree.

---

**Next in build order:** `27-typescript-expert`.
