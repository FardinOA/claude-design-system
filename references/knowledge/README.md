# Imported Knowledge Layer

Third-party craft knowledge, held **advisory and subordinate**. See
`ATTRIBUTION.md` for sources, licenses, and what was deliberately excluded.

## What this directory is for

This plugin has two kinds of design intelligence, and keeping them apart is
the whole point of this namespace:

```text
patterns/                          references/knowledge/
  ↑                                  ↑
CASE-STUDY INTELLIGENCE            IMPORTED KNOWLEDGE
"why this specific decision        "what is generally known
 worked, in this context,           about this problem"
 with this tradeoff"
  ↑                                  ↑
Produced by 39-website-case-       Imported from ui-ux-pro-max (MIT).
study from real, cited sources.    Problem-keyed only, never
Non-fabrication rule applies.      product-category-keyed.
  ↑                                  ↑
CREATIVE AUTHORITY                 SUPPORTING EVIDENCE
Tier 3 (CLAUDE.md §7)              Tier 5 (CLAUDE.md §7)
```

`patterns/` teaches how good designers *reasoned*. This directory records what
is *known to break*. The first can direct a design; the second can only catch a
mistake in one. When they disagree, `patterns/` wins — that ordering is
CLAUDE.md §7 and it is not a tie-break heuristic, it is the thing that keeps
output from converging on the category median.

## Contents

| Path | What it answers | Consulted by |
|---|---|---|
| `ux/ux-guidelines.md` | 119 issue-keyed defects with Do/Don't and code, severity-ranked | `30-accessibility-specialist`, `17-forms`, `13-responsive-design`, `37-ux-review`, `/aesthetic-gate` |
| `charts/chart-selection.md` | 25 data shapes → chart type, with `When NOT to Use` + a11y fallback | `15-data-visualization`, `10-dashboard-design` |
| `icons/icon-usage.md` | 105 icons keyed on semantic role (decorative / meaningful / interactive) | `07-iconography`, `30-accessibility-specialist` |
| `stacks/*.csv` (22) | Per-framework guidelines with `Docs URL` and `Verified At` | `24-staff-frontend-engineer`, `25-nextjs-architect`, `26-react-architect`, `28-tailwind-expert`, `55-frontend-library-picks` |
| `fonts/google-fonts.csv` | 1934 families: category, axes, subsets, popularity | `04-typography` |
| `fonts/google-font-licenses.json` | Resolved per-family license (OFL / Apache / UFL) | `48-asset-management` — **required before shipping a family** |

`stacks/` covers 22 frameworks including several this plugin has no skill for
at all — SwiftUI, Flutter, Jetpack Compose, Three.js, WPF, WinUI, Avalonia,
Uno, UWP, JavaFX, Angular, Laravel. For those, this data is the only guidance
available; treat it accordingly (still advisory, but there is nothing above it
to defer to except the product's own art direction).

## The three rules

1. **Never consulted during art direction.** Not at `01-design-philosophy`,
   not at `63-design-territories`, not while `design-dna.md` is being written.
   This layer enters at implementation and at review. A visual decision that
   cites a file in this directory as its evidence fails
   `63-design-territories` §5.2 — the citation must be an input about *this
   product*, and nothing here is.

2. **Never authoritative over art direction.** If `ux-guidelines.md` says one
   thing and `design-dna.md` says another, the DNA wins and the conflict is
   recorded. The exception is CLAUDE.md §3's hierarchy: a `Critical`/`High`
   accessibility or usability entry sits above aesthetic quality and *does*
   win — not because it is imported knowledge, but because accessibility
   outranks aesthetics regardless of where the finding came from.

3. **Never a generator.** These files answer questions that have already been
   asked. They do not propose what to build. If a consultation of this
   directory is producing a layout, a palette, or a style choice, the layer
   is being used wrong — that is what `products.csv` and `styles.csv` did, and
   why neither was imported.
