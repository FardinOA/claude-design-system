---
name: layout-system
description: Use this skill after design-philosophy and design-tokens, whenever a page, landing page, dashboard, or section is being structured — before component or copy placement. Governs grid, whitespace, asymmetry, and attention flow. Trigger on "lay out this page," "structure this landing page," "build a hero section," "design a dashboard layout" — even if "layout" isn't said.
---

# Skill 03 — Layout System

**Role modeled:** Senior Product Designer, layout/structure specialist
**Consulted:** after `design-philosophy` (register, hierarchy) and
`design-tokens` (spacing scale, breakpoints, container), before any
component placement or copy is written into a page
**Depends on:** `01-design-philosophy`, `02-design-tokens`
**Feeds into:** `09-component-design`, `10-dashboard-design`,
`11-landing-page-design`, `13-responsive-design`

**Satellite files** — read only on the branch named:

| File | Holds | Read when |
|---|---|---|
| `nav-and-footer.md` | §3 Navigation Is Not Fixed, Footer Is Not Fixed; §6.6 top bar vs. sidebar | the surface has a navigation bar, sidebar, or footer, or Decision Tree 6.5 flags one |
| `anti-patterns-and-examples.md` | §8 Anti-patterns (incl. Fake Asymmetry), §9 Examples | checking a finished layout against known failure shapes, §6.2 cites Fake Asymmetry, or a worked generic-vs-deliberate example is needed |

---

## 1. Purpose

Layout is the decision of where the eye goes, in what order, and how much
space each thing is given to make its case. Get layout right and a page
with mediocre visuals still communicates. Get layout wrong and no amount of
color or typography polish will save it — the reader won't know where to
look.

This skill exists to stop the single most common failure mode in AI- and
template-generated interfaces: reaching for a centered, symmetric,
evenly-spaced default shape regardless of what the content actually needs
to communicate.

---

## 2. Philosophy

**Layout is argument structure.** A page is making a case — "here's the
problem, here's the solution, here's proof, here's the ask." Layout is the
visual equivalent of paragraph order and emphasis. A layout that doesn't
reflect the actual argument (e.g., giving the weakest point the biggest
section) is a structural error, not a style choice.

**Symmetry is a default, not a decision.** Centered, evenly-weighted
layouts are the path of least resistance — they require no judgment calls
about what matters more. That's exactly why they read as generic. A
layout becomes distinctive the moment someone decides one element deserves
more space, weight, or position than its neighbor.

**Whitespace is structural, not leftover.** Whitespace isn't the absence of
content — it's an active tool that creates grouping (proximity = related),
separation (distance = unrelated), and pacing (more space = slow down, pay
attention; less space = move quickly, this is a list). Treating it as
"padding to fill" instead of a deliberate structural choice is how pages
end up feeling cluttered even when technically not overcrowded.

**The grid is scaffolding, not a cage.** A 12-column grid exists to keep
alignment consistent, not to force every element into a symmetric cell.
The best layouts use the grid to justify *why* something breaks it — a
full-bleed image, an element that spans past its column — rather than
abandoning grid discipline altogether.

**Attention flow is designed, not hoped for.** Where does the eye land
first, second, third? That's not an accident of "things being on the page"
— it's a direct function of size, contrast, position, and whitespace,
and it should be decided before any component is placed.

---

## 3. Mental Models

**Z-Pattern and F-Pattern reading flow.** For content-light, decision-driven
pages (landing pages, marketing), eyes tend to move in a Z: top-left →
top-right → diagonally down to bottom-left → bottom-right. For text-heavy,
scanning pages (articles, dashboards, docs), the F-pattern dominates: strong
horizontal scan across the top, a second shorter scan below, then a
vertical scan down the left edge. Layout should work *with* the pattern
that matches the content type, not fight it.

**Visual Weight, not just Size.** Weight is a function of size, contrast,
color saturation, and isolation (whitespace around something increases its
weight even at the same size). A small, high-contrast, isolated element can
outweigh a large, low-contrast, crowded one. Use this to control hierarchy
without simply making the "important" thing bigger every time.

