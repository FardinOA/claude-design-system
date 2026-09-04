---
name: design-tokens
description: Use this skill before any layout, typography, or component work whenever a UI, page, dashboard, or design system is being built or styled. Defines the complete, closed set of design tokens (typography, spacing, radius, elevation, shadow, opacity, motion, container, breakpoints, border, color) that every later visual decision must be built from. Trigger on requests like "design a landing page," "build a dashboard," "create a design system," "style this component," or any front-end work involving colors, spacing, sizing, or typography — even if the user doesn't say "tokens" explicitly. Never invent a raw value (px, hex, ms, etc.) outside this closed set; if a value isn't a token, it doesn't ship.
---

# Skill 02 — Design Tokens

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

**A token system is a contract, not a suggestion.** The value of `spacing-4`
being exactly `16px` everywhere, forever, is that a developer never has to
wonder "is this the right gap" — they just reach for the token that matches
the semantic role (tight, default, section) and the system stays coherent
without anyone policing it by hand.

**Small and closed beats large and flexible.** A palette of 6 hues × 11
steps and a spacing scale of 12 values is not a limitation — it's what
makes the product look designed instead of assembled. Every additional
"just this once" value is a small tear in the system that compounds.

**Semantic names outlive literal ones.** `color-danger` survives a rebrand
that changes red to a different red. `color-red-600` does not. Tokens
should almost always be referenced by role (`text-primary`,
`surface-raised`, `spacing-section`), with the literal scale (`red-600`,
`spacing-6`) as an implementation detail one layer down.

**Tokens should be derivable from the register, not arbitrary.** The type
scale ratio, the spacing base unit, the shadow intensity — each should
trace back to the emotional register set in `design-philosophy` (Section 3
of that skill). A "quiet, premium, clinical" product uses a tighter type
scale, more restrained shadows, and higher whitespace-to-content ratio than
a "loud, playful, accessible" one. Tokens encode that decision once so it
doesn't have to be re-litigated on every screen.

---

## 3. Mental Models

**Two Layers: Primitive → Semantic.** Primitive tokens are the raw scale
(`gray-50` … `gray-950`, `spacing-1` … `spacing-16`, `4px` … `128px`).
Semantic tokens are named by role and point at a primitive
(`surface-default: gray-50`, `text-muted: gray-500`,
`spacing-card-padding: spacing-4`). Components and code should reference
semantic tokens almost exclusively. Primitives are the vocabulary; semantics
are the sentences. This is how a dark-mode or rebrand swap becomes "repoint
12 semantic tokens" instead of "grep the whole codebase for hex values."

**The 4/8pt Grid.** Spacing and sizing values are multiples of a base unit
(4px is the most common; 8px for products with a chunkier, more spacious
register). This isn't superstition — it keeps every gap in the product
mutually compatible so nothing ever looks "almost aligned."

**Type Scale as a Ratio, not a List.** Font sizes aren't chosen
individually — they're generated from a base size and a ratio (1.25, 1.333,
1.5, etc.) so the relationship between any two sizes in the UI is always
proportionally consistent, which is what makes hierarchy feel intentional
rather than arbitrary.

**Elevation as Meaning, not Decoration.** Shadow/elevation tokens encode
z-axis meaning — "this is above the page," "this is above that" — not
"this looks nice." A shadow that doesn't correspond to a real stacking
relationship is noise per `design-philosophy` §8.

**Tokens are a Budget.** Same idea as the Attention Budget in
`design-philosophy` — a closed token set forces every decision through a
small number of "slots," which is what prevents visual sprawl as a team or
codebase grows.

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

The three notes below are **craft guidance, not enforced values** — no
validator checks them, and the exact numbers are a register decision
(`design-philosophy` §3), not a recipe. Components still reference a
single `shadow-*` token regardless of how the stack is composed.

**Compose each level as a layered shadow, not one drop shadow.** A lone
`0 4px 12px rgba(0,0,0,0.15)` reads as a hard slab hovering over the
page. Depth comes from 2–3 stops per level: a tight, near-opaque
contact shadow (small offset, small blur) for where the element meets
the surface below, plus a wide, heavily blurred, low-opacity ambient
shadow for dispersed light. A quiet/premium register keeps every stop
shallow and low-contrast; a louder register can push the ambient stop
further.

