---
name: experience-strategist
description: The orchestration-layer skill for product/experience thinking — consulted before design-territories, before art-director, before any component gets named, and before code is even considered. Turns a product's positioning, audience, and business goal into a user journey, an information architecture, a narrative arc, and a section-by-section job map, using a category-aware experience model (SaaS, landing page, agency, portfolio, creative studio, product launch, or utility/dashboard) instead of a fixed template. Trigger on any request to design a product, site, or experience — "build a landing page," "design our marketing site," "make this feel premium" — even before the words "hero" or "section" enter the conversation. This is what stops the system from answering "how do I generate this page" before it has answered "what is the best possible experience for this business."
---

# Skill 65 — Experience Strategist

**Role modeled:** Head of Product/Experience Design — the senior
figure who sits between product strategy and visual design, whose job
is to decide what the experience *is* (the journey, the argument, the
narrative, what each moment is for) before anyone touches a palette or
a component.

**Consulted:** immediately after the Product Intelligence chain
(`41-product-strategist` → `42-ux-researcher` → `43-information-
architect` → `44-product-psychology` → `47-content-research`) and
`01-design-philosophy`'s register, and **before** `63-design-territories`,
`45-art-director`, `02-design-tokens`, or any category-specific design
skill runs. This is the "Experience Design" node in `CLAUDE.md` §0's
orchestration diagram — it is not picked off the routing table by task
shape the way a normal skill is; it is the mandatory bridge every
design-facing task passes through between product understanding and
visual direction.

**Depends on:** `business-context.md` / `product-spec.md` (positioning,
audience, goal, constraints), `01-design-philosophy` (register — this
skill designs the journey a register gets expressed *through*),
`44-product-psychology` (the named anxiety/mechanism a journey must
resolve).

**Feeds into:** `63-design-territories` (the journey/narrative this
skill defines is what a territory has to be capable of carrying — see
§7), `11-landing-page-design` / `10-dashboard-design` /
`09-component-design` (category-specific execution of the section-job
map this skill produces), `22-scroll-storytelling` (this skill's
journey/beat structure is the raw material that skill's Scroll
Storyboard formalizes into scroll mechanics), `45-art-director`
(signature-experience and show-don't-tell candidates this skill
identifies), `64-ai-aesthetic-detector` and this skill's own §9
(experience-level critique feeds the same APPROVE/RE-IMAGINE gate).

---

## 1. Purpose

Every other skill in this plugin — however carefully it avoids generic
color, generic type, generic motion — still answers a question that's
one level too low if nothing has first answered a higher one. The
question this skill exists to force, before any of those:

> Not "how do I generate this website," but "what is the best possible
> product experience for this business, this audience, and this goal —
> and what is the best way to communicate it?"

Design direction (`63-design-territories`), art direction
(`45-art-director`), and the design system (`02-design-tokens`) are all
downstream of an answer to that question. Skipping straight from
"we know the product and the audience" to "let's pick a visual
direction" is how a technically distinctive, non-generic-*looking*
site still ends up feeling like a template — because nobody designed
the *experience*, only its surface. A hero-features-testimonials-
pricing-FAQ-CTA page with a genuinely original color palette and
typeface is still hero-features-testimonials-pricing-FAQ-CTA — the
genericism this skill exists to catch is structural and experiential,
one layer beneath the visual genericism `64-ai-aesthetic-detector`
catches.

---

## 2. Philosophy

**Design the experience, not the page.** A page is a stack of
sections. An experience is a sequence of things a person understands,
feels, and decides, in order. Two products with an identical section
inventory (hero, proof, features, pricing, FAQ) can be completely
different experiences if the *sequence of understanding* differs — and
identical experiences if it doesn't, no matter how different the
palettes look. Design the sequence first; sections are its visible
trace, not the unit of design.

**Structure emerges from the journey, not from a template inventory.**
Never start from "what sections does a site like this usually have."
Start from: what does the visitor believe when they arrive, what do
they need to believe by the time they act, and what is the shortest
honest sequence of moments that gets them there? The section list is
what's left after that sequence is designed — see §5's Section Job
Model.

