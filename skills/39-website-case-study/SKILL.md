---
name: website-case-study
description: Use this skill whenever a website, product, or interface needs to be reverse-engineered for reusable design and engineering lessons — a competitor site, an inspiration reference, an Awwwards/Land-book find, or any third-party product worth studying. Produces a comprehensive case study covering product strategy, information architecture, storytelling, visual design, typography, color, layout, motion, interactions, accessibility, performance, engineering inference, and a pattern library of transferable techniques — never a description of screenshots. Trigger on requests like "analyze this website," "what can we learn from this site," "study this competitor," "reverse-engineer this landing page," "write a case study on X" — even if the user doesn't name this skill directly. Never describe what something looks like without explaining why it works.
---

# Skill 39 — Website Case Study

**Role modeled:** Design Intelligence Researcher — UX researcher, creative
director, frontend architect, and Awwwards judge, applied outward at a
product you didn't build, instead of your own
**Consulted:** any time a third-party site needs to be studied for
reusable lessons — before starting a new product (grounds
`design-philosophy`'s register decisions in real references instead of
guesswork), when a stakeholder says "make it feel like X," or standalone
as research. Independent of build order — usable before `01` or after
`38`.
**Depends on:** applies the analytical lenses already defined by
`03-layout-system`, `04-typography`, `05-color-system`,
`08-visual-hierarchy`, `12-mobile-design`, `13-responsive-design`,
`18-copywriting`, `19-motion-principles`, `23-microinteractions`,
`29-performance-engineer`, `30-accessibility-specialist`,
`33-awwwards-judge`, `43-information-architect` (site mapping),
`44-product-psychology` (trust/conversion analysis) — outward, at a
site you didn't build, rather than re-deriving each analysis from
scratch
**Feeds into:** `01-design-philosophy` (register decisions grounded in
real references), `11-landing-page-design` (a growing pattern library
instead of re-deciding hero/nav/footer choices from zero every time),
`patterns/` (every extracted pattern is written there, persisting
across research sessions — see §7)

---

## 1. Purpose

The job is not to describe a website. It's to reverse-engineer *why* its
product, design, engineering, and psychology decisions work together the
way they do, and extract lessons a future, unrelated product could
actually reuse. A case study that ends in "it looks premium" taught
nothing — a case study that ends in "restraint reads as trust because it
removes every signal that would normally justify a price" taught
something transferable.

For a large or complex site, `/case-study` runs this same skill with
Phase 3's analytical lenses (visual, motion, technical, narrative/
psychology) parallelized across independent agents instead of one long
serial pass — the lenses don't depend on each other's findings, so they
parallelize cleanly. For a smaller site, running this skill directly in
one pass is simpler and sufficient.

---

## 2. Philosophy

**A screenshot is not a case study.** A screenshot shows *what*. This
skill exists to determine *why* — what problem a decision solves, what
it costs, and what would break if it were removed. If an observation
could be written by looking at a still image with the sound off, it
hasn't gone deep enough yet.

**Observe fully before judging any of it.** First impressions bias what
gets noticed afterward. Judging the hero before ever reaching the
pricing page, the empty state, or the 404 produces a case study of a
first impression, not of the product.

**This system already has the analytical vocabulary — use it outward.**
This plugin didn't build typography, color, motion, and accessibility
rules for one direction only. The same lenses that govern *your* product
apply just as rigorously to *studying someone else's* — reapplying them
here, instead of re-deriving "how to analyze typography" from scratch,
is what makes research and practice speak the same language.

**Teach principles, not trivia.** "This site uses a lot of whitespace"
is trivia. "Whitespace here scales with section importance, not
uniformly (`layout-system` §6.3), which is why the pricing section reads
as the most consequential moment on the page" is a principle — restate
it, and it applies to the next product too.

---

## 3. Mental Models

**The Screenshot Trap.** The most common failure mode in this kind of
analysis: describing pixels instead of decisions. Every observation
should survive the question "so what would happen if this were removed
or changed?" — if there's no answer, it wasn't an analysis yet.

**Phase-Gated Exploration.** Understand the product → explore the
complete surface → record observations without judging → apply the
analytical lenses → extract patterns → critique → synthesize lessons.
Skipping straight to the report from a first look at the hero collapses
all of this into a first impression wearing the format of an analysis.

