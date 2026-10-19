---
name: scroll-storytelling
description: Use this skill when designing scroll-driven narrative experiences — pages where scrolling reveals a sequence, drives an animation, or tells a story (product showcases, editorial features, portfolio case studies). Requires a Scroll Storyboard, Narrative Payload per section, an Asset Sufficiency Check, and a Scroll Frame Test — all produced BEFORE implementation, not inferred after the fact — plus governs pacing and scroll-hijacking restraint. Trigger on requests like "scroll-triggered animation," "make this page tell a story as you scroll," "parallax effect," "a vast/rich/immersive experience" — even if not explicitly named. A page can pass every other check and still be beautiful but empty if this skill's storyboard was skipped.
---

# Skill 22 — Scroll Storytelling

**Role modeled:** Storytelling Director / Interactive Designer
**Consulted:** for any page where scroll position drives narrative or
animated sequence, mandatory *before* implementation and before
`19-motion-principles`' animation-by-animation rules — the storyboard
this skill produces is what `21-gsap`/`20-framer-motion` implement
against, not something inferred after the fact
**Depends on:** `19-motion-principles`, `11-landing-page-design`,
`45-art-director` (mandatory alongside when visual metaphor/imagery
carries the sequence, not just text and layout)
**Feeds into:** `21-gsap`, `20-framer-motion`, `33-awwwards-judge`
(Narrative Craft), `34-design-review` (Visual Density Test),
`/aesthetic-gate` (Storytelling Surface Check)

---

## 1. Purpose

Scroll-driven storytelling can make a page memorable — or it can make it
frustrating, slow, and disorienting if overused or poorly paced. This
skill governs when scroll-driven effects earn their complexity, and how
to pace them so the story reads clearly rather than fighting the user's
own scroll input.

It also exists to close a specific, common failure: a page can satisfy
every individual motion/spacing/typography rule and still be *beautiful
but empty* — a large scroll distance with nothing changing inside it,
because no one was ever forced to answer "what is the story being told
during this scroll?" before implementation started. Section 7 (Story
Architecture) is the mandatory answer to that question, produced
*before* a single animation gets built.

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
6. **A Scroll Storyboard exists before implementation begins** — the
   sequence, its narrative purpose, and what changes at every interval
   are decided on paper first, not discovered by writing animation code
   and seeing what happens.
7. **Every major section has a Narrative Payload** (§7.2) — what's
   communicated, what changes, what the user discovers, and what earns
   the next scroll. A heading, one sentence, and an animation is not a
   finished section by default.
8. **Scroll distance is justified by narrative progression, not the
   reverse** — decide what the story needs, then size the section, not
   the other way around (§7.6).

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
- Never begin implementation on a scroll-driven sequence without a
  completed Scroll Storyboard (§7.1) — no exceptions for "it'll become
  clear once I start building."
- Never allocate scroll distance to a section before its Narrative
  Payload (§7.2) is written — distance follows story, not the reverse.
- Never build a cinematic/documentary-style sequence without first
  running the Asset Sufficiency Check (§7.3) — a story that needs six
  visual states cannot be told with two assets by pretending otherwise.
- Never ship a major scroll animation whose Before/During/After (§7.4)
  can't all be filled in — an animation that can't answer what the user
  learned doesn't get built.
- Never accept "add more sections" as the fix for a request for a
  richer/more vast experience — check whether the actual gap is
  narrative density (§7.6) before adding section count.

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

### 6.3 "Is this whitespace intentional, narrative silence, or unresolved
emptiness?"
```
Is the space actively carrying hierarchy, atmosphere, anticipation, or a
deliberate narrative pause between beats?
├─ Yes, and it's composed around a strong element → Intentional negative
│  space. PASS.
├─ Yes, and it's a deliberate pause in the story's pacing (a breath
│  before the next beat) → Narrative silence. PASS if the pause is
│  emotionally justified — state why, don't assume it.
└─ No — the space exists because the section's scroll distance was set
   before anyone decided what fills it → Unresolved emptiness. FAIL.
   Either reduce the scroll distance or add narrative progression
   (§7.6). This is the same test `34-design-review`'s Visual Density
   Test runs at the whole-page level; run it here per-section, first.
```

### 6.4 "Do we have enough visual material to tell this story?"
```
Run the Asset Sufficiency Check (§7.3): does the narrative call for more
distinct visual states than there are relevant assets to render them?
├─ Assets cover the story → Proceed.
└─ Assets fall short → Do not pretend a rich documentary sequence exists
   with 2 assets covering a 6-state story. Choose explicitly: create
   illustrations, use photography, create compositional abstractions,
   simplify the story to match what exists, or request more assets
   (`48-asset-management`). State the gap out loud — "the intended
   narrative requires N visual states, only M relevant assets exist" —
   before choosing.
```

---

## 7. Story Architecture — Required Before Implementation

This section is not optional best-practice — it is the mandatory
pre-implementation phase for any section this skill applies to (§0/6.1).
Nothing here gets skipped because "the animation will make it clear."
Produce all of §7.1–§7.3 before writing implementation code; §7.4–§7.7
apply per-animation and per-section as they're designed, and get
re-verified against the shipped result at `/aesthetic-gate`'s
Storytelling Surface Check.

