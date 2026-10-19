---
name: markup-defect-sweep
description: The build-layer verification pass for defects that survive correct design decisions — a headline collapsing to six lines because its container measure is narrower than its type scale assumes, dead cells left by grid auto-placement, an interactive label that inherits a color it is invisible against, horizontal overflow leaked by a transform, media that reads as interactive and responds to nothing, enumerated chrome labels that carry no information, section boundaries that stopped reading as boundaries, and placeholder assets shipped as if final. Runs against emitted markup and the rendered result, never against a design decision — it owns detection and repair of the gap between what was decided and what shipped. Trigger on requests like "why is my hero headline wrapping five times," "there is a blank cell in this grid," "the page scrolls sideways and I cannot find what is causing it," "this button text is invisible on the dark variant," "review this component for layout defects," or automatically after implementing any substantial surface, before `34-design-review`. It never selects a typeface, a hero composition, a palette, an animation library, or a section order — every one of those belongs to a skill upstream of it.
---

# Skill 67 — Markup Defect Sweep

**Role modeled:** The senior engineer who receives a correctly designed
surface, opens it in a browser at three widths, and finds the eleven
things that are wrong with the *build* — none of which are disagreements
with the design.

**Consulted:** during implementation, after each substantial surface is
built, and again as an input to `34-design-review` / `/aesthetic-gate`.
Never before a design decision exists — this skill has no opinion about
what a surface should look like, and a request for one is a routing
error (§6.5).

**Depends on:** `04-typography` (the type scale, measure model, and
Deliberate Line Breaks — this skill checks the *rendered* result against
what §6.2 specified, it does not set the scale), `03-layout-system` (the
grid the interlock check is run against), `06-spacing-system` (the
spacing roles a rhythm defect is measured against), `02-design-tokens`
(any repair must land on a token, never a raw value),
`30-accessibility-specialist` (owns every contrast threshold this skill
sweeps for), `11-landing-page-design` §3 (owns hero composition; this
skill only measures what that composition rendered as).

**Feeds into:** `34-design-review` (a surface arriving with these
defects unresolved wastes the reviewer's attention on build noise
instead of design), `35-code-review`, `13-responsive-design` (defects
found only at one width are handed back to it), `51-motion-
implementation` (interaction-response gaps are handed off, not built
here), `/aesthetic-gate`.

| File | Covers |
|---|---|
| `detection-procedures.md` | The measurement for each defect class — what to compute, what to inspect, and how to isolate the offending element rather than mask it |
| `attribution.md` | Provenance, and what from the source material was deliberately not adopted |

---

## 1. Purpose

Every skill upstream of this one decides something: what the product is,
what journey it offers, which visual territory expresses it, what the
tokens are, what the hero's composition should be, which typeface, which
animation and why. Those decisions can all be right and the shipped
markup can still be visibly broken, because a decision and its emitted
result are different artifacts.

A headline can be the correct headline, in the correct typeface, at the
correct scale step, and render as six ragged lines because the container
it landed in is narrower than the scale assumed. A bento composition can
have exactly the right four cards and render with a hole in it because
auto-placement could not fit the third span. A button can be the correct
call to action in a token color and be unreadable on one of its three
surfaces.

None of those is a design failure, and none of them is caught by
reviewing the design. They are caught by measuring the build. That is
what this skill does, and it is the only thing it does.

---

## 2. Philosophy

**Detection, never direction.** This skill finds and repairs defects. It
does not choose typefaces, hero shapes, palettes, section orders,
animation libraries, or image sources. Every time a sweep concludes "and
therefore it should look like X," the sweep has left its lane and X is an
aesthetic default arriving through a verification door — the exact
substitution `CLAUDE.md` §8 exists to prevent. The output of a sweep is a
defect list, not a redesign.

