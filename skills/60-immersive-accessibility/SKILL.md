---
name: immersive-accessibility
description: Use this skill whenever immersive interaction (57-immersive-experience Level 2+) introduces accessibility problems standard WCAG guidance doesn't specifically anticipate — scroll-hijacking, custom cursors, spatial/3D navigation, WebGL content, or motion-heavy sequences. Does not duplicate 30-accessibility-specialist's WCAG AA baseline; integrates with it and addresses only what immersive interaction specifically adds risk to. Trigger whenever Level 2+ immersive work is being built or reviewed, especially anything involving scroll-driven sequences, custom navigation, or WebGL/3D.
---

# Skill 60 — Immersive Accessibility

This `SKILL.md` scopes what's specific to immersive interaction.
Seven satellite files hold the per-topic depth:

| File | Covers |
|---|---|
| `reduced-motion.md` | Designing an intentional reduced-motion alternative, not a disable switch |
| `keyboard-navigation.md` | Tab/Shift+Tab/Enter/Space/Escape/arrow-key access to every immersive interaction, no keyboard traps |
| `screen-readers.md` | Making scroll-driven and spatial content legible to a screen reader, independent of visual sequencing |
| `focus-management.md` | Focus order and visibility through pinned scenes, transitions, and custom navigation |
| `contrast.md` | Contrast requirements under motion, blur, and depth-of-field effects specifically |
| `motion-safety.md` | Vestibular-disorder-safe motion design (parallax, zoom, rotation limits) |
| `alternative-experience.md` | The full non-immersive equivalent path required for every immersive surface |

