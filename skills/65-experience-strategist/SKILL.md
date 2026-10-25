---
name: experience-strategist
description: Use this skill before design-territories, art-director, components, or code, whenever a product, site, or experience is designed. Turns positioning, audience, and goal into a journey, section-job map, and hero shape, adapted per category (SaaS, landing page, agency, portfolio, studio, launch, utility). Trigger on "build a landing page," "design our marketing site," "make this feel premium."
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

**Satellite files** (moved verbatim, § numbers kept):

| File | Holds | Read when |
|---|---|---|
| `rationale.md` | §2, §3 | a rule's intent is unclear |
| `category-<saas, landing-page, agency-studio, portfolio, creative-studio, product-launch>.md` | one §6 model each | §4 routed marketing: read this surface's category only |
| `product-visualization.md` | §8 | a marketing surface has visual space to fill |
| `reimagine-tree.md` | §9.1 | §9 or the Final Quality Test finds a failure |
| `pattern-intelligence.md` | §10 | consulting `patterns/` or `references/inspiration/` |
| `practices-and-anti-patterns.md` | §12, §13 | before handoff, or naming a failure |
| `references.md` | §16 | locating a related skill or template |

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
→ moved to `rationale.md`. Read it when a rule's intent is unclear.

---

## 3. Mental Models
→ moved to `rationale.md`. Same trigger as §2.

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
→ moved to `category-saas.md`. Read it for a SaaS / product-marketing surface.

### Landing Page (single conversion argument)
→ moved to `category-landing-page.md`. Read it for a single-argument landing page.

### Agency / Studio (services business)
→ moved to `category-agency-studio.md`. Read it for an agency or services studio.

### Portfolio / Creative Practice
→ moved to `category-portfolio.md`. Read it for a portfolio or creative practice.

### Creative Studio / Brand World
→ moved to `category-creative-studio.md`. Read it for a studio or brand-world site.

### Product Launch
→ moved to `category-product-launch.md`. Read it for a product launch.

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
→ moved to `product-visualization.md`. Read it when a marketing surface has visual space to fill.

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
→ moved to `reimagine-tree.md`. Read it when §9 or the Final Quality Test finds a failure.

---

## 10. Pattern Intelligence Discipline
→ moved to `pattern-intelligence.md`. Read it when consulting `patterns/` or `references/inspiration/`.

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
→ moved to `practices-and-anti-patterns.md`. Read it before handoff.

---

## 13. Anti-patterns
→ moved to `practices-and-anti-patterns.md`. Read it when naming a failure §9 found.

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
→ moved to `references.md`. Read it when locating a related skill or template.

---

**Previous layer:** Product Intelligence chain + `01-design-philosophy`
— positioning, audience, register.
**Next skill in build order:** `63-design-territories` — explores
visual territories capable of carrying the journey and narrative this
skill defines; do not let territory exploration start without
`experience-model.md` existing first.
