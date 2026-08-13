# Immersive Gate

The pre-release sign-off for any `57-immersive-experience` Level 2+
surface. This command is the immersive-specific *front matter* around
`/aesthetic-gate`'s existing closed loop — it does not reimplement
browser verification, parallel review, or reconciliation, since
`/aesthetic-gate` already owns all of that at full depth (31 sections,
including §22 Browser & Interaction Verification, §24 Award-Caliber
Review, §27 Multi-Judge Reconciliation). This command adds what's
specific to immersive work: business/experience-level verification
before the gate runs, and the immersive-specific evidence
`62-immersive-visual-qa` requires layered into `/aesthetic-gate`'s
existing sections rather than run as a second, parallel gate.

Run this instead of `/aesthetic-gate` directly whenever the surface is
Level 2+ per `57-immersive-experience` §3. For Level 0-1 surfaces,
`/aesthetic-gate` alone is correct — this command would add nothing.

---

## The sequence

```text
1. INSPECT BUSINESS OBJECTIVE
2. INSPECT EXPERIENCE MAP
3. INSPECT IMPLEMENTATION
4. RUN DETERMINISTIC CHECKS
5. BROWSER VERIFY            ─┐
6. TEST VIEWPORT MATRIX       │
7. TEST INTERACTION STATES    │  = /aesthetic-gate §22, extended by
8. TEST REDUCED MOTION        │    62-immersive-visual-qa's checklist
9. TEST MOBILE                │
10. RUN ACCESSIBILITY REVIEW  │  = /aesthetic-gate §15, extended by
                              ─┘    60-immersive-accessibility
11. RUN PERFORMANCE REVIEW   ─┐  = /aesthetic-gate §18, extended by
                              ─┘    59-immersive-performance
12. RUN AWWWARDS REVIEW      ─┐  = /aesthetic-gate §24, using
13. RUN APPLE REVIEW (where     33-awwwards-judge's Spatiality row
    appropriate)              ─┘    and 40-apple-judge where applicable
14. RECONCILE FINDINGS        = /aesthetic-gate §27, against
                                 CLAUDE.md §3's priority hierarchy
15. FIX                       = /aesthetic-gate's fix step
16. VERIFY AGAIN               = /aesthetic-gate's re-verification loop
17. PRODUCE FINAL SCORE        = 62-immersive-visual-qa's
                                  experience-score.md, floor-and-
                                  ceiling model
```

No final sign-off until critical (floor-dimension) failures are
resolved — per `62-immersive-visual-qa`'s `experience-score.md`, a
floor failure (Usability, Accessibility, Performance) caps the
verdict regardless of ceiling-dimension scores.

---

## 1 — Inspect Business Objective

Read `business-context.md` / `product-spec.md` and, if this surface
has one, `templates/immersive-experience-spec.md`. Confirm a stated
business reason exists for this experience's Immersion Level — if it
doesn't, that's a `SPEC CONFLICT` (per `product-spec-template.md`
§5), not something this gate proceeds past silently.

## 2 — Inspect Experience Map

Confirm `57-immersive-experience`'s `experience-architecture.md`
Experience Map was completed before implementation, not reconstructed
afterward — the same discipline `/aesthetic-gate` §23 already requires
of the Scroll Storyboard for scroll-driven surfaces, applied to the
whole-experience map.

## 3 — Inspect Implementation

Confirm the built surface actually matches the Experience Map and
(if applicable) the Scroll Storyboard and immersive-experience-spec —
not "close enough," a real match per section.

## 4 — Run Deterministic Checks

`validators/token-scan.sh` (design tokens), and any project-level
automated accessibility/performance tooling available — the same
deterministic-first discipline `/aesthetic-gate` §0 already applies,
run before the more expensive manual verification steps below.

## 5-10 — Browser Verify, Viewport Matrix, Interaction States, Reduced Motion, Mobile, Accessibility

Run `/aesthetic-gate` §22 (Browser & Interaction Verification) and §15
(Accessibility), extended with:

- `62-immersive-visual-qa`'s `viewport-matrix.md` — the full matrix,
  not just desktop.
- `62-immersive-visual-qa`'s `scroll-state-testing.md` and
  `interaction-testing.md` — every beat and interaction sequence
  walked manually.
- `60-immersive-accessibility`'s full checklist — keyboard, screen
  reader, reduced-motion (verified as its own designed tier per
  `reduced-motion.md`), motion safety, contrast under active effects.

## 11 — Run Performance Review

Run `/aesthetic-gate` §18, extended with `59-immersive-performance`'s
checklist — numeric budgets stated and measured on real mid-tier
hardware, adaptive quality tiers verified, mobile-specific constraints
checked.

## 12-13 — Awwwards / Apple Review

Run `/aesthetic-gate` §24 as normal — `33-awwwards-judge` now includes
the Spatiality dimension (`N/A` on non-3D surfaces), and its Narrative
Craft dimension covers camera-driven sequences as well as scroll
sequences. `40-apple-judge` runs where the surface has a
product/UI component, per `/aesthetic-gate` §24's existing scope rule.

## 14-16 — Reconcile, Fix, Verify Again

Run `/aesthetic-gate` §27-§29 exactly as specified — no separate
reconciliation process for immersive findings; they're collected into
the same one table, checked against the same priority hierarchy.

## 17 — Produce Final Score

Compute `62-immersive-visual-qa`'s `experience-score.md` — floor
dimensions (Usability, Accessibility, Performance) reported separately
from ceiling dimensions (Narrative, Art Direction, Composition,
Motion, Interaction, Spatiality, Originality, Business Alignment).
Report alongside `/aesthetic-gate`'s own score table and Release
Status, not as a competing verdict.

---

## Rule

This command never substitutes for `/aesthetic-gate` — it always ends
by running it (or confirms it has already run in full for this
surface) and reports that gate's actual `RELEASED`/`BLOCKED` verdict.
A surface is not signed off by this command alone.
