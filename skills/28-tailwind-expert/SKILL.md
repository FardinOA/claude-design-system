---
name: tailwind-expert
description: Use this skill whenever writing or reviewing Tailwind CSS — utility composition, avoiding arbitrary values, variant/cva usage, and keeping class strings maintainable. Trigger whenever Tailwind classes are being written, styled components are being built, or className strings are involved.
---

# Skill 28 — Tailwind Expert

**Role modeled:** Staff Engineer specializing in Tailwind/utility-CSS
architecture
**Consulted:** whenever Tailwind classes are written or reviewed
**Depends on:** `02-design-tokens` (the values Tailwind config must
mirror)
**Feeds into:** `09-component-design`, `35-code-review`

---

## 1. Purpose

Tailwind is a direct expression of the token system in code — its value
depends entirely on the config staying mapped to `design-tokens`, and on
usage discipline that prevents utility classes from becoming as
unmaintainable as the inline styles they replaced.

---

## 2. Philosophy

**Tailwind's config IS the token system, not a separate thing.** If
`design-tokens`' spacing scale and Tailwind's `theme.spacing` drift apart,
the system has silently forked into two sources of truth. The Tailwind
config should be generated from or directly mirror the token
definitions, not maintained as a parallel, hand-edited list.

**Arbitrary values are the same anti-pattern as raw CSS values.**
`p-[13px]` is exactly the token-system leak `design-tokens` §9 warns
against, just expressed in Tailwind's bracket syntax instead of plain
CSS. The presence of a bracket value in a class string is a direct,
greppable signal of a system violation.

**Variants belong in `cva`, not conditional string concatenation.** A
component with multiple visual variants (size, intent) should define
them via `class-variance-authority` (or an equivalent), not scattered
ternaries and template-string concatenation building up a `className`
— the latter becomes unreadable and untestable past 2–3 conditions.

---

## 3. Mental Models

**Semantic Utility Composition.** Compose Tailwind utilities that map to
the semantic token layer (`bg-surface-raised`, `text-text-secondary` as
configured theme values) rather than reaching directly for primitive
scale utilities (`bg-white`, `text-gray-500`) in component code — mirrors
`design-tokens` §5's primitive/semantic split directly in Tailwind's
config-driven class names.

**Data Attributes over Conditional Class Explosion.** For
state-dependent styling (open/closed, active/inactive), prefer styling
via `data-*` attributes and Tailwind's `data-[state=open]:` variants over
JavaScript-computed conditional class strings — keeps the state logic in
markup attributes and the styling logic declarative in the class list.

**Container Queries over Media Queries for Reusable Components.** Per
`13-responsive-design` §3, a component reused in varying-width contexts
should use Tailwind's container query variants (`@container`,
`@lg:flex-row`) rather than viewport-based responsive prefixes, so its
layout responds to its actual slot, not the full page width.

---

## 4. Principles

1. **Tailwind config mirrors `design-tokens` exactly** — no drift
   between the two.
2. **Never compose spacing/color/sizing using arbitrary bracket
   values** — if it's not in the config, it's not a token.
3. **Use `cva` for any component with more than 1–2 style variants.**
4. **Prefer semantic theme utilities over primitive ones** in component
   code.
5. **Avoid deeply nested class strings** — extract repeated utility
   combinations into a component or a `cva` variant rather than
   copy-pasting long class lists.
6. **Use data attributes for state-driven styling** over conditional
   class concatenation.

---

## 5. Rules

- Never use an arbitrary value (`w-[327px]`, `text-[15px]`,
  `#3b82f6`-style bracket colors) — add it to the token/config first if
  it's genuinely needed, or use the nearest existing scale value.
- Never let a `className` string exceed roughly 3 conditional
  ternaries — extract to `cva` variants at that point.
- Never nest more than three flex/grid containers without a documented
  layout reason — deeply nested flex wrapping is usually solvable with
  grid or a flatter structure.
- Never duplicate the same long utility combination across multiple
  components — extract to a shared component or a Tailwind `@apply`-based
  class only as a last resort (prefer component extraction first).
- Never reach for a primitive color/spacing utility (`bg-gray-100`) in
  component code when a semantic theme utility (`bg-surface-page`)
  exists for that purpose.
