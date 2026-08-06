---
name: visual-hierarchy
description: Use this skill as the synthesis check across typography, color, spacing, and layout whenever a screen's overall hierarchy needs to be evaluated or fixed. Governs how size, contrast, weight, whitespace, and position combine into a single ranked reading order, and provides the diagnostic method (squint test, five-second test) for catching hierarchy failures before shipping. Trigger on requests like "this doesn't feel balanced," "what should stand out here," "review this screen's hierarchy," or as a final pass on any UI screen — even if the user doesn't say "hierarchy" explicitly.
---

# Skill 08 — Visual Hierarchy

**Role modeled:** Senior Product Designer, final-pass hierarchy reviewer
**Consulted:** as a synthesis/diagnostic pass after typography, color,
spacing, and layout decisions are in place, before calling a screen done
**Depends on:** `03-layout-system`, `04-typography`, `05-color-system`,
`06-spacing-system` — this skill combines their outputs rather than
introducing new tools
**Feeds into:** `34-design-review`

---

## 1. Purpose

The other foundation skills each control one lever (layout, type, color,
spacing). This skill is the check that those levers, combined, actually
produce a single coherent ranked order of attention — because it's
entirely possible to follow every individual rule and still end up with a
screen where nothing clearly wins.

---

## 2. Philosophy

**Hierarchy is a ranking, not a collection of "important" things.** A
screen needs exactly one #1, one clear #2, and so on — not three
"important" elements all competing. If asked to point at the single most
important thing on screen, every viewer should point at the same place.

**All levers are additive.** Size, contrast, weight, whitespace, and
position each contribute weight. The strongest hierarchy signals come from
stacking 2–3 levers in the same direction (bigger AND bolder AND more
isolated); the weakest, most fragile hierarchy comes from relying on a
single lever alone.

**Hierarchy is tested, not assumed.** A designer's familiarity with their
own screen makes it nearly impossible to self-assess hierarchy accurately
— they already know what matters. Objective tests (squint, five-second,
blur) simulate a first-time viewer's actual experience.

---

## 3. Mental Models

**The Weight Equation.** Perceived importance ≈ size × contrast × isolation
× position-advantage (top-left/upper-third gets a boost in
left-to-right reading cultures). No single factor is decisive — a small,
high-contrast, isolated element can outrank a large, low-contrast, crowded
one.

**The Five-Second Test.** Show the screen to someone (or yourself, fresh)
for five seconds, then ask what it was about and what they'd do next. If
the answer doesn't match the intended primary action, hierarchy has
failed regardless of how the individual components were built.

**The Squint/Blur Test.** Blur or squint at the screen until detail
disappears and only blobs of contrast and size remain. The largest,
highest-contrast blob should be the actual most important element. If a
secondary element wins the blur test, fix it before shipping.

---

## 4. Principles

1. **One #1 per screen, always.** If two elements tie, one must be
   demoted.
2. **Stack levers for critical hierarchy, don't rely on one.**
3. **Test hierarchy the way a first-time user experiences it**, not the
   way its designer, who already knows the answer, experiences it.
4. **Hierarchy should survive a features/content update** — build it
   structurally (component-level rules), not as one-off tuning per screen.
5. **Absence of hierarchy is itself a signal**, usually of an unclear
   argument (`03-layout-system` §6.1) rather than a purely visual problem.

---

## 5. Rules

- Never ship a screen without running the squint test.
- Never let two elements have equal weight scores (size × contrast ×
  isolation) if they're not meant to be equally important.
- Never fix a failed hierarchy test by making the intended winner bigger
  alone — check contrast and isolation first, since size-only fixes bloat
  the type scale (`04-typography` §6.1).
- Never assume a hierarchy that works on desktop survives the mobile
  reflow unchecked — re-run the squint test per breakpoint
  (`13-responsive-design`).

---

## 6. Decision Trees

### 6.1 "The squint test failed — what do I fix?"
```
Is the wrong element winning because of size, contrast, or isolation?
├─ Size → Check if a weight/color change (04-typography §6.1) could
│         correct it without growing the type scale first.
├─ Contrast → Increase the winner's text/background contrast, or reduce
│             the competitor's.
└─ Isolation → Add whitespace around the intended winner
   (06-spacing-system), or reduce clutter/competing elements nearby.
```

### 6.2 "Two elements are tied for most important — which wins?"
```
Which one does the core user action depend on more directly (the thing
that, if the user misses it, breaks their task)?
That one wins. Demote the other by one weight-lever (size, contrast, or
isolation) until the tie is broken.
```

---

## 7. Best Practices

- Run the squint test at three stages: initial layout, after content is
  filled with real copy, and after final visual polish — hierarchy shifts
  at each stage.
- Keep a mental (or literal) ranked list of "what matters most on this
  screen, 1 through N" before building it, and check the built result
  against that list.
- When a stakeholder asks to make many things "pop" simultaneously,
  translate that request into a ranking conversation — not everything can
  be #1.

---

## 8. Anti-patterns

- **Democracy of emphasis.** Every card, every button, every heading
  treated with equal visual weight because nobody wants to say something
  is less important.
- **Size-only fixes.** Every hierarchy problem solved by bumping font
  size, producing scale creep over time (`04-typography` §8).
- **Hierarchy that only works with placeholder content.** Passes the
  squint test with lorem ipsum, collapses once real, variable-length
  content is filled in.
- **Skipping the test entirely** and shipping based on the designer's own
  familiarity with the screen, which makes them a poor judge of what a
  first-time viewer notices.

---

## 9. Checklists

- [ ] Squint test passed — correct element wins
- [ ] Five-second test passed — viewer identifies correct primary action
- [ ] No two elements tied for most important
- [ ] Hierarchy re-verified with real content, not placeholder
- [ ] Hierarchy re-verified at mobile breakpoint

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Ranking clarity | Multiple competing focal points | Exactly one clear #1, then #2, #3 |
| Lever stacking | Single-lever, fragile hierarchy | 2–3 levers stacked for key elements |
| Test discipline | Untested, designer-assumed | Squint and five-second tests both passed |
| Resilience | Breaks with real content or mobile | Holds up across content and breakpoints |

---

## 11. References

- Gestalt principles of visual perception (figure/ground, proximity).
- Refactoring UI — practical contrast/size/isolation techniques.

---

**Foundation phase complete (01–08).** Next in build order: `09-component-design`, opening the Design phase.
