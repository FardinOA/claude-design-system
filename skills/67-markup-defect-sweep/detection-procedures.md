# Detection Procedures

One section per defect class. Each states what to measure, how to
isolate the cause, and where the repair lands. None of them states what
a surface should look like — a procedure that starts recommending an
appearance has left this skill's lane (`SKILL.md` §2, held in `rationale.md`).

Throughout: **record whether a finding was observed or computed.** If
the session can render, render. If it cannot, show the arithmetic and
label it computed. Reporting a computed line count as an observed one is
the honesty failure `SKILL.md` §11 scores.

---

## 1. Measure collapse — headings rendering over more lines than their role

**What is wrong.** The heading's role (from `11-landing-page-design` §3
or `03-layout-system`) says how it should read. The rendered line count
contradicts it. The cause is almost never the one being adjusted.

**Measure.**

1. Get the role. One spoken statement? Two-beat claim? Editorial deck?
   Without the role there is no target, and a fixed line-count law is an
   anti-pattern (`SKILL.md` §8).
2. Get the *inner* container width at the width under test — content-box,
   after padding, not the section's outer width.
3. Get the rendered font size at that width. If it is a fluid clamp,
   evaluate the clamp at that viewport; do not read the preferred term.
4. Get the face's average advance ratio `k`. Measure it: render a
   representative string in the actual face and weight, divide its width
   by (character count × font size). Display and condensed cuts sit well
   below text-weight sans faces; assuming a single ratio across faces is
   where this calculation usually goes wrong.
5. Compute:

```text
   CPL   ≈  inner-width ÷ ( font-size × k )
   lines ≈  ceil( heading-character-count ÷ CPL )
```

6. Compare against the role. Confirm against the render where possible —
   the computation ignores word boundaries, so a long unbreakable word or
   a deliberate break can move the real count by one.

**Isolate.** Three terms; find which one is furthest from what the role
needs (`SKILL.md` §6.1):

| Term is wrong when | Repair lands in | Do not |
|---|---|---|
| Inner width is narrower than the section's own content column | The container: use the container token the layout specifies | Widen past the layout's declared column — that is a layout change, not a repair |
| Size is pinned at the top of its clamp and the scale has a step that fits | `02-design-tokens` scale step, chosen from the existing scale | Invent an intermediate size |
| Character count exceeds what the role can carry at any sane measure | `18-copywriting` | Shrink type to accommodate copy that is too long for its role |

**Check the reverse defect too.** Body copy and decks fail by being too
*wide* far more often than too narrow. Check both against
`04-typography` §6.2's reading width.

**Also check.** Rendered break positions, not just the count — a heading
at the correct line count can still break mid-clause, which
`04-typography`'s Deliberate Line Breaks model owns.

---

## 2. Grid dead cells

**What is wrong.** A fixed-column composition renders with a void nobody
decided on.

**Measure.**

```text
   occupied  = Σ ( column-span × row-span ) over all items
   available = declared-columns × rows-rendered
   delta     = available − occupied
```

Count `rows-rendered` from the render, not from intent — a grid silently
adding a row is itself the finding.

**Interpret** (`SKILL.md` §6.2):

- `delta > 0` — items do not fill the grid. Resolve to intent: recorded
  negative space, or repair by resizing spans / revisiting item count
  with `03-layout-system`. Never plug it with a filler element.
- `delta == 0` **and a hole is visible** — auto-placement could not fit a
  span in document order and skipped cells, then filled later ones.
  Identify the specific item whose span does not fit at that position.
- `delta < 0` — declared spans exceed the track count; items are
  wrapping into rows nobody specified. Correct the spans.

**On dense packing.** Dense auto-flow can resolve the `delta == 0` case
by backfilling skipped cells. Two conditions before using it:

1. Know which span caused the skip first. Dense flow applied blind turns
   a diagnosable defect into a hidden one.
2. Verify visual order still matches DOM order closely enough that
   reading order and focus order remain sensible. Dense flow *reorders
   visual position without reordering the DOM* — that is exactly the
   divergence `30-accessibility-specialist` cares about, and it is a
   real cost, not a free fix.

Where dense flow would break that correspondence, reorder the items or
fix the span instead.

**Also check.** The composition at every breakpoint where the column
count changes — a grid that interlocks at the widest count frequently
does not at the next one down.

---

## 3. Unreadable interactive labels

**What is wrong.** A label's color is correct against the surface it was
designed on and fails on another surface the same component renders on.

**Measure.**

1. Enumerate every surface each interactive element actually renders on:
   every variant, hover and active states, disabled, inverted/inside a
   dark or image-backed container, and inside any translucent or
   gradient surface where the effective backdrop varies across the
   element.
2. For each, evaluate the label against the thresholds
   `30-accessibility-specialist` sets. This skill holds no thresholds of
   its own.
3. For a label over imagery or a gradient, sample at the worst point
   under the text, not the average.

**Isolate.** Group by cause, not by component (`SKILL.md` §7). The usual
cause is a single inherited color that was never given a value for one
surface — one token defect showing up in six places.

**Repair.** A ramp step from `05-color-system`, or a state token that
exists. Never a one-off hex, and never a text-shadow or scrim added to
rescue a value that should have changed.

**Also check.** Focus indicators against the same surface set, and
whether an ancestor's overflow or clipping is cutting the indicator off.

---

## 4. Horizontal overflow

**What is wrong.** The page scrolls sideways, or a container clips
content that should be reachable.

