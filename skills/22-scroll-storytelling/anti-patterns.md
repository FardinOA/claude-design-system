# Skill 22 — Scroll Storytelling — §9 Anti-patterns

## 9. Anti-patterns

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
- **Skipping the storyboard.** Writing GSAP timelines directly against a
  vague idea of "make it feel like a journey," discovering the pacing
  problems only after the whole sequence is built and expensive to
  rework.
- **Beautiful but empty.** Every individual section passes its own
  spacing/typography/motion checks, but the *distance* between
  meaningfully different visual states is large enough that the
  Boredom Test (§7.5) and Scroll Frame Test (§7.7) both fail — the
  exact "beautiful section → whitespace → next text → whitespace"
  pattern this skill exists to prevent.
- **More sections instead of more story.** Reading "I need a vast
  experience" as an instruction to add Hero/About/Features/Process/
  Quality/Testimonials/FAQ/CTA/Footer instead of deepening one
  continuous narrative (§3, §7.6).
- **Pretending the assets exist.** Building a six-state documentary
  sequence out of two available images by reusing/cropping them into
  stand-ins, instead of running the Asset Sufficiency Check (§7.3) and
  choosing deliberately.
- **Animation compensating for weak content.** A section with no real
  Narrative Payload (§7.2) getting a GSAP treatment expensive enough
  that the motion itself becomes the section's only content — see
  `33-awwwards-judge`'s Narrative Craft Test for how this gets caught
  at review time.
