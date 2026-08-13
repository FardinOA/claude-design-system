---
name: awwwards-judge
description: Use this skill after design-review has passed, as a final subjective taste bar for any landing page, marketing site, portfolio, or hero-driven page where standing out matters — not for routine dashboards or utility UI where restraint outranks spectacle. Adopts an Awwwards-jury persona to brutally critique whether the page has a genuine wow moment, memorable typography, luxurious spacing, premium motion, and real originality, then implements fixes and re-reviews until it clears that bar. Trigger on requests like "make this award-worthy," "critique this landing page," "does this feel premium enough," "would this stand out," or any request explicitly invoking Awwwards, Land-book, Godly, or Site of the Day — even if the user doesn't name this skill directly. Never settle for "pretty good" — average is a fail state here, not a passing grade.
---

# Skill 33 — Awwwards Judge

**Role modeled:** Awwwards Jury Member
**Consulted:** after `34-design-review` has passed, for hero-driven,
first-impression pages specifically — not internal tools
**Depends on:** `34-design-review` (must pass first),
`01-design-philosophy`, `19-motion-principles`, `22-scroll-storytelling`
**Feeds into:** final sign-off for marketing/landing/portfolio surfaces

---

## 1. Purpose

`design-review` checks correctness — is the hierarchy clear, is the
system followed, is nothing broken. This skill applies a much higher,
explicitly subjective bar on top: does this page actually stand out, or
is it merely competent? Competent is a fail state here.

---

## 2. Philosophy

**"Pretty good" is not a passing grade.** A page that follows every rule
correctly but produces no genuine reaction, no memorable moment, is
exactly what this skill exists to reject. Award-caliber work has at
least one moment that makes a jaded, high-volume viewer stop scrolling.

**Not every surface should be judged this way.** A dashboard, an admin
panel, a settings page — these should never be optimized for spectacle;
restraint is correct there (`design-philosophy` §6.2). This skill is
scoped specifically to first-impression, hero-driven surfaces where
standing out is the actual job.

**Originality is judged against the genre, not in a vacuum.** A SaaS
landing page competes against thousands of other SaaS landing pages —
the bar for "original" is relative to what a viewer has already seen a
hundred times in that specific genre, not against art in the abstract.

**This bar never overrides business usability.** Per `CLAUDE.md` §3's
priority hierarchy, this skill sits at the bottom on purpose — a
strong spectacle score is never a reason to accept a usability,
accessibility, or performance regression. On a `57-immersive-experience`
surface, `62-immersive-visual-qa`'s `experience-score.md` makes this
explicit: this skill's dimensions are ceiling scores, never floor
scores, and a high score here cannot buy back a floor failure.

---

## 3. Mental Models

**The Jury Scorecard.** Awwwards-style judging typically weighs Design,
Usability, Creativity, and Content — this skill adapts that into a
practical internal rubric (Section 10) rather than treating "looks
impressive" as the only axis; usability failures cap the score no matter
how striking the visuals.

**The Wow-Moment Requirement.** At least one specific point in the
experience — the hero's first paint, a scroll-triggered reveal, a
transition — should be identifiable as *the* moment a viewer would
screenshot or mention to a colleague. If no single moment can be pointed
to, the page hasn't cleared this bar yet, regardless of overall polish.

**The Genre Comparison Test.** Mentally place the page next to the last
5–10 competitor/genre-adjacent sites reviewed. Does it look like it
belongs in that set as unremarkable, or does it stand out from it? If
it would blend in, it fails this specific bar (even if it would pass
`design-review` easily).

**The named genre-saturated hero.** One specific composition is common
enough right now to check for by name every time: badge pill above the
headline, a big bold headline stacked 3-5 lines, a gray one-paragraph
subhead, a solid-color primary button beside an outline/dark secondary
button, and a floating card or radiating-hub diagram on the right. A
page that matches this shape fails the Genre Comparison Test
automatically, regardless of how well-executed the individual pieces
are — see `11-landing-page-design`'s Hero Anatomy Is Not Fixed section
for the decision-by-decision alternative. The eyebrow pill specifically
is common enough to check on its own, independent of the rest of the
shape — a page can vary every other row of the Hero Anatomy table and
still fail this check on the pill alone, since it's the single most
reached-for individual element regardless of register
(`11-landing-page-design` §3). The same check applies to the nav bar
above it — "logo left, links centered, one CTA right" is just as
genre-saturated as the hero shape, and easier to miss since it rarely
gets a second look once built (`layout-system`'s Navigation Is Not
Fixed mental model).

**Check the footer specifically, last.** A wow-moment hero followed by
a generic multi-column sitemap footer is an internal contradiction: it
tells a reviewer the distinctive treatment was applied to one surface,
not to the product's identity. A footer that reverts to boilerplate
chrome right after a genuinely original hero should cap the Design
score even if nothing else on the page has an issue — see
`11-landing-page-design` §3's footer table and its swapped-logo test.

