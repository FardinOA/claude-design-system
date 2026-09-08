# Design Implications: Parth Sharma — developer / freelancer / founder portfolio

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| layout | Page margins as a patterned, bordered rail driven by `--guardrail-width: clamp(36px, 4.4vw, 72px)` and `--guardrail-offset: max(0px, calc((100vw - 1780px) / 2))` | On ultrawide viewports the leftover space is a design surface, not overflow: give it a width function, a border and a pattern so the content column reads as *placed* rather than as centred-by-default | Content that must use the full width (dashboards, tables, editors), and narrow-viewport-first products where the rail never renders |
| color | Every semantic token declared twice as a light/dark **pair**, never as an override | Authoring both theme values side by side at the point of declaration makes an unpaired token a visible omission; an override cascade hides them | Systems with more than two themes, where pairing stops scaling and a theme-keyed map is needed |
| color | The accent ramp changes hue between themes (`#ef4444`/`#cd1c18` vs `#fb7185`/`#f43f5e`) | An accent does not have to be the same hue in both themes: match the accent to the *ground* it sits on rather than holding the hue constant and letting contrast drift | Brand accents fixed by a brand guideline, where the hue is the identity |
| surface | Shadow strength differs per theme, not just colour: `0 12px 28px -24px #00000038` vs `0 24px 80px -48px #000000e6` | Elevation must be re-derived per theme — a dark ground needs longer, more opaque, more spread shadow to read as the same height | Flat systems with no elevation model |
| surface | `--skill-text-shadow` and `--skill-flower-overlay` are real values in dark and `none` in light | Some effects should exist in only one theme; tokenising them as `none` in the other theme records that as a decision rather than leaving it to a missing rule | Effects that carry information in both themes — silently dropping one is then a content loss |
| imagery | Every technology icon ships as a light/dark pair | Logo/icon assets that were authored for one ground need a per-theme file, not a CSS filter; `invert()` on a brand mark changes the brand | Monochrome or already-theme-neutral icon sets, where the pair doubles asset count for nothing |
| motion | Theme toggle as a View Transitions circular reveal (`theme-circle-expand`) | A theme switch is a whole-page state change and can be animated as one, from the toggle's own position, using the platform's view-transition primitive rather than per-element transitions | Browsers without View Transitions in the support matrix, or products where an instant switch is the accessibility-correct answer |
| motion | Marquee `--duration: 30s` and `--gap: 1rem` as tokens consumed via arbitrary utility values | Loop speed and rhythm are design decisions and belong in tokens even when the component is built out of utilities | One-off animations with no sibling to stay in rhythm with |
| hierarchy | Nav items carry a description ("Uses → My gear & software", "Guestbook → Sign my wall") | Where nav labels are conventions rather than self-explanatory ("Uses", "Guestbook", "Links"), the description is what makes the nav navigable — put it in the nav, not on the destination page | Nav labels that are already unambiguous, where the description is noise |
| color | GitHub's own contribution-graph greens adopted verbatim as a five-step token ramp | When a visualisation quotes a recognisable external product, quoting its palette exactly is a legibility decision, not a lack of art direction — the reader recognises the chart type instantly | Any use outside that quotation; the palette carries no meaning of its own |

## Strengths
- **The guardrail system.** Page margin treated as a designed surface
  with its own width function, offset calculation, border and pattern,
  and its own light/dark values.
- **Paired theme authoring throughout.** Colour, shadow *strength*,
  cursor asset, icon asset, and even the existence of effects
  (`--skill-text-shadow`) are all decided per theme at the point of
  declaration.
- **Accent hue that changes between themes**, matched to the ground
  rather than held constant.
- **View-Transitions circular theme reveal** with a matched cursor swap.
- **Nav descriptions** that make unconventional nav labels navigable.

## Limitations
- **Eight-plus type families on one page.** Cabinet Grotesk, Clash
  Display, Nyght Serif, Outfit, Fjalla One, Agile, Helvetica and three
  script faces all ship. There is no readable role assignment behind
  this, and it is the single largest weakness in the reference —
  `04-typography`'s Display+Text architecture is the counter-position.
- **25 distinct border radii** with no scale (`1.12rem`, `1.15rem`,
  `1.35rem`, `13px`, `22px`, `44px`).
- **No `prefers-reduced-motion` handling found** in the three fetched
  stylesheets, alongside GSAP, Lenis, three continuous loops and 21
  view-transition references. Flagged as a probable gap, not confirmed
  absent from chunks not fetched.
- **ALL-CAPS one-word section headings** (`VENTURE`, `SHOWCASE`) are on
  `CLAUDE.md` §4's Cluster 8 chrome list.
- Section structure is unnamed utility strings, so the page's
  composition is not legible from the DOM.

## Best used for
- Two-theme design systems: how to author pairs, when to change accent
  hue, how to re-derive elevation per theme, when an effect should exist
  in only one theme.
- Ultrawide layout behaviour — what to do with the space outside a max
  content width.
- Theme-toggle motion via View Transitions.
- Nav IA where the labels are conventions rather than descriptions.

## Unsuitable for
- Any typographic guidance — the family count is the anti-example.
- A radius or spacing scale.
- A reduced-motion reference.
- The ALL-CAPS single-word section labels.
