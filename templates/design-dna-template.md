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

## Evidence Binding

<!--
REQUIRED, and filled out FIRST — before every philosophy section below.

`63-design-territories` §5.1 already bans reasoning-by-adjective. This
section closes the harder loophole: a *fabricated* reason. "The
asymmetric layout reflects the product's non-linear workflow" reads as
product-specific and satisfies every prose rule, while being pure
post-hoc invention if the product has no such workflow.

The rule: every major visual decision cites an input that **existed
before the visual decision was made**. Not a justification written
afterward to explain a choice already taken — a fact that was on disk
first, and that a reader can go check.

Valid Source values are prior artifacts and real-world inputs:
  business-context.md §N     product-spec.md §N
  experience-model.md §N     user research / interviews (cite which)
  an existing brand asset    a real data shape or schema
  a documented product behavior (cite where it's documented)

NOT valid, and rejected as circular by validators/specificity-scan.sh:
  design-dna.md (this file)  design-territories.md
  design-direction.md        "the register"  "the brand"  "best practice"
These are produced at or after the moment of the visual decision, so
citing them proves nothing about whether the reason predated the choice.

A resolving citation is still not evidence if the cited fact was written
by this session rather than supplied to it. The upstream artifacts carry
provenance tags (business-context-template.md §0): [supplied],
[source: …], [assumed]. A row may cite only [supplied] or [source: …]
facts. Citing an [assumed] or untagged section is rejected by
validators/specificity-scan.sh — it is the same circularity one step
upstream, with a footnote.

If a decision has no prior evidence, that is a finding, not a formatting
problem. Either locate the evidence, add it to the appropriate upstream
artifact where it can be checked (and where the user can contest it), or
drop the decision. **No evidence → no visual decision.**
-->

| Decision | Evidence | Source | Mechanism |
|---|---|---|---|
| <!-- e.g. Asymmetric primary nav --> | <!-- users branch from any research node into a new investigation --> | <!-- experience-model.md §2 --> | <!-- prevents a linear reading model --> |
| <!-- e.g. Warm ivory base surface --> | <!-- sessions average 40+ min of continuous reading --> | <!-- business-context.md §1 --> | <!-- pulls away from the dashboard category users are escaping --> |
| | | | |

<!--
Cover at minimum: base surface / lightness strategy, accent color,
typeface choice, composition strategy, imagery direction, and motion
character. A philosophy section below whose central decision has no row
here is unbound — and unbound decisions are where the generic default
re-enters, because nothing is holding them to anything.
-->

## Category Default Analysis

<!--
Also filled BEFORE the philosophy sections. Slop is genre-dependent, not
universal: an enumerated list of known-generic patterns only ever
describes the *last* genre to converge. Beige-serif-whitespace is as
stock for luxury goods as dark-gradient-glow is for AI SaaS, and a
detector tuned to the second will wave the first straight through.

1. Name this product's actual category (not the flattering one).
2. List the 5 most common visual strategies currently used in it.
3. For each: does the selected territory use it? If yes, the Evidence
   Binding table above must contain a row justifying it — a genre
   convention is exactly the kind of decision that arrives by default.

The point is not that a category default may never be used. It is that
using one must be a decision, and recombining four or five of them is
not a design direction — it is the genre's median with this product's
logo on it.
-->

**Category:** <!-- e.g. AI research tooling -->

| Common strategy in this category | Used here? | If used, evidence row |
|---|---|---|
| | | |

## Attractor Declaration

<!--
Copied from design-territories.md §0.1 — the seven-line design this
brief would have got with no skills loaded, written BEFORE territories
existed (63-design-territories §5.5). Category Default Analysis names
the genre's defaults; this names the model's. Five cold-start runs
cleared every enumerated cluster and converged on one design anyway
(tests/logs/09-repetition-log-2026-09-05-regression.md); it was never
on any list. This is the check with no complement.

Then score the SELECTED territory against it, dimension by dimension,
and state "Match count: N/7". At >= 4/7, for every matching dimension,
name the Evidence Binding row whose evidence RULES OUT the plausible
alternatives — not evidence that merely permits this one. Use the
words "rules out" / "excludes" / "discriminates"; the validator looks
for them. 64-ai-aesthetic-detector §5 Q9 compares the shipped surface
against this same declaration, and >= 4/7 is a finding whatever the
cluster scores say.
-->

```text
canvas:
accent:
type category:
hero shape:
dominant motif:
section rhythm:
effects:
```

**Match count:** _/7

| Matching dimension | Evidence row | What it rules out, and how |
|---|---|---|
| | | |

## Surface Fingerprint

<!--
The SELECTED territory on the Attractor Declaration's seven dimensions,
as concrete values (an OKLCH/hex band, the actual families, the actual
composition), each tagged:

  | forced: <Evidence Binding row>   that row RULES OUT the plausible
                                     alternatives on this dimension
                                     (CLAUDE.md §8.2, question 3)
  | open                             nothing did; the value was chosen
                                     inside a space evidence left open

"open" is an honest answer, not a failure. Most briefs force the
narrative and leave the canvas, accent and type open.

The Attractor Declaration above names the MODEL's default. This block is
compared against the FRAMEWORK's: what this pipeline already produced
for the same brief, product or category. Four clean runs of one brief
matched each other on canvas, button and display face while each scored
2-4/7 against its own declaration
(tests/logs/09-repetition-log-2026-10-26.md). The PostToolUse hook
records this block to the Output Ledger on every write. Run

  validators/output-ledger.sh query --dna design-dna.md

and state the match against the prior entries, counting only OPEN
matching dimensions: "Framework match: N/7 (open: M)", or "Framework
match: no prior entries". At open >= 3, resolve it per
63-design-territories §5.5 step 5. specificity-scan.sh reports a
missing tag, a missing match line, open >= 3, and an open dimension
with no Evidence Gaps row.

Set status to "approved" only when the user has signed off this
surface. An approved entry is that product's accepted brand, and later
runs on the same product treat it as brand evidence, not as an
attractor.
-->

```text
canvas:          <value> | forced: <row>   /   <value> | open
accent:
type category:
hero shape:
dominant motif:
section rhythm:
effects:
status:          draft
```

**Framework match:** _/7 (open: _)

| Matching dimension | Prior entry | forced / open | If forced: what the row rules out |
|---|---|---|---|
| | | | |

### Evidence Gaps

<!-- One row per OPEN dimension. Thin product documents leave surface
choices to defaults. This table is the question that makes them
thicker: put it to the user (CLAUDE.md §1.2). A dimension the answer
decides becomes "forced", with a new Evidence Binding row. -->

| Open dimension | What product evidence would decide it | Asked of |
|---|---|---|
| | <!-- e.g. existing brand colors; real photography of the service; how the audience currently reads this information; a hard constraint --> | |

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
reasoning, not here. Answer 05-color-system §3's Color Strategy table
(Dominant Field, Tonal Range, Temperature, Chromatic Structure, Accent
Strategy, Focal Color, Atmospheric Effects) here — a category
association ("navy = enterprise") may inform the answer but is never
sufficient on its own. If a gradient, glow, or blur effect is part of
this territory, its Atmospheric Effects Specification (05-color-system
§7 — purpose, location, stops, intensity, scale, blur/transition,
surface/typography interaction, responsive behavior) belongs here, not
left as an unspecified visual choice. -->

## Typography Philosophy

<!-- WHY typography behaves this way — pairing logic, scale logic, voice,
and what it would mean to violate it.

Record each face per 04-typography §5A.5, including the catalog query
and its result count: "Catalog query: <terms> → N candidates". At N <= 3,
add "Deciding term: <term> — <Evidence Binding row>" on the same line
(validators/font-query.sh names the term). A filter that leaves almost
one answer made the decision (CLAUDE.md §8.4). -->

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

## Brand Mark

<!-- The logo is product material. This pipeline records it; it does not
design it (CLAUDE.md §2, "never invent"). Each asset gets one source
class, as in Imagery Sources below:

  [supplied: <path or url>]   the brand's own file, on disk now
  [code-made: <technique>]    only when the user has confirmed there is
                              no mark and a typeset wordmark is the
                              answer. Name the face and who confirmed it
  [none]                      no asset yet. That is an Evidence Gap.
                              Ask for the file. Never draw a stand-in

A mascot or character counts as a brand asset only if it is listed
here. One that is not listed is a 64-ai-aesthetic-detector Cluster 9
member.

validators/asset-sufficiency.sh reports a [none], a row with no class,
or a [supplied] path that does not resolve.

Usage rules go in the list under the table, not in it. Take them from
the brand's own guidelines when they exist and tag them [supplied]. A
rule the brand never set is either decided here with a reason or
written "not specified by brand". -->

| Asset | Source |
|---|---|
| <!-- Mark (symbol) --> | <!-- [supplied: public/brand/mark.svg] --> |
| <!-- Wordmark --> | <!-- [supplied: ...] --> |
| <!-- Version for dark canvas, if any surface ships dark --> | <!-- [supplied: ...] --> |
| | |

- **Clear space:** <!-- in a unit of the mark itself, e.g. the wordmark's cap height -->
- **Minimum size:** <!-- the smallest size at which the mark stays legible, per medium -->
- **Placement:** <!-- where it sits in nav, footer, favicon, social card -->
- **On light / on dark:** <!-- which asset on which canvas; both if both themes ship -->
- **Never:** <!-- stretching, recoloring, effects, a container shape the brand did not set -->

## Image Direction

<!-- What photography, illustration, or product visualization should
look like — feeds 45-art-director's Imagery Decision Stack (subject,
style, treatment, composition) directly; this is the brief that skill
operationalizes, not a second mood-board process. -->

