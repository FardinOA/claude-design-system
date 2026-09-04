# Inspiration Source Template

Produced by `/inspiration-add` for **each** URL and **each** screenshot
(or each screen of a grouped product). One source directory holds these
four files plus `screenshots/` and `card.md`
(`templates/inspiration-card-template.md`).

This is deliberately lighter than `39-website-case-study`'s 40-item
report. It captures *observable design characteristics* across eight
dimensions — not a full business/psychology/conversion teardown. Use
`/inspiration-add --deep` when a source warrants the full case study;
that writes an `analysis.md` alongside these files.

**Never** use a vague label ("looks premium", "feels modern", "clean")
as an observation. Every row is something a person could point to.

---

## FILE 1 — `source.md`

```markdown
# Source: <name>

**Type:** URL | screenshot | screenshot-set (grouped product)
**Source:** <url, or "user-supplied screenshot(s)">
**Product:** <product/company name, if known — "Unknown from provided evidence" otherwise>
**Captured:** <YYYY-MM-DD>
**Tier:** bundled | user | project
**Added by:** <who / which command run>

## Observation Capability

<!-- Copied from 39-website-case-study §7 Phase 0. Gates every claim in
observations.md — a dimension the tooling could not inspect is recorded
as "not observable this session", never guessed. -->

URL / source:
Tool(s) available this session: (WebFetch / source-DOM inspection /
  supplied screenshots / live browser automation)
Screenshots obtainable: Yes / No / Only what was supplied
DOM or page source inspectable: Yes / No
Live interaction (click / hover / scroll): Yes / No
Animation observable in motion (not just present in source): Yes / No
Responsive / breakpoint states observable: Yes / No

## Screens (grouped products only)

| Screen slug | What it is | screenshot file(s) |
|---|---|---|
| homepage | marketing landing | screenshots/homepage.png |
```

---

## FILE 2 — `observations.md`

One section per dimension. Each observation:

```
Finding:
Evidence: (what in the source / screenshot shows this)
Evidence type: (Visual observation / DOM-source evidence / Screenshot
  evidence / Inference / Not observable this session)
Confidence: HIGH / MEDIUM / LOW
```

```markdown
# Observations: <name>

## Layout
<!-- grid, container behaviour, alignment, column relationships, section
rhythm, whitespace, density -->

## Typography
<!-- hierarchy, scale, weight relationships, line-height, line length,
editorial vs interface-oriented -->

## Color
<!-- background relationships, surface relationships, contrast hierarchy,
saturation, accent frequency, accent placement -->

## Geometry
<!-- corner treatment, border usage, component proportions, shape language -->

## Surface
<!-- flat vs layered, elevation, shadow behaviour, overlap -->

## Imagery
<!-- image usage, crop behaviour, image-to-text ratio, visual focal points -->

## Motion
<!-- transition style, interaction feedback, motion frequency, motion
purpose — only where observable; mark "not observable this session"
otherwise, never invent -->

## Hierarchy
<!-- focal points, reading flow, CTA treatment, secondary content behaviour -->
```

---

## FILE 3 — `implications.md`

The design **implications** — kept separate from observations on
purpose. An observation is what the reference does; an implication is
what a *different* product could take from it, stated as a transferable
principle (`39-website-case-study` §3's Level 3).

```markdown
# Design Implications: <name>

| Dimension | Observation (from observations.md) | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| typography | 72px display weight 300, one line, generous leading | large light-weight display can carry an editorial register when the message stays to one line and the surrounding UI stays quiet | dense product UI; long headlines; loud/urgent register |
```

Also record, in prose:

- **Strengths** — what this reference does genuinely well, mechanism named.
- **Limitations** — where it is weak, dated, or over-reaching.
- **Best used for** — the product contexts where its principles apply.
- **Unsuitable for** — where borrowing from it would go wrong.

These four feed `card.md` directly.

---

## FILE 4 — `preferences.md`

The user's explicit, partial preferences. Append-only — a later
`/inspiration-add` run against the same source adds, never rewrites.

```markdown
# Preferences: <name>

**Recorded:** <YYYY-MM-DD> — from user notes on the /inspiration-add run.

## Per-dimension

| Dimension | Preference | User's words |
|---|---|---|
| layout    | like     | "I like the spacing and layout" |
| typography| neutral  | |
| color     | dislike  | "do not use these colors" |
| geometry  | neutral  | |
| surface   | neutral  | |
| imagery   | neutral  | |
| motion    | dislike  | "too much animation" |
| hierarchy | use-only | "I only like the hero composition" |

Preference values: `like` · `neutral` · `dislike` · `use-only` · `ignore`
(`docs/inspiration-library-architecture.md` §4).

## Free-text notes

<!-- Anything that doesn't map cleanly to one dimension. -->
```

If **any** dimension is `use-only`, the indexer makes every other
dimension of this card non-retrievable — only the `use-only`
dimension(s) will ever surface in a search. That is the guarantee that
"I only like X" cannot leak Y.