**A defect is a measurable discrepancy, not a preference.** "This
headline wraps to six lines when its role requires it to read as one
statement" is a defect: the line count is countable and the requirement
came from upstream. "This headline should be bigger" is a preference, and
it is not this skill's to hold. Every entry in the catalog below has a
measurement attached for exactly this reason — if a finding cannot be
stated as a number, a ratio, or a rendered fact, it belongs to
`34-design-review`, not here.

**Repair at the cause, not the symptom.** Horizontal overflow is the
clearest case: `overflow-x: hidden` on a page root makes the scrollbar
disappear and leaves the element that overflows still overflowing, now
clipped and unfindable. Every procedure in `detection-procedures.md`
isolates the offending element first. A masking fix is recorded as a
deliberate, stated decision or it is not applied.

**Verify at the rendered layer.** A line count read off the source is a
guess; the same markup wraps differently at three widths, in two
typefaces, and with real copy instead of the placeholder. Where the
session can actually render, render. Where it cannot, the finding is
recorded as computed-not-observed, with the arithmetic shown, the same
discipline `39-website-case-study`'s Observation Capability Check applies
to a third-party site.

**The build layer has no house style.** Two products correctly designed
in two different directions should exit this sweep still looking nothing
alike. If a sweep is making surfaces converge, it is prescribing, and
that is a bug in how it is being applied.

---

## 3. Mental Models

**Decision → emission → render.** Three artifacts, two gaps:

```text
   DECISION                EMISSION                 RENDER
   (upstream skills)       (the markup)             (the browser)
        │                       │                        │
        │  ── gap 1 ──▶         │   ── gap 2 ──▶         │
        │  the decision         │   the markup           │
        │  was not fully        │   does not             │
        │  expressed            │   resolve as           │
        │                       │   assumed              │
        └───────────────────────┴────────────────────────┘
                    both gaps are this skill's
```

Gap 1 is a translation loss: the composition said "one spoken statement"
and the markup gave it a measure that cannot hold one. Gap 2 is a
resolution surprise: the markup is reasonable and the browser's
auto-placement, inheritance, or transform produced something else. Both
are build defects. Neither is a reason to revisit the decision — that
only happens if repair proves the decision itself was unbuildable, which
is a `DESIGN DNA CONFLICT` or a `SPEC CONFLICT` to raise, not to resolve
silently (`CLAUDE.md` §1.2, §1.4).

**Measure is the hidden variable in every wrap complaint.** Line count is
not a property of a headline; it is the result of three things, only one
of which is usually being adjusted:

```text
   lines  ≈  ceil( characters ÷ characters-per-line )

   characters-per-line  ≈  container-width ÷ ( font-size × k )

     k = the family's average advance width as a fraction of its
         size — roughly 0.45–0.58 for text-weight sans faces, lower
         for condensed and display cuts, higher for wide ones.
         Measure it for the face in use; do not assume it.
```

So the levers are container width, font size, and copy length — and a
wrap complaint answered by changing only the font size has used one of
three. `detection-procedures.md` §1 turns this into the actual check.

**Grid area conservation.** In a fixed-column grid, dead cells are
arithmetic, not luck:

```text
   occupied  =  Σ ( column-span × row-span )  over all items
   available =  columns × rows-rendered

   available − occupied  =  dead cells
```

A non-zero difference is a defect *or* a stated compositional choice
(deliberate negative space in a grid is legitimate — `03-layout-system`
§6.3). The sweep's job is to force that to be one or the other, never an
accident. Note the arithmetic is necessary, not sufficient: items can sum
correctly and still leave holes when auto-placement cannot fit a span in
document order, which is why the procedure inspects placement and not
only the sum.

**Chrome versus information.** An element carries information if removing
it loses something a visitor needed. An enumerated section label
("SECTION 01"), a counter above a question, a category word restating the
heading directly beneath it — these are scaffolding from the outline
stage that survived into the build. The test is removal, not taste: take
it out, read the section, and check whether anything is now unanswerable.
If nothing is, it was chrome. If something is, it was information badly
placed, and it belongs inside the content — a question for `18-copywriting`.

