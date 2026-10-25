# Skill 67 — Markup Defect Sweep: §2 Philosophy and §3 Mental Models

Rationale behind the rules in `SKILL.md` §4–§5. The operational
measurements are in `detection-procedures.md`.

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
