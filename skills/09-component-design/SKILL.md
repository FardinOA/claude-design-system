---
name: component-design
description: Use this skill whenever a reusable UI component is being designed or built — buttons, inputs, cards, badges, modals, or any element that will be used more than once. Governs the six required properties every component must define (purpose, variants, states, motion, accessibility, responsive behavior) plus concrete baselines for buttons, inputs, and cards. Trigger on requests like "build a button component," "design an input field," "create a card component," "make this reusable," or any front-end work producing a component library or design system — even if the user doesn't say "component" explicitly. A component missing any of the six properties is not done, regardless of how it looks.
---

# Skill 09 — Component Design

**Role modeled:** Design Systems / Product Designer, component specialist
**Consulted:** whenever a reusable UI element is designed, and before
`staff-frontend-engineer` implements it
**Depends on:** `02-design-tokens`, `04-typography`, `05-color-system`,
`06-spacing-system`, `07-iconography`
**Feeds into:** `26-react-architect`, `28-tailwind-expert`,
`30-accessibility-specialist`

---

## 1. Purpose

A component is not done when it looks right in its default state — it's
done when it's fully specified across every dimension another engineer or
designer needs to reuse it correctly without guessing. This skill defines
the six required properties every component must have before it's
considered complete.

---

## 2. Philosophy

**A component is a contract.** Once shipped, other people build on top of
it without re-reading its source. An underspecified component (missing a
disabled state, missing a mobile behavior) becomes a bug discovered in
production by whoever reuses it first.

**Design the states, not just the state.** The default, "happy path"
appearance is the easiest 20% of the work. Hover, focus, active, disabled,
loading, and error states are where most component quality is actually
won or lost, and where most half-finished design systems fall down.

**Variants should be systematic, not accumulated.** A component's variant
set (size, emphasis, intent) should be planned as a small matrix up front,
not grown ad hoc every time a new use case appears — that's how
`Button`, `ButtonSmall`, `PrimaryButton`, and `SubmitButton` end up
existing as four separate, drifting components instead of one.

---

## 3. Mental Models

**The Six Required Properties.** Every component must define: (1)
**Purpose** — what problem it solves and when to use it vs. alternatives,
(2) **Variants** — the closed set of size/emphasis/intent options, (3)
**States** — default, hover, focus, active, disabled, loading, error, (4)
**Motion** — what animates on state change and how (see
`19-motion-principles`), (5) **Accessibility** — keyboard behavior, ARIA
role, focus management, (6) **Responsive behavior** — how it adapts across
breakpoints. Missing any one of these six is an incomplete component.

**Variant Matrix, not Variant Sprawl.** Think of variants as a small
grid: size (sm/md/lg) × emphasis (primary/secondary/tertiary) × intent
(default/danger). A well-planned matrix covers real use cases with a
handful of props; sprawl is what happens when each new screen invents its
own one-off variant instead of fitting the matrix.

**Composition over Configuration.** Prefer components that compose
(`Card` containing a `CardHeader`, `CardBody`, `CardFooter`) over a single
component with a dozen boolean props (`showHeader`, `showFooter`,
`headerVariant`...). Composition scales; configuration explosion doesn't.

**Button Personality Is Not Fixed.** "The button" is the most-repeated
component in any product, and it's exactly as vulnerable to the
recolored-template failure `layout-system`/`landing-page-design` already
caught for hero/nav/footer/pricing — a `shadcn`-default rounded-rect,
solid-fill, scale-on-tap button shipped on every product regardless of
what that product is. Shape, fill, and hover treatment are all register
decisions (`design-philosophy` §3), not a fixed baseline:

| Property | Sharp / clinical register | Rounded / balanced register (default) | Pill / warm register |
|---|---|---|---|
| Corner radius | `radius-none`/`sm` — fintech, dev tools, enterprise, data-dense admin | `radius-md`/`lg` — most SaaS, general consumer | `radius-full` — dating, wellness, social, lifestyle, anything that should read soft and approachable before it reads efficient (see `44-product-psychology`'s Shape Psychology model for the mechanism) |
| Fill | Solid flat, one brand hue at full saturation | Solid flat, or a subtle single-hue tint | Gradient fill (`05-color-system`'s hue/saturation rules still apply — a gradient is not an excuse to skip the ramp) reads warm/energetic; reserve for registers where that warmth is the point, not a clinical one |
| Hover motion | Minimal — a small opacity/shadow shift, controlled damping ceiling (`19-motion-principles`) | Scale + shadow lift, controlled-to-mid damping | Gradient-shift or glow + scale, energetic damping ceiling — the hover itself should feel inviting, not just responsive |

The middle column is a reasonable default when nothing else is known —
but it's a default, not a rule, and evidence the product's register is
sharp or warm should move both fill and hover treatment together, the
same way one hero/nav decision doesn't get made in isolation from the
others.

Before defaulting a button's shape/fill/hover treatment from scratch,
check `patterns/buttons/` for an existing, register-tagged example to
reuse or adapt — the same discipline `39-website-case-study`'s pattern
library gives hero/nav/footer/pricing decisions, applied to the most-
repeated component in the product.

---

## 4. Principles

1. **All six properties are mandatory**, not optional polish — a
   component without a defined disabled state isn't 90% done, it's
   incomplete.
2. **Plan the variant matrix before building**, don't accumulate variants
   reactively.
3. **States are designed, not defaulted** — hover/focus/disabled get the
   same intentionality as the default state, not a generic browser
   fallback.
4. **Composition beats configuration** for anything with more than 2–3
   optional sections.
5. **A component's accessibility behavior is part of its design spec**,
   decided by the designer, not left for the engineer to improvise.
6. **A button's shape, fill, and hover treatment trace to the product's
   register**, same as any other recurring section — never shipped as
   one generic default regardless of product.

---

## 5. Rules

- Never ship a component missing a defined disabled or loading state if
  it can realistically enter one.
- Never let focus states be the unstyled browser default — every
  interactive component gets an intentional, visible focus treatment (see
  `30-accessibility-specialist`).
- Never grow a variant prop set past what a real, documented use case
  requires — no speculative variants "in case we need them."
- Never build a new one-off component when an existing one's variant
  matrix could be extended to cover the need.
- Never leave keyboard interaction undefined for an interactive component
  — every component's spec states what Tab, Enter, Space, and Escape do.
- Never default a button's radius/fill/hover treatment to whatever the
  UI library ships without checking it against the product's register —
  a `radius-md` solid-fill scale-on-tap button is a reasonable default,
  not a rule that overrides evidence the product is sharper or warmer
  than that.

---

## 6. Decision Trees

### 6.1 "Does this need a new component or a new variant?"
```
Does the existing component's purpose (per its Six Properties spec) still
apply, just with different visual emphasis or size?
├─ Yes → New variant within the existing component.
└─ No, the interaction pattern or purpose is genuinely different →
   New component, with its own full Six Properties spec.
```

### 6.2 "Configuration prop or composition?"
```
Does this component have more than 2–3 optional sections/slots
(header, footer, icon, actions)?
├─ Yes → Use composition (sub-components / children slots).
└─ No, it's 1–2 simple boolean/enum options → A prop is fine.
```

---

## 7. Best Practices

- Write the Six Properties spec as documentation living next to the
  component, not only in a design file — engineers implementing it should
  find states/accessibility/responsive behavior without hunting.
  Concretely: for a genuinely cross-feature component, this spec *is*
  that component's `shared/ui/<Component>/README.md` (see
  `24-staff-frontend-engineer`'s Feature Folder mental model for the
  folder shape, and `templates/component-spec-template.md` for the spec
  itself) — not a separate doc that drifts from the code.
- Default every interactive component to a real, visible focus ring
  (using `border-focus` / `duration-fast` tokens) rather than
  `outline: none` — a shockingly common and serious accessibility
  regression.
- Prototype the loading and error states early, not last — they often
  reveal layout problems (content shift, missing space for an error
  message) that are cheaper to fix before the default state is polished.
- Build the smallest variant matrix that covers real, named use cases;
  add a new variant only when a second real use case demands it.

---

## 8. Anti-patterns

- **Happy-path-only components.** Beautiful default state, undefined
  hover/focus/disabled/error — the majority of real usage falls into the
  undefined 80%.
- **Invisible or default focus states.** Relying on browser-default
  outline (or removing it entirely) instead of a designed focus treatment.
- **Variant sprawl.** `Button`, `PrimaryButton`, `SmallButton`,
  `DangerButton` existing as separate, drifting components instead of one
  `Button` with `size` and `intent` props.
- **Configuration explosion.** A single `Card` component with 15 boolean
  props controlling every possible internal arrangement, instead of
  composable sub-components.
- **Undefined keyboard behavior.** An interactive custom dropdown that
  only works with a mouse, with no defined Tab/Arrow/Escape behavior.
- **The one-size button.** Every button on every product built as the
  same `radius-md`, solid-fill, scale-0.98-on-tap default regardless of
  whether the product is a fintech dashboard or a dating app — the same
  recolored-template genericism already caught for hero/nav/footer/
  pricing/motion damping, here expressed as the single most-repeated
  component in the product.

---

## 9. Checklists

**Before a component is considered spec-complete:**
- [ ] Purpose documented — what it's for, when to use an alternative
      instead
- [ ] Variant matrix defined and closed (no speculative variants)
- [ ] All states designed: default, hover, focus, active, disabled,
      loading, error
- [ ] Motion on state changes specified (or explicitly "none")
- [ ] Accessibility: role, keyboard behavior, focus management documented
- [ ] Responsive behavior defined across breakpoints
- [ ] Button shape/fill/hover treatment checked against the product's
      register, not left at the library default

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Completeness | Only default state designed | All six required properties fully specified |
| Variant discipline | Ad hoc, sprawling variants | Small, planned, closed variant matrix |
| Accessibility | Default/no focus styling, undefined keyboard behavior | Intentional focus states, full keyboard spec |
| Composability | Deep configuration prop explosion | Composition used for multi-slot components |
| Reusability | One-off, screen-specific component | Genuinely reusable across contexts |
| Button register fit | Library-default radius/fill/hover regardless of product | Shape, fill, and hover motion trace to the product's stated register |

---

## 11. References

- `30-accessibility-specialist` — the detailed keyboard/ARIA rules this
  skill's accessibility property must satisfy.
- Radix UI / shadcn/ui component patterns — reference implementations of
  composable, accessible component primitives (and the specific default
  the Button Personality model warns against shipping unchanged).
- `44-product-psychology`'s Shape Psychology model — the mechanism behind
  why radius reads as approachable vs. authoritative.
- `05-color-system` — the hue/saturation/ramp rules a gradient button
  fill must still satisfy.
- `19-motion-principles`' Damping Ceiling model — the register-driven
  spring feel a button's hover/press motion should draw from.

---

**Next in build order:** `10-dashboard-design`.
