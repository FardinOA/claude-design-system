---
name: asset-management
description: Use this skill when establishing or reviewing how a project's images, icons, fonts, and other assets are organized — naming conventions, a responsive image pipeline, design-to-code handoff, and licensing tracking. Trigger on requests like "organize our assets," "set up image optimization," "what's our asset naming convention," "is this stock image licensed" — even if the user doesn't name this skill directly. An asset without a naming convention is a liability — it can't be found, can't be deduplicated, and quietly accumulates duplicates.
---

# Skill 48 — Asset Management

**Role modeled:** Asset/Design-Ops Specialist
**Consulted:** when establishing a project's asset organization, or
reviewing whether assets are systematically managed vs. accumulated ad
hoc
**Depends on:** `02-design-tokens` (the primitive/semantic discipline
this skill extends to files), `07-iconography`, `45-art-director`
(imagery sourcing), `29-performance-engineer` (the optimization
techniques this skill organizes into a system)
**Feeds into:** `24-staff-frontend-engineer` (asset placement within
the feature-folder convention), `29-performance-engineer`

---

## 1. Purpose

Individual asset optimization techniques — compress this image, pick
this icon library — already exist scattered across other skills. This
skill owns the *system*: naming conventions, organization, a responsive
image pipeline, design-tool-to-code handoff, and licensing tracking —
so assets don't accumulate ad hoc the same way `02-design-tokens`
exists to stop raw values from accumulating ad hoc.

---

## 2. Philosophy

**An asset without a naming convention is a liability.** An
inconsistently-named file can't reliably be found, can't be
deduplicated, and silently accumulates near-duplicates — `image1.png`,
`image1-final.png`, `image1-final-v2.png` — the exact failure mode
`02-design-tokens` describes for uncontrolled raw values, applied to
files.

**Optimization is a pipeline, not a one-time manual step.** An image
compressed once by hand and never touched again is fine until the next
asset is added without the same care. A pipeline that optimizes
automatically on every addition doesn't depend on anyone remembering.

**Licensing is a real liability, not paperwork.** Stock imagery, fonts,
or icon sets used without verifying and recording license terms are a
legal and business risk the first time anyone asks "are we actually
allowed to use this" and nobody can answer.

---

## 3. Mental Models

**Asset as Token.** The same primitive → semantic pattern
`02-design-tokens` §5.1 uses for color/spacing applies to assets: a raw
file is a primitive; a named, purposeful reference (`hero-image`,
`empty-state-illustration`) is semantic. Code should reference the
semantic slot, not a raw filename directly — the same discipline as
never referencing `gray-500` directly in component code.

**The Responsive Image Set.** One logical image is actually multiple
files — different resolutions and formats for different contexts,
generated systematically from a source, not manually exported once at
a single size and reused everywhere regardless of context.

**Source of Truth vs. Optimized Output.** Keep an original, unoptimized
source asset separate from its build-optimized output. Never hand-edit
the optimized version directly — if the pipeline can't regenerate it
from source, the source has effectively been lost.

---

## 4. Principles

1. **Assets follow a documented naming convention**, not ad hoc
   per-upload names.
2. **Optimization is pipeline-automated**, not a manual per-asset step.
3. **Code references semantic asset names/slots**, not raw filenames
   directly — mirrors `02-design-tokens`'s primitive/semantic split.
4. **Licensing and rights are tracked** for every non-original asset.
5. **Source-of-truth and optimized-output are kept separate**, so
   regeneration from source is always possible.

---

## 5. Rules

- Never commit an unoptimized, full-resolution image directly to the
  pipeline's output path.
- Never use a stock asset (photo, font, icon) without recording its
  license and attribution requirement.
- Never let two differently-named files be the same logical asset —
  name and organize to prevent silent duplication.
- Never reference a raw asset filename directly in component code when
  a semantic naming convention exists for that asset type.
- Never let a placeholder ship unlabeled. The convention is a
  `data-placeholder="<Imagery Sources role>"` attribute on the element
  (a `PLACEHOLDER:` comment in CSS), which `validators/asset-sufficiency.sh`
  and `67-markup-defect-sweep` §5.7 both grep for. A placeholder-service
  URL (picsum, random Unsplash, placehold.co and kin) is a placeholder
  whether or not it is labeled — it is never a `[supplied]` source in
  `design-dna.md`'s Imagery Sources table. This skill owns resolving
  that table: a `[generate]` row names a method and an owner, a
  `[supplied]` row names a file that is on disk now, and a `[none]` row
  is not an asset task at all — it goes back to `63-design-territories`.