**Interactive affordance debt.** An element that looks pressable, opens
something, or navigates somewhere owes the visitor a response to hover,
focus, and press. A sweep records where that response is missing; it does
not decide what the response should be. That is `23-microinteractions`
and `51-motion-implementation`, and handing them a located gap is more
useful than inventing a duration here.

---

## 4. Principles

- **Every finding carries a measurement.** A number, a ratio, a computed
  line count, a rendered observation. No adjectives.
- **Every repair lands on a token.** A measure fix uses a container
  token, a spacing fix uses a spacing role, a color fix uses a ramp step
  (`02-design-tokens`, `05-color-system`). A sweep that introduces raw
  values has traded one defect for another.
- **Isolate before you fix.** Especially for overflow and contrast, where
  the cheap global fix hides the cause permanently.
- **Report what was checked and could not be observed.** A sweep that
  silently skips the widths it could not render is worse than one that
  says so.
- **Hand off rather than expand.** Motion gaps go to motion skills, copy
  gaps to copywriting, contrast thresholds to accessibility, responsive
  divergence to responsive design. This skill locates; the owner decides.
- **Deliberate is not defective.** Asymmetric voids, a deliberately long
  headline, an intentionally unstyled element — all legitimate when
  stated. The sweep converts accidents into decisions; it does not
  overrule decisions.

---

## 5. Rules

1. **Never select a typeface, palette, hero composition, section order,
   layout archetype, or animation library in this skill.** Those are
   `04-typography` §5A, `05-color-system`, `11-landing-page-design` §3,
   `65-experience-strategist`, `03-layout-system`, and `51-motion-
   implementation` respectively. A sweep that answers one of these has
   violated `CLAUDE.md` §2's first non-negotiable by supplying a default
   with no product evidence behind it.
2. **Never randomize to satisfy a check.** Rotating layouts, cycling
   typefaces, or seeding a selection to force variety is explicitly
   forbidden by `CLAUDE.md` §8.3 — a decision made by a random number is
   as unbound from the product as a decision copied from an example.
3. **A headline's rendered line count is checked against its stated
   role**, not against a fixed number. A headline meant to read as one
   spoken statement and rendering as five ragged lines is a defect at any
   line count; an editorial deck deliberately set over six lines is not.
   The role comes from `11-landing-page-design` §3 and `04-typography`;
   this skill checks against it (`detection-procedures.md` §1).
4. **Dead cells are resolved to intent.** Either the void is a stated
   compositional decision recorded where the layout was decided, or it is
   repaired. "It looked fine" is not a resolution.
5. **`overflow-x: hidden` is never the first response to horizontal
   overflow.** Isolate the overflowing element first
   (`detection-procedures.md` §4). Apply clipping only as a stated
   decision about a specific container, never as page-root insurance.
6. **Interactive labels are swept against every surface they render on**,
   including hover, disabled, and inverted variants, and against the
   thresholds `30-accessibility-specialist` sets — this skill does not
   hold its own contrast numbers.
7. **Placeholder assets are labeled as placeholders in the markup** and
   listed in the sweep output. A placeholder that ships unlabeled is a
   defect regardless of how good it looks (`48-asset-management`).
   `validators/asset-sufficiency.sh` runs this check on every
   design-surface write and standalone against a directory; the
   `data-placeholder` label is what clears it, and a slot whose role has
   no row in `design-dna.md`'s Imagery Sources is routed upstream, not
   labeled.
8. **A defect found at one viewport is reported with the viewport.** A
   finding without a width is not reproducible, and the fix will be
   applied at the wrong breakpoint.
9. **The sweep runs before `34-design-review`, not instead of it.**
   Clearing this skill means the build no longer obscures the design; it
   says nothing about whether the design is good.

---

