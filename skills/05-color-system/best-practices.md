# Skill 05 — Color System — §7 Best Practices

## 7. Best Practices

- Author primitive ramps programmatically — a small script/tool that
  steps lightness and chroma at fixed intervals per hue in OKLCH where
  available (e.g. via `culori` or `colorjs.io`), HSL otherwise — rather
  than manually picking each of the 11 steps.
- Run every state-color pairing through a color-blindness simulator
  (protanopia, deuteranopia, tritanopy) before finalizing.
- Test accent color concentration by taking a screenshot and roughly
  estimating the saturated-pixel percentage — if it's well above ~10%
  outside a marketing hero, that's a signal to desaturate secondary uses.
- When building dark mode, don't just flip lightness — nudge chroma
  down 5–15% for most hues; fully-saturated light-mode colors often look
  neon/harsh directly against dark surfaces.
- Keep a "color usage doc" mapping each semantic token to its intended
  use case, so a new contributor doesn't have to guess whether
  `feedback-warning` or `feedback-danger` is correct for a given
  situation.
- Treat a gradient fill as a chroma-ceiling decision, not a free
  visual upgrade: a gradient between two adjacent-hue ramp steps that
  the selected direction's hue relationship actually supports (never
  two arbitrary hex values, and never a default `blue→purple` or
  `purple→pink`, per §3.14) reads as warm/energetic and earns its
  place on a register where that warmth is the point
  (`09-component-design`'s Button Personality model — dating, wellness,
  social, lifestyle); it actively works against a quiet/clinical
  register the same way an uncapped chroma ceiling would.
- Run the Palette Relationship Test (§6.4) as an explicit step before
  calling a palette final, not just when something feels off — the
  failure mode it catches (a palette that would survive a random hue
  swap) doesn't announce itself by looking bad.
- Write an **Atmospheric Effects Specification** for every gradient,
  glow, or blur effect that ships, the same way a component gets a spec
  before it's built:

  | Field | What it records |
  |---|---|
  | Purpose | What this effect is *for* — focal draw, depth cue, state signal, ambient mood |
  | Location | Which surfaces/elements carry it, and which explicitly don't |
  | Color stops / source colors | Adjacent ramp steps or named sources — never arbitrary hex values |
  | Opacity / intensity range | The actual min/max, not "subtle" |
  | Scale | Size relative to its container/viewport |
  | Blur / transition behavior | Radius, easing, whether it animates |
  | Interaction with surfaces | How it behaves crossing a card edge, a text block, a theme boundary |
  | Interaction with typography | Minimum guaranteed contrast under the effect, checked, not assumed |
  | Responsive behavior | Whether/how it scales or drops at smaller viewports |

  An effect without this spec is the atmospheric equivalent of an
  unnamed one-off hex value — `02-design-tokens`' token-before-values
  rule extends here.
