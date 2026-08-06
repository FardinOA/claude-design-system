---
name: scroll-storytelling
description: Use this skill when designing scroll-driven narrative experiences — pages where scrolling reveals a sequence, drives an animation, or tells a story (product showcases, editorial features, portfolio case studies). Governs pacing, scroll-hijacking restraint, and when scroll-driven effects earn their complexity versus when they should be a normal scrolling page. Trigger on requests like "scroll-triggered animation," "make this page tell a story as you scroll," "parallax effect" — even if not explicitly named.
---

# Skill 22 — Scroll Storytelling

**Role modeled:** Storytelling Director / Interactive Designer
**Consulted:** for any page where scroll position drives narrative or
animated sequence, before implementation in `21-gsap`
**Depends on:** `19-motion-principles`, `11-landing-page-design`
**Feeds into:** `21-gsap`, `33-awwwards-judge`

---

## 1. Purpose

Scroll-driven storytelling can make a page memorable — or it can make it
frustrating, slow, and disorienting if overused or poorly paced. This
skill governs when scroll-driven effects earn their complexity, and how
to pace them so the story reads clearly rather than fighting the user's
own scroll input.

---

## 2. Philosophy

**Scroll-jacking is a loan against user trust, and it's expensive.**
Overriding native scroll behavior (locking scroll, hijacking velocity)
removes a control the user expects to have. It can only be justified when
the resulting experience is dramatically better than normal scrolling —
not merely different.

**A scroll story needs a real narrative arc**, the same way a landing
page needs a real argument (`11-landing-page-design` §3). Scroll effects
applied to content with no actual sequential story to tell are motion for
motion's sake — the same anti-pattern `motion-principles` §8 warns
against, just scroll-triggered instead of state-triggered.

**Users can always bail.** No matter how good the scroll story, the
experience must remain skippable — a way to jump past it, and normal
scroll/keyboard/back-button behavior must keep working, or the page
becomes hostile rather than delightful for anyone not in the mood for
the full experience.

---

## 3. Mental Models

**Trigger-Once vs. Scroll-Scrubbed.** Trigger-once reveals (content fades
in as it enters the viewport) are low-risk, widely tolerated, and require
almost no special justification. Scroll-scrubbed sequences (animation
progress directly tied to scroll position, especially with pinned/locked
sections) are high-risk, high-reward — reserve for a genuine hero
narrative moment, not applied throughout an entire page.

**The Narrative Budget.** Like the Attention Budget in
`design-philosophy` §3, a page has a limited tolerance for scroll-driven
spectacle before it becomes fatiguing rather than impressive. One or two
well-executed scroll-scrubbed moments beat five mediocre ones.

**Scroll Distance ≠ Time.** Users scroll at wildly different speeds.
A scroll-scrubbed sequence paced for a slow, deliberate scroll will feel
either rushed (fast scroller) or endless (someone testing the limits) —
design for a distance-based progress model, and test at multiple scroll
speeds, not just the designer's own habitual pace.

---

## 4. Principles

1. **Only use scroll-scrubbed/pinned effects where a real sequential
   story exists** to tell — not applied by default to any section.
2. **Reserve full scroll-hijacking for a small number of genuine hero
   moments**, not the whole page.
3. **The experience must remain skippable** — normal scroll/back
   behavior always still works.
4. **Test pacing at multiple scroll speeds**, not just a comfortable
   default pace.
5. **Trigger-once reveals are the safe default**; scroll-scrubbing is
   the deliberate exception that must earn its place.

---

## 5. Rules

- Never scroll-hijack an entire page — reserve for specific, justified
  hero sections.
- Never build a scroll-scrubbed sequence without a real narrative
  arc/sequence to justify it — check against
  `01-design-philosophy`'s "does removing it change what the user
  understands" test.
- Never remove the user's ability to scroll past or skip a scroll-driven
  section.
- Never test only at one scroll speed — verify the sequence holds up for
  both fast, impatient scrolling and slow, deliberate scrolling.
- Never combine more than one or two significant scroll-scrubbed
  sequences on a single page — respect the narrative budget.

---

## 6. Decision Trees

### 6.1 "Does this section need scroll-scrubbing, or just a trigger-once
reveal?"
```
Is there an actual sequence — multiple related steps that build on each
other as the user progresses — or is it a single element/group simply
appearing?
├─ Sequence exists → Scroll-scrubbed may be justified; verify against
│  the narrative budget (how many other scroll-scrubbed moments
│  already exist on this page).
└─ Single appearance → Trigger-once fade/slide reveal
   (19-motion-principles), not scroll-scrubbing.
```

### 6.2 "Should this section pin/lock scroll?"
```
Does the story genuinely require the viewport to hold still while an
animation completes (e.g., an object rotating through several states)?
├─ Yes, and it's one of this page's few justified hero moments →
   Pin, but keep the pinned duration short and test at multiple scroll
   speeds.
└─ No → Let the section scroll normally; trigger-once or lightly
         scroll-linked effects are enough.
```

---

## 7. Best Practices

- Storyboard the scroll sequence (what's visible at 0%, 25%, 50%, 75%,
  100% scroll progress) before implementation, the same way a film
  sequence would be storyboarded — this surfaces pacing problems early.
- Provide a visible scroll-progress indicator for long scroll-scrubbed
  sequences so users understand they're in an extended interactive
  section, not stuck.
- Test on both trackpad (smooth, variable-speed) and mouse-wheel
  (discrete, chunkier) scroll input — pacing that feels right on one can
  feel broken on the other.
- Keep pinned sections short in actual scroll distance — long pins feel
  like the page is "stuck" more than they feel cinematic.

---

## 8. Anti-patterns

- **Scroll-jacking the whole page.** Every section pinned and
  scroll-controlled, removing the user's normal sense of scroll control
  throughout the entire experience.
- **Scroll effects with no story.** Parallax and scroll-triggers applied
  to a standard feature-list page with no actual sequential narrative,
  purely because scroll effects "feel modern."
- **Untestable pacing.** A sequence tuned only for the designer's own
  scroll speed, breaking down (racing past or dragging) at other speeds.
- **No escape hatch.** A scroll story that traps the user — back button
  or normal scroll doesn't behave as expected.
- **Narrative budget overspend.** Five different pinned, scroll-scrubbed
  moments on one page, each individually well-crafted but collectively
  exhausting.

---

## 9. Checklists

- [ ] Every scroll-scrubbed section has a real sequential story to tell
- [ ] Scroll-hijacking reserved for a small number of justified hero
      moments
- [ ] Section remains skippable; normal scroll/back behavior preserved
- [ ] Pacing tested at multiple scroll speeds and input methods
- [ ] Narrative budget respected — not overloaded with competing
      scroll-scrubbed moments

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Narrative justification | Scroll effects with no real sequence | Every scroll-scrubbed moment tells a real story |
| Restraint | Whole page scroll-hijacked | Reserved for a few deliberate hero moments |
| User control | No skip/escape option | Fully skippable, normal scroll preserved |
| Pacing robustness | Tuned for one scroll speed only | Tested and solid across speeds/input methods |

---

## 11. References

- `21-gsap` — the technical implementation layer (ScrollTrigger) this
  skill's pacing decisions drive.
- `19-motion-principles` — the underlying "does this answer a why" test
  applied here at the section level.

---

**Next in build order:** `23-microinteractions`.
