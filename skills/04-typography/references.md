# Skill 04 — Typography: §12 References

## 12. References

- Butterick's Practical Typography — line length, leading, and pairing
  fundamentals in practical, non-academic form.
- Refactoring UI (Wathan & Schoger) — hierarchy-through-weight-and-color
  techniques; see `references/refactoring-ui.md`.
- WCAG 2.1/2.2 contrast guidelines — see `30-accessibility-specialist` for
  the enforced minimums this skill must never violate.
- Robert Bringhurst, *The Elements of Typographic Style* — the classical
  reference for measure, leading, and type pairing.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/fonts/google-fonts.csv` — 1934 Google Fonts
  families with category, stroke, classifications, keywords, variable
  axes, subsets, and popularity rank. §5A makes querying this file
  **mandatory**, not optional, for every typeface decision — but only
  **after** the register and an anatomical descriptor are decided
  (§5A.1). Never scan the catalog first and reason backwards to a
  rationale, and never sort by `Popularity Rank` and take the top —
  both invert §1.4's sequence and produce a font chosen for availability
  or familiarity rather than for the product. The catalog itself stays
  advisory per CLAUDE.md §7 tier 5 (it never decides *what* a product
  should look like); what §5A makes non-optional is the *mechanism* —
  using it as the source of the actual family name, instead of naming
  one from memory.
- `references/knowledge/fonts/google-font-licenses.json` — resolved
  per-family license (OFL / Apache 2.0 / Ubuntu Font License) from
  `google/fonts`. Check it before a family ships; recorded in §5A.5's
  `design-dna.md` entry; see `48-asset-management`.
