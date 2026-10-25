# Inspiration Library — Architecture

**Status:** Phase 1 implemented (ingestion → index → retrieval → brief).
Phase 2 (design-pipeline wiring) pending — see §10.

The plugin already reverse-engineers third-party sites into reusable
lessons (`39-website-case-study`, `/case-study`, `/reference-build`).
What it lacked was a **reusable, persistent, retrievable** way to feed
it many references over time — URLs *and* screenshots — so their design
intelligence survives past one conversation and is pulled back only
where relevant to a later task.

This system adds that layer. It is **inspiration-driven, not
cloning-driven**: a reference is evidence a decision can point at, never
the decision itself. Nothing here changes `39-website-case-study` §7's
Non-Copying Rule or `CLAUDE.md` §7's tier-3 status for case-study-derived
intelligence — it operationalizes them.

---

## 1. Pipeline

```
/inspiration-add
  REFERENCE INPUT       user message — URLs + attached images + notes
        │
  INGESTION             source.md         provenance + Observation Capability Check
                        screenshots/      captured or uploaded — the durable evidence
        │
  INDIVIDUAL ANALYSIS   observations.md   8 dimensions, each a Finding/Evidence/Type/Confidence record
        │
  DESIGN INTELLIGENCE   implications.md   design implications, kept separate from observations
        │
  PREFERENCE LAYER      preferences.md    LIKES / DISLIKES / USE-ONLY / IGNORE + notes
        │
  TAGGING + INDEXING    card.md           retrieval unit — YAML front-matter + prose
                        _index/*.json     built from every card.md by inspiration-index.sh
        │
  PERSISTENT LIBRARY    three tiers (§2)

/inspiration-search  "<task>"          standalone, or auto-run by /experience-design Phase 0 (Phase 2)
  NEW DESIGN TASK
        │
  TASK ANALYSIS         Task Profile — screen type · tasks · density · components · platform · product context
        │
  RETRIEVE RELEVANT     inspiration-index.sh scores cards by weighted tag overlap; preference suppression;
                        top 5–8, never the whole library
        │
  INSPIRATION BRIEF     inspiration-brief.md — written into the consuming project, beside experience-model.md
                        Retrieved Sources / Why Each / Approved Principles / Rejected Principles /
                        User Preference Constraints / Adaptation Rules / Reference Role Assignment /
                        Conflict Resolutions / Decision Log
        │
  DESIGN / IDEATION     63-design-territories reads the brief (Phase 2 wiring);
                        Approved Principles become design-dna.md Evidence Binding citations
        │
  IMPLEMENTATION        build command passes inspiration-brief.md path to the impl agent explicitly;
                        code carries  <!-- inspiration: <slug>#<principle-id> -->  annotations
        │
  OUTPUT REVIEW         /aesthetic-gate §6 checks the build didn't converge on a retrieved source;
                        a disliked aspect appearing in the build is a finding
```

Every stage is a **named artifact on disk**, so any stage — the analysis
engine, the index format, the retrieval scorer, the brief generator —
can be replaced without touching the others.

---

## 2. Storage — three tiers

Distributed plugin code and a user's growing personal library must not
live in the same place. On a marketplace install the plugin is
effectively read-only and plugin updates would clobber user data.

| Tier | Path | Role | Written by |
|---|---|---|---|
| **Bundled seed** | `${CLAUDE_PLUGIN_ROOT}/references/inspiration/` | Curated examples that ship with the plugin. Read-only in normal use. | Maintainer only, via `/inspiration-add --bundled` |
| **User library** | `~/.claude/sudo-designer/inspiration/` | The persistent personal library. Survives plugin updates, shared across every project. **Default write target.** | `/inspiration-add` |
| **Project overlay** | `<project>/inspiration/` | Optional references specific to the current project. | `/inspiration-add --project` |

Retrieval reads **all three** and merges, ranked **project > user >
bundled** — more specific to the current work wins, mirroring
`CLAUDE.md` §7.

The built index lives at `~/.claude/sudo-designer/inspiration/_index/`
(the user tier owns the merged index).

### Per-source layout

