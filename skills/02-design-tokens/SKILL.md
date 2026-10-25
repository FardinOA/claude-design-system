---
name: design-tokens
description: Use this skill before any layout, typography, or component work whenever a UI, page, dashboard, or design system is built or styled — it defines the closed token set every later visual decision uses. Trigger on "design a landing page," "build a dashboard," "create a design system," "style this component," or any front-end work on color, spacing, or type, even if "tokens" goes unsaid.
---

# Skill 02 — Design Tokens

This file holds the closed token set (§5), the rules, decision trees,
checklists and rubric — everything a token decision needs. Satellites,
read on their trigger:

| File | Holds | Read when |
|---|---|---|
| `rationale.md` | §2 Philosophy, §3 Mental Models (primitive→semantic layers, 4/8pt grid, type ratio, elevation as meaning, tokens as budget) | Explaining why the set is closed, or extending this skill |
| `token-craft-notes.md` | §5.5 shadow craft notes (layered stops, brand-hue tint, tier-to-state mapping), §5.7 spring worked example | Authoring `shadow-*` values, or choosing a spring damping ceiling |
| `best-practices.md` | §8 (token storage as source of truth, drift audits, layered shadow authoring) | Setting up or auditing a token file |
| `anti-patterns.md` | §9 | Reviewing code or a design for token leaks |
| `examples.md` | §10 (leaking vs. token-driven CSS) | A worked example would help |
| `references.md` | §13 | Citing an external source or format |

**Role modeled:** Design Systems Engineer
**Consulted:** immediately after `63-design-territories` has selected a
territory and produced `design-dna.md`, before any layout, typography,
color, or component decision
**Depends on:** `01-design-philosophy` (the emotional register and
hierarchy principles that tokens exist to serve), `63-design-territories`
(`design-dna.md`'s Color/Typography/Spatial/Shape/Surface Philosophy
fields — tokens are *derived from* the selected territory, not invented
independently of it)
**Feeds into:** every design and engineering skill — nothing downstream
should introduce a raw value this skill doesn't define

---

## 1. Purpose

A design system without tokens is a pile of components that happen to look
similar today and will drift apart within a quarter. Tokens are the single
source of truth for every atomic value a UI can use — every spacing gap,
every color, every font size, every shadow, every corner radius, every
animation duration. Nothing downstream (layout, typography, components,
Tailwind config, code) is allowed to invent a value outside this set.

This skill's job is not to pick pretty numbers. It's to define a **closed,
small, deliberately constrained system** where the constraint itself is
what produces visual consistency — the same reason a typeface only ships in
a handful of weights instead of every weight from 100–900.

---

## 2. Philosophy

→ moved to `rationale.md`. Read it when explaining why the token set is closed, or extending this skill.

---

## 3. Mental Models

→ moved to `rationale.md`. Read it when explaining the primitive→semantic layering, grid, type ratio, or elevation model.

---

## 4. Principles

1. **Closed set, not open palette.** If a value isn't a token, it doesn't
   ship — no arbitrary hex, no `mt-[13px]`, no one-off `border-radius: 7px`.
2. **Semantic over literal in usage.** Components reference
   `text-secondary`, not `gray-500`, so the system can be re-themed by
   editing tokens once.
3. **Everything traces to a scale.** Spacing, type, radius, and duration
   are generated from a base unit and a ratio/step function, not chosen ad
   hoc value-by-value.
4. **Dark mode is a token remap, not a redesign.** If dark mode requires
   touching component code instead of just repointing semantic color
   tokens, the token layer was built wrong.
5. **Fewer, better steps.** A palette with 5 well-chosen grays beats one
   with 20 grays nobody can tell apart. Constraint is the feature.
6. **Tokens are versioned and documented**, not tribal knowledge — a new
   contributor should be able to read the token file and know exactly what
   `spacing-6` means and when to use it.

---

## 5. The Token Set

This is the closed set. Nothing outside these categories, and nothing
outside each category's defined scale, is permitted without updating this
document.

### 5.1 Color

