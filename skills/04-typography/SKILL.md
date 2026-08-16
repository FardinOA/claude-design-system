---
name: typography
description: Use this skill whenever text hierarchy, headings, body copy, or reading experience is being designed — after design-tokens and layout are established, before or during component work. Governs how hierarchy is built from weight, contrast, spacing, color, leading, and tracking rather than font-size alone, defines the named type scale, and sets reading-width and optical-alignment rules. Trigger on requests like "style this heading," "fix the text hierarchy," "make this more readable," "design the type scale," or any front-end work involving headings, body text, or copy-heavy sections — even if the user doesn't say "typography" explicitly. Never build hierarchy with font-size as the only lever.
---

# Skill 04 — Typography

**Role modeled:** Type-focused Senior Product Designer
**Consulted:** after `design-tokens` (type scale exists) and
`layout-system` (structure exists), whenever headings, body copy, or any
text-heavy surface is being designed
**Depends on:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`
**Feeds into:** `09-component-design`, `18-copywriting`,
`11-landing-page-design`

---

## 1. Purpose

Typography is where most of a product's actual reading happens, and where
most hierarchy problems are misdiagnosed as "needs to be bigger." This
skill's job is to make hierarchy a function of several levers working
together — weight, size, color, spacing, leading — so that "bigger" stops
being the only tool reached for, and so body copy is genuinely comfortable
to read rather than just present.

---

## 2. Philosophy

**Hierarchy is multi-dimensional, size is one dimension.** A `text-lg
semibold gray-900` label can outweigh a `text-2xl regular gray-400` heading
despite being smaller, because weight and color contrast are doing more
work than size. Treating font-size as the only hierarchy lever is why
type scales balloon to 15+ sizes — designers reach for a new size every
time they need a new hierarchy level, when weight or color would have
solved it without growing the scale.

**Reading is physical before it's cognitive.** Line length, line height,
and letter spacing determine whether reading feels effortless or
fatiguing before the reader has processed a single word of meaning. These
are not aesthetic details — they're the difference between copy that gets
read and copy that gets skipped.

**Two typefaces, rarely three.** A display/heading face and a body/UI face
is enough for almost any product. A third face (often for
numbers/monospace data) is the outer limit. Every additional face is
another set of loading, pairing, and consistency problems for diminishing
identity return.

**Type sets tone before anyone reads a word.** A geometric sans reads
differently than a humanist sans, which reads differently than a serif —
readers register "trustworthy," "playful," "premium," "technical" from
typeface choice alone, often before conscious reading starts. This choice
should trace directly to the emotional register (`design-philosophy` §3).

---

## 3. Mental Models

**The Hierarchy Toolkit.** Five independent levers, used in combination:
size (from the type scale), weight (4 steps, per `design-tokens` §5.2),
color/contrast (semantic text tokens), spacing (proximity and whitespace
around text), and leading/tracking (line-height and letter-spacing).
Strong hierarchy usually moves 2–3 levers together (bigger + bolder +
higher contrast) rather than relying on one.

**Optical Line Length.** Comfortable reading sits around 50–75 characters
per line (roughly 60–70 as a sweet spot) for body text. Below ~45,
reading feels choppy (eyes bounce too often); above ~85, readers lose
their place on the line return. This is a hard constraint, not a
preference — it should cap `max-width` on any body-copy container
regardless of how wide the layout column is.

**Leading Scales Inversely with Size.** Larger text needs proportionally
*less* line-height (tight leading on a `text-5xl` headline looks
intentional; the same ratio on `text-sm` body copy feels cramped and hard
to read). Smaller text needs proportionally *more* line-height. This is
why the type scale in `design-tokens` §5.2 pairs each size with its own
line-height rather than a single global ratio.

**Contrast Does Double Duty.** Color contrast (dark text vs. light text)
communicates both readability (accessibility) and hierarchy (primary vs.
secondary vs. muted) simultaneously — see `color-system` and
`accessibility-specialist` for the minimum-contrast floor this must never
go below regardless of hierarchy intent.

**Line Breaks Are Composed, Not Left to the Container.** A large display
headline (`text-4xl` and above) that wraps across multiple lines should
break where the *phrasing* naturally pauses, not wherever a fixed
container width happens to force a wrap. "Your phone / is now the /
loudest thing / in the room" breaks mid-clause — the eye has to hold
"is now the" incomplete until the next line resolves it, which reads as
accidental, not composed. The same words broken at clause boundaries
("Your phone is now / the loudest thing / in the room") read as
deliberate because each line is a complete thought. This is a real
readability cost, not a stylistic nitpick — check it explicitly at
every breakpoint a headline actually renders at, since a break that
works at one width can land mid-clause at another.

---

## 4. Principles

1. **Never reach for a new size when weight or color would do the job.**
   The type scale should stay closed (per `design-tokens` §5.2) —
   hierarchy problems are usually solved by combining levers, not adding
   sizes.
2. **Body copy optimizes for reading, not for filling space.** Line
   length, line height, and paragraph spacing are chosen for comfortable
   reading, full stop — never stretched to fill a wider column just
   because the column is wide.
3. **One display face, one body face, maybe one mono face.** No more.
4. **Weight communicates importance more efficiently than size.** A
   `semibold` word among `regular` text draws the eye without disrupting
   the reading rhythm the way a size jump does.
5. **Tone is chosen once, deliberately, and applied consistently** — the
   typeface pairing traces to the emotional register, not to what looked
   good in isolation.
6. **Headings are structure, not decoration.** Heading levels (`h1`…`h4`)
   map to actual document/information structure, not to "whatever size
   looks right visually" — semantic correctness and visual hierarchy
   should agree, not fight (see `accessibility-specialist`).

---

## 5. Rules

- Never use font-size as the only signal of hierarchy — pair it with at
  least one of weight, color, or spacing.
- Never let body copy exceed ~75 characters per line — cap container
  width regardless of available column width (`03-layout-system`).
- Never use more than two typefaces in a single product (three only if the
  third is a clearly-scoped monospace/data face).
- Never set body text below `text-sm` (14px) for primary reading content;
  smaller sizes are reserved for genuinely secondary/meta text (timestamps,
  captions).
- Never use a heading level for visual size alone when it breaks document
  structure (e.g., using `<h2>` styling on something that is semantically
  a paragraph) — see `accessibility-specialist` for why this matters
  beyond aesthetics.
- Never apply letter-spacing tightening to body text at small sizes — it
  reduces legibility. Tracking adjustments are for large display type or
  all-caps labels only.
- Never let text color drop below the accessibility contrast floor for the
  sake of a "softer" hierarchy look — use size/weight instead of
  under-contrasting text.
- Never leave a multi-line display headline's break points to whatever
  the container width happens to produce — check the actual rendered
  break at every breakpoint it appears at, and force a break (e.g. a
  manual `<br>` at the phrase boundary) if the natural wrap lands
  mid-clause.

---

## 6. Decision Trees

### 6.1 "I need this to look more important — what do I change?"

```
Is it already the largest thing nearby?
├─ Yes → Don't increase size further. Increase weight and/or contrast
│        instead (Principle 4).
└─ No  → Could weight/color alone achieve the needed distinction without
         a size change?
         ├─ Yes → Use weight/color. Preserve the closed type scale.
         └─ No  → Move to the next size step up (not an arbitrary
                  in-between value) and re-evaluate.