```
<tier-root>/
  <source-slug>/                       single URL, or single screenshot
    source.md
    screenshots/
    observations.md
    implications.md
    preferences.md
    card.md                            YAML front-matter = index source of truth
    analysis.md                        OPTIONAL — only if --deep / /case-study ran
  <product-slug>/                       multiple screenshots from one product
    card.md                            product-level: aggregate tags, product category
    screens/
      homepage/    { source.md, screenshots/, observations.md, implications.md, preferences.md, card.md }
      dashboard/   { … }
      settings/    { … }
  _index/                               user tier only
    index.json                         built — array of every card's machine fields
    tags.json                          built — inverted index  tag → [slugs]
    taxonomy.md                        hand-maintained controlled vocabulary (extensible)
    README.md
```

---

## 3. `card.md` schema (v1)

YAML front-matter is the machine contract; the prose below it is for a
human (or an agent) reading one card in full.

```yaml
---
schema: 1
id: linear-app-homepage                # == directory slug
source_type: url                       # url | screenshot | local
source: https://linear.app
captured: 2026-09-04
tier: user                             # bundled | user | project (stamped at index time)
product: Linear                        # optional — groups screens of one product
product_category: [b2b-saas, project-management]
screen_type: [landing-page, marketing]
platform: [desktop, responsive]
characteristics: [dense, structured, typography-led, dark]
components: [hero, navbar, pricing, feature-grid]
# per-dimension user preference — drives retrievability (see §4)
dim_layout: like
dim_typography: like
dim_color: dislike
dim_geometry: neutral
dim_surface: neutral
dim_imagery: neutral
dim_motion: neutral
dim_hierarchy: neutral
confidence: source-derived              # observed | source-derived | inferred  (39-website-case-study Evidence Scale)
---

## Strengths
## Limitations
## Best used for
## Unsuitable for
## Dimension notes
  (one short paragraph per dimension that has an observation worth keeping)
```

Dimensions are the eight from the ingestion spec: **layout · typography ·
color · geometry · surface · imagery · motion · hierarchy** (interaction
folds into `motion`).

`schema:` is versioned. `_index/*.json` is a **built** artifact — a
schema migration is a re-run of the indexer, never a hand edit.

---

## 4. Preference layer — how partial preferences are enforced

Preference vocabulary, per source and (for grouped products) per screen:

| Value | Meaning at retrieval |
|---|---|
| `like` | may influence the design; noted as a candidate Approved Principle |
| `neutral` | may influence the design |
| `dislike` | **must not** influence; auto-added to the brief's Rejected Principles when this source is retrieved |
| `use-only` | if **any** dimension on a card is `use-only`, every other dimension flips to non-retrievable — only the `use-only` dimensions are ever surfaced |
| `ignore` | this dimension is non-retrievable; the rest of the card is usable |

Retrievability, computed by the indexer per dimension:

```
if any dim on this card == use-only:
    retrievable(d) = (pref(d) == use-only)
else:
    retrievable(d) = (pref(d) != dislike and pref(d) != ignore)
```

Enforced **twice**: at retrieval (a card whose only task-match is a
non-retrievable dimension is dropped) and at brief assembly (`dislike`
dimensions populate **Rejected Principles**; `use-only` scopes what is
quotable). Surfaced verbatim in `inspiration-brief.md` §User Preference
Constraints. Re-checked at `/aesthetic-gate` (Phase 2).

`preferences.md` is the append-only human record; the `card.md`
`dim_*` fields are derived from it at ingest and re-derivable.

---

## 5. Tagging & indexing

