# Immersive Experience Spec Template

Fill this out for any `57-immersive-experience` Level 2+ project,
after `templates/business-context-template.md` and
`templates/product-spec-template.md` are complete — this is the
Level-2+-specific extension of the product spec, not a replacement for
it. Where a field below duplicates something the product spec already
captures (Business Objective, Audience, Primary Action), link back to
that document's section rather than re-typing it, per
`product-spec-template.md`'s own "recap, don't re-derive" rule.

This becomes the contract `45-art-director`, `57-immersive-experience`'s
other satellite files, `22-scroll-storytelling`, and (where warranted)
`58-webgl-3d` implement against.

---

## 1. Business Objective

<!-- Link to business-context.md §1/product-spec.md §1, don't re-type. -->

## 2. Audience

<!-- Link to product-spec.md's frozen inputs / business-context.md §4. -->

## 3. Primary Action

<!-- Link to product-spec.md / 41-product-strategist's CTA decision. -->

## 4. Experience Level

Per `57-immersive-experience` §3 and Decision Tree §6.1. State the
level and the one-sentence business reason it was selected — not just
the number.

| Level | Selected? | Reason |
|---|---|---|
| 0 — Conventional UI | | |
| 1 — Enhanced motion | | |
| 2 — Cinematic marketing | | |
| 3 — Scroll-driven storytelling | | |
| 4 — Interactive spatial experience | | |
| 5 — Full WebGL/3D experience | | |

## 5. Narrative

<!-- The Experience Map (57-immersive-experience's
experience-architecture.md) goes here, or is linked if kept as a
separate working document. One row per major section: business_goal,
user_goal, emotional_state, interaction, visual_state, transition,
exit_condition. -->

## 6. Emotional Arc

<!-- Per narrative-reveal.md's arc (Unknown -> Curiosity -> Discovery ->
Understanding -> Desire -> Confidence -> Action), if this experience
is narrative-driven. N/A for Level 0-1. -->

## 7. Visual Direction

<!-- Links to 45-art-director's Mood Board / Imagery Decision Stack /
Depth & Materiality outputs. -->

## 8. Interaction Model

<!-- Which interactions exist, and their interaction-choreography.md
sequences (Trigger -> Anticipation -> Action -> Response ->
Transformation -> Settle) for anything beyond a simple hover/focus. -->

## 9. Motion Model

<!-- Links to 22-scroll-storytelling's Scroll Storyboard (if Level 3+)
and 50-motion-craft's value choices. -->

## 10. Spatial Model

<!-- Per spatial-composition.md: 2D / layered / true z-axis, and which
implementation technology (CSS/SVG/Canvas/WebGL) per
58-webgl-3d §6.1, if Level 4+. -->

## 11. Technology Selection

| Need | Technology | Reason |
|---|---|---|
| | | |

<!-- Per spatial-composition.md's technology table — never chosen
because it's fashionable or impressive; state the reason. -->

## 12. Performance Budget

<!-- Links to 59-immersive-performance's performance-budget.md.
State numeric targets, not "should feel fast." -->

## 13. Accessibility Strategy

<!-- Links to 60-immersive-accessibility's checklist. State the
reduced-motion, keyboard, and screen-reader approach specifically for
this experience's actual techniques, not a generic statement. -->

## 14. Responsive Strategy

<!-- Per 62-immersive-visual-qa's viewport-matrix.md — how desktop/
tablet/mobile each get their own designed tier, per
graceful-degradation.md. -->

## 15. Localization Strategy

<!-- N/A if single-locale (state that explicitly, per
business-context.md §2). Otherwise links to
61-localization-stress-test. -->

## 16. Fallback Strategy

<!-- Per graceful-degradation.md's tier list and, if Level 5,
58-webgl-3d's fallback-strategy.md specifically. -->

## 17. Verification Plan

<!-- Per 62-immersive-visual-qa: which viewports, which scroll states,
which interaction sequences get walked before sign-off, and how
/aesthetic-gate (or commands/immersive-gate.md) is run. -->

## 18. Success Metrics

<!-- Link to business-context.md §1 / business/success-metrics.md.
State the primary metric this specific experience is meant to move. -->

---

**Once filled out**, this is the contract `commands/immersive-site.md`
and `commands/immersive-gate.md` implement and verify against — a
downstream skill that discovers a contradiction with this document
raises `SPEC CONFLICT` per `product-spec-template.md` §5, the same
discipline that governs the underlying product spec.
