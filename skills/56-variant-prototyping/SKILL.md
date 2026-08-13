---
name: variant-prototyping
description: Build multiple genuinely different versions of a described UI piece, rendered behind a visual picker so the user can flip through them live and promote the one that feels right. Explicit-invocation only (see §1) — a divergence tool for when the right answer should be judged live, not debated in the abstract. Does not review existing UI (no `review-animations` skill exists in this plugin yet), plan fixes for it (`/improve-animations`), or choose dependencies (`55-frontend-library-picks`). Three tints of the same idea waste the picker — every variant must be a direction defensible on its own, and every variant must meet the full production craft bar, not a rough sketch of it.
disable-model-invocation: true
---

# Skill 56 — Variant Prototyping

**Role modeled:** a senior design engineer running a live design
exploration — divergence as the deliverable, not a single best guess
**Consulted:** explicit-invocation only (§1), the same exception
`55-frontend-library-picks` makes to this plugin's usual auto-trigger
convention. Reach for it when a UI piece's right direction should be
judged by flipping between working versions, not settled by discussion.
**Depends on:** `50-motion-craft` (the craft floor every variant must
individually clear — easing, duration, transform-origin, reduced
motion), `01-design-philosophy` (the register/personality that bounds
how far the boldest variant may go), `55-frontend-library-picks`
(dependency choices made while building a variant)
**Feeds into:** `09-component-design` (once a variant is promoted, it
becomes a real component and that skill's six required properties
apply), `34-design-review`/`33-awwwards-judge` (the promoted variant
still goes through the normal review gates — this skill picks a
direction, it doesn't exempt one from review)

---

## 1. Purpose

Some UI decisions are genuinely hard to settle in the abstract — "should
this toast feel quiet or playful" is easier to answer by looking at
both, live, than by describing them in words. This skill exists for
exactly that: take a described piece of UI, build several genuinely
different, fully-working versions of it, put them behind a visual
picker, and let the user flip through and choose.

**On `disable-model-invocation`:** like `55-frontend-library-picks`,
this skill only runs when explicitly invoked, not automatically off its
description. Building multiple full variants is expensive — it should
never fire on its own judgment call about when exploration is needed.

This skill does not review UI that already exists (this plugin doesn't
yet have a dedicated `review-animations` skill; `34-design-review` and
`35-code-review` are the closest fit today), does not plan fixes for
existing motion (`/improve-animations`), and does not choose
dependencies (`55-frontend-library-picks` — consult that first if a
variant's direction depends on which library renders it).

---

## 2. Philosophy

**Divergence is the entire value.** Three tints of the same idea waste
the picker — the user learns nothing by flipping between them. Each
variant must be a direction defensible on its own: a genuinely
different answer to the same brief, not a color swap of one idea.

**The craft bar doesn't drop for exploration.** Every variant
individually meets the full production standard — right easing
(`ease-out` on entrances, never `ease-in`), sub-300ms UI motion,
correct `transform-origin`, `transform`/`opacity` only, reduced-motion
handled (`50-motion-craft`'s rules apply to every variant, not just the
eventual winner). A sloppy variant doesn't widen the exploration — it
just loses on execution and teaches nothing about the direction it
represents.

**The picker is chrome, not a contestant.** Its exact markup, styles,
and behavior are a fixed spec (`PICKER.md`), copied verbatim. Its look
is not a design decision and never adapts to the project — restyling it
would make the harness itself part of what's being judged, which
defeats the point of holding it constant across every run.

---

## 3. Mental Models

**Named-Axis Divergence.** Before writing any code, every variant gets
a name and a stated axis — layout, density, personality, motion,
interaction model. If two proposed directions would differ only in
accent color or copy, they're one direction, not two; replace one with
a real alternative. Sharing the project's tokens is not convergence —
variants *should* feel native to the product; the axis has to be
structural or behavioral, not cosmetic.

**Full-Size, In-Context Judging.** Side-by-side thumbnails distort
spacing and scale — never judge UI at postage-stamp size. The harness
renders one variant at a time, full size, in realistic surrounding
context (a toast needs a page behind it, a card needs siblings, a
button needs a form).

**Instant Switching Is the Frequency Rule, Applied to the Harness
Itself.** Flipping between variants is a 100+/session action — by
`50-motion-craft` §3's Frequency Gates Animation model, that gets no
animation on the variant swap itself. The one deliberate exception is
the picker's own active-pill highlight, which slides as spatial
feedback on the chrome — a different element, held to a different rule,
specified exactly in `PICKER.md`.

**Isolated Until Chosen.** Every variant lives in a prototype surface
production code never imports from, until exactly one is promoted in
Phase 6 (§7). Exploration and integration are two different phases with
a hard boundary between them, not a gradient.

---

## 4. Principles

1. **Never touch production code during exploration** — everything
   lives in an isolated prototype surface; integration happens only
   for the chosen variant, only in the final phase.
2. **Variants diverge on a named, structural axis**, stated in a phrase
   before any code is written — not on color or copy alone.
3. **Every variant fully works** — real interactions, real motion,
   realistic product-shaped content. No lorem ipsum, no dead buttons,
   no "imagine this part."
4. **The picker's markup, styles, and behavior are copied verbatim**
   from `PICKER.md` — its look is fixed chrome, never a project-adapted
   design decision.
5. **Clean up after the choice** — delete the prototype surface once a
   winner is promoted, unless the user asks to keep it.
6. **The choice belongs to the user** — present the set honestly, with
   real tradeoffs, and stop; never pre-pick a favorite in the table.

---

## 5. Rules

- Never let a variant leak into or import from production code before
  it's the one actually promoted.
- Never build a "variant" that only changes color, copy, or a single
  token — if two directions share their axis, cut one and replace it
  with something structurally different.
- Never ship a variant with placeholder content, non-functional
  controls, or an unhandled interaction — every variant is judged as if
  it could ship, because the direction it represents is what's actually
  being evaluated.
- Never restyle, re-theme, or adapt the picker to the project's tokens
  — copy `PICKER.md` verbatim; it stays identical across every run so
  it always reads as harness, never as part of the design being judged.
- Never animate the variant swap itself — instant switching is the
  frequency rule (§3), not a missed opportunity for motion.
- Never leave the prototype surface behind after a variant is promoted,
  unless the user explicitly asked to keep it.
- Never present the comparison table with a favorite already implied —
  each row states an honest cost, not a nudge toward one option.

---

## 6. Decision Trees

### 6.1 "Is this actually one thing to prototype?"
```
Does the description span multiple components (e.g. "the dashboard"),
or is it one piece (a toast, a pricing card, a button)?
├─ One piece → Proceed to Recon (§7 Phase 2).
└─ Multiple components → Narrow it: pick the single highest-leverage
   piece, say which and why, and offer the rest as follow-up runs.
   Restate the brief in one sentence before continuing.
```

### 6.2 "Do these two variants actually diverge?"
```
State each variant's axis in a phrase. Do the two phrases describe the
same structural/behavioral idea with only a cosmetic difference (color,
copy, a single token)?
├─ Yes → They're one direction. Cut one; replace it with a genuine
│  alternative (different layout, different interaction model,
│  different motion story) before building either.
└─ No, they diverge on layout, density, personality, motion, or
   interaction model → Both are legitimate variants.
```

---

## 7. Best Practices — the workflow

**Phase 1 — Scope.** One thing per run (Decision Tree 6.1). Restate the
brief in one sentence: what the thing is, where it will live, what it
must do.

**Phase 2 — Recon.** Map what the variants must stand on before
designing anything: stack (framework, styling system, motion library),
tokens (colors, radii, spacing, fonts, easing/duration variables —
every variant should look like it could ship in this product
tomorrow), personality (playful consumer app or crisp dashboard —
bounds how far the boldest variant may go), context (what background,
what neighbors, what sizes). No project (empty directory, pure
exploration)? Skip to the standalone branch of Phase 4 with a
restrained default look: neutral grays, one accent, system font stack.

**Phase 3 — Choose directions.** Default 3 variants; up to 5 when asked
or the space is genuinely wide — more than 5 dilutes the comparison.
Before writing code, list the set: a name and an axis for each. Names
describe the direction ("Quiet," "Editorial," "Playful," "Dense"),
never "Option A/B/C." Completion criterion: every variant has a name
and a stated axis, and no two share an axis position (Decision Tree
6.2).

**Phase 4 — Build the picker harness.** Two branches:
- *Project with a dev server* — an isolated route (`/prototypes/<slug>`
  or the framework's equivalent), one file per variant plus a small
  harness file. Nothing in production code imports from it.
- *No project / static context* — a single self-contained HTML file
  (inline CSS/JS) the user can open directly.

Load `PICKER.md` now and build exactly what it specifies — markup,
styles, keyboard wiring, placement, verbatim. Beyond the picker itself,
render one variant at a time, full size, in realistic surrounding
context (§3's Full-Size, In-Context Judging model). Switching is
instant (§3's Frequency Rule application).

**Phase 5 — Verify and hand off.** Run the harness. Confirm every
variant renders, every interaction responds, the console is clean —
flip through all of them before showing the user. Screenshot each if
browser tooling is available. Present the set and stop:

| # | Variant | Axis | When it's the right choice | Its cost |
|---|---|---|---|---|
| 1 | Quiet | Minimal motion, borders over shadows | The product is a daily-use tool | Least memorable |
| 2 | Editorial | Large type, generous whitespace | The moment deserves weight | Eats vertical space |

Close with where the picker is running (URL or file path) and the keys
to flip. Completion criterion: every variant is reachable and correct,
no console errors, the table names each variant's tradeoff honestly —
per Rule 7, no favorite implied.

**Phase 6 — Promote on selection.** Integrate the chosen variant where
it belongs, following the project's existing conventions (file layout,
naming, token usage), then delete the prototype surface (Rule 6). If
the user wants another round instead, keep the harness and re-run
Phase 3, diverging *around* the direction they gravitated to.

## Invocation variants

| Invocation | Behavior |
|---|---|
| `<description>` | Full workflow: scope → recon → 3 variants → picker → wait for choice |
| `<description> x5` | Same, with that many variants (capped at 5) |
| `riff <variant>` | New round: keep the harness, generate a fresh set diverging around the named variant's direction |
| `keep <variant>` | Promote that variant into the codebase and delete the prototype surface |
| `keep <variant>, leave the picker` | Promote, but keep the prototype surface around |

---

## 8. Anti-patterns

- **Three tints of the same idea.** Variants that differ only in accent
  color or copy, presented as if they were genuinely different
  directions.
- **A sloppy variant "for contrast."** Deliberately under-building one
  option to make another look better — it teaches nothing about the
  direction it's supposed to represent.
- **Lorem ipsum or dead buttons in a variant.** Placeholder content or
  non-functional controls in something meant to be judged as if it
  could ship.
- **A restyled picker.** Adapting the picker's chrome to the project's
  brand — breaks the one property (constant across every run) that
  makes it read as harness, not as part of the design being judged.
- **Side-by-side thumbnail comparison.** Judging variants at reduced
  scale instead of one at a time, full size, in context — distorts
  spacing and scale enough to produce the wrong choice.
- **Animating the variant swap.** Adding a transition to the switch
  itself — violates the frequency rule this skill applies to its own
  harness (§3).
- **Leaving the prototype surface behind.** Promoting a winner and
  walking away without deleting the exploration route, when the user
  never asked to keep it.
- **A table with a thumb on the scale.** Describing the eventual winner
  more favorably than the others instead of stating each option's real
  cost.

---

## 9. Examples

**Weak (converged, not diverged):**
> Variant 1: blue accent button. Variant 2: green accent button.
> Variant 3: purple accent button.

Same layout, same interaction, same motion — one direction, three
colors. This is a token exercise, not an exploration.

**Strong (named, structural axes):**
> **Quiet** — axis: motion. Minimal entrance, borders over shadows,
> `ease-out` at 150ms. Right when the product is a daily-use tool where
> restraint reads as trustworthy.
> **Editorial** — axis: layout/density. Large type, generous
> whitespace, a slower 400ms entrance with `ease-out`. Right when the
> moment deserves weight, at the cost of vertical space.
> **Playful** — axis: personality/motion. A spring-based pop-in
> (`50-motion-craft` §7 spring config, damping ~0.8), rounded, saturated
> accent. Right for a consumer app where delight is part of the brand,
> at the cost of feeling less serious in a dense flow.

Three genuinely different bets, each individually meeting the full
craft bar, each with an honest stated cost.

---

## 10. Checklists

- [ ] The brief scoped to one piece, narrowed and restated if it
      originally spanned multiple components (6.1)
- [ ] Recon completed — stack, tokens, personality, context — before
      any variant was designed
- [ ] Every variant has a name and a stated, structural axis; no two
      share an axis position (6.2)
- [ ] Every variant fully works — real content, real interactions, no
      placeholders
- [ ] Every variant individually clears `50-motion-craft`'s bar (easing,
      duration, transform-origin, transform/opacity only, reduced
      motion)
- [ ] The picker is `PICKER.md`, copied verbatim — not restyled
- [ ] Variants render one at a time, full size, in realistic context —
      never as side-by-side thumbnails
- [ ] Variant switching is instant; only the picker's own highlight
      animates
- [ ] The comparison table states each variant's honest cost, with no
      favorite implied
- [ ] The prototype surface is deleted after promotion, unless the user
      asked to keep it

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Divergence | Variants share an axis; differ only in color/copy | Every variant defensible on its own, on a genuinely different structural/behavioral axis |
| Craft floor | A variant is rough, placeholder-filled, or skips motion rules | Every variant individually clears `50-motion-craft`'s full bar |
| Judgeability | Side-by-side thumbnails, or variant swap animated | Full-size, in-context, instant switching |
| Picker discipline | Picker restyled or adapted to the project | `PICKER.md` copied verbatim, unmodified |
| Honesty | Table implies a favorite; costs understated | Each variant's real tradeoff stated plainly, no thumb on the scale |
| Cleanup | Prototype surface left behind after promotion | Deleted per Rule 6, unless the user asked to keep it |

---

## 12. References

- `50-motion-craft` — the craft bar every variant individually meets,
  and the source of the Frequency Rule this skill applies to its own
  picker's instant switching.
- `01-design-philosophy` — the register/personality that bounds how far
  the boldest variant may go (Phase 2 Recon).
- `55-frontend-library-picks` — consulted while building a variant
  whose direction depends on which library renders it (a toast variant
  needs Sonner, a command-menu variant needs cmdk).
- `09-component-design` — once a variant is promoted, it's a real
  component and that skill's six required properties apply going
  forward.
- `34-design-review`, `33-awwwards-judge` — the promoted variant still
  goes through this plugin's normal review gates; this skill picks a
  direction, it doesn't exempt the result from review.
- `/improve-animations` (`commands/improve-animations.md`) — for
  planning fixes to motion that already exists, not exploring new
  directions.
- `PICKER.md` (this skill's companion file) — the fixed picker spec;
  load and copy it verbatim in Phase 4, never improvise its markup,
  styles, or behavior.

---

**Next in build order:** `57-localization-stress-testing`, though this
skill is explicit-invocation only (§1) rather than part of the normal
build sequence itself.