## 6. Decision Trees

### 6.1 "This heading wraps too many times — what do I change?"

```text
What role did the composition give this heading?
├─ Read as one statement / two at most (a hero claim, a CTA)
│   └─ Compute CPL for the actual container and face (§3, procedures §1).
│      Which term is furthest from what the role needs?
│      ├─ Container is narrower than the section's own content column
│      │    → the container is the defect; widen to the container token
│      │      the layout actually specifies.
│      ├─ Font size is at the top of its clamp at this width
│      │    → the scale step is being asked to do a job one step down
│      │      does better; check against 04-typography's scale before
│      │      inventing a size.
│      └─ Copy is longer than the role
│           → this is a copy defect, not a layout one → 18-copywriting.
│             Do not solve a 14-word headline by shrinking type.
└─ Read as a paragraph / editorial deck
    └─ Not a defect. Check measure against 04-typography §6.2's reading
       width instead — too WIDE is the likelier failure here.
```

### 6.2 "There is an empty cell in this grid."

```text
Run the area arithmetic (§3).
├─ occupied == available, hole still present
│    → auto-placement could not fit a span in document order.
│      Fix by reordering items or correcting the span that does not
│      fit. Dense packing may resolve it — but only after you know
│      which span was the problem, because dense flow reorders visual
│      sequence and that can break reading order and focus order.
├─ occupied < available
│    → items genuinely do not fill the grid. Ask which:
│      ├─ Intended negative space → record it where the layout was
│      │    decided; not a defect (03-layout-system §6.3).
│      └─ Unintended → resize spans, or reconsider item count with
│           03-layout-system. Do NOT add a filler card to plug it;
│           an element with no job is a worse defect than a void.
└─ occupied > available
     → spans exceed the track count; the grid is silently adding rows.
       Correct the spans against the declared column count.
```

### 6.3 "Which of these findings is actually blocking?"

```text
Does it fail an accessibility threshold (contrast, target size,
focus visibility, reduced motion)?
└─ YES → blocking. CLAUDE.md §3 puts accessibility above aesthetics
         regardless of where the finding came from.
Does it make content unreadable, unreachable, or lost at any
supported viewport?
└─ YES → blocking.
Does it leak overflow or shift layout?
└─ YES → blocking; it degrades every other surface it touches.
Is it chrome, rhythm, or affordance polish?
└─ Report it; it is real, and it is not a release blocker on its own.
   Bundle these and hand them across in one pass rather than
   trickling them into review.
```

### 6.4 "Should this be swept at all?"

```text
Is there emitted markup or a rendered surface?
├─ NO  → nothing to sweep. If the request is really "what should this
│        look like," route to 63-design-territories / 11-landing-page-
│        design / 03-layout-system. Answering it here would be this
│        skill inventing art direction.
└─ YES → sweep. Scope it: a single component sweeps §1, §3, §5, §6 of
         the catalog; a full page adds §2, §4, §7, §8.
```

### 6.5 "The sweep wants to change something the design decided."

```text
Is the decision unbuildable as specified, or merely inconvenient?
├─ Inconvenient → build it. A sweep does not get to simplify a
│    composition because the markup is fiddly.
└─ Genuinely unbuildable (the specified measure cannot hold the
     specified copy at the specified scale at a supported width)
     → raise it as a conflict to the owning skill, with the
       arithmetic. Per CLAUDE.md §1.2/§1.4 this is stated and
       resolved, never quietly reinterpreted into something easier.
```

---

## 7. Best Practices

- **Sweep at three widths minimum** — the narrowest supported, one
  mid-range, and the widest the layout is designed for. Most measure and
  overflow defects live at exactly one of them.
- **Sweep with real copy.** Placeholder text of a convenient length hides
  every measure defect this skill exists to find; `34-design-review` §7
  makes the same point about hierarchy.
