# Design Implications: Taste Skill

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | The whole page is distribution-shaped: sponsors → agent compatibility → skill list → changelog → built-with → contributor wall | For an open-source developer tool, the landing page's job is to answer "will this run in my setup, is it alive, and who else uses it" — not to sell a benefit; the compatibility list *is* the value proposition | Commercial products where the buyer needs the benefit argued before compatibility matters |
| hierarchy | Each distributed skill states its install name and deprecation status inline ("Use only if v2 breaks something specific") | Version status belongs beside the artefact, not on a separate changelog page — a legacy variant listed without its "why you'd still pick this" line is a support burden | Single-version products where the notice invents a decision the user doesn't have |
| hierarchy | Sponsors listed with a one-line description each rather than as a logo grid | A sponsor line that says what the sponsor *does* is readable content; a logo grid is chrome. The trade is space for legibility | Recognisable enterprise logos, where the mark carries more credibility than a description |
| hierarchy | A named contributor wall of 16 GitHub handles with a "Join the wall" CTA | Naming individual contributors converts social proof into an open invitation — the proof and the CTA are the same element | Products with no contribution surface, where the wall is a list nobody can join |
| color | The entire hand-authored token set is one `:root` line: 6 colours, 1 radius, 3 font stacks | A small closed token set is a legitimate design decision and is far easier to hold to than a generated ramp — the constraint is visible to every contributor at a glance | Products needing themes, data-vis scales, or state colours (success/warning/danger), none of which fit in six values |
| color | A separate `--hero-bg: #f4efe6` against `--bg: #0e1011` | Giving the hero its own ground token — rather than a section modifier — makes the page's single inversion a first-class decision that can be changed in one place | Multi-inversion pages, where per-section ground tokens are the correct structure |
| geometry | One `--radius: 12px` for the entire system | A single radius is a defensible whole-system decision; it removes an entire category of per-component drift | Systems where nesting requires derived inner radii (see `blake-cyze-portfolio`'s `calc(var(--card-radius) - var(--btn-inset))`) |

## Strengths
- **Distribution-shaped IA.** Compatibility, install command, version
  status and contributor wall in place of a benefits ladder — correct for
  an open-source developer tool.
- **A six-value colour system and a single radius**, all in one visible
  `:root` line.
- **Version honesty at the artefact.** Each skill states its install
  name, its status, and the condition under which you'd still choose the
  legacy one.
- **Sponsors as readable lines**, not a logo wall.
- **Contributor wall as both proof and CTA.**

## Limitations
- **Documented-cluster convergence.** Measured against `CLAUDE.md` §4's
  named clusters, the token set matches two simultaneously: Cluster 5
  (warm cream canvas + high-contrast serif display — `--hero-bg: #f4efe6`
  with Playfair Display) in the hero and Cluster 6 (near-black + a single
  vermilion accent doing every job — `--bg: #0e1011`, `--accent: #ff6b00`
  at 61 uses) in the body, with Cluster 8 chrome in the `01`/`02`/`03`
  agent markers. This is recorded as the entry's most useful finding:
  **a product whose stated purpose is escaping generic AI aesthetics
  lands on two of the documented escape-clusters.** It is evidence for
  §8.2's distinction — the convergence is what a genre's stock answer
  looks like from inside, and it is not a judgement of whether the
  product works, which was not evaluated.
- **Playfair Display + IBM Plex Mono + Manrope** is the most-reproduced
  "escaped the default" pairing there is; `04-typography` §8 covers why a
  named-in-examples family is the weakest possible typeface evidence.
- **No product screenshots, illustration or photography found** — for a
  product whose claim is visual quality, the page shows no output. (The
  "Projects built with Taste Skill" section names two projects, Floria
  and Collective OS, without visible imagery in the fetched HTML; Next.js
  may render images client-side, so this is MEDIUM confidence.)
- **Tailwind's default `neutral`/`emerald`/`amber` ramps ship alongside**
  the six hand-authored tokens, so the "closed set" is closed only in the
  hand-authored layer.
- Nothing was observed rendered.

## Best used for
- Open-source developer-tool landing pages: compatibility-first IA,
  version status at the artefact, sponsor and contributor treatment.
- An argument for a deliberately tiny token set.
- **Category-default analysis** (`63-design-territories` §5.3) for
  AI-tooling and developer-tool products: this is what this category's
  stock answer currently looks like, named and evidenced.

## Unsuitable for
- A visual-direction reference. Its palette and type pairing are the
  documented convergence, and adopting them would fail
  `64-ai-aesthetic-detector` on Clusters 5, 6 and 8 at once.
- A reference for showing a visual product's output.
