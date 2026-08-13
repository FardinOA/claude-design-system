---
name: immersive-visual-qa
description: Use this skill to verify a built immersive experience (57-immersive-experience Level 2+) actually works — never judge immersive work from source code alone. Extends /aesthetic-gate §22's Browser & Interaction Verification with the specific evidence immersive surfaces need: a viewport matrix, scroll-state testing, interaction-state testing, motion review, and an explicit multi-dimension experience score that can't be compensated by a high aesthetic score. Requires actual browser inspection whenever tooling is available. Trigger before any Level 2+ immersive surface is signed off, as part of or alongside /aesthetic-gate.
---

# Skill 62 — Immersive Visual QA

This `SKILL.md` holds the verification requirements and scoring
model. Seven satellite files hold the per-topic depth:

| File | Covers |
|---|---|
| `screenshot-testing.md` | Capturing evidence at key scroll/interaction states, not just page load |
| `viewport-matrix.md` | The specific viewport/device set every immersive surface gets tested against |
| `scroll-state-testing.md` | Verifying `22-scroll-storytelling`'s beats actually render as planned, at real scroll speed |
| `interaction-testing.md` | Walking every `interaction-choreography.md` sequence manually, not inferring it from code |
| `visual-regression.md` | Catching unintended visual drift across changes to shared tokens/components |
| `motion-review.md` | Reviewing motion quality against `50-motion-craft`/`53-apple-fluid-motion` values, rendered, not read |
| `experience-score.md` | The multi-dimension scoring model and its non-negotiable floor rules |

