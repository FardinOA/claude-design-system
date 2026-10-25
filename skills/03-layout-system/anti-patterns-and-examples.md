# 03-layout-system — §8 Anti-patterns, §9 Examples

## 8. Anti-patterns

- **The default template shape.** Centered hero → 3-up feature grid →
  centered testimonial carousel → centered pricing table → centered FAQ →
  footer. Every section symmetric, every section the same whitespace,
  regardless of what the content needs. This is the single most common
  failure mode this skill exists to prevent.
- **Uniform section spacing.** Every section separated by the exact same
  gap regardless of importance — flattens the argument, nothing reads as
  more or less significant.
- **Grid abandonment.** Elements placed "wherever looks good" with no
  underlying alignment system — reads as sloppy even if individual
  elements are well-designed.
- **Fake asymmetry.** Nudging something 8px off-center without an actual
  weight-balancing decision behind it — cosmetic, not structural.
- **Density mismatch.** A dashboard with landing-page-level whitespace
  (wastes screen real estate expert users need) or a landing page with
  dashboard-level density (overwhelms first-time visitors).
- **Layout before content.** Building the section grid and then trying to
  force content into it, instead of letting the content's actual argument
  order determine the structure.

---

## 9. Examples

**Generic layout (template default):**
> Centered headline. Centered subhead. Centered CTA. Below: 3-column grid
> of equally-sized, equally-spaced feature cards, each with a centered
> icon, centered title, centered body text. No element has more weight
> than any other. The page has no opinion about what matters most.

**Deliberate layout (same content, layout system applied):**
> Headline occupies the left ⅗ of the hero, left-aligned, at
> `text-6xl` — the single heaviest element on the page (Decision Tree
> 6.2: register is confident/direct, asymmetric chosen). CTA sits directly
> under it in high-contrast brand color, isolated by extra whitespace
> (`spacing-8` above, nothing competing beside it) to raise its visual
> weight beyond its size (Mental Model: Visual Weight). Supporting product
> visual placed in the right ⅖, larger in raw area than the headline block
> but lower contrast/more detail-dense, so it reads as *supporting*
> rather than *competing* (Mental Model: Asymmetric Balance). Feature
% section below breaks from a 3-equal-column grid: the single most
> differentiating feature gets a full-width row with more whitespace
> (`spacing-24` above/below) and a supporting screenshot; the other two
> features share a tighter 2-column row beneath (Decision Tree 6.1 —
> section weight matches argument importance, not template convention).

---
