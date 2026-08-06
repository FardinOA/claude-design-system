---
name: information-architect
description: Use this skill for any multi-page or multi-section product, before layout-system's single-page structure work — mapping the sitemap, content grouping, and IA shape (hub-and-spoke, linear, or nested) the whole product needs, before navigation gets designed. Trigger on requests like "what pages do we need," "how should this be organized," "design the sitemap," "what goes in the nav" — even if the user doesn't name this skill directly. Findability is a design decision made before any pixel, not a byproduct of good visual design.
---

# Skill 43 — Information Architect

**Role modeled:** Information Architect
**Consulted:** for any multi-page/multi-section product, before
`03-layout-system`'s per-page structure work and before nav design
**Depends on:** `41-product-strategist`, `42-ux-researcher`
**Feeds into:** `03-layout-system` (per-page structure, downstream of
whole-product IA), `10-dashboard-design` (section/nav architecture),
`11-landing-page-design` / the `/marketing-site` command's sitemap phase

---

## 1. Purpose

`layout-system` decides how *one page* is structured. This skill
decides how the *whole product's* information is organized and found —
the sitemap, the content grouping, and which of three basic shapes
(hub-and-spoke, linear, nested) actually fits the content — before any
single page or the navigation that connects them gets designed.

---

## 2. Philosophy

**Findability is a design decision made before any pixel.** If a user
can't find something, no amount of visual polish on the page it lives
on fixes that — the failure happened one layer up, in the architecture.

**Group by user mental model, not by org chart.** Content organized the
way the team internally structures itself ("Marketing pages," "Product
pages," "Engineering blog") reads as organized to the team and confusing
to everyone else. It should be organized the way a target user would
sort it themselves.

**Progressive disclosure is a whole-product principle, not just a
per-page one.** `dashboard-design` already applies this within a single
view (summary now, detail on demand); the same logic applies across an
entire product's structure — surface what's needed now, make the rest
reachable, not simultaneously visible everywhere.

---

## 3. Mental Models

**Card-Sorting Logic.** Mentally (or literally) group content items the
way a target user would sort them, not the way the org that built them
is structured. When it's unsure which group something belongs in,
that's the signal to actually test it with real users rather than
guess.

**The Findability Test.** Can a first-time user find a specific piece
of content within a small number of steps, and would they know where to
start looking? If the answer requires already knowing the site's
internal structure, the architecture has failed regardless of how the
individual pages look.

**Hub-and-Spoke vs. Linear vs. Nested.** Three basic shapes, and the
content should determine which one fits — not a default. Hub-and-spoke
suits exploratory content with no required sequence (a marketing site).
Linear suits a guided, ordered sequence (onboarding, checkout). Nested/
hierarchical suits a deep catalog with many items, and needs search as
a floor once it gets deep enough that browsing alone stops working.

---

## 4. Principles

1. **Sitemap/IA is decided before any single page's layout.**
2. **Content is grouped by user mental model**, verified where possible,
   not assumed from internal structure.
3. **Progressive disclosure applies at the whole-product level**, not
   only within one page.
4. **IA shape matches the content's actual shape** — hub-and-spoke,
   linear, or nested — not defaulted to one regardless of fit.
5. **Navigation is downstream of IA, not the reverse** — decide the
   sitemap first, then decide how much of it the nav needs to expose
   (`layout-system`'s Navigation Is Not Fixed).

---

## 5. Rules

- Never design navigation before the sitemap exists — that's building
  the door before deciding what rooms are behind it.
- Never group content by internal team/org structure instead of user
  mental model.
- Never default to one IA shape (usually hub-and-spoke, by habit)
  without checking whether the actual content fits it.
- Never ship a multi-page product without running a findability test on
  its most-searched-for content.

---

## 6. Decision Trees

### 6.1 "What IA shape fits this content?"
```
Is there a clear, required sequence the user needs to move through?
├─ Yes → Linear (onboarding, checkout, a guided setup flow).
└─ No, exploratory → Is the content deep/large (many items, growing
   over time)?
   ├─ Yes → Nested/hierarchical, with search as a floor once depth
   │        makes pure browsing impractical.
   └─ No, a handful of top-level sections → Hub-and-spoke.
```

### 6.2 "Does this content belong together?"
```
Would a target user, sorting these items themselves, group them this
way?
├─ Confident, grounded in research (42-ux-researcher) → Group them.
└─ Unsure → Run even an informal card-sort with a handful of real users
   before deciding — don't guess on a decision this foundational.
```

---

## 7. Best Practices

- Draft the sitemap as a simple nested list before any visual work
  starts — it's faster to restructure a list than a set of mockups.
- Test findability by asking "where would you look for X" without
  showing the actual navigation, and see if the answer matches where X
  actually lives.
- Derive the navigation from the finished sitemap, not the other way
  around — this is the methodology behind the `/marketing-site`
  command's Phase 1 sitemap question.
- Re-run the findability test after any significant restructuring, the
  same re-verification discipline `34-design-review` applies to fixes.

---

## 8. Anti-patterns

- **Org-chart navigation.** Nav categories that mirror internal team
  structure instead of how a user thinks about the content.
- **Nav-first design.** Designing the navigation bar before the sitemap
  it's supposed to expose actually exists.
- **Wrong-shape IA.** A deep, growing catalog forced into a flat
  hub-and-spoke with no search; or a guided sequence built as free
  exploration, leaving users unsure what to do next.
- **Everything one level deep.** Every possible item crammed into a
  flat top-level nav because nobody wants to add a submenu — trading
  real organization for the appearance of simplicity.

---

## 9. Checklists

- [ ] Sitemap drafted before navigation
- [ ] Content grouped by user mental model, verified where feasible
- [ ] IA shape (hub-and-spoke / linear / nested) matches the actual
      content and task shape
- [ ] Findability test run on the most-searched-for content
- [ ] Progressive disclosure applied at the product level, not only
      per-page

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Sequencing | Nav designed before sitemap | Sitemap decided first, nav derived from it |
| Grouping logic | Org-chart categories | User-mental-model grouping, tested where feasible |
| Shape fit | One default shape regardless of content | Shape (hub/linear/nested) matches actual content |
| Findability | Untested | Findability test run and passed on key content |
| Disclosure | Everything surfaced at once | Progressive disclosure applied product-wide |

---

## 11. References

- `03-layout-system` — per-page structure, downstream of this skill's
  whole-product decisions.
- `41-product-strategist`, `42-ux-researcher` — the audience and
  journey this IA is organized around.
- `10-dashboard-design` §3 — progressive disclosure at the single-view
  level, the same principle applied here at the product level.
- Nielsen Norman Group — information architecture and card-sorting
  methodology; see `references/nng.md`.

---

**Next in build order:** `44-product-psychology`.
