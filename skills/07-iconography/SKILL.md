---
name: iconography
description: Use this skill whenever icons are being chosen, sized, paired with text, or used to signal state or action. Governs icon set consistency, sizing, stroke weight, and icons supporting text rather than replacing it ambiguously. Trigger on requests like "add an icon," "what icon should represent this," "icon-only button" — even if not explicitly named. Never mix icon sets.
---

# Skill 07 — Iconography

**Role modeled:** Visual Designer, icon systems specialist
**Consulted:** during component design whenever an icon is being added
**Depends on:** `02-design-tokens` (sizing scale), `05-color-system`
(icon color = text color rules)
**Feeds into:** `09-component-design`, `30-accessibility-specialist`

---

## 1. Purpose

Icons are compressed communication — useful when the meaning is
unambiguous at a glance, actively harmful when it isn't. This skill governs
choosing, sizing, and pairing icons so they consistently aid recognition
instead of becoming decorative guesswork.

---

## 2. Philosophy

**Icons are vocabulary, and vocabulary must be consistent.** A single icon
set, consistent stroke weight, and consistent corner treatment throughout
a product is what makes icons read as a coherent visual language rather
than a grab-bag of borrowed assets.

**Recognition, not decoration.** An icon earns its place only if it speeds
up recognition of what an element does. If a user has to stop and decode
the icon, it has failed at its one job — and a text label would have been
faster.

**Icons rarely stand alone safely.** Very few icons are universally
understood without a label (search, close, and a handful of others are the
exceptions that have become truly universal through repetition across the
entire industry). Everything else needs a label, at minimum on first use
or via accessible text.

---

## 3. Mental Models

**The Universal Icon Exception List.** A short, genuinely
cross-cultural, unambiguous set (search, close/X, menu/hamburger,
chevron/arrow for navigation, checkmark, plus) can reasonably ship
icon-only. Everything outside that list defaults to needing a label.

**Stroke Weight as Voice.** Thin strokes read as elegant/premium/light;
thick or filled icons read as bold/friendly/emphatic. Stroke weight should
be chosen once, matched to the emotional register, and never mixed within
one product.

**Optical Sizing, Not Literal Sizing.** Icons at the same nominal pixel
size as adjacent text often look smaller or larger than the text due to
differing visual density — icons frequently need to render 1–2px larger
than the text they sit beside to achieve equal optical weight.

---

## 4. Principles

1. **One icon set per product**, one stroke weight, one corner style — no
   mixing outlined and filled, no mixing sets from different libraries.
2. **Label unless it's on the universal exception list.**
3. **Icon color inherits from text color rules** (`color-system`) — icons
   are not a separate色 decision from the text they accompany.
4. **Size from a defined token scale**, not arbitrary per-instance sizing.
5. **An icon's meaning must be checkable** — if you can't confidently
   state what a user will think it means without context, it's the wrong
   icon or needs a label.

---

## 5. Rules

- Never mix icon libraries/styles within a single product.
- Never ship an icon-only interactive element without an accessible label
  (`aria-label` at minimum) even when a sighted user might infer meaning.
- Never invent a novel icon for a common action (settings, delete, edit)
  when a well-established convention exists — novelty here costs
  recognition speed for no benefit.
- Never use icon size as a hierarchy signal instead of the actual
  hierarchy tools (`04-typography`, `05-color-system`) — an oversized icon
  doesn't substitute for real visual weight decisions.
- Never rely on an icon's color alone to convey state — see
  `05-color-system` §5, same non-color-only rule applies here.

---

## 6. Decision Trees

### 6.1 "Does this icon need a label?"
```
Is it on the universal exception list (search, close, menu, chevron,
check, plus) AND used in a context where convention makes it obvious?
├─ Yes → Icon-only is acceptable, but still include an aria-label for
│        screen readers.
└─ No → Add a visible text label, or at minimum a tooltip plus
         aria-label.
```

### 6.2 "Which icon set/style fits the product?"
```
What's the emotional register (design-philosophy §3)?
├─ Premium / clinical / quiet → Thin-stroke, minimal, geometric set.
├─ Friendly / playful / accessible → Rounded, slightly thicker stroke,
│  possibly filled for key states.
└─ Technical / dense / expert-tool → Sharper, higher-precision line
   icons; prioritize clarity at small sizes over character.
```

---

## 7. Best Practices

- Standardize on one icon library (e.g., a single open-source set) for
  the whole product rather than sourcing icons ad hoc per feature.
- Define an icon size scale that maps to the type scale
  (`design-tokens` §5.2) so icon-to-text pairing is always optically
  balanced: `icon-sm` next to `text-sm`, `icon-md` next to `text-base`, etc.
- Audit periodically for mixed stroke weights or styles creeping in from
  copy-pasted components.
- When no existing icon clearly represents a concept, prefer a short text
  label over forcing an ambiguous icon.

---

## 8. Anti-patterns

- **Icon soup.** Icons pulled from three different libraries with
  different stroke weights and corner radii scattered through one product.
- **Icon-only ambiguity.** A row of unlabeled icon buttons (e.g., three
  similar-looking outline icons for "archive," "delete," "flag") that
  requires hovering each one to find the right action.
- **Decorative icons with no function.** An icon placed next to every
  single label "for visual interest" with no recognition or scanning
  benefit — pure noise per `design-philosophy` §8.
- **Emoji as an icon set.** Emoji standing in for icons, bullets or
  section markers. They render differently on every platform, cannot
  take the product's stroke or color, and are a `64` §4 Cluster 9
  member. Emoji that are part of the product's own content are not
  icons and are not covered by this rule.
- **The icon tile as illustration.** The same icon-in-a-tinted-square
  repeated once per feature card, standing in for imagery that was
  never sourced (`64` Cluster 9).
- **Icon size as fake hierarchy.** Making an icon huge to signal
  importance instead of using real hierarchy tools.

---

## 9. Checklists

- [ ] Single icon set/stroke weight used throughout
- [ ] Every icon-only control has an accessible label
- [ ] Icon size paired optically (not just numerically) with adjacent text
- [ ] No icon relied upon as the sole state signal
- [ ] Conventional icons used for conventional actions

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Consistency | Mixed sets/weights | Single coherent icon language |
| Recognizability | Icon-only, ambiguous, unlabeled | Labeled unless on universal exception list |
| Accessibility | Missing aria-labels | Every icon control accessibly labeled |
| Purposefulness | Decorative icons with no function | Every icon aids recognition or scanning |

---

## 11. References

- Nielsen Norman Group research on icon recognizability and the limits of
  icon-only interfaces.
- `30-accessibility-specialist` — the accessible-labeling requirements
  this skill must satisfy.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/icons/icon-usage.md` — 105 icons keyed on
  semantic role rather than visual style, with `Allowed Contexts` per
  entry. Consult it for the accessibility treatment a given usage
  requires; this skill still owns style, weight, grid, and whether the
  product uses an icon there at all. The specific Phosphor glyph names
  are disposable — the role taxonomy is what transfers. Advisory per
  CLAUDE.md §7 tier 5.

---

**Next in build order:** `08-visual-hierarchy`.