### 7.1 Scroll Storyboard

Before implementation, produce a storyboard — the same discipline film
uses before a single frame is shot. State the section's narrative
purpose and emotional progression, then a beat-by-beat table:

```text
SCROLL STORYBOARD

Section:
The Freshness Journey

Narrative purpose:
Show why the product is worth trusting.

Emotional progression:

0%     anticipation
15%    discovery
30%    human handling
45%    preservation
60%    preparation
75%    movement
90%    arrival
100%   reward

┌──────────┬──────────────┬──────────────┬─────────────┐
│ Progress │ Story        │ Visual       │ Motion      │
├──────────┼──────────────┼──────────────┼─────────────┤
│ 0–15%    │ Catch        │ Water        │ emergence   │
│ 15–30%   │ Handling     │ Boat         │ movement    │
│ 30–45%   │ Chilling     │ Ice          │ transition  │
│ 45–60%   │ Packing      │ Box          │ assembly    │
│ 60–75%   │ Journey      │ Route        │ travel      │
│ 75–90%   │ Arrival      │ Home         │ transition  │
│ 90–100%  │ Product      │ Hilsha       │ reveal      │
└──────────┴──────────────┴──────────────┴─────────────┘
```

For every row, the question that actually matters: **what changes
visually at each 10–20% interval?** If two adjacent rows would answer
that question the same way, they're one beat, not two — either merge
them (shortening the scroll distance) or find the actual difference
between them before implementation starts.

### 7.2 Narrative Payload

For every storytelling section, before it gets built:

```text
NARRATIVE PAYLOAD

1. What is being communicated?
2. What changes?
3. What does the user discover?
4. What visual represents that discovery?
5. What information earns the next scroll?
```

Example:

```text
02 — Handling

Communication:
The fish moves quickly from catch to preservation.

Discovery:
Speed matters to freshness.

Visual:
Fish → boat → ice.

Motion:
Fish travels from right to left while the environment changes.

Next-scroll motivation:
The user wants to know how freshness is preserved.
```

"Beautiful section + heading + one sentence + animation" is not a
finished section. If any of the five questions can't be answered
concretely, the section isn't ready to build — go back to §7.1 or cut
the section per `11-landing-page-design`'s Scope Challenge.

### 7.3 Asset Sufficiency Check

Before starting a cinematic or documentary-style sequence:

```text
ASSET SUFFICIENCY CHECK

Needed:
[ ] ocean/river environment
[ ] fish imagery
[ ] boat imagery
[ ] fishing/net imagery
[ ] ice/cooling imagery
[ ] packaging
[ ] delivery
[ ] final product
```

If only a fraction of the needed states have relevant assets, say so
explicitly: "the intended narrative requires N visual states, only M
relevant assets exist" — then choose deliberately: create illustrations,
use photography, create compositional abstractions, simplify the story
to what the assets actually support, or request the missing assets
(`48-asset-management`). Do not silently under-deliver the storyboard
because the assets ran out partway through.

The general form of this check, for every surface and not only scroll
sequences, is `design-dna.md`'s Imagery Sources table: each needed state
above is a role there, with a source class — `[supplied]`, `[generate]`,
`[code-made]` or `[none]` — and `validators/asset-sufficiency.sh` holds
the build to it.

### 7.4 Before / During / After

For every major scroll animation:

```text
BEFORE
What does the user see?
   ↓
DURING
What transforms?
   ↓
AFTER
What has the user learned?
```

Example:

```text
BEFORE: Fish in open water.
DURING: Fish travels toward boat while water environment recedes.
AFTER: Fish is being handled immediately.
LEARNED: The freshness journey has begun.
```

If these three fields can't be filled in concretely, do not build the
animation — this is what keeps a page from accumulating GSAP spectacle
that doesn't carry the story.

### 7.5 Boredom Test

Inspect the experience at 0/10/20/30/40/50/60/70/80/90/100% and answer,
at each point: what's new, what changed, what did the user learn, what's
visually interesting, why should they keep scrolling?

```text
40%:  same background, different text        → warning
40%:  the water disappears and ice begins
      forming around the product              → storytelling
```

An answer in the shape of the first line is a signal the section between
those two checkpoints has no real progression — return to §7.1.

### 7.6 Section Purpose Density

A section's allocated scroll distance must be justified by its
narrative progression, not decided first and filled in after. If a
1200px section contains only a heading and one sentence, that's a
density failure:

```text
WARNING: narrative density insufficient for allocated scroll distance.
```

Fix it one of two ways — never by adding decoration to fill the space:

- **A** — reduce the section's scroll distance to match what it
  actually has to say, or
- **B** — increase the narrative progression (more of the storyboard's
  beats actually live in this section) to justify the distance already
  allocated.

This is also the concrete fix for "I need a vast experience": read it
as *vast narrative*, not *vast section count* (§3's Narrative Density
mental model) — a request for more should almost always route through
option B, not through inventing new sections.

