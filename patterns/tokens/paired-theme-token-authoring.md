# Paired Theme Token Authoring

**Category:** tokens
**Source:** Parth Sharma (parthh.in), inspiration study dated 2026-09-08
**Page/section studied:** the three compiled stylesheets
(`2j_sp7qqis6ay.css`, `2fioqe7drh1ad.css`, `014kf9vdusjm6.css`) — their
custom-property declarations.
**Evidence type:** DOM-source evidence — every token below was read
directly, in both of its forms: `--background: #fafafa` / `#0a0a0a`;
`--foreground: #171717` / `#ededed`; `--surface: #fff` / `#111113`;
`--surface-muted: #f4f4f5` / `#18181b`; `--border: #0a0a0a14` /
`#ffffff14`; `--border-strong: #0a0a0a29` / `#ffffff24`;
`--muted-foreground: #52525b` / `#a1a1aa`; `--chili-400/500`:
`#ef4444`/`#cd1c18` and `#fb7185`/`#f43f5e`;
`--code-frame-shadow: 0 1px 2px #0000000f, 0 12px 28px -24px #00000038` /
`0 1px 2px #0000007a, 0 24px 80px -48px #000000e6`;
`--skill-text-shadow: 0px 4px 8px #ffffff0d, 0px 8px 30px #ffffff40` /
`none`.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Declaring both theme values side by
side at the point of declaration makes an unpaired token a visible
omission, where an override cascade hides them.
**Reuse this when:** a product ships exactly two themes and every
surface-affecting decision must be made deliberately in both.

## Purpose
Preventing the silent drift that happens when a dark theme is authored as
a set of overrides on top of a light theme.

## Why it works
The override model — define everything for light, then a `.dark { … }`
block that changes some of it — makes omission invisible. A token that was
never overridden looks fine in the stylesheet and wrong on the page, and
nothing in the authoring surface points at it. The failure is
asymmetrical too: contributors add tokens to the light set and forget the
dark one far more often than the reverse.

Pairing every token inverts the visibility. A declaration that has one
value instead of two is immediately anomalous, and the pairing forces the
question "what is this in the other theme?" at the moment the token is
created rather than at review.

The source then applies the same discipline to three things most systems
leave un-themed, and this is where the pattern earns its place:

- **Elevation, not just colour.** The shadow tokens differ in *strength*,
  not hue: `0 12px 28px -24px #00000038` in one theme versus
  `0 24px 80px -48px #000000e6` in the other — longer, more spread and
  far more opaque, because a dark ground has almost nothing for a shadow
  to fall on. Re-deriving elevation per theme is a decision most systems
  never make.
- **Accent hue.** `--chili-400/500` is not one hue at two lightnesses; it
  is a different hue pair per theme (`#ef4444`/`#cd1c18` versus
  `#fb7185`/`#f43f5e`), matched to the ground it sits on rather than held
  constant while contrast drifts.
- **The existence of an effect.** `--skill-text-shadow` and
  `--skill-flower-overlay` are real values in one theme and `none` in the
  other. Tokenising the absence records it as a decision instead of
  leaving it to a missing rule.

Assets follow the same rule: every technology icon ships as a light/dark
SVG pair, and the custom cursor swaps with the theme — because a CSS
`invert()` on a brand mark changes the brand.

## When to use
Two-theme products. Strongest where the themes are equal citizens rather
than one being a variant of the other.

## When NOT to use
Systems with three or more themes, where pairing stops scaling and a
theme-keyed map (or a generated per-theme sheet) is the correct
structure. Also unnecessary for single-theme products, where the pairing
is ceremony.

## Failure modes
The values are far apart in the file unless the authoring format keeps
them adjacent — the discipline collapses the moment the "pair" is two
blocks 200 lines apart, which is the override model again with extra
steps. Doubling every token also doubles the review surface, so
low-consequence tokens (spacing, radii, durations) should stay
single-valued; pairing everything dilutes the signal that a colour pair
carries. And pairing does not by itself verify contrast: two values can be
present and both wrong.

## Transferability
★★★★★ Highly reusable for two-theme products. **Works especially well
for:** products where dark mode is a first-class experience rather than an
accommodation. **Requires:** an authoring format that keeps the pair
adjacent, a decision about which token categories are themed, and a
contrast check per pair. **Does not work well for:** three-plus themes,
single-theme products. **Why:** the mechanism is visibility of omission,
and that only works while the complete set of values fits in one glance.

## Confidence
SOURCE-SUPPORTED. Every paired declaration quoted was read directly from
the shipped stylesheets, including the shadow-strength pair, the accent
hue pair, the `none`-valued effect pairs, and the paired icon and cursor
assets. Which member of each pair belongs to which theme is a strong
inference from the values themselves, not an observation — the site was
never rendered. No `prefers-color-scheme` or theme-class selector text was
captured alongside the declarations in this session.

## Retrieval metadata
Product category: any two-theme product. Audience: the team authoring the
tokens. Register: any. Primary UX problem: preventing silent omissions
when authoring a second theme. Surface: the token layer, plus themed
assets. Complexity: Low technically; the cost is review surface.
Keywords: dark-mode, design-tokens, theme-pairing, per-theme-elevation,
accent-hue-shift, themed-assets, view-transition-theme-toggle.

## Implementation notes
Keep the pair adjacent in the source, whichever mechanism selects between
them:

```css
:root {
  --background: #fafafa;          /* light */
  --foreground: #171717;
  --code-frame-shadow: 0 1px 2px #0000000f, 0 12px 28px -24px #00000038;
  --skill-text-shadow: none;      /* deliberately absent in light */
}
:root[data-theme="dark"] {
  --background: #0a0a0a;
  --foreground: #ededed;
  --code-frame-shadow: 0 1px 2px #0000007a, 0 24px 80px -48px #000000e6;
  --skill-text-shadow: 0px 4px 8px #ffffff0d, 0px 8px 30px #ffffff40;
}
```

Decide explicitly which categories are themed — colour, elevation,
effect-existence, and any asset authored for one ground — and which are
not (spacing, radii, type scale, durations). Ship asset pairs rather than
filtering brand marks. Derive composite surfaces with `color-mix()` from
the paired primitives (the source does:
`color-mix(in srgb, var(--foreground) 7%, var(--surface))`) so a derived
value cannot fall out of step with its base. If the theme toggle animates,
`patterns/motion/view-transition-theme-reveal.md` is the companion.

## Accessibility considerations
Pairing guarantees presence, not correctness: check contrast for **both**
members of every text/ground pair, and re-check after any accent hue
shift, since matching the accent to the ground changes its contrast
against that ground. An effect that exists in only one theme must not be
the sole carrier of information — a glow that distinguishes a state in
dark mode needs a non-glow signal that survives its `none` value in
light. Respect `prefers-color-scheme` as the default and keep the manual
toggle as an override; and where the toggle animates, honour
`prefers-reduced-motion` by switching instantly.
