# Design Implications: Sreenidhi — Designer portfolio

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| color | Every colour token named for a material or optical phenomenon (`--chrome-edge`, `--glass-sky`, `--bloom-mid`, `--line-bright`) rather than a shade number | Naming tokens after the *material behaviour* they encode makes the system self-policing: a reviewer can ask "is this actually an edge?" where nobody can meaningfully challenge `--blue-400`. The vocabulary constrains later additions to the same physical model | Multi-brand or multi-theme systems where the same slot must hold materially different treatments; a numeric or role-based scale is the portable one there |
| color | Tokens stored as bare RGB triplets (`--navy-rgb: 27, 76, 120`), solid form derived, every translucent form composed at point of use | Store the channel values, not the colour, when a palette needs many opacities of the same hue: one source of truth, arbitrary alpha, no per-alpha token explosion | Systems targeting OKLCH/`color-mix()` end-to-end, where the triplet indirection is legacy scaffolding |
| color | Alpha itself tokenised — `rgba(255,255,255,var(--chrome-rim, .4))` | When an opacity value *is* a design decision (rim light, shadow strength), promote it to a token with a fallback so it can be tuned as one system-wide dial | Incidental opacities (disabled states, overlays) where a token adds indirection with no design leverage |
| typography | Serif owns every `--display-*` size; sans owns intro and UI; mono owns exactly eight small chrome selectors | Assign each family a role by *size band and function*, and enforce it in the stylesheet so the pairing cannot drift; a three-family system is only defensible when a reader can state which family owns which job | Systems where a family must span display and UI, or where a third family adds no distinct job — the mono is the one most often added without one (see Limitations) |
| typography | Display type at `letter-spacing:-.03em`/`-.04em` and `line-height:1`/`.9`/`.6`, UI text on a separate `--lh-ui` | Leading and tracking are size-band properties, not global ones: sub-1 leading is a display-only decision and should be tokenised separately from the reading-text leading | Long-form editorial where the display sizes still carry multi-line text |
| motion | Reduced-motion handled per effect in separate blocks — `.burst-layer{display:none}` vs `.glass-line:after{animation:none;opacity:0}` | Each motion effect gets its own reduced-motion decision: some should be removed, some should be stopped, some should be stopped *and* faded out. One blanket `animation:none` rule is the wrong answer for at least one of them | Simple systems with one motion effect, where the per-effect split is ceremony |
| motion | Lenis smooth scroll paired with an explicit `scroll-behavior:auto` reset under reduced motion | Any library that takes over native scrolling must ship its own reduced-motion escape hatch, at the `html` level, not rely on the library's defaults | Native scrolling — the reset is meaningless without a hijack to undo |
| hierarchy | Three registers `Work` / `Craft` / `Play`, given equal structural weight, with `Play` items labelled by technique ("Interactive Shader", "Needlework Animation", "Generative Globe") | Splitting a body of work by *register* rather than by recency or client size lets unpaid experiments carry evidential weight; labelling them by technique makes them legible as capability rather than as hobby | Portfolios where the buyer only credits client outcomes (enterprise, procurement-driven) — experiments there dilute rather than add |
| hierarchy | Writing summarised by its argument, not its title ("Modeling what the streak freeze actually does to the retention loop") | An index entry that states the claim, not the topic, converts browsing into reading; the summary is the design decision, not a truncation of the first paragraph | Volume archives where entries are too numerous for a hand-written argument line each |
| imagery | Client work listed with three-word descriptors ("Mobile invoicing", "Wardrobe redesign", "AI imagery ops") | Where the audience recognises the work type instantly, a three-word descriptor beats a case-study teaser: it gets six projects into the space one teaser would take | Buyers needing outcome evidence before they'll click — there the descriptor is an unanswered question |
| geometry | Radii `3/4/6/8/10/29/36px` — not a doubling scale | Component-measured radii are legitimate when each is derived from the thing it wraps; the cost is that the scale is unteachable and each new component needs a new decision | Design systems handed to other implementers, where an irregular scale guarantees drift |

## Strengths
- **The material-named token vocabulary.** `chrome-*` / `glass-*` /
  `bloom-*` / `line-*`, each with tint/mid/deep members, is the most
  disciplined naming scheme in this batch: the names describe optical
  behaviour, so later additions are constrained by the physical model
  rather than by an arbitrary numeric scale.
- **RGB-triplet storage with composed alpha**, plus alpha values
  promoted to their own tokens (`--chrome-rim`, `--chrome-shadow`).
- **Strict three-family role separation**, enforced selector by selector.
- **Per-effect reduced-motion decisions** rather than one blanket rule,
  and an explicit `scroll-behavior:auto` reset for the Lenis hijack.
- **Work / Craft / Play as equal registers**, with experiments labelled
  by technique so they read as capability.
- **Ten easing curves** spanning overshoot, power and hard-accelerate —
  a real vocabulary.

## Limitations
- **The display face ships as a trial.** `merakitrial-regular.otf` is a
  trial file, served as `.otf` rather than `.woff2`. That is a licensing
  exposure and a performance cost, and it means the site's most
  characteristic typographic decision is not one another product can
  simply adopt — resolve the licence first
  (`references/knowledge/fonts/google-font-licenses.json` for the Geist
  side; the display face needs its own).
- **Chrome-tell exposure.** Monospace on `.nav__menu .plus`,
  `.testimonial-card__pagination` and `.service .arrow` signals nothing
  data-like, and `↳ Let's Talk` / `See all →` / `↗` append arrow glyphs
  to link text — both are on `CLAUDE.md` §4's Cluster 8 list. Strip them
  and re-read the page; if nothing changes, they were carrying no
  information. Do not adopt them as part of the token discipline above.
- **Single-hue palette.** Seven steps of one blue-navy band plus
  white/black. Cohesive here; it means the token *method* transfers but
  the palette does not.
- **Irregular radius scale** (`29px`, `36px`) is unteachable to another
  implementer.
- **Nothing was observed rendered** — `bloom`, `burst`, `burstFinale`,
  `glass-sweep` are named and their reduced-motion handling is
  confirmed, but their appearance is `Unknown`.

## Best used for
- Any design system deciding how to *name* colour tokens, and how to
  store colours that need many opacities.
- Two- or three-family typographic systems that need enforced role
  separation.
- Writing a per-effect reduced-motion policy.
- Portfolio IA that needs to give experiments real weight.

## Unsuitable for
- Copying the palette — it is one hue band tuned to this site.
- Copying the display typeface decision — the file is a trial.
- A radius scale for a shared design system.
- Evidence about how the glass/bloom/burst effects actually look.
- The arrow-glyph and small-mono chrome, which are documented generic
  tells rather than transferable devices.
