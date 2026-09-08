# Material-Named Colour Token Vocabulary

**Category:** tokens
**Source:** Sreenidhi (sreedesigns.com), inspiration study dated
2026-09-08
**Page/section studied:** the compiled stylesheet `/assets/main-DUDozd02.css`
— its custom-property declarations.
**Evidence type:** DOM-source evidence — the token names were read
directly: `--chrome-ink`, `--chrome-edge`, `--chrome-contour-rgb`,
`--chrome-deep-rgb`, `--chrome-rim`, `--chrome-shadow`; `--glass-clear`,
`--glass-clear-strong`, `--glass-sky`, `--glass-sky-strong`;
`--bloom-rgb`, `--bloom-soft-rgb`, `--bloom-mid-rgb`, `--bloom-deep-rgb`;
`--line-rgb`, `--line-bright-rgb`, `--line-edge-rgb`.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Naming tokens after the optical
material they encode makes the system self-policing, because a reviewer
can ask "is this actually an edge?" where nobody can meaningfully
challenge `--blue-400`.
**Reuse this when:** a product's surface language is built from a small
number of material behaviours and the token set needs to stay coherent as
it grows.

## Purpose
Constraining what a colour token set can become, by encoding the
physical model in the names rather than only in a designer's head.

## Why it works
A numeric ramp (`--blue-50` … `--blue-950`) is a storage scheme. It says
nothing about what any step is *for*, so any later addition is
unarguable: a contributor who needs a new value adds `--blue-350` and
nobody can say it is wrong. Semantic naming (`--surface`, `--border`)
improves on this by encoding role, but roles proliferate — `--surface-2`,
`--surface-alt`, `--surface-raised-hover` — because "role" has no natural
limit.

Material naming supplies the limit. Once the vocabulary is `chrome`,
`glass`, `bloom` and `line`, a new value has to be a member of one of
those families or an argued fifth family. Each family also comes with its
own natural gradations — `glass` has `clear` and `sky`, each with a
`-strong`; `bloom` has `soft`, `mid` and `deep`; `chrome` has `ink`,
`edge`, `contour`, `deep`, plus `rim` and `shadow` for its optical
behaviours — and those gradations are decided by the physics of the
material rather than by a lightness scale. The names are also *checkable*
in review: a rim light that is not on a rim is visibly a misuse.

The scheme's second effect is on the design itself. Working in a
vocabulary of materials pushes decisions toward a coherent optical model
— what happens at an edge, how a bloom falls off, how much a glass layer
transmits — rather than toward picking a shade.

## When to use
Products with a distinctive material/optical surface language: anything
with layered translucency, glow, chrome or rim-light treatments, and
generally any single-brand product where the token set is authored and
consumed by the same small team.

## When NOT to use
Multi-brand or white-label systems where the same slot must hold
materially different treatments — a `--glass-sky` token is meaningless to
a brand with no glass in its language, and a numeric or role-based scale
is the portable one there. Also unsuitable where the token set must be
handed to third parties who do not know the material model.

## Failure modes
Metaphor drift is the main one: as the design grows, `bloom` starts being
used for any soft glow and `chrome` for any border, at which point the
names are decorative and the constraint is gone — the fix is to argue a
new family rather than stretch an existing one. The second is
obscurity: a new contributor cannot guess that `--chrome-ink` is a text
colour, so the families need a one-paragraph definition each, checked into
the repo. The third is that material families do not map onto state
colours (success/warning/danger) at all, so those need a parallel, plainly
named set and the system ends up with two vocabularies.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:**
single-brand products with a strong material language, design systems
maintained by the team that uses them. **Requires:** a written definition
per family, and a real optical model behind the names rather than a
thesaurus pass over `--gray-200`. **Does not work well for:**
multi-brand/white-label systems, third-party-consumed token sets, state
colour. **Why:** the mechanism's value is that the name can be argued
with, which requires shared knowledge of the model being argued about.

## Confidence
SOURCE-SUPPORTED. Every token name was read directly from the shipped
stylesheet, along with the keyframes that consume them (`glass-sweep`,
`bloom`, `burst`, `burstFinale`) and their per-effect reduced-motion
blocks. The site was never rendered, so whether the materials *read* as
chrome, glass and bloom is `Unknown` — the naming discipline is the
finding, not the visual result.

## Retrieval metadata
Product category: any single-brand product; especially portfolios,
creative software, consumer products with a strong surface language.
Audience: the team authoring and consuming the tokens. Register: any.
Primary UX problem: keeping a colour token set coherent as it grows.
Surface: the token layer. Interaction type: n/a. Complexity: Low to
implement, Medium to maintain (the definitions are the work). Keywords:
design-tokens, token-naming, material-naming, optical-model,
chrome-glass-bloom, custom-properties, design-system-governance.

## Implementation notes
Define the families before the values, and check the definitions in
beside the tokens:

```css
:root {
  /* chrome — the hard, reflective edge language: ink, edge, contour,
     deep, plus its two optical behaviours (rim light, cast shadow) */
  --chrome-ink: /* the darkest member, used for text on chrome */;
  --chrome-edge: /* the lit edge of a chrome surface */;
  --chrome-rim: /* an ALPHA, not a colour — rim-light strength */;
  --chrome-shadow: /* an ALPHA — cast shadow strength */;

  /* glass — transmissive layers: clear (neutral) and sky (tinted),
     each with a -strong variant for higher opacity */
  --glass-clear: /* … */;
  --glass-sky-strong: /* … */;

  /* bloom — soft light falloff in three distances: soft, mid, deep */
  /* line — hairline rules in three brightnesses: base, bright, edge */
}
```

Note the pattern's own internal discipline visible in the source: the
optical *behaviours* (`--chrome-rim`, `--chrome-shadow`) are stored as
alpha values, not colours, and are consumed as
`rgba(255,255,255,var(--chrome-rim, .4))` — so rim-light strength is one
system-wide dial. Pair with
`patterns/tokens/rgb-triplet-alpha-composition.md`, which is how this
source stores the colours so those alphas can compose. Do not include a
palette in the family definitions: the families are the method, the values
come from the product's design DNA.

## Accessibility considerations
Material names hide contrast. `--chrome-ink` on `--glass-sky` gives a
reviewer no signal about whether that pair passes WCAG AA, where
`--gray-900` on `--gray-100` at least hints. Every material family
therefore needs a contrast matrix checked in alongside its definition,
stating which members may be used as text on which grounds. Because
translucent members compose against whatever is behind them, the matrix
must be computed against the *actual* backdrops, not against the token in
isolation — a `--glass-clear` panel over a photograph has no fixed
contrast ratio at all and needs a solid scrim.