```

### 6.2 "What line length/width should this text block be?"

```
Is this primary reading content (paragraphs, articles, descriptions)?
├─ Yes → Cap width so lines land in the 50–75 character range,
         regardless of the layout column's actual width.
└─ No, it's a heading/label/short UI text → Line-length constraint
   doesn't apply the same way; optimize for the layout's visual balance
   instead (03-layout-system).
```

### 6.3 "Should this text be a new type size, or reuse an existing one?"

```
Does an existing scale step (design-tokens §5.2) work once combined with
weight/color adjustments?
├─ Yes → Use it. This is true almost always.
└─ No, genuinely no step fits even combined with other levers →
   This is rare enough to be a signal the type scale itself may need
   revisiting — flag it, don't just add an ad hoc size.
```

---

## 7. Best Practices

- Pick the typeface pairing before any layout work starts, and test it
  against a real headline + real paragraph of the product's actual
  content — not lorem ipsum, which hides pairing problems that emerge
  with real word lengths and punctuation.
- Default line-height: ~1.2 for large display text (`text-4xl`+), ~1.5 for
  body text (`text-base`/`text-sm`), scaling smoothly between (per
  `design-tokens` §5.2's per-size line-heights).
- Use a measure (max-width) utility on any body-copy container as a
  standing rule, not a per-instance decision — e.g., `max-width: 65ch`.
- Reserve all-caps and heavy letter-spacing for short UI labels
  (navigation, eyebrow text, badges) — never for body copy or long
  headings, where it actively hurts legibility.
- When pairing a display and body face, look for either strong contrast
  (serif display + sans body, or vice versa) or a shared structural DNA
  (same foundry/system, different optical sizes) — awkward pairings
  usually sit in the middle: similar-but-not-matching sans-serifs.
- Check every text/background color combination against WCAG contrast
  minimums as part of typography work, not deferred entirely to
  `accessibility-specialist` — it's cheaper to catch at the type-styling
  stage.

---

## 8. Anti-patterns

- **Font-size as the only hierarchy tool.** A page where every heading
  level is just "one size bigger than the last," with identical weight and
  color throughout — flat, undifferentiated hierarchy despite varying
  sizes.
- **Line length ignoring column width.** Body paragraphs stretched to a
  100+ character line because the layout column happens to be wide —
  technically filled, practically unreadable.
- **Typeface zoo.** Three, four, five typefaces across a single product
  because each new feature picked whatever "felt right" in isolation.
- **All-caps body copy or long headings.** Reads as shouting and is
  measurably harder to read at length — reserve for short labels only.
- **Arbitrary in-between sizes.** `text-[22px]` invented because
  `text-xl` (20px) felt "slightly too small" and `text-2xl` (24px) felt
  "slightly too big" — a token-system leak (`design-tokens` §9).
- **Heading levels chosen for size, not structure.** Using `<h3>` because
  it happened to render at the right visual size, breaking the actual
  document outline a screen reader or SEO crawler relies on.
- **Mid-clause line breaks.** A hero headline wrapping wherever the
  container width forces it, splitting a phrase across lines in a way
  that reads as accidental rather than composed — e.g. "is now the"
  isolated on its own line, incomplete until the next one resolves it.

---

## 9. Examples

**Weak hierarchy (size-only):**
> Page title: `text-3xl regular gray-900`. Section heading: `text-2xl
> regular gray-900`. Card title: `text-xl regular gray-900`. Body:
> `text-lg regular gray-900`. Every level uses the same weight and color —
> only size differs, so the hierarchy reads as flat and mushy despite four
> distinct sizes being used.

**Strong hierarchy (multi-lever):**
> Page title: `text-4xl bold gray-900`, tight leading. Section heading:
> `text-xl semibold gray-900`, generous space above (`spacing-12`) to
> separate it from the prior section (proximity per `03-layout-system`).
> Card title: `text-base semibold gray-900`. Body: `text-base regular
> gray-600` — one full contrast step down from headings, at 65ch max-width.
> Four levels are unmistakably distinct despite spanning a narrower size
> range, because weight, color, and spacing are all doing hierarchy work
> alongside size.

---

## 10. Checklists

**Before finalizing a type system for a product:**
- [ ] Typeface pairing tested against real content, not lorem ipsum
- [ ] Pairing traces to the emotional register (design-philosophy §3)
- [ ] No more than 2 typefaces (3 if a scoped mono face)
- [ ] Every scale step has a defined, size-appropriate line-height

**Before shipping any text-heavy surface:**
- [ ] Hierarchy built from 2+ levers (size + weight/color/spacing), not
      size alone
- [ ] Body copy capped at ~50–75 characters per line
- [ ] No all-caps or heavy tracking on body copy or long headings
- [ ] Heading levels match actual document structure, not just visual
      size
- [ ] Every text/background pairing passes accessibility contrast
      minimums
- [ ] No arbitrary in-between font sizes outside the defined scale
- [ ] Any multi-line display headline's actual rendered break points
      checked at every breakpoint — no line isolates an incomplete
      clause

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Hierarchy mechanism | Size is the only lever used | Size, weight, color, spacing combine deliberately |
| Readability | Lines too long/short, cramped or loose leading | Line length and leading tuned for comfortable reading |
| Typeface discipline | 3+ mismatched faces | 1–2 faces (rare scoped 3rd), deliberately paired |
| Structural correctness | Heading levels chosen for size | Heading levels match real document structure |
| Contrast/accessibility | Some text under contrast minimums | 100% of text/background pairs pass WCAG AA |
| Scale discipline | Arbitrary in-between sizes present | All sizes trace to the defined scale |

---

## 12. References

- Butterick's Practical Typography — line length, leading, and pairing
  fundamentals in practical, non-academic form.
- Refactoring UI (Wathan & Schoger) — hierarchy-through-weight-and-color
  techniques; see `references/refactoring-ui.md`.
- WCAG 2.1/2.2 contrast guidelines — see `30-accessibility-specialist` for
  the enforced minimums this skill must never violate.
- Robert Bringhurst, *The Elements of Typographic Style* — the classical
  reference for measure, leading, and type pairing.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/fonts/google-fonts.csv` — 1934 Google Fonts
  families with category, stroke, variable axes, subsets, and
  popularity rank. Consult it **after** the register and pairing
  intent are decided, to find families that satisfy them. Never scan
  the catalog first and reason backwards to a rationale — that inverts
  §1.4's sequence and produces a font chosen for availability rather
  than for the product. Advisory per CLAUDE.md §7 tier 5.
- `references/knowledge/fonts/google-font-licenses.json` — resolved
  per-family license (OFL / Apache 2.0 / Ubuntu Font License) from
  `google/fonts`. Check it before a family ships; see
  `48-asset-management`.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`
**Next skill in build order:** `05-color-system` — defines how the color
ramps from `design-tokens` are applied for hierarchy, state, and brand
expression across the surfaces this and the layout skill define.