**Borrowed Lens, Not Reinvented Lens.** Typography gets analyzed through
`04-typography`'s actual framework (hierarchy from weight/contrast, not
size alone; the two-weight discipline). Color through `05-color-system`
(is there evidence of a systematic ramp, or eyeballed one-offs). Motion
through `19-motion-principles` (does every animation answer a "why").
Responsive behavior through `13-responsive-design`'s actual test — does
the layout genuinely *reflow* at breakpoints (different column counts,
different information priority, different navigation pattern) or does
it just resize the same structure smaller, and mobile-specific
interaction through `12-mobile-design` (touch target sizing, thumb
reach, what got deprioritized on the small screen and why). Accessibility
through `30-accessibility-specialist`'s actual checklist. Spectacle
through `33-awwwards-judge`'s Genre Comparison Test. Applying someone
else's site to this plugin's own rubrics is what turns research into
something the rest of the system can use.

**The Narrative Arc.** Marketing pages tend to follow a
hook → problem → agitation → solution → proof → objection-handling →
CTA shape — the same underlying logic as `11-landing-page-design`'s
Objection Mapping, run in reverse to infer what someone else decided to
address, in what order, and what they chose to leave out.

**Confidence-Scaled Inference.** Engineering stack, animation library,
and framework guesses are never stated as fact from the outside — only
as *likely*, *possibly*, or *cannot determine*, each tied to an actual
observable signal.

---

## 4. Principles

1. **Every observation ends in a mechanism, not an adjective** — "looks
   premium" is not an analysis; the specific thing producing that
   impression is.
2. **The complete experience is explored before any of it is judged** —
   hero, nav, scroll, hover, forms, pricing, footer, empty/error/loading
   states, 404, dark mode, responsive behavior, not just the first
   viewport.
3. **This plugin's own lenses are applied outward, not re-derived** —
   cite the specific skill and rule being applied, every time.
4. **Every extracted pattern states purpose, why it works, when to use
   it, when *not* to, and how to implement it** — a pattern with no
   boundary condition is a trend, not a lesson.
5. **Technical inference is confidence-scaled, never asserted as fact.**
6. **The output is teaching material for future products**, not a
   review of this one — every section should answer "so what do I do
   differently next time."

---

## 5. Rules

- Never write "looks modern," "feels premium," "looks clean," or any
  unexplained adjective — name the actual mechanism (a contrast ratio, a
  spacing rhythm, a restrained palette, whatever it specifically is).