**Tint shadows toward the brand hue rather than pure black.** Pure-black
or pure-gray shadows look muddy and cut-out against any surface that
isn't neutral. Mixing roughly 2–5% of the brand hue into each stop's
color makes elevation feel part of the same palette. This is a
qualitative nudge — the test is whether the shadow reads as integrated
or as dirt, not whether it hits a percentage.

**Map elevation tiers to interaction states, not to taste.** §9's
shadow-as-decoration anti-pattern covers static misuse; the dynamic
version is changing elevation arbitrarily on interaction. An element
rests at one tier, lifts one tier on hover to signal "pickable," and
drops to a lower or inset/`shadow-none` tier on press to signal
"pushed" — the movement through the scale mirrors the physical action.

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

Worked example: `spring-snappy` (stiffness 500) in a controlled register
→ damping = 0.85 × 2 × √500 ≈ 38 → very little overshoot. The same
`spring-snappy` tier in an energetic register → damping = 0.6 × 2 ×
√500 ≈ 27 → the same speed, but a visibly livelier settle. Same
mechanism, different personality — which ceiling to reach for is
`19-motion-principles`' Damping Ceiling decision (§3), tied directly to
`design-philosophy` §3's register axes. **Neither ceiling is the
default for every product** — defaulting every product to the
controlled/Apple-calibrated feel regardless of register is the exact
genericism failure this token system exists to prevent everywhere else
(§9).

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

- Store tokens as the actual source of truth (e.g., a `tokens.json` or CSS
  custom properties file) that Tailwind config, code, and design tools all
  read from — not as documentation that code quietly drifts away from.
- Define both light and dark values for every semantic color token at the
  same time you create it, even if dark mode isn't launching yet.
- Keep the primitive color ramps generated programmatically (HSL steps)
  rather than picked by eye stop-by-stop, so the ramp stays perceptually
  even.
- Name semantic tokens by role and context (`surface-raised`,
  `text-on-brand`) not by appearance (`dark-blue-text`) — appearance-based
  names break the moment the value changes.
- Audit for token drift periodically: grep the codebase for raw hex
  values, raw px values in inline styles, and arbitrary Tailwind bracket
  values (`[13px]`, `[#3b82f6]`) — each hit is a system leak.
- When a rebrand or theme change happens, the test of a healthy token
  system is that it's achievable by editing the token file alone, with
  zero component code changes.
- Author each `shadow-*` token as a layered stack (contact stop + ambient
  stop) with a faint brand-hue tint, and tie any on-interaction elevation
  change to the state it represents — see §5.5. Craft guidance, not an
  enforced value; the token still resolves to one reference in components.

---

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

---

## 10. Examples

**Bad (token-system leak):**
```css
.card {
  padding: 18px;
  border-radius: 7px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.12);
  color: #374151;
}
```
Every value here is arbitrary — none traces to a scale, nothing here
survives a rebrand or dark-mode pass without manual rework.

**Good (token-driven):**
```css
.card {
  padding: var(--spacing-component-padding-md);   /* 16px */
  border-radius: var(--radius-md);                /* 8px  */
  box-shadow: var(--shadow-sm);
  color: var(--color-text-secondary);
}
```
Every value is a semantic token. Rebrand, dark mode, and density changes
are all achieved by editing the token layer — this file never changes.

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

- Tailwind CSS default theme scale — the de facto standard spacing/type
  step convention this system aligns with for interoperability.
- Material Design 3 token system — see `references/material3.md` for how
  Google structures primitive → semantic → component token layers.
- Refactoring UI (Wathan & Schoger) — practical guidance on limited,
  well-chosen scales over unlimited flexibility; see
  `references/refactoring-ui.md`.
- W3C Design Tokens Community Group format — for teams that want
  tool-interoperable token files (Figma ↔ code).

---

**Previous skill:** `63-design-territories` — the selected territory and
its `design-dna.md` contract are what this skill's token choices trace
back to (register, per `01-design-philosophy`, is the layer beneath
that).
**Next skill in build order:** `03-layout-system` — takes this token set
(spacing scale, breakpoints, container) and defines how it's used to
compose grids, asymmetry, and attention flow.
