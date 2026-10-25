# Inspiration Card Template

The **retrieval unit**. One `card.md` per source directory (and one
extra product-level `card.md` for a grouped product). Its YAML
front-matter is the sole input to `inspiration-index.sh` — keep it
strict; keep it accurate.

Derived from `observations.md` / `implications.md` / `preferences.md`
during the same `/inspiration-add` run. For `--deep` sources, derive it
from the `39-website-case-study` Design Intelligence Record instead.

---

## Front-matter (strict)

```yaml
---
schema: 1
id: <source-slug>                 # MUST equal the directory name
source_type: url                  # url | screenshot | local (a build on disk — DNA + tokens)
source: <url | "user-supplied screenshot">
captured: <YYYY-MM-DD>
tier: user                        # bundled | user | project — re-stamped by the indexer
product: <name or omit>           # present on every screen card of a grouped product
screen: <screen-slug or omit>     # present only on a screen card within a grouped product
product_category: []              # from taxonomy.md
screen_type: []                   # from taxonomy.md
platform: []                      # from taxonomy.md
characteristics: []               # from taxonomy.md
components: []                    # from taxonomy.md
dim_layout: neutral               # like | neutral | dislike | use-only | ignore
dim_typography: neutral
dim_color: neutral
dim_geometry: neutral
dim_surface: neutral
dim_imagery: neutral
dim_motion: neutral
dim_hierarchy: neutral
confidence: source-derived        # observed | source-derived | inferred
---
```

Rules:
- Every tag must exist in `_index/taxonomy.md`.
- `id` must equal the directory slug.
- No empty required key — use `[]` for an empty list.
- `dim_*` values come straight from `preferences.md`; default `neutral`.

---

## Body

```markdown
# <Name>

<one sentence — what this reference is and the single thing it is most
worth remembering for. Not "a beautiful SaaS site." Something pointable.>

## Strengths
- <mechanism, not adjective>

## Limitations
- <where it is weak, dated, or over-reaching>

## Best used for
- <product context where its principles apply>

## Unsuitable for
- <where borrowing from it would go wrong>

## Dimension notes
<!-- One short paragraph per dimension that carries a real observation.
Skip dimensions with nothing worth keeping. Each note is the compressed
version of the matching observations.md section — a searcher reads this,
not the full observations file, when deciding whether to pull the source
into a brief. -->

**layout** —
**typography** —
**color** —
**geometry** —
**surface** —
**imagery** —
**motion** —
**hierarchy** —

## Preference constraints
<!-- Copied from preferences.md so a card reads standalone. -->
- LIKES: <dimensions>
- DISLIKES: <dimensions> — these auto-populate a brief's Rejected Principles
- USE-ONLY: <dimensions> — nothing else from this card is retrievable
- IGNORE: <dimensions>

## Provenance
- Observations: `observations.md`
- Implications: `implications.md`
- Full case study: `analysis.md` (if `--deep`) | not run
- Screenshots: `screenshots/`
```

---

## Product-level card (grouped products only)

Same front-matter, with `product:` set and `screen:` omitted, and:
- `screen_type` / `components` = the **union** across all screen cards
- `characteristics` = only those true of the product's system as a whole
- `dim_*` = the **strictest** value across screens (`dislike` and
  `use-only` on any screen propagate up)

Body adds:

```markdown
## Screens
| Screen | card | worth keeping for |
|---|---|---|
| homepage | screens/homepage/card.md | hero composition |
| dashboard | screens/dashboard/card.md | table density, filter rail |
```