- Never judge before completing the full exploration phase.
- Never limit exploration to the hero/first viewport — the footer, empty
  states, 404 page, and form validation are where genericism and
  craft-allocation choices are most revealing (`design-philosophy`
  §6.2's craft-allocation model is exactly what to check for there).
- Never assert an engineering stack or library with false certainty —
  state confidence explicitly per the Confidence-Scaled Inference model.
- Never extract a "pattern" with no stated when-NOT-to-use boundary — a
  technique with no limit isn't reusable, it's a screenshot with
  commentary.
- Never re-derive an analysis this plugin's other skills already own —
  cite and apply them (§3, Borrowed Lens) instead of reinventing
  typography/color/motion/accessibility/performance rules from scratch.

---

## 6. Decision Trees

### 6.1 "Is this a reusable pattern, or a one-off?"
```
Would this technique still make sense applied to a different product in
a different register?
├─ Yes → It's a pattern. Extract it with purpose / why-it-works /
│        when-to-use / when-not-to-use / implementation notes.
└─ No, it only works because of this specific brand/content/context →
   Note it as a context-specific choice, not a transferable pattern —
   forcing it into the pattern library teaches the wrong lesson.
```

### 6.2 "How confident am I in this technical inference?"
```
Can a specific, checkable signal be pointed to (a class-name convention,
a network-request pattern, a visible framework artifact)?
├─ Yes, strong signal → State "likely X," and name the signal.
├─ Weak/circumstantial signal only → State "possibly X."
└─ No real signal, just a guess → State "cannot determine" — don't fill
   the gap with confident-sounding language.
```

### 6.3 "Is this a visual observation or a psychology observation?"
```
Is this describing a visual property (spacing, color, size), or the
effect that property has on trust/urgency/behavior?
├─ Visual property only → That belongs in Visual Design/Typography/
│  Color, not Psychology — don't relabel a spacing observation as
│  "builds trust" without stating the causal link.
└─ Behavioral/emotional effect, with the visual mechanism that causes it
   named → That's a genuine Product Psychology observation.
```

---

## 7. Best Practices

**Phase 1 — Understand the product before opening a second page.**
Product, industry, business model, target audience, primary user, user
goals, primary CTA, secondary CTA, brand positioning. Summarize this in
a few sentences before continuing — everything downstream is judged
against this, not against taste in the abstract.

**Phase 2 — Explore the complete surface before analyzing any of it.**
Landing, navigation (all states), scroll behavior, hover states,
animations, menus, forms and validation states, pricing, FAQ, footer,
responsive behavior, dark mode if present, loading states, empty states,
404/error pages, auth flow if reachable, dashboard preview, search.
Record what's there without judgment yet — judgment comes after the
lenses in Phase 3.

**Phase 3 — Apply each existing skill's lens to what was observed,**
by name: navigation structure via `layout-system`'s Navigation Is Not
Fixed framework; typography via `04-typography`; color via
`05-color-system`; grid/rhythm via `03-layout-system`; responsive
behavior via `13-responsive-design` (reflow vs. resize — did structure,
column count, or information priority actually change at breakpoints,
or did everything just scale down) and mobile-specific interaction via
`12-mobile-design` (touch targets, thumb reach, what was cut for small
screens and why); motion via `19-motion-principles` and
`23-microinteractions`; narrative and copy via `18-copywriting` plus the
hook→problem→agitation→solution→proof→CTA arc; accessibility via
`30-accessibility-specialist`'s checklist; performance via
`29-performance-engineer`; originality/spectacle via `33-awwwards-judge`'s
Genre Comparison Test.

- Map the full information architecture — every section, its purpose,
  its audience, its message, and why it sits where it does in the
  sequence.
- Extract patterns *during* Phase 2/3, not retroactively while writing
  the report — the pattern library is the most valuable output, and
  reconstructing it from memory afterward loses the specific detail that
  made it worth extracting.
- **Write every extracted pattern to `patterns/<category>/<pattern-
  name>.md`**, using the format in `patterns/README.md`, in addition to
  including it in this report's Pattern Library section. `patterns/` is
  what makes the library accumulate across research sessions instead of
  starting over every time — this is not optional. Check
  `patterns/<category>/` for existing entries before writing a new one
  — if a close match already exists, refine it (note the new source)
  rather than duplicating it.
- **When the reference itself is worth keeping** (not just the patterns
  extracted from it — e.g. it's a rich, multi-lens study someone will
  want to re-read later), save it under
  `references/inspiration/<descriptive-name>/`: the source asset
  itself where a file/URL is actually available (`reference.md` noting
  it otherwise, with an honest note if the binary couldn't be saved —
  never fabricate having archived something that wasn't accessible),
  plus a full `analysis.md` covering every lens in this skill's report
  structure below. This is a persisted, optional step beyond the
  always-required pattern-writing above — a quick case study run purely
  to extract one or two patterns doesn't need its own reference folder;
  a deep study worth returning to does.
- Research 5-10 genre-adjacent sites when judging originality, the same
  discipline `33-awwwards-judge` requires for your own work.

**Report structure** (once exploration and analysis are complete):

1. Executive Summary
2. Product & Business Context (Phase 1's findings)
3. Information Architecture (full section map, purpose/audience/message/order)
4. Storytelling & Narrative Arc
5. Visual Design — typography, color, layout, spacing (cite `04`/`05`/`03`/`06`)
6. Motion & Interaction (cite `19`/`23`)
7. **Responsive & Mobile Behavior** — does structure genuinely reflow at
   breakpoints or just resize (cite `13-responsive-design`'s Reflow
   Point); touch targets, thumb reach, and what got cut for small
   screens and why (cite `12-mobile-design`)
8. Accessibility (cite `30`)
9. Performance & Engineering Inference — confidence-scaled (cite `29`)
10. Product Psychology & Conversion Strategy (cite `44-product-psychology`)
11. **Pattern Library** — the core deliverable; every entry has purpose,
    why it works, when to use it, when not to, implementation notes —
    and is also written to `patterns/` (see §7)
12. Weaknesses & Critique — honest, specific, what an Awwwards judge
    (`33-awwwards-judge`) would flag
13. 10 Reusable Lessons — non-site-specific, transferable
14. Scores — Originality, Storytelling, Hierarchy, Typography, Motion,
    Responsive Craft, Accessibility, Performance, Conversion, Overall
    (1-10 each, every score with stated reasoning, not a bare number)

---

## 8. Anti-patterns

- **Screenshot narration.** "The hero has a large headline and a
  button" — no mechanism, no lesson, could have been written from a
  still image.
- **Judging before exploring.** Critiquing the hero before ever reaching
  the pricing page, the empty state, or the 404.
- **Adjective-only scoring.** "Feels premium: 9/10" with no stated
  reasoning behind the number.
- **False-certainty tech claims.** "This is built with Next.js and
  Framer Motion" with no signal cited for either claim.
- **Boundary-less patterns.** A pattern-library entry with no
  when-NOT-to-use — teaches the technique without teaching its limits,
  which is exactly how it gets misapplied on the next project.
- **Reinventing what this plugin already owns.** Deriving accessibility,
  typography, color, or motion rules from scratch instead of citing and
  applying `30-accessibility-specialist`, `04-typography`,
  `05-color-system`, `19-motion-principles` directly.
- **"Checked responsive" as a screenshot, not an analysis.** Resizing the
  window and noting "it looks fine on mobile" without checking whether
  anything actually *reflowed* (`13-responsive-design`'s core question)
  — a different column count, a different nav pattern, reprioritized
  content — versus everything just scaling down proportionally.

---

## 9. Examples

**Weak (screenshot narration):**
> The pricing page has a clean layout and nice typography. It feels
> premium and trustworthy.

**Strong (mechanism-first, cites the lenses, reusable):**
> The pricing page uses exactly two font weights and three sizes
> (`04-typography`'s two-weight discipline) — no bold-vs-regular
> competition, so the eye lands on the price with nothing to fight it
> for attention. No gradient, no shadow depth beyond a 1px border;
> restraint is doing the "trustworthy" work, not decoration. Swapped-
> price test (adapting `landing-page-design` 6.3's swapped-logo test):
> change only the number, and this layout would look identical on a
> $9/mo and a $900/mo tier — which is the actual point. The page isn't
> trying to visually justify the price; it's making the three tiers
> effortless to compare against each other. **Reusable pattern**: for a
> pricing surface, spend the design budget on comparability between
> tiers, not on justifying any single number — works when tiers are
> genuinely comparable; breaks down for a single-price product, where
> justifying the one number *is* the actual job.

---

## 10. Checklists

**Exploration checklist (before any analysis begins):**
- [ ] Landing/hero
- [ ] Navigation, all states (scrolled, mobile, dropdown/mega-menu)
- [ ] Scroll behavior and animations
- [ ] Hover, focus, and pressed states
- [ ] Forms and validation states
- [ ] Pricing and FAQ
- [ ] Footer
- [ ] Responsive behavior across at least mobile/tablet/desktop — check
      for actual reflow (`13-responsive-design`), not just resizing
- [ ] Mobile-specific interaction — touch target sizing, thumb reach,
      what content/features were cut for small screens (`12-mobile-design`)
- [ ] Dark mode, if present
- [ ] Loading, empty, and error states
- [ ] 404 / not-found page
- [ ] Auth flow, if reachable without an account
- [ ] Search, if present

**Before presenting the case study as finished:**
- [ ] Product understanding (Phase 1) summarized before exploration began
- [ ] Full surface explored before any judgment was written
- [ ] Every visual observation ends in a stated mechanism, not an adjective
- [ ] Every pattern has purpose + why-it-works + when-to-use +
      when-not-to-use + implementation notes
- [ ] Technical inferences are confidence-scaled (likely/possibly/cannot
      determine), each tied to a stated signal
- [ ] At least 10 reusable, non-site-specific lessons extracted
- [ ] Weaknesses/critique section is honest, not just praise
- [ ] Every relevant existing skill (`04`, `05`, `19`, `30`, `33`, etc.)
      was cited and applied, not re-derived

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Depth of exploration | Judged from the hero alone | Full surface explored (forms, footer, empty/error states, responsive) before any judgment |
| Explanatory rigor | Adjective-only observations ("looks premium") | Every observation states the specific mechanism |
| Pattern reusability | Patterns with no boundary condition | Every pattern has purpose, when-to-use, when-not-to-use, implementation notes |
| Confidence calibration | Technical claims stated as fact | Every inference confidence-scaled and tied to a signal |
| Compositional integrity | Re-derives typography/color/motion/accessibility from scratch | Applies this plugin's existing skill lenses, cited by name |
| Actionability | Generic praise/criticism | 10+ specific, transferable lessons a future product could apply |

---

## 12. References

- `01-design-philosophy`, `03-layout-system`, `04-typography`,
  `05-color-system`, `08-visual-hierarchy`, `11-landing-page-design`,
  `12-mobile-design`, `13-responsive-design`, `18-copywriting`,
  `19-motion-principles`, `23-microinteractions`, `29-performance-engineer`,
  `30-accessibility-specialist`, `33-awwwards-judge`,
  `43-information-architect`, `44-product-psychology` — the lenses this
  skill applies outward.
- `patterns/README.md` — the format every extracted pattern is written
  to, so the library accumulates across research sessions.
- `references/inspiration/` — where the source reference and full
  analysis persist for a deep study worth keeping (§7); kept distinct
  from `patterns/`, which holds only the interpreted, reusable output.
- Awwwards, Land-book, Godly, Site of the Day archives — primary source
  material for what's worth studying.
- AIDA / PAS direct-response copywriting frameworks — the narrative-arc
  structure this skill applies when reverse-engineering storytelling.

---

**Previous phase:** Review (`33`–`38`). This skill stands outside the
main build sequence — see `CLAUDE.md`'s Research row in the routing
table for when to reach for it.
