# Inspiration Add — Reference Ingestion

Add one or more references — **URLs and/or screenshots** — to the
persistent inspiration library, with per-reference partial preferences.
Analyze each once, now; store the design intelligence; retrieve it later
with `/inspiration-search`. References are **never re-analyzed per design
task.**

This is not `/case-study`. `/case-study` produces a 40-item teardown of
one site. This produces a lighter, retrieval-shaped record across eight
observable design dimensions, for many references over time. Use
`--deep` on a source that genuinely warrants the full
`39-website-case-study` (it writes an `analysis.md` alongside the normal
files); use `/case-study` directly when the goal is research output with
no library entry attached (it now also emits a card — see that command).

Architecture: `docs/inspiration-library-architecture.md`.

---

## OPERATING PRINCIPLE

Inspiration-driven, **not** cloning-driven. Every observation is
something a person could point to in the source — never a vague label
("premium", "modern", "clean", "sleek"). Every implication is a Level 3
principle (`39-website-case-study` §3): the *reasoning* a different
product could reuse, with a stated boundary, not "do it like this
reference."

**Partial preferences are the default assumption.** Do not assume the
user wants every aspect of a reference. If they say "I only like the
navigation in screenshot 1," nothing else from screenshot 1 may ever
influence a generated design — the index enforces this structurally
(`use-only` → every other dimension non-retrievable).

---

## INPUT

```
/inspiration-add

URLs:
- https://example-a.com
- https://example-b.com

Screenshots:
- (attached image 1)
- (attached image 2)

Product group (optional):
- images 1-3 are all "Acme" — homepage, dashboard, settings

Notes (optional, per reference):
- I like the typography of A.
- I like the spacing and layout of B.
- I only like the navigation in screenshot 1.
- Do not use the colors from screenshot 2.
```

An inbox folder from `tools/reference-collect.py` (Pinterest, Behance,
Dribbble via its bookmarklet) is a valid input: take `url`, `author` and
`note` from its `meta.json` and the image from `preview.*`. Credit the
author in the entry. A folder with no preview image is URL-only, and
its Observation Capability says so.

