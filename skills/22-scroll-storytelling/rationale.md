# Skill 22 — Scroll Storytelling — §2 Philosophy and §3 Mental Models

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

**Scroll distance is a claim, and the claim has to be paid off.**
Allocating 8000px of scroll to a section is a promise that 8000px of
narrative or visual change exists to fill it. A page can have
"whitespace" that's genuinely intentional (breathing room around a
strong statement) or "whitespace" that's actually unpaid narrative debt
— the scroll distance was decided before the story was, and nothing
was ever added to fill it. Section 7.6 exists to catch the difference.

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

**Narrative Density, Not Section Count.** A brief for "a vast/rich
experience" is a request for more *story*, not more *sections*. Reading
it as "add more sections" produces Hero → About → Features → Process →
Quality → Testimonials → FAQ → CTA → Footer — a checklist, not a story.
Reading it correctly produces one continuous sequence with a
transformation at every interval: catch → boat → handling → cooling →
packing → journey → arrival. Section 7.6 is the concrete test for this.

**Whitespace Has Three Different Meanings, and Only Two Pass.**
*Intentional negative space* (composed room around a strong element,
carrying hierarchy or atmosphere) and *narrative silence* (a deliberate
pause between beats, earning its place in the story's pacing) both
pass. *Unresolved emptiness* — space that exists only because the
section's scroll distance was decided before anyone worked out what
fills it — fails, regardless of how visually clean it looks. This is
`34-design-review`'s Visual Density Test, applied at the section level
here.
