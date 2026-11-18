---
name: typography
description: Use this skill whenever text hierarchy, headings, body copy, the type scale, or typeface selection is being designed or fixed. Trigger on requests like "style this heading," "fix the text hierarchy," "make this more readable," "design the type scale," "pick a font," or any work on headings, body text, or copy-heavy sections — even if the user doesn't say "typography" explicitly.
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

Satellite files hold branch-only material. Every section below that is
not a "moved to" stub applies on every invocation.

| File | What it holds | Read when |
|---|---|---|
| `typeface-selection.md` | §5A.1–§5A.3, §5A.5; the selection items of §4, §7, §8, §10 | Choosing, pairing, changing, or recording a typeface (§6.3 reaches "Query") |
| `rationale.md` | §2 Philosophy, §3 Mental Models | A rule's intent is unclear or its reasoning must be stated |
| `examples.md` | §9 weak vs. strong hierarchy | Explaining a size-only hierarchy |
| `references.md` | §12 sources; status of `google-fonts.csv` and `google-font-licenses.json` | Citing a source, or checking how the font catalog and license file may be used |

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

→ moved to `rationale.md`. Read it when a rule's intent is unclear.

---

## 3. Mental Models

→ moved to `rationale.md`. Read it when a rule's intent is unclear, or for the Anatomy Translation Layer.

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
3. **One Display face, one Text face, maybe one mono face. Never zero
   pairing.** No more than three; no fewer than two. The Display/Text
   split is functional (§5A.3), not stylistic.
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
7. **The defaults are banned.** Inter, Roboto, Open Sans, and
   `system-ui`/`-apple-system` font stacks are not selectable. The only
   exception is an `inspiration-brief.md` that explicitly calls for a
   data-dense, purely utilitarian interface (a dashboard, an admin
   console, a trading terminal) — and even then the reason is written
   into `design-dna.md`, not assumed.