**Category informs, it does not dictate.** A SaaS product, a portfolio,
and a product launch have different default *shapes* of experience
(§6) — but those are experience *models* to adapt against this
specific product's argument, never templates to fill in. The same
discipline `63-design-territories` applies to visual territories
(genuine divergence, no default aesthetic) applies here to experience
shape: a SaaS product doesn't automatically get "understand → trust →
convert" if its actual argument is better served by "show → surprise →
explain."

**Show, don't tell, wherever the product allows it.** "Our platform
makes teams more productive" is a claim. A moment where the visitor
watches the actual transformation happen is evidence. Every claim in
the experience should be interrogated: could this be *shown* — the
product, the work, the thinking, the outcome — instead of *stated*?

**Marketing experiences earn immersion; product workflows earn speed.**
The default quality bar for marketing-facing categories (§6) is
immersive, story-driven, and highly crafted — but that bar does not
transfer to dashboards, admin tools, forms, or operational interfaces,
where the right experience is efficient and gets out of the way (§4).
Applying storytelling theatrics to a settings page is exactly as wrong
as applying flat utility chrome to a product launch.

**Code is the final expression, not the first constraint.** Determine
what the experience is, why, who it's for, and how it should feel and
be understood *before* React, Tailwind, animation libraries, or
component architecture enter the reasoning. Implementation constraints
are real and matter — but they get consulted once the experience is
decided, to figure out how to build it, not before, to figure out what
it's allowed to be.

---

## 3. Mental Models

**The Journey, Not the Sitemap.** A sitemap answers "what pages/
sections exist." A journey answers "what does the visitor go through,
in order, and what changes in their head at each step." Build the
journey first (§4); the sitemap/section list is a downstream artifact
of it, the same relationship `43-information-architect`'s sitemap has
to the underlying content model.

**Every Section Has a Job, or It Doesn't Exist.** A section's job is
one of: orient, create curiosity, establish relevance, explain,
demonstrate, compare, prove, reassure, differentiate, create desire,
handle a named objection, or convert. "It's a section SaaS sites
usually have" is not a job. If a section's job can't be named from
this list (or a product-specific job that's just as concrete), it gets
cut — see §5.

**The Hero Is an Opening Scene, Not a Slot.** A film's opening scene
sets tone, stakes, and point of view before the plot starts — it is
not a fixed slot that always contains "title card, then two lines of
setup, then the protagonist." The first viewport should establish the
experience's visual and narrative language the same way, and its
*shape* (product-first, narrative, visual, interactive, typographic,
editorial, cinematic, conceptual, demonstrative, data-driven) is
selected per product, not defaulted to eyebrow+headline+subhead+two-
buttons+mockup (§7).

**Product Visualization Is Storytelling, Not Decoration.** Empty visual
space in a product-focused experience is an opportunity to show the
product doing something, not a canvas for an orb or a gradient. What
the product actually does, how it works, what changes for the user —
these are content, and content beats decoration in the attention
budget every time (§8).

**Rhythm Is Composed, Not Repeated.** A sequence of same-shape cards is
a *list*. A sequence of statement → experience → explanation →
demonstration → proof → contrast → deep-dive → resolution is a
*composition*. Vary scale, density, alignment, visual weight,
interaction intensity, and background treatment deliberately across
the sequence — this extends `03-layout-system`'s "Every Recurring
Section Is a Decision" model from the visual axis to the experiential
one (§9).

**Pattern Intelligence Is Problem-Matching, Not Vibe-Matching.** When
consulting `patterns/` or `references/inspiration/`, retrieve by
*which problem* a pattern actually solved, ranked: same user problem →
same information problem → same interaction problem → same business
goal → same audience → same industry → general inspiration last. A
pattern that "looks impressive" but solved none of these for its
original product is the weakest possible match, no matter how good it
looks (§10).

**The Experience Has Its Own Genericism Failure, Beneath the Visual
One.** `64-ai-aesthetic-detector` catches generic *visual* pattern
combinations (dark+gradient+glow, pill+grid+carousel). A site can pass
that check completely — genuinely original palette, genuinely
distinctive type — and still fail here, because the *journey* is the
generic one: understand → trust → convert, told through a hero, three
features, a testimonial wall, and a pricing table, just painted
differently. This skill's own critique (§9) is what catches that
failure, and it runs independently of, not instead of, skill 64's.

---

## 4. The Marketing-vs-Utility Gate

Run this before anything else in this skill — it determines how much
of the rest applies.

```
Is this surface something a visitor arrives at to be informed,
persuaded, or moved (marketing site, landing page, product launch,
agency/portfolio/studio site, brand site) — or something a user
operates repeatedly to get a task done (dashboard, admin panel, forms,
settings, internal tool, dense workflow)?

├─ Marketing / persuasion-facing →
│  Full experience design applies. Default quality bar is immersive +
│  story-driven + product-specific + highly crafted + premium +
│  memorable (§1's core question, in full). Continue to §5-§10.
│
└─ Product / task-facing (utility) →
   The immersive/story-driven bar does NOT transfer here — applying it
   is exactly as wrong as flat generic chrome on a product launch.
   Still run:
     - §5's Section Job Model, scoped to *task* jobs (orient, explain,
       enable, confirm, recover) rather than persuasion jobs
     - §4's category note below
   Skip: §6's marketing category models, §7 (hero-as-opening-scene —
   dashboards don't have a "hero"), §8 in its persuasion sense (still
   visualize real data/product state, just not as narrative), the
   immersive quality bar entirely.
   Route to `10-dashboard-design` directly, still through
   `63-design-territories` for visual identity (a dashboard's
   "premium" answer is real and product-specific — see that skill's
   own note) but without this skill's narrative apparatus.
```

A single product can contain both — a marketing site and an
authenticated app are different surfaces with different gates, decided
independently, even when `saas-product`'s shared foundation (register,
tokens) is genuinely shared between them.

