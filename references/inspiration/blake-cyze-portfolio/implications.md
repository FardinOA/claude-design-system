# Design Implications: Blake Cyze — Product Engineer portfolio

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| layout | Sort order carried per item as `--order-newest` / `--order-oldest`, consumed by CSS `order` | When a collection has a small, fixed number of orderings, precompute each ordering as a custom property on the item and let CSS re-lay-out; the sort becomes a class/attribute change with no re-render, no list virtualisation, and no layout thrash | Orderings that depend on runtime data (search relevance, user-specific ranking), or collections large enough to need windowing — precomputing N orderings for M items is only free while N is tiny |
| layout | `--card-aspect` takes 8 different values across one grid | A grid whose items each declare their own aspect ratio reads as an *index of different things* rather than a uniform card wall; the variation is the information | Catalogues where comparability matters (pricing, product SKUs, dashboard tiles) — uneven ratios there read as inconsistency, not as variety |
| color | Theme roles named `--c-horizon` / `--c-night-ground` / `--sky-bleed-*`, not `--bg-light` / `--bg-dark` | Name theme roles after the world the design is depicting rather than after their lightness; downstream decisions then inherit a metaphor that constrains them ("what does the horizon do at this section?") instead of a value that doesn't | A product with no scene or metaphor behind its themes — a forced metaphor is worse than a literal name, and this only works when the imagery/motion actually cash the metaphor out |
| color | Full OKLCH authoring with a hand-built ~20-step single-hue ramp | Authoring in OKLCH lets a ramp hold perceptual lightness steps while chroma falls independently, so a "light" step is genuinely light rather than accidentally muddy; ship the ramp as literal values, not runtime conversion | Environments without OKLCH support in the target browser matrix, or teams whose tooling/design handoff is hex-based end to end |
| motion | `--entrance-delay` in 20–40ms steps as a per-item property | Express a stagger as data on the item rather than as an index computed in JS; the cascade survives sorting, filtering and SSR, and the delay values become reviewable design tokens | Sequences whose order is genuinely dynamic, or long lists where a fixed per-item delay makes the last item arrive absurdly late |
| motion | `reduced-fade-in` / `reduced-fade-out` keyframes existing *alongside* the full motion set | Treat `prefers-reduced-motion` as a request for a **different, quieter animation**, not for no animation — the state change still needs to be legible; author the reduced variant as a first-class keyframe | Motion whose only job was decorative — there the correct reduced-motion answer is genuinely nothing, and inventing a quiet substitute adds noise |
| motion | Motion gated on `(hover:hover)`, `(pointer:fine)`, `(pointer:coarse)` separately from viewport width | Hover-dependent motion should be gated on input capability, not on breakpoint; a touch laptop at 1440px and a mouse-driven phone both exist | Motion that isn't hover-triggered at all — the extra query is dead weight |
| imagery | `thumb-lqip.webp` paired with `thumb.webp` per project | A per-image low-quality placeholder keeps layout stable and gives a colour-correct first paint that a grey skeleton cannot; it is a design decision about what the loading state *looks like*, not just a perf trick | Products whose imagery is decorative enough that a solid token colour is honest — an LQIP promises content that matters |
| hierarchy | One `<h1>`, one `<h2>`, zero CTAs, three social URLs written out in full | For a portfolio whose audience already knows why they arrived, the strongest conversion surface can be the work index itself; writing the URL out instead of a button label removes a click's worth of ambiguity about where it goes | Any surface addressed to a stranger who must be persuaded before acting — removing the CTA there removes the conversion path |
| hierarchy | Shipped products and 30-line CSS experiments in one index, separated by tab | Mixing registers of work in a single index, tagged rather than segregated, positions the author as someone who works continuously rather than someone with a portfolio and a blog | Contexts where the small work would undercut the large (enterprise sales, high-ticket agency) — there the mixing reads as thin |

## Strengths
- **The CSS-custom-property control plane.** Sort order, aspect ratio,
  entrance delay and card radius are all per-item custom properties
  consumed by ordinary CSS. The result is a filterable, sortable,
  staggered index with essentially no runtime layout JavaScript — the
  mechanism is inspectable in the stylesheet rather than hidden in a
  bundle.
- **A real easing vocabulary.** 13 distinct `cubic-bezier` curves,
  including three deliberate overshoots, rather than one default curve
  applied everywhere.
- **Reduced motion done as substitution.** Dedicated `reduced-fade-in` /
  `reduced-fade-out` keyframes mean the reduced-motion path still
  communicates state change.
- **Metaphor-named theme tokens.** `--c-horizon` / `--c-night-ground` /
  `--sky-bleed-top` make the day/night system a place rather than a
  brightness setting.
- **Restraint in the type system.** Three font files, one `<h1>`, one
  `<h2>`, and a closed set of one-word tags carrying all classification.

## Limitations
- **Nothing was seen rendered.** 18 keyframes, 13 easing curves, four
  direction-aware page-transition wipes and a grain token were read from
  source; none was observed running. How any of it *looks* is `Unknown`.
- **The index depends on having ~60 things to index.** The structural
  idea (one page, one sortable index, tags instead of sections) has no
  content to hold it up on a thinner body of work.
- **Tailwind utilities and hand-authored tokens coexist** (`--tw-*`
  variables alongside `--c-*` / `--card-*`), so the token set is not a
  single closed system — a reader has to know which layer owns a value.
- **No conversion path.** For anything that has to persuade a stranger,
  this site's hierarchy is a study in what to omit, not a model to copy.

## Best used for
- Portfolio, personal-site, changelog, catalogue or archive surfaces
  where a large collection needs sorting/filtering without a heavy
  client runtime.
- Any design system deciding how to name theme roles.
- Any team writing a reduced-motion policy that currently reads
  "disable animations."
- OKLCH ramp construction as shipped values.

## Unsuitable for
- Conversion-driven marketing pages — there is no CTA anatomy here at
  all.
- Evidence about how the motion, page transitions or grain actually
  read; none was observed.
- A source of specific colour values — the OKLCH ramp is tuned to this
  site's sky metaphor and transfers as a *method*, not as numbers.