Flags: `--deep` (full case study per source) · `--project` (write to
`<project>/inspiration/` instead of the user library) · `--bundled`
(maintainer only — write into the plugin's shipped seed).

---

## PHASE 0 — SCOPE & CAPABILITY

1. List every reference to be added (each URL, each screenshot, each
   screen of a grouped product). Confirm the count with the user.
2. Run the **Observation Capability Check** (`39-website-case-study` §7
   Phase 0) for this session — WebFetch only? source/DOM? can you
   render or screenshot a URL? For supplied screenshots: static image
   only, no scroll/interaction/motion. This gates every later claim.
3. Resolve the write tier (`validators/inspiration-index.sh tiers`):
   default **user** (`~/.claude/sudo-designer/inspiration/`), or
   `--project` / `--bundled`.
4. For each reference, slugify a stable `id` (domain+path for a URL, a
   short descriptive slug for a screenshot). For a grouped product:
   `<product-slug>/` with `screens/<screen-slug>/` beneath it.
5. Check the library for an existing entry with that slug — if present,
   this run **appends** (new screenshots, updated preferences, a deeper
   analysis), it does not silently overwrite.

---

## PHASE 1 — INGEST EACH REFERENCE (independently)

Per reference, in its own directory under the resolved tier root:

### 1a. URL

- Fetch via whatever Phase 0 confirmed (WebFetch, `curl` for raw
  HTML/DOM). If a rendering/screenshot tool exists, capture and save to
  `screenshots/`; otherwise record "source-derived only — not seen
  rendered."
- Analyze across the **eight dimensions** (layout · typography · color ·
  geometry · surface · imagery · motion · hierarchy) per
  `templates/inspiration-source-template.md` FILE 2. Every observation
  carries Evidence / Evidence type / Confidence. A dimension the tooling
  could not inspect (motion, responsive, interaction on a
  WebFetch-only session) is recorded as "not observable this session,"
  never guessed.

### 1b. Screenshot

- Save every image to `screenshots/` **first** — the image is the
  durable evidence.
- Read each image and analyze the same eight dimensions. `motion` is
  `Unknown` unless a mid-state (hover, mid-animation) was captured.
- Grouped product: analyze each screen in its own
  `screens/<screen-slug>/` with its own `observations.md`; the shared
  system-level character (type scale, color ramp, spacing rhythm) is
  noted at the product level.

### 1c. `--deep`

Run `39-website-case-study` in full (or `/case-study` for a large site).
Write its `analysis.md` into the source directory. `card.md`'s body and
`implications.md` are then derived from the Design Intelligence Record,
not re-observed.

### Write, per source

`source.md`, `observations.md`, `implications.md` —
`templates/inspiration-source-template.md`. `implications.md` must state
Strengths / Limitations / Best used for / Unsuitable for (these feed the
card).

---

## PHASE 2 — PREFERENCE LAYER

For each reference, turn the user's notes into `preferences.md`
(`templates/inspiration-source-template.md` FILE 4):

- Map each note to one or more of the eight dimensions and a value:
  `like` · `neutral` · `dislike` · `use-only` · `ignore`.
- "I like the typography of A" → A: `dim_typography: like`.
- "I only like the navigation in screenshot 1" → screenshot 1:
  `dim_hierarchy: use-only` (and/or `dim_layout` if the nav point is
  structural) — everything else becomes non-retrievable.
- "Do not use the colors from screenshot 2" → screenshot 2:
  `dim_color: dislike`.
- Anything with no preference stated stays `neutral`.
- Record the user's exact words next to each mapping. Keep unmappable
  notes as free text.

If a note is ambiguous about *which* dimension, ask — a wrong mapping
here silently mis-scopes retrieval later.

---

## PHASE 3 — TAG & CARD

Per source, write `card.md` (`templates/inspiration-card-template.md`):

1. Propose tags for each namespace (`screen_type`, `characteristics`,
   `components`, `product_category`, `platform`) drawn **only** from
   `references/inspiration/_index/taxonomy.md`. Keep each list short —
   do not force a reference into a tag that doesn't fit. If a genuinely
   needed tag is missing, add it to `taxonomy.md` in this same run and
   say so.
2. Present the proposed tags + the preference mapping to the user for
   confirmation/edit before writing.
3. Fill the front-matter (every `dim_*` from `preferences.md`), then the
   body — one-sentence summary, Strengths / Limitations / Best used for /
   Unsuitable for (from `implications.md`), Dimension notes (compressed
   from `observations.md`), Preference constraints, Provenance.
4. Grouped product: write each screen's `card.md`, then the product-level
   `card.md` (union of `screen_type`/`components`, strictest `dim_*`).

---

## PHASE 4 — INDEX

```
validators/inspiration-index.sh build
validators/inspiration-index.sh validate
```

Fix anything `validate` reports (invalid `dim_*` value, tag not in
taxonomy, `id` ≠ directory, missing required key) and re-run.

---

## OUTPUT

Report, per reference added:

- `id`, tier, source type, directory path
- tags applied
- preference mapping (LIKES / DISLIKES / USE-ONLY / IGNORE), and
  **which dimensions are now suppressed** as a result
- whether screenshots were captured or the study is source-derived only
- `--deep`: link to `analysis.md`

Then the library total (`inspiration-index.sh` card count) and a
one-line reminder that `/inspiration-search` is how this gets used.

---

## DEFINITION OF DONE

1. Every URL and every screenshot was analyzed **independently** across
   all eight dimensions, with an Observation Capability Check gating the
   claims — no invented motion/interaction/responsive detail.
2. No vague adjective stands in for an observation anywhere in
   `observations.md` or `card.md`.
3. `implications.md` states transferable Level 3 principles with
   boundaries, not surface descriptions.
4. `preferences.md` maps every user note to dimensions + values, with
   the user's own words recorded, and the user confirmed the mapping.
5. `use-only` / `ignore` / `dislike` are set wherever the user expressed
   a partial preference — a reference the user "only likes the nav" of
   cannot leak any other dimension.
6. `card.md` front-matter validates: tags in taxonomy, `id` == directory,
   all `dim_*` valid, required keys present.
7. `inspiration-index.sh build` ran and the new card(s) appear in the
   index.
8. Grouped products have both screen-level and product-level cards.
9. Nothing was overwritten — an existing slug was appended to.