- **Compute before you adjust.** The arithmetic in §3 tells you which of
  three levers is wrong. Adjusting the most convenient one is how a
  headline ends up too small *and* still wrapping badly.
- **Group findings by cause, not by location.** Six components with an
  unreadable label on the inverted surface are one token defect, not six
  component defects.
- **Record what could not be observed.** If the session cannot render,
  say which findings are computed and show the numbers.
- **Re-sweep after repair.** Widening a container changes line counts
  elsewhere; fixing spans changes what auto-placement does downstream.
  One pass is a first pass.
- **Keep the output short and located.** File, line, viewport,
  measurement, proposed repair, owning skill. A sweep that reads like an
  essay does not get acted on.

---

## 8. Anti-patterns

- **Prescribing a look from the sweep.** "While fixing the wrap I also
  gave it a gradient." The sweep found a defect; it did not acquire art
  direction. This is the failure mode this skill is most exposed to.
- **A fixed line-count law.** "Headlines must never exceed three lines"
  applied to an editorial deck produces a worse page than the wrap did.
  The role decides the target; the sweep checks against the role.
- **`overflow-x: hidden` as a reflex.** Hides the symptom, keeps the
  cause, and makes the next person's job harder — now the offending
  element is invisible as well as wrong.
- **Filling a grid hole with a card that has no job.** A void with a
  reason beats an element without one, every time.
- **Adding motion to close an affordance gap without routing it.**
  Inventing a hover treatment inside a sweep means the treatment came
  from nowhere. Locate it, hand it to the motion skills.