**Asymmetric Balance.** A layout doesn't need mirror symmetry to feel
balanced — it needs the visual weight on one side to be answered by
weight (of a different kind) on the other. A large image on the left can
be balanced by a small but high-contrast headline + CTA cluster on the
right. This is how editorial and premium-feeling layouts avoid the
"centered card" look while still feeling composed rather than lopsided.

**The Rule of Thirds / Off-center Focal Points.** Placing the primary
focal point at roughly one-third across the canvas (rather than dead
center) tends to produce more dynamic, less static compositions —
borrowed directly from photography and film framing.

**Proximity = Relationship.** Elements placed close together are read as
related; elements spaced apart are read as unrelated, even if their
content is similar. This is the primary tool for communicating grouping
without borders or dividers — see `02-design-tokens` §5.3 semantic
spacing tokens (`stack-tight` vs `section-gap`).

**Navigation Is Not Fixed.** → moved to `nav-and-footer.md`. Read it when the surface has a navigation bar, sidebar, or footer, or Decision Tree 6.5 flags one.

**Footer Is Not Fixed.** → moved to `nav-and-footer.md`. Read it when the surface has a navigation bar, sidebar, or footer, or Decision Tree 6.5 flags one.

**Every Recurring Section Is a Decision, Not Just These Three.** Hero,
nav, and footer are the three most commonly recolored-instead-of-
redesigned sections, but they're instances of one general failure, not
an exhaustive list: any section that recurs across multiple builds —
a pricing table, a testimonial layout, an FAQ accordion, an empty
state — is exactly as vulnerable to silently inheriting a memorized
shape as these three. The check is always the same one used in Decision
Tree 6.5: compare this section's actual structure against another build
of it, and if it matches for a different-register product, that's
evidence of a default, not a decision.

---

## 4. Principles

1. **Every page has one primary focal point per view.** If two things compete
   for "look here first," the layout has failed at its core job.
2. **Structure reflects argument order**, not content-type convenience.
   Don't default to "hero, then features, then testimonials" — decide what
   actually needs to be said first.
3. **Grid discipline, deliberate breaks.** Stay on-grid by default; break
   it only when the break itself is communicating something (scale,
   importance, a full-bleed moment).
4. **Whitespace scales with import.** The more important a section, the
   more surrounding whitespace it gets — this is often a bigger lever than
   size or color.
5. **Asymmetry over automatic centering.** Default to off-center,
   weighted compositions; centered symmetric layouts should be a deliberate
   choice (e.g., for a calm/formal register) not a fallback.
6. **Density matches use frequency.** High-frequency, expert-user surfaces
   (dashboards, admin tools) tolerate and often need higher density;
   first-time, low-frequency surfaces (landing pages, onboarding) need
   generous whitespace to reduce cognitive load.

---

## 5. Rules

- Never place more than one element per view with maximum visual weight —
  pick the single most important thing and let everything else support it.
- Never default to centered-everything without deciding that a calm,
  formal, symmetric register genuinely calls for it (see
  `design-philosophy` §3, Emotional Register).
- Never use equal whitespace between sections of unequal importance —
  major section transitions get more space (`spacing-section-gap` /
  `spacing-32`) than internal element grouping (`spacing-stack-default`).
- Never break the grid without a reason that itself communicates something
  (scale, drama, a full-bleed image) — breaking it "because it looked
  interesting" reads as inconsistent, not intentional.
- Never let a dashboard/data-dense layout inherit landing-page whitespace
  generosity, or a landing page inherit dashboard density — match spacing
  scale to the surface's actual information density and use frequency.
- Never build a layout before knowing the content's argument order — if
  the content isn't outlined yet, outline it before laying out the page.
- Never carry a navigation shape over from a different product without
  re-deciding item count, CTA treatment, and top-bar-vs-sidebar against
  *this* product's register and information architecture — see the
  Navigation Is Not Fixed mental model above.
- Never let a footer default to generic multi-column sitemap chrome
  just because it's built last and treated as pure utility — its column
  count, whether it needs a full sitemap at all, and whether its visual
  language still reads as this specific product are decisions, same as
  every other section (Footer Is Not Fixed, above).