Six semantic hue families, each expressed as an 11-step ramp (50 → 950,
matching Tailwind's convention so it maps directly to config). Ramps are
generated in HSL for perceptual consistency, not picked stop-by-stop.

| Family | Role |
|---|---|
| `gray` | UI chrome, text, borders, backgrounds |
| `brand` | Primary brand color — CTAs, active states, brand moments |
| `success` | Positive states, confirmations |
| `warning` | Caution states, non-blocking issues |
| `danger` | Errors, destructive actions, blocking issues |
| `info` | Neutral informational states |

Semantic color tokens (the only ones components should reference):

```
color-text-primary        → gray-900 (light) / gray-50  (dark)
color-text-secondary      → gray-600 (light) / gray-300 (dark)
color-text-muted          → gray-400 (light) / gray-500 (dark)
color-text-on-brand       → gray-50  (both modes, check contrast)
color-surface-page        → gray-50  (light) / gray-950 (dark)
color-surface-raised      → white    (light) / gray-900 (dark)
color-surface-overlay     → gray-900 @ 60% (both)
color-border-default      → gray-200 (light) / gray-800 (dark)
color-border-focus        → brand-500 (both)
color-action-primary      → brand-600 (both)
color-action-primary-hover→ brand-700 (both)
color-feedback-success    → success-600
color-feedback-warning    → warning-600
color-feedback-danger     → danger-600
color-feedback-info       → info-600
```

**Rule:** never reference a primitive (`brand-600`) directly in a
component. Always go through the semantic layer, even if it currently
resolves to the same value — this is what makes theming/dark-mode a token
edit instead of a codebase-wide find-replace.

### 5.2 Typography Scale

Base: `16px`. Ratio: `1.25` (Major Third) as the default for
balanced/professional registers; `1.333` (Perfect Fourth) for
bolder/editorial registers — pick one per product, document which, never
mix.

```
text-xs    → 12px / 16px line-height
text-sm    → 14px / 20px
text-base  → 16px / 24px
text-lg    → 18px / 28px
text-xl    → 20px / 28px
text-2xl   → 24px / 32px
text-3xl   → 30px / 36px
text-4xl   → 36px / 40px
text-5xl   → 48px / 1
text-6xl   → 60px / 1
```

Weights: `regular (400)`, `medium (500)`, `semibold (600)`, `bold (700)`.
Four weights, closed set — see `04-typography` for pairing rules.

### 5.3 Spacing Scale

Base unit `4px`. Linear up to 8, then a wider step to avoid an
unmanageably long scale:

```
spacing-0   → 0
spacing-1   → 4px
spacing-2   → 8px
spacing-3   → 12px
spacing-4   → 16px   ← default component padding
spacing-5   → 20px
spacing-6   → 24px   ← default gap between related elements
spacing-8   → 32px
spacing-10  → 40px
spacing-12  → 48px   ← section-internal spacing
spacing-16  → 64px
spacing-24  → 96px   ← section-to-section spacing
spacing-32  → 128px  ← hero/major landing-page spacing
```

Semantic spacing tokens layer on top for the values used constantly:

```
spacing-component-padding-sm → spacing-2
spacing-component-padding-md → spacing-4
spacing-component-padding-lg → spacing-6
spacing-stack-tight          → spacing-2
spacing-stack-default        → spacing-4
spacing-stack-loose          → spacing-8
spacing-section-gap          → spacing-24
```

### 5.4 Radius

```
radius-none → 0px    (tables, dividers)
radius-sm   → 4px    (inputs, small controls)
radius-md   → 8px    (buttons, cards — default)
radius-lg   → 12px   (modals, large cards)
radius-xl   → 16px   (hero panels, feature cards)
radius-full → 9999px (avatars, pills, badges)
```

### 5.5 Elevation / Shadow

Four levels, each tied to a real z-axis meaning, not aesthetic preference:

```
shadow-none  → flat, same plane as page
shadow-sm    → resting card, subtle separation from page
shadow-md    → dropdown, popover — floating above content
shadow-lg    → modal, dialog — above an overlay
shadow-xl    → toast/notification — above everything
```

Craft guidance for composing and tinting each level, and mapping tiers
to interaction states → moved to `token-craft-notes.md`. Read it when
authoring the `shadow-*` values or changing elevation on interaction.

### 5.6 Border

```
border-width-hairline → 1px  (default)
border-width-focus    → 2px  (focus rings, active states only)
```

### 5.7 Motion

Durations, easings, and springs — see `19-motion-principles` for usage
rules (including when to reach for a spring instead of a duration),
this is the token definition only:

```
duration-instant → 100ms  (micro feedback: hover, press)
duration-fast     → 150ms (small transitions: toggle, tooltip)
duration-default  → 250ms (default: most UI transitions)
duration-slow     → 400ms (larger transitions: modal, drawer)
duration-deliberate → 600ms (page-level, hero, scroll-triggered)

easing-standard → cubic-bezier(0.4, 0, 0.2, 1)   — default, most transitions
easing-decelerate → cubic-bezier(0, 0, 0.2, 1)   — entering elements
easing-accelerate → cubic-bezier(0.4, 0, 1, 1)   — exiting elements

Springs are two independent decisions, not one fixed value each — a
**size tier** (stiffness — how fast it moves, scales with element size,
register-independent) and a **damping ceiling** (how much it overshoots
before settling — register-driven, mirroring `color-system` §3's
saturation-ceiling model exactly). Never hand-tune either per instance;
both are closed sets.

```
Size tier (stiffness, mass 1 unless noted):
spring-snappy  → stiffness 500   (press/active states, toggles)
spring-default → stiffness 300   (hover feedback, drag-release, small entrances)
spring-gentle  → stiffness 170   (larger elements entering — a card, a panel)

Damping ceiling (ratio applied to whichever tier above; damping =
ratio × 2 × √stiffness):
controlled (ratio ≈0.85) → quiet/premium/clinical registers — minimal-
  to-no visible overshoot, an Apple/SwiftUI-calibrated smooth settle
energetic (ratio ≈0.6)   → loud/playful/accessible registers — a real,
  visible bounce is part of the product's character, not a flaw
```

Worked example of the damping formula → moved to `token-craft-notes.md`.
Read it when choosing a spring's damping ceiling for a register.

### 5.8 Opacity

```
opacity-disabled → 0.5
opacity-muted     → 0.7
opacity-overlay   → 0.6
opacity-hover-dim → 0.8
```

### 5.9 Breakpoints / Container

```
bp-sm  → 640px
bp-md  → 768px
bp-lg  → 1024px
bp-xl  → 1280px
bp-2xl → 1536px

container-max-width → 1280px
container-padding-inline → spacing-6 (mobile) / spacing-8 (desktop)
```

---

## 6. Rules

- Never write a raw hex, px, ms, or unitless shadow/opacity value directly
  in component code. Reference a token. If the value you need doesn't
  exist as a token, that's a signal to add it to this document first — not
  to inline it.
- Never reference a primitive color/spacing/radius value from component
  code. Reference the semantic layer.
- Never create a new step in a scale (a `spacing-7`, a `text-2.5xl`)
  without a documented reason — most "we need something in between" urges
  are solved by picking the nearest existing step.
- Never let two tokens resolve to visually indistinguishable values (e.g.,
  `gray-400` and `gray-500` differing by a value nobody could perceive) —
  every step in a scale should be a genuinely distinct, purposeful stop.
- Never define a dark-mode value as an afterthought — every semantic color
  token is defined for both modes at creation time, not patched in later.
- Never mix type-scale ratios within one product.
- Shadows always correspond to a real elevation/z-index relationship —
  never used purely for visual weight without a stacking justification.
- Never define the primitive color ramp, type-scale ratio, spacing base
  unit, radius scale, or shadow intensity without checking them against
  `design-dna.md` first, if one exists for this product
  (`63-design-territories`) — a token set invented independently of the
  selected territory is exactly how a product's tokens end up
  technically valid but visually generic.

---

## 7. Decision Trees

### 7.1 "I need a value that doesn't seem to exist as a token"

```
Does an existing token achieve the same practical spacing/size/effect,
even if not the exact number I had in mind?
├─ Yes → Use it. "Slightly off from my mental image" is not a reason to
│        break the system.
└─ No  → Is this a recurring, structural need (used 3+ times across the
         product) or a one-off?
         ├─ Recurring → Propose a new token, added to this document, with
         │              a semantic name and justification tied to the
         │              register (design-philosophy §3).
         └─ One-off   → It's very likely not actually needed. Re-examine
                         the design — see design-philosophy §6.1 first.
```

### 7.2 "Which layer should I reference — primitive or semantic?"

```
Is this component code, a class name, or a style reference?
├─ Yes → Semantic token, always (e.g., `text-primary`, not `gray-900`).
└─ No, I'm defining a semantic token itself → Primitive is correct here;
   this is the one place primitives are referenced directly.
```

### 7.3 "Does this need a new shadow/elevation level?"

```
Is there a genuine new z-axis relationship not covered by the 4 existing
levels (none/sm/md/lg/xl)?
├─ Yes (rare) → Justify in writing what stacking context this represents,
│                then add it.
└─ No → Use the closest existing level. "It needs to look a bit more
         floaty" is not a z-axis relationship.
```

---

## 8. Best Practices

→ moved to `best-practices.md`. Read it when setting up or auditing a token file.

---

## 9. Anti-patterns

→ moved to `anti-patterns.md`. Read it when reviewing code or a design for token leaks.

---

## 10. Examples

→ moved to `examples.md`. Read it when a worked example would help.

---

## 11. Checklists

**Before defining a new token:**
- [ ] Confirmed no existing token already covers this need (§7.1)
- [ ] Named semantically (role/context), not by appearance
- [ ] Both light and dark values defined, if it's a color token
- [ ] Traces to the existing scale/ratio, not an arbitrary new number
- [ ] Documented in this file with its intended usage

**Before shipping any UI work:**
- [ ] Zero raw hex/px/ms values in component code — grep for bracket
      Tailwind values and inline styles
- [ ] All color references go through the semantic layer
- [ ] Dark mode achievable via token remap alone (spot-check 3 components)
- [ ] No shadow used without a real elevation/stacking justification
- [ ] Type sizes all land on defined scale steps

---

## 12. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Closure | Raw values throughout code | Zero raw values; 100% token-referenced |
| Semantic discipline | Components reference primitives directly | Components reference semantic tokens exclusively |
| Scale integrity | Ad hoc values invented per-screen | Every value traces to a defined scale/ratio |
| Dark-mode readiness | Dark mode requires code changes | Dark mode is a token remap only |
| Documentation | Tokens exist only in code, undocumented | Every token has a documented role and usage rule |
| Restraint | Palette/scale has grown unchecked | Set remains small, closed, and deliberate |

---

## 13. References

→ moved to `references.md`. Read it when citing an external source or format.

---

**Previous skill:** `63-design-territories` — the selected territory and
its `design-dna.md` contract are what this skill's token choices trace
back to (register, per `01-design-philosophy`, is the layer beneath
that).
**Next skill in build order:** `03-layout-system` — takes this token set
(spacing scale, breakpoints, container) and defines how it's used to
compose grids, asymmetry, and attention flow.
