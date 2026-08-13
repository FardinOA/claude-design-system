# Design DNA Template

Fill this out once `63-design-territories` has selected a territory
(`design-territories.md` §5 / `design-direction.md`). This is the
binding design contract — per `CLAUDE.md` §1.2's pattern for
`product-spec.md`, once filled out, `45-art-director`, `02-design-tokens`,
`03-layout-system`, and every downstream design/motion skill treats
this as given. A downstream discovery that contradicts a section here
raises a **DESIGN DNA CONFLICT** (`63-design-territories` §6.4) — it
does not get silently resolved in favor of whichever skill hit it
first.

Keep this with the project, next to `design-territories.md`,
`business-context.md`, and `product-spec.md` if those exist. Update it
only through the Amendment Log (bottom) once implementation has
started against it.

---

## Design Thesis

<!-- What is the central visual idea, in one paragraph? Should read as a
tighter, implementation-ready restatement of the winning territory's
Design Thesis field in design-territories.md. -->

## Desired Perception

<!-- What should the visitor feel, specifically — not "premium," but what
premium actually means for THIS product (per 63-design-territories §1's
core question). -->

## Audience

<!-- Who is this design communicating with? Recap from business-context.md
if it exists, don't re-derive. -->

## Emotional Register

<!-- Recap from 01-design-philosophy §3, carried forward: serious↔playful,
quiet↔loud, premium↔accessible, warm↔clinical — with the specific
position on each axis, not left open. -->

## Visual Territory

<!-- Which territory was selected (name), and a one-line description of
the visual world it inhabits. Link to design-territories.md for the full
record and the alternatives that lost. -->

## Color Philosophy

<!-- WHY the color strategy exists — the reasoning, not a hex list. Hex
values belong in 02-design-tokens' output once derived from this
reasoning, not here. -->

## Typography Philosophy

<!-- WHY typography behaves this way — pairing logic, scale logic, voice,
and what it would mean to violate it. -->

## Composition Philosophy

<!-- How layouts should behave, across the whole product — not just the
hero. Centered vs. asymmetric, grid discipline, how rhythm changes
section to section. -->

## Spatial Philosophy

<!-- How density and whitespace should behave. What counts as intentional
negative space here vs. unresolved emptiness (see 34-design-review §6.3
and 22-scroll-storytelling §7 for the distinction this constrains). -->

## Shape Language

<!-- What geometry belongs to the brand — sharp vs. soft, angular vs.
rounded, how much variation is allowed before it reads as inconsistent. -->

## Surface / Material Language

<!-- What visual materials belong to the experience — flat, layered,
tactile, glass, paper, metal, none. This is what 02-design-tokens'
elevation/shadow tokens and 45-art-director's Depth & Materiality model
must express, not redecide. -->

## Image Direction

<!-- What photography, illustration, or product visualization should
look like — feeds 45-art-director's Imagery Decision Stack (subject,
style, treatment, composition) directly; this is the brief that skill
operationalizes, not a second mood-board process. -->

## Interaction Philosophy

<!-- How interfaces should respond to touch/cursor — reserved, tactile,
playful, precise. What this rules out (e.g. "no spring-physics bounce"
for a controlled/clinical register). -->

## Motion Philosophy

<!-- What motion communicates in this system — continuity, hierarchy,
feedback, transformation. The register of movement (controlled vs.
energetic damping ceiling, per 02-design-tokens §5.7) this territory
calls for. -->

## Signature Moments

<!-- 1-3 memorable experiences that define the site, and why each
reinforces the product/brand rather than existing for spectacle alone.
Per Non-Negotiable: these emerge from the product, not from "what would
look impressive." -->

1.
2.
3.

## Anti-Patterns

<!-- What this system explicitly rejects — the territories that lost
(design-territories.md) and the specific banned-default elements (§5 of
63-design-territories) that did NOT earn a place here, stated plainly so
later work doesn't reintroduce them "just this once." -->

## Responsive Philosophy

<!-- How the visual language adapts across screens — what's allowed to
change (layout, density, motion intensity) and what must stay constant
(the material language, the typographic voice) so mobile doesn't read
as a different, lesser product. -->

---

## Amendment Log

| Date | What changed | Why | Approved by |
|---|---|---|---|
| | | | |

---

**Once filled out**, this document governs every visual decision in
`45-art-director`, `02-design-tokens`, `03-layout-system`,
`09-component-design`, `19-motion-principles`, and every skill after
them. `64-ai-aesthetic-detector` checks both the selected territory
(before build) and the shipped result (after build) against this
document and against `design-territories.md`'s rejected alternatives —
see that skill's §6 for what happens if the two diverge.