---

## 6. Decision Trees

### 6.1 "What should this page's structure be?"

```
What is the content's core argument, in order?
(Not "what sections does a landing page usually have" — what does THIS
content need to say, and in what order does it need to say it?)
├─ Argument outlined → Map each argument beat to a section. Size each
│  section's visual weight to match how much that beat matters to the
│  overall case, not evenly.
└─ Argument not yet clear → Stop. Outline the content first
   (see 18-copywriting). Laying out before the argument exists is how
   template-shaped pages happen by default.
```

### 6.2 "Should this layout be centered/symmetric or asymmetric?"

**Neither is the default.** An earlier version of this tree routed
everything that wasn't "formal/institutional" to asymmetric, which
produced off-center-focal-point compositions on essentially every
product — the mirror image of the centered-template slop it was written
to prevent, and just as uniform (measured: 5/5 runs,
`tests/example-leakage-report.md` §B3). Both answers must be *reached*,
not defaulted to.

Answer these three about the content, then decide:

```
1. How many things compete for first attention in this section?
   One → either composition works; the decision is made by Q2/Q3.
   Two or more of genuinely different weight → asymmetric can
     encode that ranking spatially.
   Two or more of genuinely EQUAL weight (a comparison, a set of
     peers, a choice between options) → symmetric encodes the
     equality honestly; asymmetry would imply a ranking that
     doesn't exist.

2. Does the content have a natural reading direction or sequence?
   Yes (a flow, a before/after, a progression) → composition should
     carry it; that usually means asymmetric, and it means the
     axis is chosen by the sequence, not by a ⅓ convention.
   No (a single statement, a stable set) → symmetric is the honest
     shape, and doesn't need apologising for.

3. What does the surrounding page already do?
   If every section resolves the same way, the page has one gesture
     repeated, whatever that gesture is. Vary by section job
     (`layout-system` §3's "Every Recurring Section Is a Decision").
```

Then state the choice and what in the content decided it. "Asymmetric
because centered feels templated" is not a reason — it's the same
reasoning that produced the centered template, pointed the other way.

Whichever is chosen, execute it fully: a symmetric composition needs
generous whitespace and real hierarchy to avoid reading as static; an
asymmetric one needs a deliberate focal position and a
differently-weighted counterbalance, not an 8px nudge off-center (§8's
Fake Asymmetry).

### 6.3 "How much whitespace does this section need?"

```
How important is this section to the overall argument, and how early
does it appear in the reading flow?
├─ Primary (hero, key conversion moment) → Generous: spacing-24 to
│  spacing-32 above/below, per design-tokens §5.3.
├─ Supporting (secondary content sections) → Moderate:
│  spacing-16 to spacing-24.
└─ Dense/utility (dashboard rows, table cells, settings lists) →
   Tight: spacing-2 to spacing-4, prioritizing scanability over
   breathing room — see 10-dashboard-design.
```

### 6.4 "Should I break the grid here?"

```
Does breaking it communicate something real — scale, drama, an
intentional full-bleed moment — that staying on-grid can't?
├─ Yes → Break it, but keep everything else on-grid so the break reads
│        as intentional, not sloppy.
└─ No  → Stay on-grid. "It looked more interesting" is not a reason.
```

### 6.5 "Did this section's structure actually come from the register, or did I default to a memorized shape?"

Applies to any recurring section, not only the hero — nav, footer,
pricing tables, testimonial layouts, FAQ accordions, anything built more
than once across different products:

```
If you've built another instance of this same kind of section recently
(another hero, another nav, another footer, ...), compare this one's
actual anatomy against it — not the colors, the structure. For a hero:
badge or not, headline line count, one CTA or a pair, visual type. For
a nav: item count, CTA pairing, chrome weight. For a footer: column
count, whether it needs a full sitemap at all, whether its visual
language still reads as this product or has reverted to generic chrome.
├─ Structure matches the other build → Stop. That's evidence you
│  reused a memorized shape rather than deriving one. Go back to
│  design-philosophy §3 (the register) and re-decide each structural
│  choice against THIS product specifically — see
│  `11-landing-page-design` §3 for the concrete hero, nav, and footer
│  tables.
└─ Structure genuinely diverges, for a reason you can state → Correct;
   the register work reached the structure, not just the palette.
```

