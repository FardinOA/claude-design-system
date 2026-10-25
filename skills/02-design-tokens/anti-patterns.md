# Skill 02 — Design Tokens — §9 Anti-patterns

## 9. Anti-patterns

- **Bracket-value Tailwind.** `p-[13px]`, `text-[#3b82f6]`,
  `rounded-[7px]` — each one is a token-system leak. If it needs a bracket
  value, the token set is missing something or the value shouldn't exist.
- **Component-level one-offs.** A single button with its own custom
  shadow "just for this page" — this is exactly how systems rot, one
  reasonable-seeming exception at a time.
- **Literal references sprinkled through code.** `bg-gray-100` used
  directly in twenty components instead of `bg-surface-page` — works fine
  until a rebrand requires touching all twenty.
- **Shadow-as-decoration.** Adding `shadow-lg` to a flat, page-level card
  because it "pops more," with no actual elevation relationship being
  represented.
- **Unscaled type sizes.** Designers picking "23px, feels right" in a
  design tool instead of the nearest scale step — invisible in isolation,
  visible as inconsistency across dozens of screens.
- **Dark mode as a separate design pass.** Building the whole light-mode
  UI first, then trying to retrofit dark values — produces contrast bugs
  and inconsistent token coverage. Both modes are defined together, token
  by token.
- **A uniform "premium" spring feel regardless of register.** Applying
  §5.7's controlled/Apple-calibrated damping ceiling to every product by
  default — the same recolored-template failure `landing-page-design`
  documents for hero/nav/footer/pricing, just expressed in motion
  instead of layout. A loud, playful product should get a livelier,
  more energetic settle; defaulting it to Apple's restraint isn't
  "premium," it's generic.