8. *(Principles 8–9, selection-time — anatomy citation, catalog as the
   source of names → moved to `typeface-selection.md` §4. Read them when
   choosing a face; §5's rules carry both on every invocation.)*
10. **Letter-spacing is never left flat.** Display sizes get negative
    tracking; all-caps micro-labels get positive tracking; body stays at
    the family's designed default. A system where everything is
    `letter-spacing: normal` skipped a lever (§5A.4).

---

## 5. Rules

- Never use font-size as the only signal of hierarchy — pair it with at
  least one of weight, color, or spacing.
- Never let body copy exceed ~75 characters per line — cap container
  width regardless of available column width (`03-layout-system`).
- Never use more than two typefaces in a single product (three only if the
  third is a clearly-scoped monospace/data face).
- Never ship a single-family interface. The mandatory architecture is one
  Display face + one Text face (§5A.3). The sole exception is an
  `inspiration-brief.md` that explicitly calls for a mono-family austere
  register, recorded in `design-dna.md`.
- Never select Inter, Roboto, Open Sans, or a `system-ui` / `-apple-system`
  stack. These are forbidden unless `inspiration-brief.md` explicitly
  dictates a data-dense, purely utilitarian interface — and that
  exception is written into `design-dna.md`, never assumed from "it's an
  app."
- Never name a typeface without a structural-anatomy justification —
  stroke model, stroke contrast, x-height proportion, aperture, terminal
  style, width. "Clean," "modern," "readable," "professional," "elegant,"
  and "premium" are not justifications; they describe reception, not
  construction.
- Never invent or recall a family name. Every family is resolved by
  querying `references/knowledge/fonts/google-fonts.csv` with the
  anatomical descriptor from the inspiration evidence (§5A.2), or is a
  licensed foundry face already recorded in `design-dna.md`.
- Never leave letter-spacing flat across the system. Display type takes
  negative tracking, all-caps micro-labels take positive tracking, body
  stays at the designed default (§5A.4).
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

## 5A. Typeface Selection Protocol (mandatory)

This runs **before** any type styling, and its output — two family names,
each with an anatomical rationale and a catalog citation — is recorded in
`design-dna.md`'s Evidence Binding table (`63-design-territories` §5.2)
the same way every other visual decision is. Skipping it and reaching for
a familiar family is the exact failure `CLAUDE.md` §2's first
non-negotiable names.

### 5A.1 Get the descriptor before touching the catalog

→ moved to `typeface-selection.md`. Read it when choosing or changing a face (§6.3 reaches "Query").

### 5A.2 Query the catalog, term for term

→ moved to `typeface-selection.md`. Read it when choosing or changing a face (§6.3 reaches "Query").

### 5A.3 The two-family architecture and its functional split

→ moved to `typeface-selection.md`. Read it when choosing or changing a face (§6.3 reaches "Query").

### 5A.4 Dynamic tracking ramp (no flat letter-spacing)

Letter-spacing scales *against* size — tight where type is big,
loose where it is small and set in caps:

| Role | Size band | Tracking | Why |
|---|---|---|---|
| Hero / display headline | `text-5xl`+ | `-0.02em` to `-0.04em` | Pulls glyphs into a dense architectural block; counteracts the optical gaps that open up at large sizes |
| Section headings | `text-2xl`–`text-4xl` | `-0.01em` to `-0.02em` | Same effect, gentler |
| Body copy | `text-sm`–`text-lg` | `0` (the family's designed default) | The type designer already spaced it for reading; do not touch |
| Small-caps / label text | `text-sm` and below, lowercase | `0` | — |
| All-caps overline / eyebrow / nav label *(set it this way once §8 has confirmed it should exist at all)* | `text-xs`–`text-sm`, uppercase | `+0.06em` to `+0.12em` | Capitals have no ascender/descender rhythm to separate them; without positive tracking they jam and lose legibility |
| All-caps in a button | `text-sm` uppercase | `+0.02em` to `+0.05em` | Lighter, because button labels are short and already isolated |

The values above are `letter-spacing` intents; if `design-tokens` §5.2
defines a tracking token set, use those tokens and this table is the
mapping rationale. What is never acceptable: every text element sitting
at `letter-spacing: normal`, or a global negative tracking applied
uniformly to body and headings alike.

### 5A.5 Record it

→ moved to `typeface-selection.md`. Read it when recording the chosen faces in `design-dna.md`.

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

### 6.3 "What font should I use?" (run this before any styling)

```
Is a default (Inter/Roboto/Open Sans/system-ui) about to get typed?
├─ Yes → Stop. Does inspiration-brief.md explicitly demand a data-dense,
│        purely utilitarian interface?
│        ├─ Yes → Allowed, but record the exception + reason in
│        │        design-dna.md before proceeding.
│        └─ No  → Forbidden (§5, Principle 7). Go get a descriptor.
└─ No default reached for yet → Do you have an anatomical descriptor
   (from inspiration-brief.md, a card.md typography note, or the
   register per §5A.1)?
   ├─ No  → Derive one from design-philosophy §3's register first,
   │        write it down, then proceed. Never query the catalog with
   │        an outcome adjective ("premium," "clean").
   └─ Yes → Query references/knowledge/fonts/google-fonts.csv via
            validators/font-query.sh (§5A.2). If it leaves ≤ 3 families,
            the filter decided: justify the deciding term or drop it.
            Narrow to 2–4 candidates per role, confirm the finer anatomy
            against real typographic knowledge, assign one to Display
            and one to Text (§5A.3), set the tracking ramp (§5A.4), and
            record all of it in design-dna.md (§5A.5).
```

### 6.4 "Should this text be a new type size, or reuse an existing one?"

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

- Default line-height: ~1.2 for large display text (`text-4xl`+), ~1.5 for
  body text (`text-base`/`text-sm`), scaling smoothly between (per
  `design-tokens` §5.2's per-size line-heights).
- Use a measure (max-width) utility on any body-copy container as a
  standing rule, not a per-instance decision — e.g., `max-width: 65ch`.
- Reserve all-caps and heavy letter-spacing for short UI labels
  (navigation, eyebrow text, badges) — never for body copy or long
  headings, where it actively hurts legibility.
- Check every text/background color combination against WCAG contrast
  minimums as part of typography work, not deferred entirely to
  `accessibility-specialist` — it's cheaper to catch at the type-styling
  stage.
- Selection-time practices → moved to `typeface-selection.md` §7. Read them
  when choosing a face.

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
- **The default-font reflex.** Reaching for Inter (or Roboto, or Open
  Sans, or `system-ui`) because it's "safe" and shipping without ever
  writing an anatomical descriptor — the typographic version of the
  centered-hero-with-gradient-orb default `CLAUDE.md` §2 names directly.
- **Flat tracking.** Every text element — hero headline, section title,
  body paragraph, all-caps eyebrow — set at `letter-spacing: normal`,
  leaving the tension lever (§5A.4) entirely unused.
- **Single-word headline accenting.** Italicising, bolding, or
  recolouring one word of a headline to manufacture emphasis. It is the
  most reliable generated-page tell there is, and it almost always means
  the sentence itself isn't carrying the emphasis it's being asked to
  carry — rewrite the line (`18-copywriting`) before styling one word of
  it. The exception is a word doing real semantic work the rest of the
  line doesn't (a product name, a quoted term, a number being contrasted
  with another number), which is a decision about the content, not about
  the headline's temperature.
- **An eyebrow above every heading.** §5A.4 says how to *set* an
  all-caps micro-label; it does not say a heading needs one. A tracked-
  out ALL-CAPS category label stacked above every section title is
  chrome, not hierarchy — the same default `CLAUDE.md` §4 already turns
  off for the hero's eyebrow pill, arriving as type instead of as a
  chip. The test is `64-ai-aesthetic-detector` §4's Cluster 8 strip
  test: remove every one of them and re-read the page. If nothing was
  lost, nothing was being said.
- **Monospace as a texture.** A mono face on small labels because it
  reads as "technical," applied to content with no data, no code, and no
  fixed-width alignment need. Mono is a signal that columns line up or
  characters are countable; used decoratively it spends that signal and
  the next real table has nothing left to say it with.
- **A label restating the content beneath it.** A typographic label
  added above a block that the block's own first line already names —
  structure applied as decoration rather than as information.

---
- Selection-time anti-patterns (buzzword justification, single-family
  shortcut) → moved to `typeface-selection.md` §8. Read them when choosing a face.


## 9. Examples

→ moved to `examples.md`. Read it when explaining a size-only hierarchy.

---

## 10. Checklists

**Before finalizing a type system for a product:** → moved to
`typeface-selection.md` §10. Read it when setting up or changing a product's type system.

**Before shipping any text-heavy surface:**
- [ ] Hierarchy built from 2+ levers (size + weight/color/spacing), not
      size alone
- [ ] Body copy capped at ~50–75 characters per line
- [ ] No all-caps or heavy tracking on body copy or long headings
- [ ] No headline emphasis carried by accenting a single word (§8)
- [ ] Every all-caps micro-label above a heading survives the strip
      test — removing it loses something (§8)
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
| Typeface discipline | 3+ mismatched faces, or a single unexplained face | Exactly 2 faces (rare scoped 3rd) in a Display/Text split, deliberately paired |
| Evidence-based selection | Default font (Inter/Roboto/Open Sans/system-ui) with no recorded exception, or buzzword rationale ("clean," "modern") | Every family cites structural anatomy and a `google-fonts.csv` row, traced to an inspiration/register descriptor that predates the choice |
| Tracking discipline | Every element at `letter-spacing: normal` | Display tight-tracked, all-caps micro-labels loose-tracked, body left at default (§5A.4) |
| Structural correctness | Heading levels chosen for size | Heading levels match real document structure |
| Contrast/accessibility | Some text under contrast minimums | 100% of text/background pairs pass WCAG AA |
| Scale discipline | Arbitrary in-between sizes present | All sizes trace to the defined scale |

---

## 12. References

→ moved to `references.md`. Read it when citing a source or checking how the font catalog may be used.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`,
`03-layout-system`
**Next skill in build order:** `05-color-system` — defines how the color
ramps from `design-tokens` are applied for hierarchy, state, and brand
expression across the surfaces this and the layout skill define.