**Role modeled:** QA engineer specializing in motion- and
interaction-heavy verification
**Consulted:** as part of `/aesthetic-gate`'s browser verification
step, for any Level 2+ surface per `57-immersive-experience`
**Depends on:** `/aesthetic-gate` §22 (Browser & Interaction
Verification — this skill is the immersive-specific extension of it,
not a replacement), `59-immersive-performance` and
`60-immersive-accessibility` (whose requirements this skill verifies
were actually met)
**Feeds into:** `/aesthetic-gate`'s reconciliation step, `33-awwwards-
judge` (Narrative Craft and Spatiality dimensions depend on this
skill's evidence existing first)

---

## 1. Purpose

`/aesthetic-gate` §22 already requires actual browser verification —
scroll, click, hover, keyboard-navigate, resize, trigger animations —
for any surface. Immersive experiences need a specific extension of
that: a defined viewport matrix, scroll-state-by-state verification
against the planned Storyboard, and a scoring model where a high
aesthetic score can never compensate for a critical usability,
accessibility, or performance failure. This skill is that extension,
not a parallel or competing verification process.

---

## 2. Philosophy

**Do not judge immersive experiences from source code alone.** This is
the single organizing rule. Code review can confirm an animation
*exists*; it cannot confirm it *feels right*, that a scroll sequence
*paces correctly*, or that a fallback *actually degrades gracefully*.
Every one of those requires rendering and observing the real thing.

**A beautiful score never buys back a critical failure.** Per
`experience-score.md` — narrative, art direction, and originality
scores are real and matter, but they operate on top of a floor of
usability, accessibility, and performance that a high score elsewhere
cannot lower.

---

## 3. Mental Models

**Evidence, Not Inference.** Every claim in this skill's report is
backed by an actual observation (a screenshot, a manual walkthrough
note, a measured metric) — the same Measured/Observed/Potential-risk
discipline `38-performance-audit` already requires, applied to visual
and interaction claims specifically.

**The Floor-and-Ceiling Score.** `experience-score.md`'s model:
usability, accessibility, and performance are floor requirements (a
failure here caps the overall verdict regardless of other scores);
narrative, art direction, composition, motion, interaction, spatiality,
originality, and business alignment are the ceiling scores that
differentiate a passing experience from an exceptional one.

---

## 4. Principles

1. **Never judge from source code alone** — every verification claim
   requires actual rendering and observation.
2. **Test the specific viewport matrix** (`viewport-matrix.md`), not
   just one desktop resolution.
3. **Verify scroll-driven beats against the planned Storyboard**, not
   just that scrolling doesn't visibly break.
4. **A usability, accessibility, or performance failure caps the
   score** regardless of how strong the aesthetic dimensions are.
5. **This skill extends `/aesthetic-gate` §22 — it doesn't replace
   it.** Standard browser verification still runs; this skill adds
   the immersive-specific layer on top.

---

## 5. Rules

- Never sign off an immersive surface based on a single desktop
  screenshot at page load.
- Never accept "the code looks right" as verification for a
  scroll-driven, interaction-heavy, or WebGL surface.
- Never let a Narrative Craft or Spatiality score
  (`33-awwwards-judge`) get evaluated before this skill's floor checks
  (usability, accessibility, performance) have passed.
- Never skip testing the reduced-motion and low-end-device tiers —
  they're part of what ships, not optional verification scope.

---

## 6. Decision Trees

### 6.1 "Does this surface need this skill on top of standard /aesthetic-gate §22?"
```
Is this a 57-immersive-experience Level 2+ surface (cinematic
composition, scroll-driven narrative, spatial/3D content)?
├─ No → /aesthetic-gate §22's standard browser verification is
│  sufficient.
└─ Yes → this skill's full checklist applies in addition.
```

---

## 7. Best Practices

- Capture evidence (screenshots, recorded walkthrough notes) at every
  major Experience Map state
  (`57-immersive-experience`'s `experience-architecture.md`), not just
  the hero.
- Test at realistic scroll speed, not an artificially slow "let me
  carefully observe each frame" pace that wouldn't match how a real
  visitor scrolls.
- Re-run this skill's checklist after any fix, the same
  fix-then-reverify discipline `/aesthetic-gate` requires generally.

---

## 8. Anti-patterns

- **Code-only sign-off.** "The Storyboard is implemented per the plan"
  asserted without ever rendering and scrolling through it.
- **Desktop-only verification.** Testing only one viewport when the
  experience ships across a matrix (`viewport-matrix.md`).
- **Aesthetic override.** A stunning art-direction score used to wave
  through an unresolved accessibility or performance floor failure.
- **Ideal-conditions-only testing.** Verified only at fast connection
  speed, high-end hardware, default motion settings — never the
  reduced-motion, low-end, or slow-connection paths.

---

## 9. Examples

**Fails:** A scroll-driven product page signed off because "the
Storyboard document looks complete and the code implements each beat"
— no one actually scrolled through the built page.

**Passes:** Same page, verified by actually scrolling through at
realistic speed on desktop and mobile viewports, screenshotted at each
Experience Map state, reduced-motion path walked separately, before
sign-off.

---

## 10. Checklists

- [ ] Full viewport matrix tested (`viewport-matrix.md`), not just one
      desktop size
- [ ] Every scroll-driven beat verified rendered as planned, at
      realistic scroll speed (`scroll-state-testing.md`)
- [ ] Every interaction choreography sequence walked manually
      (`interaction-testing.md`)
- [ ] Reduced-motion and low-end-device tiers verified, not just the
      primary experience
- [ ] Motion quality reviewed rendered, against `50-motion-craft`/
      `53-apple-fluid-motion` values (`motion-review.md`)
- [ ] Experience score computed with floor rules applied
      (`experience-score.md`) — no aesthetic score compensating for a
      floor failure

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Evidence quality | Claims asserted from source reading | Every claim backed by an actual observation |
| Viewport coverage | Desktop-only | Full matrix tested and evidenced |
| Floor discipline | Aesthetic score used to offset a floor failure | Floor failures cap the verdict regardless of other scores |
| Degraded-tier coverage | Only the primary experience verified | Reduced-motion/low-end tiers independently verified |

---

## 12. References

- `/aesthetic-gate` §22 — the general browser-verification requirement
  this skill extends for immersive surfaces specifically.
- `57-immersive-experience`'s `experience-architecture.md` — the
  Experience Map states this skill's evidence-capture is organized
  around.
- `59-immersive-performance`, `60-immersive-accessibility` — the
  requirements this skill's checklist verifies were actually met, not
  just designed.
- `33-awwwards-judge`, `40-apple-judge` — the subjective review layers
  this skill's evidence feeds, per §50-51's integration.
- `38-performance-audit` — the Measured/Observed/Potential-risk
  evidence discipline this skill applies to visual/interaction claims.