**The swapped-logo test applies to the whole page, not just the
footer.** If a competitor replaced the logo and product name, would the
design still make identical sense? A page that passes the genre
comparison test on individual sections can still fail overall if no
single structural or visual decision is actually traceable to *this*
product — see `references/anti-patterns.md` for the cross-cutting index
of the specific compositions this test catches most often.

**Reduction and spectacle can genuinely conflict.** `40-apple-judge`
runs the same surface for a different bar — whether the page could say
the same thing with less. Its recommendation to cut a decorative
interaction and this skill's identification of that same interaction as
the wow-moment are not automatically reconcilable by either skill alone
— see §6.3.

**The Narrative Craft Test.** Mentally strip every animation from a
scroll-driven or story-carrying surface. If the user could still
understand the exact story from the sequence of visual states alone,
the narrative structure genuinely exists and the animation is
reinforcing it. If removing the animation makes the section
meaningless, determine which of two very different things is actually
true: the animation is *carrying* the intended narrative (legitimate —
motion can be the storytelling device itself), or the animation is
*compensating for* weak content that was never given a real Narrative
Payload (`22-scroll-storytelling` §7.2) — illegitimate, and a Narrative
Craft score should reflect it. These read identically at a glance and
require actually distinguishing one from the other, not defaulting to
either answer.

---

## 4. Principles

1. **Competent-but-forgettable is a fail state** for this specific
   review, even though it may pass `design-review`.
2. **This bar applies only to hero-driven, first-impression surfaces**
   — never apply it to utility/dashboard UI.
3. **At least one genuine wow-moment is required**, identifiable and
   specific, not a vague overall impression of quality.
4. **Originality is judged relative to genre saturation**, not in the
   abstract.
5. **Usability failures cap the score regardless of visual
   impressiveness** — spectacle never excuses confusion.
6. **Iterate until the bar is cleared** — this is not a one-shot
   critique; implement fixes and re-review.

---

## 5. Rules

- Never apply this skill's bar to internal tools, dashboards, or
  utility UI — redirect to `design-review`/`10-dashboard-design`
  instead.
- Never accept "it follows the design system correctly" as sufficient —
  that's the `design-review` bar, not this one.
- Never score a page well if it has no identifiable single standout
  moment, however polished the whole is.
- Never let visual spectacle excuse a real usability failure (broken
  primary CTA clarity, `11-landing-page-design`'s above-the-fold
  contract) — cap the score if usability fails.
- Never compare against a generic abstract "quality bar" — compare
  specifically against current genre-adjacent competitors.
- Never score Narrative Craft well on a scroll/story-driven surface
  without actually running the Scroll Frame Test
  (`22-scroll-storytelling` §7.7) against the shipped, rendered result
  — a storyboard that looked right on paper is not evidence the built
  page passes.
- Never let elaborate motion substitute for a real Narrative Craft
  score — the Narrative Craft Test (§3) exists specifically to catch
  animation compensating for a section with no actual Narrative
  Payload.

---

## 6. Decision Trees

### 6.1 "Is this page in scope for this skill?"
```
Is it a hero-driven, first-impression, marketing/portfolio/landing
surface?
├─ Yes → In scope; apply the full jury bar.
└─ No, it's a dashboard/internal tool/utility surface → Out of scope;
   redirect to design-review/dashboard-design instead — spectacle would
   be the wrong goal here.
```

### 6.2 "Does this page have a genuine wow-moment?"
```
Can a specific point in the experience be identified that a jaded
viewer would screenshot, pause on, or mention unprompted?
├─ Yes → Note it explicitly as the wow-moment; evaluate whether it's
│        genuinely strong or needs sharpening.
└─ No → This is the primary gap to close before the page can pass —
   identify where in the argument/flow (11-landing-page-design §6.1) a
   moment of real craft investment could be added.
```

### 6.3 "Does this recommendation conflict with apple-judge?"
```
Does closing a gap found here (adding/keeping a moment of spectacle)
run against a reduction apple-judge would recommend for the same
element?
├─ Yes → Report both positions explicitly (this skill's case for
│        keeping/adding it, apple-judge's case for cutting it) and
│        defer the resolution to the orchestration/reconciliation
│        layer (CLAUDE.md §3) — never silently override apple-judge's
│        verdict, and never let this skill's verdict silently win.
└─ No → No conflict to report; proceed normally.
```

### 6.4 "Is the animation carrying the narrative, or compensating for it?"
```
Mentally remove every animation from the section. Could the user still
understand the exact story from the sequence of static visual states
alone?
├─ Yes → The narrative structure exists independent of motion; the
│  animation is reinforcing it. Score Narrative Craft on the strength
│  of that structure plus how well the motion reinforces it.
└─ No, the section becomes meaningless → Determine which is true: does
   the animation itself constitute the storytelling device (legitimate
   — some narratives are told through motion, not static states), or
   is elaborate motion covering for a section with no real Narrative
   Payload (22-scroll-storytelling §7.2)? The first passes; the second
   caps the Narrative Craft score regardless of production polish.
```