### 6.6 "Top navigation bar, sidebar, or something else?"

→ moved to `nav-and-footer.md`. Read it when the surface has a navigation bar, sidebar, or footer, or Decision Tree 6.5 flags one.

---

## 7. Best Practices

- Sketch the attention flow (numbered 1, 2, 3...) before placing any real
  component — if you can't articulate the intended order, the layout isn't
  ready.
- Use a 12-column grid as the default scaffold for anything wider than a
  single card; 4-column for mobile. Gutters and margins should be
  token-driven (`design-tokens` §5.3, §5.9), never arbitrary.
- Test hierarchy by squinting or blurring the page — the largest, highest-
  contrast blob should be the thing that matters most. If it isn't, fix
  size/contrast/whitespace before anything else.
- For asymmetric layouts, balance weight across axes deliberately: a large
  low-detail image can be balanced by a small but text-dense, high-contrast
  content block — weight isn't only about size.
- Build layouts mobile-first when content is linear/scannable (marketing,
  blog); build desktop-first when the layout depends on spatial
  relationships that don't survive stacking (dashboards, complex tools),
  then design the stacking behavior deliberately rather than letting it
  happen automatically.
- Re-check whitespace ratios after content is filled in with real copy/data
  — layouts that look balanced with lorem ipsum often break with real,
  variable-length content.

---

## 8. Anti-patterns

→ moved to `anti-patterns-and-examples.md`. Read it when checking a finished layout against known failure shapes, or when §6.2 cites Fake Asymmetry.

---

## 9. Examples

→ moved to `anti-patterns-and-examples.md`. Read it when a worked generic-vs-deliberate layout example is needed.

---

## 10. Checklists

**Before placing components on a page:**
- [ ] Content's argument order outlined and understood
- [ ] Primary focal point identified and given the most visual weight
- [ ] Attention flow sketched/numbered (1, 2, 3...)
- [ ] Centered-vs-asymmetric decision made deliberately, tied to register
- [ ] Grid system chosen (12-col desktop / 4-col mobile as default)

**Before calling a layout done:**
- [ ] Squint/blur test — highest-weight element matches actual importance
- [ ] Section-to-section whitespace varies with section importance, not
      uniform throughout
- [ ] No two elements compete for "most important" in the same view
- [ ] Any grid breaks are deliberate and communicate something
- [ ] Density matches the surface (dashboard-tight vs. landing-generous)
- [ ] Re-verified with real (not placeholder) content and copy lengths

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Focal clarity | Multiple elements compete for attention | Exactly one clear focal point per view |
| Argument fidelity | Structure follows generic template order | Structure follows this content's actual argument |
| Whitespace intent | Uniform spacing everywhere | Spacing scales deliberately with importance |
| Composition | Default centered symmetry | Deliberate asymmetric or intentionally-chosen symmetric balance |
| Grid discipline | Elements placed arbitrarily | Consistent grid, with only intentional, meaningful breaks |
| Density fit | Mismatched to surface type | Density matches use frequency and information need |

---

## 12. References

- Gestalt principles (proximity, similarity, continuation) — the
  perceptual basis for grouping-by-whitespace.
- Refactoring UI (Wathan & Schoger) — practical hierarchy-through-layout
  techniques; see `references/refactoring-ui.md`.
- Edward Tufte, *The Visual Display of Quantitative Information* —
  density and information-to-ink ratio, relevant to dashboard layouts.
- Swiss/International Typographic Style — grid discipline as a design
  language in its own right.

---

**Previous skills:** `01-design-philosophy`, `02-design-tokens`
**Next skill in build order:** `04-typography` — defines how the type
scale from `design-tokens` is paired, weighted, and set within the
structure this skill defines.
