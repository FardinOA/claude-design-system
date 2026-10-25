# 49-reimagine — §9 Examples

## 9. Examples

**Weak (reskin, not reimagine):**
> We're modernizing the site — new color palette, new font, refreshed
> icons.

**Strong (actual reimagine, diagnosis-driven):**
> `design-review` flagged the pricing table as a generic three-card
> template with an unearned "Most Popular" badge (`landing-page-design`
> §3's Pricing Anatomy anti-pattern); `performance-audit` flagged the
> hero's unoptimized background video costing 2.1s of LCP;
> `accessibility-specialist` flagged the nav's icon-only mobile menu
> with no accessible label. Triage: pricing table → Rebuild (purpose
> holds, execution doesn't); hero video → Rebuild as a compositor-only
> animated background per `art-director`'s Background Decision Stack;
> nav → Rebuild with a labeled control; the actual product-description
> copy block below the fold → Keep, it tested well and isn't part of
> the diagnosis's findings. URL structure unchanged; redirects mapped
> for the two pages whose slugs are changing.

**Cross-lens findings, kept separate (different fixes):**
```
Hero → generic visual structure → High → design-review anti-pattern → Design agent
Hero → 1.8MB unoptimized background asset → High → performance budget violation → Performance agent
```
Both findings target the hero, but they require different fixes (a
structural/visual rebuild vs. an asset-optimization fix) — kept as two
entries, not merged into one inflated-severity finding.

**Cross-lens findings, combined (same underlying problem):**
```
Hero → generic structure + oversized asset → High → design + performance → Design Agent + Performance Agent
```
Used only when both lenses are pointing at the same root cause, not
just the same surface.