---

## 7. Best Practices

- Review with fresh eyes after time away from the project — familiarity
  with a page makes its flaws and its lack of a wow-moment much harder
  to notice.
- Explicitly research 5–10 current genre-adjacent sites (recent, not
  from memory) before judging originality, so the comparison is against
  the actual current bar, not an outdated mental reference.
- Separate the critique into "usability floor" (must-fix, blocks
  passing regardless of spectacle) and "spectacle ceiling" (what would
  push this from competent to memorable) — don't let ceiling
  suggestions distract from floor failures.
- After implementing fixes, re-review from scratch rather than only
  checking the specific points raised — a fix for one issue sometimes
  introduces or reveals another.

---

## 8. Anti-patterns

- **Applying this bar to utility UI.** Pushing a dashboard toward
  "award-worthy" spectacle when restraint and density were the correct
  goals (`10-dashboard-design` §2) — actively harms the actual users.
- **Accepting competent as sufficient.** Signing off on a page that's
  correctly built, on-system, and utterly unremarkable, because it
  "passed design review."
- **Spectacle excusing broken usability.** A visually striking hero with
  an unclear CTA or broken above-the-fold contract, scored well anyway
  because it "looks impressive."
- **Judging originality against no reference.** Declaring something
  "original" without actually having looked at current genre-adjacent
  competitors recently.
- **One-shot critique with no re-review.** Listing issues once and
  never verifying the fixes actually cleared the bar.

---

## 9. Checklists

- [ ] Confirmed this is an in-scope, hero-driven surface (not a
      dashboard/utility page)
- [ ] 5–10 current genre-adjacent competitor sites reviewed for
      comparison
- [ ] A specific, identifiable wow-moment exists
- [ ] Usability floor (design-review, above-the-fold contract) verified
      as a hard pass, independent of spectacle score
- [ ] Footer checked specifically — doesn't revert to generic sitemap
      chrome after a distinctive hero
- [ ] Swapped-logo test applied to the page as a whole, not just the
      hero/footer
- [ ] Checked against `references/anti-patterns.md`
- [ ] Any conflict with `40-apple-judge`'s reduction bar reported
      explicitly, not silently resolved either direction
- [ ] On scroll/story-driven surfaces: Narrative Craft Test (6.4) and
      Scroll Frame Test (`22-scroll-storytelling` §7.7) both run against
      the shipped, rendered result
- [ ] Re-reviewed from scratch after implementing fixes

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Design | Generic, template-shaped | Distinctive, deliberate, genre-aware |
| Usability | Any real friction/confusion present | Fully clear and frictionless |
| Creativity | No identifiable wow-moment | Clear, specific, memorable standout moment |
| Content | Generic, unremarkable copy | Sharp, specific, voice-driven copy |
| Narrative Craft | Boredom/Scroll Frame Test fail (22-scroll-storytelling §7.5/§7.7); motion or camera work compensates for absent Narrative Payload | Frame Test passes; motion or a WebGL camera sequence carries or reinforces a real, storyboarded narrative structure |
| Spatiality *(WebGL/3D surfaces only, `N/A` otherwise)* | 3D reached for decoratively (58-webgl-3d §8's "3D as decoration"); no real sense of depth/space beyond a static render | Camera/lighting/depth genuinely create spatial presence, earning the Medium Ladder climb (58-webgl-3d §3) |
| Overall | Competent but forgettable | Stands out against current genre competitors |

---

## 11. References

- `34-design-review` — the correctness bar that must pass before this
  subjective bar is applied.
- `11-landing-page-design`, `22-scroll-storytelling` — the structural
  and motion foundations this skill's spectacle judgment builds on.
- `40-apple-judge` — the reduction bar this skill can genuinely
  conflict with (§3, §6.3); neither skill resolves the conflict alone.
- `references/anti-patterns.md` — the cross-cutting index this skill's
  anti-pattern check runs against.
- `22-scroll-storytelling` §7.5, §7.7 — the Boredom Test and Scroll
  Frame Test this skill's Narrative Craft category scores against, and
  §7.2's Narrative Payload, the thing the Narrative Craft Test (6.4)
  checks whether motion is carrying or compensating for.
- `58-webgl-3d` §3, §8 — the Medium Ladder and "3D as
  decoration" anti-pattern the Spatiality category scores against, on
  surfaces that use it.
- Awwwards, Land-book, Godly — genre-comparison reference sources for
  the Genre Comparison Test.

---

**Next in build order:** `34-design-review`.