**Isolate first — this is the rule (`SKILL.md` §5.5).** The goal of the
procedure is a named element, not a disappeared scrollbar.

1. Compare the document's scroll width against its client width to
   confirm the overflow exists at the width under test.
2. Walk the tree and find elements whose right edge exceeds their
   nearest scrolling ancestor's content edge. Comparing each element's
   bounding rectangle against the viewport width is the direct way; walk
   from the outermost container inward so the first hit is the cause,
   not a descendant of the cause.
3. Classify the found element:

| Cause | Repair lands in |
|---|---|
| A transform, translate, or off-canvas start position that never returns | The motion implementation — an animation's resting or starting state extending the layout box is a motion defect (`51-motion-implementation`) |
| A media element or embed wider than its container | The asset/embed's own sizing constraint |
| A negative margin or a fixed width exceeding the container at this breakpoint | The layout at that breakpoint (`13-responsive-design`) |
| A grid or flex item refusing to shrink below its content size | The item's minimum-size behavior, at the item — not the page root |

**Clipping is a decision, not insurance.** Applying clipping to a
specific container whose contents are deliberately allowed to extend past
it is legitimate and gets recorded. Applying it to the page root to make
a scrollbar go away is the anti-pattern: the element still overflows, is
now invisible, and any element that legitimately needs to escape its
container elsewhere on the page is now also clipped.

**Also check.** Whether the page root already carries a clipping rule
from earlier — if so, remove it temporarily to find what it has been
hiding before concluding the page is clean.

---

## 5. Interaction dead zones

**What is wrong.** Something reads as interactive — a card, a media
tile, a row, a thumbnail — and responds to nothing.

**Measure.**

1. List elements that are interactive in fact (they navigate, open,
   submit, select) or in appearance (they sit in a grid of things that
   do, they carry a cursor affordance, they look like a target).
2. For each, record whether there is a hover response, a focus-visible
   response, and a pressed/active response.
3. Record the gap. Do not design the response.

**Route.** Located gaps go to `23-microinteractions` (whether the moment
warrants feedback at all) and `51-motion-implementation` (what the
feedback is and how it is built). `50-motion-craft` holds the values.
Inventing a treatment inside the sweep means the treatment came from
nowhere, which is `SKILL.md` §8's named failure.

**Two findings this procedure produces that are not "add motion".**

- **Appears interactive, is not.** The fix may be removing the
  affordance, not adding a response — a card that is not clickable
  should not look clickable. Route to `09-component-design`.
- **Is interactive, is not reachable.** No focus, no keyboard path, a
  click handler on a non-interactive element. This is blocking and goes
  to `30-accessibility-specialist` immediately, ahead of any hover
  question.

---

## 6. Chrome labels carrying no information

**What is wrong.** Scaffolding from the outline stage — enumerated
section labels, counters above questions, a category word restating the
heading directly beneath it — shipped as if it were content.

**Measure.** Removal test, per element:

1. Delete it.
2. Read the section as a visitor.
3. Is anything now unanswerable, unfindable, or ambiguous?

- **No** → it was chrome. Remove it.
- **Yes** → it was information in the wrong place. It belongs inside the
  content, or as a real navigational affordance. Route to
  `18-copywriting`, or to `43-information-architect` when the thing it
  was carrying is genuinely wayfinding.

**Watch the two legitimate survivors.** An index that a visitor actually
navigates by (a numbered process a person will refer back to by number),
and a label that disambiguates two sections that would otherwise read
identically. Both pass the removal test on their own merits — the test is
what separates them from decoration, which is why the test is the rule
rather than a ban list.

---

## 7. Rhythm collapse

**What is wrong.** Section boundaries stop reading as boundaries. The
page becomes one continuous run of content, or one section's closing
material reads as the next one's opening.

**Measure.** Against `06-spacing-system`'s roles, not by eye:

1. For each boundary, identify which spacing role is in play (section
   separation vs. stack vs. inset) and whether the applied value is that
   role's token.
2. Check the ratio between separation *between* sections and the largest
   gap *within* them. When within-section gaps approach or exceed the
   between-section gap, the boundary stops functioning regardless of the
   absolute values.
3. Check with real content at each width — a boundary that reads
   correctly with short placeholder copy frequently does not with the
   real thing.

**Repair.** A spacing role token. Not an arbitrary value, and not a
divider line added to compensate for spacing that is doing the wrong
job — a rule that exists only to rescue rhythm is a symptom fix.

**Not this skill's call.** *How much* separation a design uses is
`06-spacing-system` and `03-layout-system`'s decision. Whether the
rendered result still functions as a boundary is this skill's.

---

## 8. Unlabeled placeholder assets

**What is wrong.** Placeholder media is indistinguishable from final
media in the markup, so it ships.

**Measure.**

1. Enumerate every image, video, icon, and embed.
2. For each, determine whether it is final, placeholder, or unknown.
   "Unknown" is itself a finding.
3. Confirm every placeholder is marked as one in the markup — a comment
   or a data attribute that greps, consistently applied.

**Report.** List placeholders in the sweep output with location. A
placeholder is not a defect; an *unlabeled* placeholder is, because
nobody can find it later.

**Route.** `48-asset-management` owns naming, the optimization pipeline,
provenance, and licensing. This procedure only establishes that the
distinction is visible in the source.

**Also check.** Alt text on placeholders — placeholder imagery routinely
ships with placeholder or empty alt text that then survives the asset
swap.