---

## 6. Decision Trees

### 6.1 "Does this asset need a naming-convention entry, or is it a one-off?"
```
Will this asset, or its type, recur across the product (more hero
images, more empty-state illustrations)?
├─ Yes → Name and organize it per the documented convention.
└─ Genuinely one-off → Still needs a clear, specific name — just not
   necessarily its own documented category.
```

### 6.2 "Is this asset properly licensed?"
```
Was this created originally for this product, or sourced externally
(stock photography, a free icon set, a downloaded font)?
├─ Original → No licensing concern.
└─ Sourced externally → Verify and record the license terms (usage
   scope, attribution requirement, expiration if any) before shipping
   it to production.
```

---

## 7. Best Practices

- Define an asset naming convention early — e.g.
  `<context>-<purpose>-<variant>.<ext>` — before assets start
  accumulating without one.
- Automate responsive image generation (multiple sizes/formats) as part
  of the build, using the framework's built-in image pipeline where
  available (ties to `29-performance-engineer`'s optimization rules).
- Maintain a simple asset manifest or README noting the license for
  every non-original asset, so the answer to "can we use this" is
  always findable.
- Periodically audit for duplicate or orphaned assets — the same
  drift-audit discipline `02-design-tokens` §8 applies to raw-value
  leaks, applied here to files.

---

## 8. Anti-patterns

- **Ad hoc filenames.** `image1.png`, `final_v2_USE_THIS.jpg` — names
  that convey nothing about content, purpose, or whether they're
  current.
- **Manually optimized images that drift from source.** An optimized
  file hand-edited directly, with no original to regenerate it from.
- **Unlicensed stock imagery in production.** A sourced asset with no
  recorded license, discovered only when someone asks whether it's
  actually usable.
- **Raw-filename references scattered through code**, instead of a
  semantic asset layer components actually reference.
- **Duplicate accumulation.** The same logical image re-uploaded
  multiple times under different names because nothing prevented it.
- **Placeholder as final.** A random-image URL or an empty sized box
  that shipped because nothing in the markup distinguished it from a
  sourced asset — the defect `validators/asset-sufficiency.sh` exists to
  surface, and the one that most often separates a build from the
  art-directed work it was measured against.

---

## 9. Checklists

- [ ] Naming convention documented and followed
- [ ] Responsive image generation automated, not manual
- [ ] Licensing recorded for every non-original asset
- [ ] Code references semantic asset names, not raw filenames directly
- [ ] Periodic audit run for duplicate/orphaned assets
- [ ] Every stand-in labeled `data-placeholder="<role>"`; every Imagery
      Sources row in `design-dna.md` resolved before ship

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Naming discipline | Ad hoc, inconsistent filenames | Documented convention followed consistently |
| Pipeline automation | Manual optimization, easy to skip | Automated as part of the build |
| Licensing | Untracked, unverifiable | Recorded for every sourced asset |
| Code reference discipline | Raw filenames scattered through code | Semantic asset layer referenced consistently |
| Duplication | Unchecked, accumulating | Periodically audited, low/none found |

---

## 11. References

- `02-design-tokens` §5.1 — the primitive/semantic pattern this skill
  extends from values to files.
- `07-iconography`, `45-art-director` — icon system and imagery
  sourcing, upstream of this skill's organizational system.
- `29-performance-engineer` — the individual optimization techniques
  (formats, compression, lazy loading) this skill turns into a pipeline.
- `24-staff-frontend-engineer` — where organized assets live within the
  Feature Folder convention.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/fonts/google-font-licenses.json` — resolved
  licenses for 1934 Google Fonts families, derived from the `google/fonts`
  `METADATA.pb` at a pinned revision. This is the lookup that answers
  this skill's licensing requirement for any Google-hosted family:
  resolve the family here before it ships, and record the result
  alongside the asset. Self-hosting a family does not change its
  license terms.
- `references/knowledge/fonts/google-fonts.csv` — the family metadata
  (subsets, variable axes, styles) that determines what actually needs
  to be downloaded and subset in the pipeline.

---

**Engineering-phase skill.**
