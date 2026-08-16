# Attribution — imported knowledge layer

Everything under `references/knowledge/` is third-party material, imported
and in some cases reformatted. It is not original to this plugin, and it is
not subject to this plugin's authoring rules — it is *evidence about known
problems*, held at tier 5 of CLAUDE.md §7's Knowledge Layer Priority.

## Source

**ui-ux-pro-max** v2.13.0 — <https://github.com/nextlevelbuilder/ui-ux-pro-max-skill>
Copyright (c) 2024 Next Level Builder. Licensed **MIT**.

Full license text: `references/knowledge/LICENSE-ui-ux-pro-max`.

The MIT license permits redistribution and modification provided the copyright
notice and permission notice are retained. They are, in that file. Reformatting
a CSV into Markdown is a modification, and is noted per-file below.

## What was imported, and in what form

| Path | Source file(s) | Form | Modified |
|---|---|---|---|
| `stacks/*.csv` (22) | `data/stacks/*.csv` | Raw, byte-identical | No |
| `fonts/google-fonts.csv` | `data/google-fonts.csv` | Raw, byte-identical | No |
| `fonts/google-font-licenses.json` | `data/google-font-licenses.json` | Raw, byte-identical | No |
| `ux/ux-guidelines.md` | `data/ux-guidelines.csv` | Converted to Markdown | Yes — regrouped by category, sorted by severity, advisory header added |
| `charts/chart-selection.md` | `data/charts.csv` | Converted to Markdown | Yes — same |
| `icons/icon-usage.md` | `data/icons.csv` | Converted to Markdown | Yes — same |

`fonts/google-font-licenses.json` is itself derived from
<https://github.com/google/fonts> (`METADATA.pb`, revision
`038b637da7b3fd956a4ed93ffc607c3d5e4ce172`), covering 1934 families. Individual
font families carry their own licenses — OFL, Apache 2.0, or Ubuntu Font
License — recorded per-family in that file. **Resolve a family's license there
before shipping it**; that lookup is the reason the file was imported at all
(`48-asset-management`).

## What was deliberately not imported

Recorded here because the omissions are a design decision, not an oversight,
and a future contributor will otherwise "complete" the import and undo it.

| Not imported | Reason |
|---|---|
| `products.csv`, `colors.csv`, `ui-reasoning.csv` | All three are keyed on **Product Type** and join into one table: product category → visual style → palette → landing-page section order. That is a lookup that answers "what should this look like" before `63-design-territories` runs, which is the exact failure CLAUDE.md §2's first non-negotiable exists to prevent. |
| `landing.csv` | 34 pre-decided section orders. `65-experience-strategist` derives the section-job map from the product's journey; a template library competes with it. |
| `styles.csv` | 88 named visual styles. Importing a style menu turns "develop an appropriate visual language" into "choose a style." May be reconsidered later as reference-only vocabulary if a genuine gap appears — not before. |
| `scripts/design_system.py` | Generates a complete design system from a query string. Architecturally a second art director; this plugin already has one. |
| `app-interface.csv`, `react-performance.csv`, `motion.csv` | Problem-keyed and therefore safe, but out of scope for this import. Available if a gap appears. |
| The other five skills (`design`, `brand`, `slides`, `banner-design`, `ui-styling`) | Different product. |

## The rule that decided the split

> Import a file if its primary key is a **problem**. Refuse it if its primary
> key is a **product category**.

Problem-keyed data ("icon-only buttons have no accessible name", "line charts
need ≥4 points") is craft knowledge that transfers across every product.
Category-keyed data ("SaaS → glassmorphism → trust blue") is art direction,
pre-decided by genre — which is the definition of the generic default this
plugin is built to prevent.

Apply this rule to any future import.