- Controlled vocabulary: `_index/taxonomy.md`, five namespaces
  (`screen_type` · `characteristics` · `components` · `product_category`
  · `platform`). Extensible — a new tag is added to `taxonomy.md` first
  (same rule as `patterns/README.md`'s "allowed, not-yet-created
  categories"). Tags are optional per dimension; never forced.
- `/inspiration-add` proposes tags from the observations, the user
  confirms/edits.
- `inspiration-index.sh build` parses every `card.md` front-matter across
  the three tiers, computes retrievability, writes `index.json` +
  `tags.json`, validates every tag against `taxonomy.md` and every card
  against the required-field list.
- **Claude never loads the catalog.** `/inspiration-search` invokes
  `inspiration-index.sh search` with the Task Profile as arguments; the
  script scores and returns only the top matches. A 20-card library and a
  400-card library cost the same at query time.

Scoring weight (descending): `screen_type` match > `components` match >
`characteristics` match > `product_category` match > `platform` match.
Tier bonus: project +3, user +1, bundled 0.

---

## 6. Retrieval → `inspiration-brief.md`

Task Profile first (5 fields). Query the index. Apply preference
suppression. Take the top 5–8 — **never the whole library**; if fewer
than 3 clear the threshold, say so rather than padding.

`inspiration-brief.md` is written into the **consuming project**, beside
`experience-model.md` / `design-dna.md`. It is tier-3 advisory evidence
(`CLAUDE.md` §7), never binding the way `design-dna.md` is.

Its **Reference Role Assignment** table gives each retrieved source
exactly one role (A → typography, B → density, C → nav…) and its
**Conflict Resolutions** section forces an explicit decision when
sources disagree (sparse vs. dense → chosen per this product's
requirement, reason stated). **No averaging** — several references never
collapse into one generic style.

---

## 7. Traceability — five hops, each a file that greps

```
source.md                                          which reference
  → observations.md / implications.md               what was learned
  → _index match + inspiration-brief.md §Retrieved Sources     why it was selected
  → inspiration-brief.md §Approved Principles + §Role Assignment   what it may influence
  → design-dna.md Evidence Binding row  →  code annotation  <!-- inspiration: linear-app#hero-split -->
```

Answerable questions:
- *Which references influenced this screen?* → brief §Retrieved Sources + §Decision Log
- *Why is this layout structured this way?* → grep the code annotation → principle id → brief → card → observations
- *Which screenshot influenced this navigation?* → brief §Role Assignment (roles are component-scoped)
- *Which reference influenced this typography?* → same

---

## 8. Integration with the existing case-study workflow

`/case-study` and `/reference-build` are unchanged in method. Both gain
one step: after the study, emit a `card.md` (derived from
`39-website-case-study`'s Design Intelligence Record + Retrieval
Metadata blocks) and reindex. The full `analysis.md` stays whole — the
card is its index entry, not a fragmentation of it.

`/inspiration-add --deep` runs the full `39-website-case-study` for a
source that deserves it; the default `quick` mode does the 8-dimension
extraction only.

---

## 9. Evolvability

- `card.md` front-matter is versioned; `_index/` is regenerable.
- Analysis delegates to `39-website-case-study` — improvements there
  propagate to ingestion for free.
- Taxonomy is one extensible file.
- New input types (Figma export, PDF, video) = a new capture-adapter
  section in `inspiration-add.md`, same downstream pipeline, no schema
  change.
- The library lives in the user tier, so it accumulates across every
  project and versions independently of the plugin.

---

## 10. Phase 2 — design-pipeline wiring (pending)

| File | Change |
|---|---|
| `skills/39-website-case-study/SKILL.md` | new §7.x "Inspiration Card (Output C)" |
| `commands/case-study.md` | append "emit card + reindex" step |
| `commands/reference-build.md` | Phase 2 also emits a card per reference |
| `commands/experience-design.md` | Phase 0 runs `/inspiration-search`, writes `inspiration-brief.md` as a handoff artifact |
| `commands/landing-page.md` · `marketing-site.md` · `dashboard.md` · `saas-product.md` | impl-agent dispatch receives `inspiration-brief.md`; added to Definition of Done |
| `skills/01-design-philosophy/SKILL.md` | §3 Design Precedent Review + Decision Tree 6.4 first step is retrieval, not a manual browse |
| `skills/63-design-territories/SKILL.md` | §5.3 seeded from retrieved cards; §5.2 Evidence Binding may cite `inspiration-brief.md` Approved Principles |
| `templates/design-dna-template.md` | Evidence Binding note: brief Approved Principles valid; raw `card.md` / `observations.md` not |
| `validators/specificity-scan.sh` | recognize `inspiration-brief.md`; reject citations to `observations.md` / `card.md` directly |
| `hooks/hooks.json` | `inspiration-index.sh validate` PostToolUse on `card.md` writes |
| `CLAUDE.md` | §0 diagram (brief feeds Experience Design + Art Direction); expand §1.7 |
