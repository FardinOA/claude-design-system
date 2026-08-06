# Component Spec Template

Per `09-component-design` §3 — the Six Required Properties. A component
missing any one of these sections below is not done, regardless of how
polished its default state looks. Fill this out before implementation
starts, not retroactively documented after.

**For a genuinely cross-feature component**, this filled-out document
*is* that component's `shared/ui/<Component>/README.md` — see
`24-staff-frontend-engineer`'s Feature Folder mental model for the full
folder shape (`index.ts`, styles, tests, and this README colocated
together). Don't keep this spec somewhere it can drift from the code.

---

## Component: _______________

### 1. Purpose

What problem does this solve? When should someone reach for this
instead of an alternative (an existing similar component, or a
different pattern entirely)?

### 2. Variants

The closed set of size/emphasis/intent options — planned as a matrix up
front, not accumulated ad hoc. Per §6.1: if a new use case needs
different visual emphasis or size, that's a new variant *within* this
component, not a new component.

| Dimension | Options |
|---|---|
| Size | |
| Emphasis (primary/secondary/tertiary) | |
| Intent (default/danger/etc., if applicable) | |

### 3. States

Every state this component can realistically enter — a missing disabled
or loading state is a common, serious gap per §8:

- [ ] Default
- [ ] Hover
- [ ] Focus — **must be visible**, not browser default (`30-accessibility-specialist`)
- [ ] Active
- [ ] Disabled
- [ ] Loading
- [ ] Error

### 4. Motion

What animates on state change, and how? Reference `19-motion-principles`
for the motion language and `02-design-tokens` §5.7 for
duration/easing tokens. If nothing animates, write "None" explicitly —
an unaddressed motion property is incomplete, not neutral.

### 5. Accessibility

Decided here, by the designer — not left for engineering to improvise
per §2:

- **Semantic role / element**: (native element if one exists — see
  `30-accessibility-specialist` §6.1)
- **Keyboard behavior**: what do Tab, Enter, Space, Escape, and Arrow
  keys do?
- **Focus management**: where does focus go on open/close/dismiss?
- **Accessible label**: needed if icon-only or ambiguous from visible
  content alone (`07-iconography` §6.1)

### 6. Responsive behavior

How does this component adapt across breakpoints (`02-design-tokens`
§5.9)? Not just "it shrinks" — does anything restructure, hide, or
change interaction pattern (e.g. hover-based desktop interaction
becoming tap-based on touch)?

---

## Composition vs. configuration check

Per §6.2 — does this component have more than 2-3 optional sections/
slots (header, footer, icon, actions)?

- **Yes** → use composition (sub-components / children slots), not a
  growing prop list.
- **No** → a prop is fine for 1-2 simple boolean/enum options.

## Before marking spec-complete

- [ ] Purpose documented
- [ ] Variant matrix defined and closed — no speculative variants
- [ ] All states designed (default, hover, focus, active, disabled,
      loading, error)
- [ ] Motion on state changes specified, or explicitly "none"
- [ ] Accessibility (role, keyboard, focus) documented
- [ ] Responsive behavior defined
