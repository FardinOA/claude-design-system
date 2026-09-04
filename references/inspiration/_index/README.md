# `_index/` — the inspiration retrieval layer

This directory is the machine-queryable index over the inspiration
library. It is what makes `/inspiration-search` return *only relevant*
references instead of the whole catalog.

## Files

| File | Kind | Written by |
|---|---|---|
| `taxonomy.md` | source of truth | hand-maintained |
| `index.json` | **built** — one object per `card.md` across all three tiers, machine fields only | `validators/inspiration-index.sh build` |
| `tags.json` | **built** — inverted index `tag → [slugs]` | same |

`index.json` / `tags.json` are regenerable at any time — never hand-edit
them. If a `card.md` schema changes, bump its `schema:` field and re-run
the build.

## The three tiers this index spans

- **Bundled seed** — `${CLAUDE_PLUGIN_ROOT}/references/inspiration/`
  (this repo). Ships with the plugin, read-only in normal use.
- **User library** — `~/.claude/sudo-designer/inspiration/`. The
  persistent personal library; the default write target for
  `/inspiration-add`. **The merged index lives in this tier's `_index/`.**
- **Project overlay** — `<project>/inspiration/`. Optional, project-local.

Retrieval merges all three, ranked `project > user > bundled`.

## Why the index exists separately from `card.md`

`card.md` files are human-readable and live next to their evidence
(`observations.md`, `screenshots/`). The index is a flat, denormalized
projection of just the fields a query needs, so a search never has to
open — or load into context — every card. See
`docs/inspiration-library-architecture.md` §5.

## Relationship to `patterns/`

`patterns/<category>/*.md` holds individual **extracted principles**
(one solved design problem each). This library holds whole **references**
(a URL or a screenshot set) and their per-dimension observations. A
reference studied deeply (`--deep` / `/case-study`) produces both: a
`card.md` here *and* pattern files in `patterns/`.
