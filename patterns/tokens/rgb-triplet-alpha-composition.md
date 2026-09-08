# RGB-Triplet Token Storage with Composed Alpha

**Category:** tokens
**Source:** Sreenidhi (sreedesigns.com), inspiration study dated
2026-09-08
**Page/section studied:** the compiled stylesheet `/assets/main-DUDozd02.css`
— its `:root` custom-property declarations.
**Evidence type:** DOM-source evidence — read directly:
`--navy-rgb: 27, 76, 120`, `--white-rgb: 255, 255, 255`,
`--black-rgb: 0, 0, 0`, `--glass-sky-rgb: 180, 214, 244`, with the solid
forms derived (`--navy: rgb(var(--navy-rgb))`) and the translucent forms
composed (`--navy-dim: rgba(var(--navy-rgb), .5)`,
`--navy-ghost: rgba(var(--navy-rgb), .133)`,
`--glass-clear: rgba(var(--white-rgb), .55)`), plus alpha itself
tokenised as `rgba(255,255,255,var(--chrome-rim, .4))` and
`rgba(8,16,50,var(--chrome-shadow, .05))`.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Storing the channel values rather
than the colour gives one source of truth per hue and arbitrary opacity at
the point of use, instead of a token per opacity level.
**Reuse this when:** a palette needs many transparencies of the same few
hues — layered surfaces, scrims, rim lights, hairlines.

## Purpose
Avoiding the token explosion that happens when every needed opacity of
every hue becomes its own named token.

## Why it works
A conventional token set stores finished colours. The moment the design
needs the same navy at 50%, 13.3% and 8%, it needs three more tokens —
and each is a separate place the hue can drift when the brand navy
changes. Storing `--navy-rgb: 27, 76, 120` and composing at the point of
use inverts that: there is exactly one place the hue lives, and opacity
becomes a parameter rather than a name.

The source then takes the idea one step further, which is the part most
implementations miss: where an opacity value is itself a *design
decision*, it is promoted to its own token with a fallback —
`rgba(255,255,255,var(--chrome-rim, .4))`. Rim-light strength across the
whole product is then one dial, and the fallback means the rule still
works if the token is absent. Incidental opacities (a disabled state, a
generic overlay) stay as literals, so the indirection is spent only where
it buys tuning.

## When to use
Any product with layered translucency: glass surfaces, scrims, rim
lights, hairline rules, hover washes, focus rings. Especially valuable
where a small hue set is reused at many strengths.

## When NOT to use
Products authoring in OKLCH or using `color-mix()` throughout, where the
modern equivalent (`--navy: oklch(…)` then
`color-mix(in oklab, var(--navy) 50%, transparent)`) is more expressive
and the triplet indirection is legacy scaffolding. Also unnecessary for
palettes used only as solids.

## Failure modes
The tokens are not colours, so nothing can use `--navy-rgb` directly —
`color: var(--navy-rgb)` silently fails, and this bites every new
contributor once. Naming discipline is the mitigation: the `-rgb` suffix
must be universal and the derived solid must always exist. The second
failure mode is that these values cannot be interpolated by
`@property`-registered transitions or used in gradients without
re-wrapping, so gradient stops end up composing the same
`rgba(var(--x), a)` call repeatedly. The third is that a bare triplet is
uninspectable in dev tools — hovering it shows "27, 76, 120", not a
swatch.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** layered,
translucent surface languages; systems that must support IE-era
`rgba()` syntax or predate wide `color-mix()` support.
**Requires:** a universal `-rgb` suffix convention, a derived solid per
hue, and a decision about which opacities are design decisions (tokenised)
versus incidental (literal). **Does not work well for:** OKLCH-native
systems, solid-only palettes. **Why:** the mechanism trades inspectability
for composability, which only pays when the composing is frequent.

## Confidence
SOURCE-SUPPORTED. Every declaration quoted was read directly from the
shipped stylesheet. The rendered result was not observed.

## Retrieval metadata
Product category: any. Audience: the team authoring the tokens. Register:
any, and especially layered/translucent surface languages. Primary UX
problem: supporting many opacities of a few hues without a token per
opacity. Surface: the token layer. Complexity: Low. Keywords:
design-tokens, rgb-triplet, alpha-composition, rgba, custom-properties,
translucency, scrim, color-mix-alternative.

## Implementation notes
```css
:root {
  /* store channels */
  --navy-rgb: 27, 76, 120;
  --white-rgb: 255, 255, 255;

  /* derive the solid — always provide this, or nothing can use the hue */
  --navy: rgb(var(--navy-rgb));

  /* compose named strengths only where the strength is a decision */
  --navy-dim:   rgba(var(--navy-rgb), .5);
  --navy-ghost: rgba(var(--navy-rgb), .133);

  /* promote the alpha itself where it is a system-wide dial */
  --chrome-rim: .4;
}

.panel { box-shadow: inset 0 1px 0 rgba(var(--white-rgb), var(--chrome-rim, .4)); }
```

Suffix every channel token `-rgb` without exception, and lint for
`var(--*-rgb)` appearing outside an `rgb()`/`rgba()` call. If the target
browser matrix supports it, evaluate the modern alternative first: a
single `--navy: oklch(…)` plus `color-mix(in oklab, var(--navy) 50%,
transparent)` gives the same composability with an inspectable value and
perceptually better interpolation. Pair with
`patterns/tokens/material-named-color-vocabulary.md`, which is the naming
layer this storage form serves.

## Accessibility considerations
Composed translucent colours have no fixed contrast ratio — the ratio
depends on whatever is behind them. Any text set in a
`rgba(var(--x), a)` colour must be checked against the *actual* backdrops
it will appear over, not against the token, and needs a solid scrim
wherever the backdrop is variable (imagery, video, a canvas). Because
alpha tokens like `--chrome-rim` are global dials, changing one can move
many contrast ratios at once: treat a change to an alpha token as a
change requiring a contrast re-check across the product, not as a
cosmetic tweak.