- Never use `!important` (Tailwind's `!` prefix) to override specificity
  conflicts — restructure the CSS/component instead; it's almost always
  a sign of a deeper architecture problem.

---

## 6. Decision Trees

### 6.1 "Arbitrary value or existing token?"
```
Does an existing config value (spacing/color/size step) achieve
essentially the same visual result?
├─ Yes → Use it, even if not pixel-identical to what you first imagined
│        (design-tokens §7.1 applies directly).
└─ No, and this is a genuine recurring need → Add it to the Tailwind
   theme config (and design-tokens) as a real token, don't inline it as
   an arbitrary value.
```

### 6.2 "Ternary className or cva?"
```
Does this component have more than 1-2 conditional style variants
(size, intent, state)?
├─ Yes → Define variants via cva (or equivalent), consumed as a typed
│        prop.
└─ No, it's a single simple conditional → Inline ternary is acceptable.
```

### 6.3 "Media query or container query variant?"
```
Is this component reused in different-width parent contexts within the
same app (13-responsive-design §6.1)?
├─ Yes → Container query variants (`@container`).
└─ No → Standard responsive (viewport-based) variants are fine.
```

---

## 7. Best Practices

- Generate/derive the Tailwind `theme` config directly from the token
  definitions (a shared JSON/JS source) so `design-tokens` and Tailwind
  config can never silently drift.
- Use `cva` to define a component's full variant matrix
  (`09-component-design` §3) as a single typed source, with variant props
  mapping directly to class combinations.
- Periodically grep the codebase for `\[` inside `className` strings to
  audit for arbitrary-value leaks.
- Prefer Tailwind's `gap` utilities on flex/grid parents over margin
  utilities on children, per `06-spacing-system` §7.
- Keep component-specific complex utility combinations colocated with
  the component (via `cva` or a co-located style object) rather than a
  global CSS file of one-off overrides.

---

## 8. Anti-patterns

- **Arbitrary value sprawl.** `className="p-[18px] text-[15px]
  rounded-[7px]"` — every bracket value is an ungoverned, undocumented
  one-off.
- **Ternary soup.** `className={\`btn ${size === 'sm' ? 'px-2 py-1
  text-sm' : size === 'lg' ? 'px-6 py-3 text-lg' : 'px-4 py-2'} ${intent
  === 'danger' ? 'bg-red-600' : 'bg-blue-600'}\`}` instead of a `cva`
  variant definition.
- **Primitive utilities in component code.** `bg-gray-50`,
  `text-gray-900` used directly instead of the semantic theme
  equivalents, breaking the dark-mode/rebrand remap benefit
  (`design-tokens` §4).
- **Config drift.** Tailwind's `theme.spacing`/`theme.colors` hand-edited
  independently of the `design-tokens` source of truth, until the two
  quietly diverge.
- **Deeply nested flex soup.** Four or five nested flex containers with
  no grid used, making the layout brittle and hard to reason about.

---

## 9. Checklists

- [ ] Zero arbitrary bracket values in the codebase (grep-verified)
- [ ] Tailwind theme config matches `design-tokens` exactly
- [ ] Multi-variant components use `cva`, not ternary class strings
- [ ] Semantic theme utilities used over primitive ones in component code
- [ ] No `!important`/`!` overrides present
- [ ] No unnecessary deep flex nesting (3+ levels without justification)

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Token fidelity | Config drifted from design-tokens | Config exactly mirrors design-tokens |
| Arbitrary values | Bracket values throughout | Zero arbitrary values; all traced to config |
| Variant architecture | Ternary/concatenation soup | Clean cva-based variant definitions |
| Semantic usage | Primitive utilities in components | Semantic theme utilities used consistently |

---

## 11. References

- `02-design-tokens` — the source of truth Tailwind's config must mirror.
- Tailwind CSS official docs — theme configuration, container queries.
- `class-variance-authority` (cva) documentation — the variant-authoring
  pattern this skill mandates for multi-variant components.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/stacks/html-tailwind.csv` and
  `references/knowledge/stacks/shadcn.csv` — framework-specific
  guidelines with good/bad code and docs links. Advisory per CLAUDE.md
  §7 tier 6.

---

**Next in build order:** `29-performance-engineer`.