**Role modeled:** Accessibility specialist focused on the specific
risks immersive/motion-heavy interaction introduces
**Consulted:** alongside `57-immersive-experience` from Level 2
upward, mandatory once scroll-hijacking, custom cursors, spatial
navigation, or `58-webgl-3d` content is in scope
**Depends on:** `30-accessibility-specialist` (the WCAG AA baseline
this skill doesn't re-derive), `57-immersive-experience`'s
`graceful-degradation.md` and `immersive-navigation.md`
**Feeds into:** `62-immersive-visual-qa` (verifies these requirements
against the shipped surface), `/aesthetic-gate` §15 (Accessibility)

---

## 1. Purpose

`30-accessibility-specialist` already owns WCAG AA compliance
generally — keyboard navigation, ARIA, contrast, semantic HTML,
reduced motion, screen readers. Immersive interaction introduces
specific new risk surfaces that skill wasn't written with primary
focus on: scroll-hijacked navigation, custom cursors, spatial/3D
content with no inherent DOM reading order, and vestibular-safety
concerns from parallax/rotation/zoom. This skill is where those
specific problems get addressed, without re-deriving WCAG basics
already covered elsewhere.

---

## 2. Philosophy

**Accessibility is part of the experience, not a post-processing
step.** Per the parent skill's Hard Rules — the same principle
`30-accessibility-specialist` already states generally, restated here
because immersive work is exactly where it's most tempting to treat
accessibility as something to retrofit once the "real" experience is
built.

**An accessible alternative is not a lesser experience.** A
reduced-motion or keyboard-only path that still communicates the same
content and lets the visitor take the same actions is a complete
success, not a fallback apology.

---

## 3. Mental Models

**The Specific-Risk Model.** This skill exists only where immersive
interaction adds risk beyond the WCAG baseline — don't re-litigate
contrast ratios or semantic HTML generally; `30-accessibility-
specialist` already owns those. Focus on what's genuinely different
here: motion safety, spatial navigation, scroll-hijack escape routes,
WebGL content legibility.

**Never Trapped.** The single organizing principle across every
satellite file — a visitor must always be able to navigate away,
skip ahead, operate via keyboard, and understand where they are,
regardless of how novel the interaction model is.

---

## 4. Principles

1. **Immersive interaction is checked against WCAG AA the same as any
   other interaction** — novelty doesn't exempt it.
2. **Reduced motion is a designed alternative** (see
   `reduced-motion.md`), never a blanket animation-disable.
3. **No keyboard trap, ever** — every immersive interaction has a
   keyboard equivalent and an escape route.
4. **Spatial/3D content has a non-spatial equivalent** for screen
   readers — see `screen-readers.md` and `alternative-experience.md`.
5. **Vestibular safety is checked explicitly** for any
   parallax/rotation/zoom-heavy sequence — see `motion-safety.md`.

---

## 5. Rules

- Never ship a scroll-hijacked or pinned sequence without a
  keyboard-operable escape route.
- Never let a custom cursor be the only way to discover an
  interactive element — always pair with a static, non-cursor-
  dependent affordance.
- Never build spatial/3D navigation with no DOM-based equivalent a
  screen reader can traverse.
- Never disable all motion for `prefers-reduced-motion` without
  designing what replaces it (`reduced-motion.md`).
- Never ship parallax, continuous rotation, or aggressive zoom without
  checking it against vestibular-safety guidance (`motion-safety.md`).

---

## 6. Decision Trees

### 6.1 "Does this immersive technique need this skill's review, beyond the standard accessibility pass?"
```
Does it involve scroll-hijacking, a custom cursor, spatial/3D
navigation, WebGL content, or motion beyond standard
transitions/microinteractions?
├─ No → 30-accessibility-specialist's standard review is sufficient.
└─ Yes → this skill's relevant satellite file(s) apply in addition.
```

---

## 7. Best Practices

- Design the reduced-motion and keyboard-only paths alongside the
  primary experience, not after it — the same discipline
  `57-immersive-experience`'s `graceful-degradation.md` requires of
  every tier.
- Test with an actual screen reader on spatial/scroll-driven content,
  not just automated tooling — automated checks catch missing ARIA
  labels; they don't catch a traversal order that makes no sense for
  content sequenced by scroll position.
- Involve real vestibular-safety guidance (e.g. WCAG's Animation from
  Interactions and Three Flashes criteria) rather than an intuitive
  guess at what's "probably fine."

---

## 8. Anti-patterns

- **Motion disabled, nothing designed to replace it.** `@media
  (prefers-reduced-motion)` sets `animation: none` globally with no
  alternative state-communication design.
- **Cursor-dependent navigation.** An interactive element discoverable
  only via a custom cursor's hover state, with no keyboard or
  static-affordance equivalent.
- **Spatial content with no DOM equivalent.** A 3D product configurator
  with configuration state that's only readable by sighted users
  watching the scene change.
- **Scroll-hijack with no escape.** A pinned/hijacked sequence with no
  visible skip control and no keyboard escape.

---

## 9. Examples

**Fails:** A pinned product-reveal sequence, mouse-wheel-scroll-driven
only, no keyboard equivalent, no skip link — a keyboard-only user
cannot progress past it or leave it.

**Passes:** Same sequence, also advances via arrow keys/Space when
focused, with a visible "Skip intro" control reachable by Tab as the
first focusable element.

---

## 10. Checklists

- [ ] Every immersive interaction has a keyboard equivalent
- [ ] No keyboard trap — Tab/Shift+Tab/Escape always progress or exit
- [ ] Reduced-motion path is a designed alternative, verified, not a
      blanket disable
- [ ] Spatial/3D content has a DOM-traversable, screen-reader-legible
      equivalent
- [ ] Vestibular-safety checked for parallax/rotation/zoom sequences
- [ ] Contrast verified under any active blur/depth-of-field/motion
      effect, not just the static design

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Keyboard access | Trap or missing equivalent for an immersive interaction | Full keyboard parity, no traps |
| Reduced motion | Blanket disable, nothing replaces it | Designed alternative, verified |
| Screen reader | Spatial content has no non-visual equivalent | DOM/ARIA equivalent, tested with a real screen reader |
| Motion safety | No vestibular-safety check performed | Parallax/rotation/zoom checked against a stated standard |

---

## 12. References

- `30-accessibility-specialist` — the WCAG AA baseline this skill
  extends rather than duplicates.
- `57-immersive-experience`'s `graceful-degradation.md` and
  `immersive-navigation.md` — the tier and escape-route models this
  skill's requirements attach to.
- `58-webgl-3d`'s `interaction.md` — the 3D-interaction keyboard
  equivalent requirement this skill enforces generally.
- WCAG 2.2 — Animation from Interactions (2.3.3), Three Flashes
  (2.3.1) — the standards `motion-safety.md` checks against.