### 7.7 Scroll Frame Test

Mentally divide the experience into frames — Frame 01, Frame 02, Frame
03... — and ask: **if I screenshot each frame, are at least 4–6 of them
meaningfully different?**

```text
FAIL:
Frame 01 → title
Frame 02 → title
Frame 03 → 02 Handling
Frame 04 → 02 Handling
Frame 05 → empty
Frame 06 → empty

PASS:
Frame 01 → water
Frame 02 → fish emerges
Frame 03 → boat
Frame 04 → handling
Frame 05 → ice
Frame 06 → packaging
Frame 07 → route
Frame 08 → arrival
Frame 09 → product
```

Run this again on the actual shipped, rendered result at
`/aesthetic-gate`'s Storytelling Surface Check — a storyboard that
looked right on paper can still fail this test after implementation if
beats got compressed, cut, or watered down along the way.

---

## 8. Best Practices

- Do §7.1's storyboard the same way a film sequence would be
  storyboarded — on paper/in a doc, before any implementation — so
  pacing problems surface while they're still cheap to fix.
- Provide a visible scroll-progress indicator for long scroll-scrubbed
  sequences so users understand they're in an extended interactive
  section, not stuck.
- Test on both trackpad (smooth, variable-speed) and mouse-wheel
  (discrete, chunkier) scroll input — pacing that feels right on one can
  feel broken on the other.
- Keep pinned sections short in actual scroll distance — long pins feel
  like the page is "stuck" more than they feel cinematic.
- Run the Boredom Test (§7.5) and Scroll Frame Test (§7.7) again after
  implementation, not just on the storyboard — beats can get lost
  between plan and build.

---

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

---

## 10. Checklists

- [ ] Every scroll-scrubbed section has a real sequential story to tell
- [ ] Scroll-hijacking reserved for a small number of justified hero
      moments
- [ ] Section remains skippable; normal scroll/back behavior preserved
- [ ] Pacing tested at multiple scroll speeds and input methods
- [ ] Narrative budget respected — not overloaded with competing
      scroll-scrubbed moments
- [ ] Scroll Storyboard (§7.1) completed before implementation started
- [ ] Every major section has a written Narrative Payload (§7.2)
- [ ] Asset Sufficiency Check (§7.3) run before any cinematic sequence
- [ ] Before/During/After (§7.4) filled in for every major animation
- [ ] Boredom Test (§7.5) run at 10% intervals, on paper and again on
      the shipped result
- [ ] Every section's scroll distance matches its narrative density
      (§7.6) — no section is empty relative to the space it claims
- [ ] Scroll Frame Test (§7.7) passes: at least 4–6 of the mentally
      screenshotted frames are meaningfully different
- [ ] Whitespace classified per §6.3 — intentional or narrative silence,
      not unresolved emptiness

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Narrative justification | Scroll effects with no real sequence | Every scroll-scrubbed moment tells a real story |
| Restraint | Whole page scroll-hijacked | Reserved for a few deliberate hero moments |
| User control | No skip/escape option | Fully skippable, normal scroll preserved |
| Pacing robustness | Tuned for one scroll speed only | Tested and solid across speeds/input methods |
| Narrative density | Scroll distance decided before the story; Boredom/Frame Test fail | Every interval earns its distance; both tests pass |
| Payload completeness | Heading + sentence + animation, nothing else | Every section's five Narrative Payload questions answered concretely |

---

## 12. References

- `21-gsap`, `20-framer-motion` — the technical implementation layer
  this skill's storyboard and pacing decisions drive.
- `19-motion-principles` — the underlying "does this answer a why" test
  applied here at the section level, and the source of the Before/
  During/After discipline this skill applies to scroll specifically.
- `45-art-director` — mandatory alongside this skill whenever visual
  metaphor or imagery (not just text/layout) carries the sequence; its
  Imagery Decision Stack is what the Asset Sufficiency Check (§7.3)
  checks coverage against.
- `48-asset-management` — where a genuine asset gap (§7.3) gets routed
  once the story has been simplified, illustrated, or the missing
  assets requested.
- `11-landing-page-design` — the Scope Challenge this skill's Section
  Purpose Density rule (§7.6) extends to scroll distance specifically.
- `34-design-review` — the whole-page Visual Density Test this skill's
  §6.3 classification feeds into at the per-section level.
- `33-awwwards-judge` — the Narrative Craft category and Scroll Frame
  Test this skill's §7.7 is the canonical source of.
- `66-cinematic-scroll-experience` — the production layer for the one
  case where scroll drives a *continuous pre-rendered camera* rather
  than discrete reveals; it executes against this skill's storyboard
  and never substitutes for it. Its §6.1 gate exists to send most
  scroll narratives back here, since a transform-driven sequence tells
  them better and costs a fraction.
- `/aesthetic-gate`'s Storytelling Surface Check — where this skill's
  storyboard gets re-verified against the actual shipped, rendered
  result, not just the plan.

---

**Next in build order:** `23-microinteractions`.