- **Raw values in repairs.** A measure fixed with an arbitrary pixel
  width has replaced a visible defect with an invisible one
  (`CLAUDE.md` §2's tokens-before-values).
- **Sweeping the source instead of the render** and reporting line counts
  as fact. They are computed; say so.
- **Treating a sweep as a review.** Clearing every defect here says the
  build is clean, not that the design is right. `34-design-review`,
  `64-ai-aesthetic-detector`, and `/aesthetic-gate` are unaffected by a
  clean sweep.
- **Deferring the sweep to the end of the project.** These defects
  compound: a measure problem in a shared component is repeated
  everywhere it is used before anyone measures it once.

---

## 9. Examples

> **ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT.** The numbers below
> demonstrate the arithmetic. They are not target values, recommended
> sizes, or a preferred composition. Two correct surfaces will produce
> entirely different numbers here.

**A measure finding, written as this skill writes findings.**

```text
Finding      Hero heading renders 5 lines at 1280px
Role         "One spoken statement" (11-landing-page-design §3 row 1)
Measured     container 448px inner; face advance ratio ~0.52 measured
             from the rendered face; size 56px at this width
             → CPL ≈ 448 ÷ (56 × 0.52) ≈ 15 characters
             → 71-character headline ÷ 15 ≈ 5 lines
Diagnosis    Container, not size. The section's own content column is
             considerably wider than the box the heading was placed in;
             the heading inherited a narrower prose container.
Repair       Move the heading onto the section's content container
             token; leave the scale step unchanged.
Re-check     Recomputed and re-rendered at all three widths.
Owner        This skill (build-layer); no upstream decision changed.
Evidence     Observed in browser at 3 widths.
```

Note what the finding does *not* do: it does not propose a different
typeface, a smaller scale step, or a rewritten headline, and it does not
name a utility class as the answer. It names the term of the equation
that was wrong.

**The same procedure reaching the opposite conclusion.** A second
surface, same defect class:

```text
Finding      Section heading renders 4 lines at 1440px
Role         Editorial deck, intended to read as a paragraph-scale
             statement (03-layout-system §6.3 records the intent)
Measured     CPL ≈ 52; 190-character deck ÷ 52 ≈ 4 lines
Diagnosis    Not a defect. Measure sits inside 04-typography §6.2's
             reading width; the line count matches the stated role.
Repair       None. Recorded as checked so it is not re-raised.
```

Two runs of one procedure, opposite outcomes, because the role differed —
which is the only reason the procedure is worth having.

---

## 10. Checklists

**Per component**
- [ ] Headings: rendered line count checked against stated role at each
      supported width
- [ ] Body text: measure inside the reading-width range `04-typography`
      §6.2 specifies
- [ ] Interactive labels: legible on every surface and state the
      component renders on, against `30-accessibility-specialist`'s
      thresholds
- [ ] Focus visible and not clipped by an ancestor's overflow rule
- [ ] Anything that looks interactive responds to hover, focus, and press
      — or the gap is logged and routed
- [ ] No raw values introduced by any repair

**Per page**
- [ ] Grid area arithmetic run on every fixed-column composition; each
      non-zero difference resolved to intent
- [ ] Auto-placement inspected where dense packing is in use — visual
      order still matches reading and focus order
- [ ] No horizontal overflow at any supported width, and no page-root
      clipping used to achieve that
- [ ] Section boundaries still read as boundaries with real content
      (`06-spacing-system` roles, not eyeballed gaps)
- [ ] Enumerated/category chrome labels removal-tested; survivors carry
      information
- [ ] Placeholder assets labeled in markup and listed in the output
- [ ] Findings grouped by cause, each with file, line, viewport,
      measurement, repair, owner

**Before handing to review**
- [ ] Re-swept after repairs; no new defects introduced
- [ ] Computed-vs-observed stated for every finding
- [ ] Blocking set (§6.3) empty
- [ ] Non-blocking set handed across in one pass
- [ ] No aesthetic decision was made anywhere in this sweep

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Lane discipline | The sweep changed how the surface looks | Every repair traced to a measured defect; no aesthetic decision made |
| Measurement | Findings stated as impressions | Every finding carries a number, ratio, or rendered fact |
| Cause vs. symptom | Overflow hidden, hole plugged with filler | Offending element isolated; repair applied at the cause |
| Role awareness | A fixed line-count law applied everywhere | Each heading checked against the role its composition gave it |
| Token discipline | Raw widths and colors introduced while repairing | Every repair lands on an existing token |
| Coverage | One viewport, placeholder copy | Three widths minimum, real content, viewport recorded per finding |
| Honesty | Computed line counts reported as observed | Observation capability stated; computed findings show the arithmetic |
| Handoff | Motion, copy, and a11y decisions invented inline | Gaps located and routed to the skills that own them |
| Re-sweep | One pass, shipped | Re-swept after repair; downstream effects checked |

---

## 12. References

- `04-typography` §5A, §6.2 — owns typeface selection and reading width;
  this skill checks rendered results against them and never sets either.
- `11-landing-page-design` §3 — owns hero composition and the role a
  heading is given; the source of every line-count target here.
- `03-layout-system` §6.3, §6.5 — owns grid structure and whether a void
  is intentional negative space.
- `06-spacing-system` — owns the spacing roles a rhythm defect is
  measured against.
- `02-design-tokens`, `05-color-system` — every repair lands here.
- `30-accessibility-specialist` — owns all contrast, target-size, focus,
  and reduced-motion thresholds this skill sweeps for.
- `13-responsive-design` — receives defects that appear at only one
  width as a breakpoint question.
- `23-microinteractions`, `51-motion-implementation` — receive located
  affordance gaps; decide the response.
- `18-copywriting` — receives copy-length findings; a 14-word headline is
  a copy decision, not a layout one.
- `48-asset-management` — owns placeholder policy, naming, and licensing.
- `34-design-review`, `64-ai-aesthetic-detector`, `/aesthetic-gate` — run
  after this skill and are not satisfied by it.
- `39-website-case-study` §Observation Capability Check — the model for
  this skill's computed-vs-observed honesty rule.
- `detection-procedures.md` — the per-defect measurement procedures.
- `attribution.md` — provenance, and what was deliberately not adopted.