---

## 5. The Section Job Model

For marketing-facing surfaces (§4), do not start with a section
inventory. Start with the journey:

```
Visitor arrives
  → understands the problem (orient)
  → recognizes themselves in it (relevance)
  → sees a new possibility (curiosity / desire)
  → understands how the product changes the situation (explain)
  → experiences the product (demonstrate)
  → sees evidence (prove)
  → resolves objections (reassure)
  → understands the value (compare / differentiate)
  → becomes confident (reassure, cumulative)
  → takes action (convert)
```

This is a *model* to adapt, not a fixed 10-step sequence every product
must contain — a product with no real objections doesn't need an
objection-handling beat; a product whose whole value is instantly
obvious on sight may compress orient/relevance/curiosity into the hero
itself.

**Adaptation is not optional, and reproducing this order is the common
failure.** Measured across cold-start runs, every one returned sections
in roughly this printed order (`tests/example-leakage-report.md` §C3) —
which is what a *template* looks like, even when the template is a
journey rather than a section list. Some ordering overlap is legitimate:
a cold visitor genuinely does need to understand before they can be
convinced. What is not legitimate is arriving at the order by copying
this block. Before accepting a sequence, name at least one beat this
product drops, compresses, reorders, or repeats — and why. If nothing
changes from the printed model, you have not yet mapped *this* product's
argument. Map this journey against *this* product's actual argument
(`11-landing-page-design`'s Core Argument, if this is a landing page),
then assign one job per section from:

```
orient · create curiosity · establish relevance · explain ·
demonstrate · compare · prove · reassure · differentiate ·
create desire · handle objections · convert
```

**Table format** (produce this before naming a single section):

| Journey moment | Section | Job | What happens if removed |
|---|---|---|---|
| | | | |

If a proposed section's job column can't be filled from the list above
(or an equally concrete product-specific job), or the "what happens if
removed" answer is "nothing changes," cut it — this is the same
discipline `landing-page-design`'s Scope Challenge already applies at
the landing-page level; this table is the general, cross-category
version that challenge is one instance of.

---

## 6. Category-Aware Experience Models

These are starting shapes, not templates — adapt every one of them to
the actual product's argument (§2, Principle: "Category informs, it
does not dictate"). Each model names the *sequence of what the visitor
needs to go through*, not a section list.

### SaaS / Product Marketing
```
Understand the product
  → experience the product (show it working, not just describe it)
  → demonstrate value
  → build trust
  → convert
```
Bias toward product visualization (§8) over abstract claims — a SaaS
product's strongest proof is usually the product itself, shown doing
the thing.

### Landing Page (single conversion argument)
```
Attention → relevance → desire → proof → action
```
The tightest of the models — a landing page has one argument and the
shortest honest path to conversion. See `11-landing-page-design` for
the full execution discipline (Core Argument, message-first structure,
one-CTA default) this model feeds.

### Agency / Studio (services business)
```
Positioning → thinking → work → proof → relationship → contact
```
**Sell thinking, not just services.** Do not let the experience reduce
to services-list + logo-wall + portfolio-grid + testimonials. It must
communicate *how they think*, *what they believe*, *how they work*,
and *what problems they solve* — the site itself is evidence of the
quality of their thinking, not just a directory of past work. A
services page that could belong to any competitor with the logo
swapped has failed this model regardless of how polished it looks.

**Case studies are stories, not thumbnails.** Default case-study
structure:
```
Context → Challenge → Thinking → Process → Decisions →
Transformation → Outcome → Reflection
```
not `image + title + category + button`. The visual presentation of a
case study should itself communicate the quality of the work — a
case study about meticulous craft presented as a bare thumbnail grid
undercuts its own claim.

### Portfolio / Creative Practice
```
Point of view → work → context → craft → outcome → identity
```
**A portfolio is not a 3-column thumbnail grid by default.** That
shape optimizes for scanning, which is rarely the actual goal — the
goal is usually demonstrating a specific point of view and the quality
of thinking behind the work. Explore: editorial project sequences,
immersive project previews, full-width visual storytelling, horizontal
narratives, project-to-project transitions, interactive exploration,
typographic project identities, cinematic case-study entry points. The
portfolio's own presentation is evidence of the creator's craft — a
generic grid undercuts that claim the same way a generic case-study
thumbnail does.

### Creative Studio / Brand World
```
World-building → point of view → work → experimentation → story →
contact
```
The most license for an authored, non-standard structure of any model
here — a studio's entire site can legitimately *be* the demonstration
of its taste, not just a container that describes it.

### Product Launch
```
Reveal → understand → experience → differentiate → desire → action
```
Front-load reveal and understanding before differentiation — a launch
audience doesn't yet have the category-comparison frame a returning
SaaS evaluator has; establishing what the thing *is* has to happen
before establishing why it's better.

### Utility / Dashboard / Product Workflow
Per §4's gate: this is not an experience-model row in the same sense
as the others — it's the explicit exception. The right sequence is
whatever gets the actual task done fastest with the least cognitive
load; see `10-dashboard-design` for the execution discipline. Do not
import any of the above models here.

---

## 7. The Hero as Opening Scene

Before defaulting to eyebrow + giant heading + subtitle + two buttons
+ floating dashboard, ask: **what is the most powerful opening
statement for this specific product?** The first viewport must
establish the visual and narrative language for everything that
follows — it is the experience's opening scene, not a slot to fill.

Evaluate the hero's *shape* deliberately — none of these is a default:

```
product-first    — the product itself, doing the thing, is the hero
narrative        — opens mid-story, establishes stakes before product
visual           — a single strong image/composition carries the claim
interactive      — the visitor's first action IS the demonstration
typographic      — the argument, stated with total typographic confidence
editorial        — reads like a magazine opener, not a landing page
cinematic        — establishes mood/scale before specifics
conceptual       — a metaphor that reframes the whole product
demonstrative    — literal before/after or transformation shown live
data-driven      — a real number or real data visualization opens it
```

Cross-reference `11-landing-page-design` Decision Tree 6.3 ("What
should the hero visual actually show?") for the landing-page-specific
execution of whichever shape is selected here — this section decides
the shape; that skill's tree decides what fills it.

---

## 8. Product Visualization Over Decoration

For product-centered experiences, treat empty visual space as an
opportunity to communicate the product, not a canvas for abstract
decoration. Before reaching for a gradient, an orb, a blob, or a
generic 3D object to fill space, ask what of the following could go
there instead:

- what the product actually does
- how it works, step by step
- what changes for the user, before/after
- why it's better than the alternative, shown not claimed
- what the user actually experiences using it

This is `01-design-philosophy`'s Attention Budget model applied
specifically to the temptation to decorate: decoration that isn't
product information is spending attention on nothing, in a spot that
could have spent it on evidence. Not every product can show itself
this literally (a service business, an abstract platform) — in that
case, the Imagery Decision Stack (`45-art-director` §3) still governs
what fills the space, but the bias stays the same: specific over
generic, evidence over mood.

---

## 9. Experience Critique & Re-Imagine Gate

This is the "DESIGN CRITIC" node of `CLAUDE.md` §0's orchestration
diagram, at the experience layer — distinct from, and run independently
of, `64-ai-aesthetic-detector`'s visual-pattern critique. A design can
pass that gate completely and still fail here, because the failure is
in the journey, not the palette.

Run every dimension; do not accept the first design:

| Lens | Question |
|---|---|
| Product | Does this communicate the actual product? |
| UX | Can a visitor understand what matters, unaided? |
| Narrative | Does the experience have real progression, or is it static sections in a row? |
| Brand | Does it communicate the intended positioning? |
| Visual | Does it have a coherent visual language (feeds `64-ai-aesthetic-detector`)? |
| Originality | Does the *journey* feel generic, independent of how the palette looks? |
| Specificity | Could this experience only have been designed for this product? Run the Swappable Design Test (`34-design-review` §3) against the journey, not just the visuals: strip the branding — would a competitor's site have this same sequence of sections doing these same jobs? Then cross-category — hand the structure to a law firm, a sneaker brand, a medical device, a developer tool, a restaurant; if it survives all five, it is a genre's journey, not this product's. |
| Craft | Does the execution justify the positioning this specific product claims (`63-design-territories` §1's core question)? Note this lens was previously named "Premium" — the question was always about craft-to-positioning fit, and the old label invited scoring the aspiration instead of the fit. |
| Motion | Does motion add meaning, or decorate (`19-motion-principles`)? |
| Accessibility | Can people actually use it? |
| Performance | Is the experience technically responsible? |

### Final Quality Test

Ask these last, in order, as the actual release gate for the
experience layer:

1. Could someone look at this and immediately feel that a thoughtful
   designer understood *this specific business*? — If no, iterate.
2. Does this feel like a template? — If yes, iterate.
3. Does the experience have a point of view? — If no, iterate.
4. Does the visual system emerge from the product? — If no, return to
   `63-design-territories`, not here (that's a territory-selection
   failure, not a journey failure).
5. Does the site demonstrate the quality it's claiming (§2's show-
   don't-tell), or only assert it? — If it only asserts, iterate.
6. Does this feel like the same AI-generated premium site seen
   hundreds of times? — If yes: **REJECT AND RE-IMAGINE**, per §9.1.

Run inline, this table and these six questions are the author's own
pass, recorded as SELF-REVIEW. The gate's verdict on the experience
layer (`/aesthetic-gate` §6, Experience-Layer Check) comes from a
reviewer dispatched blind with `experience-model.md`, the product
documents, and the surface — and every lens answer there carries a
basis: OBSERVED, SOURCE-DERIVED, or NOT VERIFIED. A journey judged
"has real progression" from the section list alone is SOURCE-DERIVED
and says so.

### 9.1 Patch vs. Re-Imagine, at the Experience Layer

```
Is the failure in a section's EXECUTION (weak copy, a proof point that
doesn't land, a visual that doesn't match the DNA) — or in the
JOURNEY/STRUCTURE itself (wrong section jobs, generic sequence, no
point of view, the category experience model was adopted as a
template instead of adapted)?

├─ Execution-level → Fix in place: rewrite the section, re-select its
│  visual treatment against the existing design-dna.md, re-check
│  against §5's job table. Does not require re-entering this skill's
│  journey design.
└─ Journey/structure-level → RE-IMAGINE at this layer: return to §5
   (Section Job Model) and §6 (Category Experience Model), rebuild the
   journey — not just the sections' visuals. This is upstream of, and
   independent from, `63-design-territories`'/`64-ai-aesthetic-
   detector`'s RE-IMAGINE (which addresses visual territory, not
   journey) — a structural failure here can exist even when the
   selected territory is genuinely original, and fixing the territory
   will not fix it.
```

---

## 10. Pattern Intelligence Discipline

When this skill or any downstream skill consults `patterns/` or
`references/inspiration/` (per `01-design-philosophy` §3's Design
Precedent Review), retrieve and rank candidates by which problem they
actually solved for their original product — never by visual
impressiveness alone:

```
1. Same user problem
2. Same information problem
3. Same interaction problem
4. Same business goal
5. Same audience
6. Same industry
7. General inspiration (weakest match — use only for principle-level
   borrowing, filtered hard through Originality Through Transformation)
```

A pattern ranked 7 that "looks incredible" is a weaker source than a
pattern ranked 1 that looks unremarkable — the first solved a problem
this product doesn't have; the second solved the actual problem. Never
select a pattern merely because it looks impressive (`design-
philosophy` Decision Tree 6.4 is the transferability check this
ranking feeds into once a candidate is chosen).

Reference → observe → abstract → classify → understand why it worked →
adapt → express through the current `design-dna.md`. Never reference →
copy. Extract UX patterns, information architecture, composition,
interaction, motion, storytelling structure, product visualization, and
conversion mechanics — never visual identity itself.

---

## 11. Rules

- Never let a section exist without a named job (§5) — "sites like
  this usually have it" is not a job.
- Never adopt a category experience model (§6) as a fixed template —
  every step is a candidate to adapt or cut against this product's
  actual argument.
- Never apply the immersive/story-driven quality bar to a utility
  surface, or flat efficiency chrome to a marketing surface — run §4's
  gate before anything else.
- Never default the hero to eyebrow+headline+subhead+two-buttons+
  mockup without stating why that shape, specifically, is the right
  opening scene for this product (§7).
- Never fill visual space with decoration a product could instead use
  to show itself (§8) without a stated reason the product can't be
  shown that way.
- Never accept the first designed experience — run §9's full critique
  and Final Quality Test before handing off to implementation.
- Never resolve a journey/structure-level failure (§9.1) by patching
  section execution — that fixes the symptom, not the failure.
- Never retrieve a pattern by visual impressiveness alone — rank by
  problem match first (§10).
- Never let implementation constraints (a component library, a
  framework limitation) decide what the experience is allowed to be
  before the experience itself has been designed — surface the
  constraint during Implementation, not during Experience Design.

---

## 12. Best Practices

- Fill the Section Job Model table (§5) as an actual document before
  naming a single section — it's the artifact that makes "this section
  has no job" a checkable claim later, not a vibe.
- State the marketing-vs-utility gate's answer (§4) explicitly and
  first, even when it seems obvious — a product with both a marketing
  site and an authenticated app needs the gate run once per surface,
  not once for the whole product.
- When selecting a category experience model (§6), name which steps
  were adapted and which were cut, not just which model was chosen —
  the adaptation is the actual design work.
- Ask the show-don't-tell question (§2, §8) at every major claim in
  the copy draft, not just once for the whole page.
- Run §9's critique with fresh eyes after time away from the design,
  the same practice `01-design-philosophy` §7 recommends for visual
  work — journey/structure genericism is easier to see after a break
  than mid-build.

---

## 13. Anti-patterns

- **Section-list-first design.** Starting from "hero, features,
  testimonials, pricing, FAQ, CTA" and filling each in, instead of
  designing the journey and letting sections fall out of it (§2, §5).
- **Category model as template.** Copying §6's SaaS/Agency/Portfolio
  sequence verbatim regardless of whether every step actually applies
  to this product.
- **The palette-original, journey-generic site.** A genuinely
  distinctive visual territory wrapped around the same understand→
  trust→convert sequence every other site uses — passes
  `64-ai-aesthetic-detector`, fails §9 here.
- **Immersion on a dashboard, or utility chrome on a launch page.**
  Skipping §4's gate and applying the wrong default quality bar to the
  wrong category of surface.
- **Decorating instead of demonstrating.** Filling hero/section space
  with an orb or gradient when the product itself could have been
  shown doing the thing (§8).
- **Portfolio-as-grid, case-study-as-thumbnail.** Defaulting a
  portfolio or agency site to the scannable-grid/thumbnail-card shape
  without asking whether it's actually the strongest way to
  demonstrate the work (§6).
- **Telling instead of showing.** "Our platform makes teams more
  productive," unaccompanied by any visualization of that productivity
  actually happening.
- **Treating this skill's output as optional documentation.** Building
  straight from `business-context.md` into `63-design-territories`
  without ever producing `experience-model.md` — territories then have
  no journey to express, and tend to default to whatever visual
  register "feels right" for the category in the abstract.

---

## 14. Checklists

**Before naming a single section:**
- [ ] Marketing-vs-utility gate (§4) run and stated explicitly
- [ ] Journey mapped (§5) against this product's actual argument, not
      assumed from category
- [ ] Category experience model (§6) selected and explicitly adapted —
      which steps kept, which cut, which reordered
- [ ] Section Job Model table filled — every section has a named job

**Before handing off to `63-design-territories`:**
- [ ] Hero shape decided deliberately (§7), not defaulted
- [ ] Product visualization opportunities identified (§8) — what could
      be shown instead of decorated
- [ ] 1-3 signature-experience candidates named, each tied to a real
      product/story reason, not spectacle for its own sake
- [ ] `experience-model.md` written (`templates/experience-model-
      template.md`)

**Before implementation:**
- [ ] §9's full critique run across all eleven lenses
- [ ] Final Quality Test's six questions answered explicitly
- [ ] Any REJECT routed through §9.1's patch-vs-re-imagine tree, not
      patched blind

---

## 15. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Journey clarity | Sections assembled from a template inventory | Journey mapped first, sections are its visible trace |
| Job discipline | Sections exist by convention | Every section has a named, checkable job |
| Category fit | Experience model copied verbatim | Model explicitly adapted — kept/cut/reordered stated |
| Gate discipline | Immersive bar applied to utility, or vice versa | §4's gate run and its answer visibly shaped what followed |
| Hero intentionality | Default eyebrow+headline+CTA+mockup shape | Hero shape (§7) chosen and justified per product |
| Show vs. tell | Claims stated, not demonstrated | Product/work/thinking shown wherever possible |
| Critique rigor | First design accepted | §9 critique + Final Quality Test run, REJECTs routed correctly |

---

## 16. References

- `41-product-strategist`, `42-ux-researcher`, `43-information-
  architect`, `44-product-psychology`, `47-content-research` — the
  Product Intelligence chain this skill's journey and job model are
  built from.
- `01-design-philosophy` — the register this skill's journey expresses,
  and the Attention Budget model §8 applies to decoration specifically.
- `63-design-territories` — receives this skill's journey/narrative as
  an input a territory must be capable of carrying; this skill's §9.1
  is the upstream counterpart to that skill's own re-imagine trigger.
- `11-landing-page-design` — the execution discipline (Core Argument,
  message-first structure, hero visual decision) for the Landing Page
  category model (§6).
- `10-dashboard-design` — where a surface routed to the Utility branch
  of §4's gate actually gets designed.
- `22-scroll-storytelling` — formalizes this skill's journey/beat
  structure into an actual Scroll Storyboard when scroll drives the
  sequence.
- `45-art-director` — operationalizes this skill's product-
  visualization and signature-experience candidates into the Imagery
  Decision Stack.
- `64-ai-aesthetic-detector` — the parallel, independent critique at
  the visual-pattern layer; §9 of this skill is its counterpart at the
  experience layer.
- `patterns/README.md`, `01-design-philosophy` §3/6.4 — the precedent-
  review and transferability mechanics §10's retrieval ranking feeds
  into.
- `templates/experience-model-template.md` — the fillable artifact
  this skill produces.
- `CLAUDE.md` §0 — the orchestration diagram this skill is the
  "Experience Design" node of.

---

**Previous layer:** Product Intelligence chain + `01-design-philosophy`
— positioning, audience, register.
**Next skill in build order:** `63-design-territories` — explores
visual territories capable of carrying the journey and narrative this
skill defines; do not let territory exploration start without
`experience-model.md` existing first.