<!-- Every role the Imagery Decision Stack produces gets a row below with
ONE source class, decided before any surface is built. This is the
imagery form of Evidence Binding: a direction the build cannot source is
an unbound decision in disguise — the row above binds the reason, and
the slot ships a tinted box, a gradient wash or a random-image URL in
its place. validators/asset-sufficiency.sh reports a missing table, a
row with no class, a [none], or a [supplied] path that is not on disk.

  [supplied: <path or url>]   exists now — resolves from the project
                              root, this file's folder, public/, src/
                              or assets/
  [generate: <method>]        will be produced — name how (image model
                              and where its brief lives, 3D render,
                              photo shoot) and who / when
  [code-made: <technique>]    SVG, CSS, canvas or WebGL — name what it
                              depicts, not only the medium
  [none]                      decided, unsourced — a gap. Resolved at
                              63-design-territories by changing the
                              direction or dropping the role; never at
                              build time with a placeholder

A stand-in that must exist before a [generate] row is fulfilled is
labeled data-placeholder="<role>" in markup (48-asset-management §5) so
it can be found and swapped; unlabeled, it is reported.

If this system has no imagery at all, write "no imagery — typographic /
code-made system" above and leave the table out; every media slot in
the build is then a finding. -->

### Imagery Sources

| Role | Appears in | Source |
|---|---|---|
| <!-- e.g. Hero product visualization --> | <!-- hero --> | <!-- [supplied: public/img/hero-device.png] --> |
| <!-- e.g. Process diagrams --> | <!-- how-it-works --> | <!-- [code-made: SVG line drawings of the three-step flow] --> |
| | | |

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
(design-territories.md) and the specific structural defaults (§5 of
63-design-territories) that did NOT earn a place here, stated plainly so
later work doesn't reintroduce them "just this once." This is about
structure, not material technique — do not list "gradients" or "dark
mode" here as rejected on principle; if an expressive/material
technique was deliberately excluded, state why it didn't fit this
territory's actual Color/Surface Philosophy, not that it's generically
disallowed. -->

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
