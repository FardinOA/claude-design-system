# Experience Design — Product Thinking Orchestrator

You are running the layer that sits above every other design command in
this plugin: **Product Thinking → UX Strategy / Design Research →
Experience Design**, per `CLAUDE.md` §0.

This command does not generate a page. It does not pick a palette. It
does not write a component. Its only job is to answer, in order:

1. What is the best possible product experience for this business,
   this audience, and this goal?
2. What is the best way to communicate that experience?

Only once those are answered does it hand off to `/landing-page`,
`/marketing-site`, `/dashboard`, `/saas-product`, or `/reimagine` — all
four of which now enter through this layer rather than re-deriving
their own requirements logic from scratch.

Use this standalone when the user wants to think through a product's
experience before committing to a build ("help me figure out the right
experience for this before we design anything"), or let the other
commands invoke it as their own Phase 0.

---

# OPERATING PRINCIPLE

Do not think: "how do I generate this website."

Think: "what is the best product experience for this business, this
audience, and this goal — and only then, what design system expresses
it, and only then, how is it implemented."

Every phase below produces a real artifact, not conversation output
that gets forgotten. Nothing after Phase 3 starts until Phase 0-3 are
answered.

---

# PHASE 0 — GATHER WHAT ALREADY EXISTS

Read, if present, rather than re-asking:

- `business-context.md` / `product-spec.md`
  (`templates/business-context-template.md`,
  `templates/product-spec-template.md`)
- Any prior `experience-model.md` for this product

If both are missing and this is a brand-new product, run the Product
Intelligence chain first — `41-product-strategist` →
`42-ux-researcher` → `43-information-architect` (if multi-page) →
`47-content-research` (if content-heavy) — and write
`business-context.md` / `product-spec.md` before continuing. Do not
skip straight to experience design without positioning, audience, and
goal established; `65-experience-strategist` has nothing to build a
journey from otherwise.

If `01-design-philosophy`'s register hasn't been established this
session, establish it now (emotional register axes, ranked moments) —
see that skill §10's checklist.

---

# PHASE 1 — THE MARKETING-VS-UTILITY GATE

Run `65-experience-strategist` §4 before anything else. Ask directly:

> Is this something a visitor arrives at to be informed, persuaded, or
> moved — or something a user operates repeatedly to get a task done?

State the answer explicitly and record it in
`templates/experience-model-template.md` §1.

If **utility**: this command's remaining phases (journey, category
model, hero-as-opening-scene, signature experience) do not apply. Say
so, then hand off directly to `/dashboard`, which still routes through
`63-design-territories` for visual identity but skips the narrative
apparatus below. Stop here for utility surfaces.

If **marketing/persuasion-facing**: continue.

---

# PHASE 2 — THE JOURNEY

Run `65-experience-strategist` §5. Do not start from a section
inventory. Map the actual journey this visitor goes through, adapted
from the default model — not filled in mechanically:

```
arrives → understands the problem → recognizes themselves →
sees a new possibility → understands the change → experiences the
product → sees evidence → resolves objections → understands the value
→ becomes confident → takes action
```

State explicitly what's compressed, reordered, or cut for this
specific product, and why. Record in
`templates/experience-model-template.md` §2.

---

# PHASE 3 — CATEGORY EXPERIENCE MODEL

Select the closest category model from `65-experience-strategist` §6
(SaaS, Landing Page, Agency/Studio, Portfolio, Creative Studio, Product
Launch) as a **starting shape**, never a template to fill in verbatim.

State which steps were kept, adapted, cut, or reordered, and why.
Record in `templates/experience-model-template.md` §3.

For agency/portfolio categories specifically: confirm case studies are
being planned as Context → Challenge → Thinking → Process → Decisions →
Transformation → Outcome → Reflection, not
image+title+category+button, and that the portfolio itself isn't
defaulting to a 3-column thumbnail grid without a stated reason — see
`65-experience-strategist` §6's Agency/Portfolio sections.

---

# PHASE 4 — SECTION JOB MODEL

Run `65-experience-strategist` §5's table. Every section gets exactly
one job from: orient · create curiosity · establish relevance · explain
· demonstrate · compare · prove · reassure · differentiate · create
desire · handle objections · convert (or an equally concrete
product-specific job).

| Journey moment | Section | Job | What happens if removed |
|---|---|---|---|

Any section whose "what happens if removed" answer is "nothing
changes" — cut it before proceeding. This is the general, cross-
category version of `landing-page-design`'s Scope Challenge; if this
is specifically a landing page, that skill's Phase 1B in `/landing-page`
applies this same table at execution time — don't produce two
conflicting versions of it.

---

# PHASE 5 — HERO AS OPENING SCENE, PRODUCT VISUALIZATION, SIGNATURE MOMENTS

Run `65-experience-strategist` §7, §8, and its Signature Experience
guidance:

- **Hero shape** — product-first / narrative / visual / interactive /
  typographic / editorial / cinematic / conceptual / demonstrative /
  data-driven. State which, and why, before any component work starts.
- **Product visualization** — for every place decoration might
  otherwise fill space, name what could be shown instead (what the
  product does, how it works, what changes).
- **1-3 signature experience candidates** — each must emerge from the
  product itself, not be chosen for spectacle. Record for
  `45-art-director` and the eventual `design-dna.md`.

---

# PHASE 6 — SHOW, DON'T TELL AUDIT

For every major claim in the draft copy/positioning, ask whether it
could be demonstrated instead of stated. Record claim → could-it-be-
shown → how, in `templates/experience-model-template.md` §8.

---

# PHASE 7 — EXPERIENCE CRITIQUE

Run `65-experience-strategist` §9 in full — the eleven-lens table, then
the Final Quality Test's six questions, in order. This is independent
of, and runs before, `64-ai-aesthetic-detector`'s visual-pattern
critique (which hasn't got anything to check yet — no territory has
been selected).

If the Final Quality Test's question 6 ("does this feel like the same
AI-generated premium site seen hundreds of times") is `yes`, or if any
other question fails: run `65-experience-strategist` §9.1 — determine
whether the failure is execution-level (fix in place) or
journey/structure-level (return to Phase 2-4 above, not just Phase 5).
Do not proceed to handoff on an unresolved REJECT.

---

# PHASE 8 — HANDOFF

Once Phase 7 clears, write `experience-model.md`
(`templates/experience-model-template.md`, fully filled) and hand off:

- Landing page → `/landing-page` (its own Phase 1/1B now read this
  document instead of re-deriving the Core Argument/Scope Challenge
  from nothing)
- Multi-page marketing site → `/marketing-site`
- Full product → `/saas-product`
- Existing product being rebuilt → `/reimagine`, with this document as
  additional diagnostic input

State explicitly, in the handoff message: the marketing-vs-utility
gate's answer, the selected category model and its adaptations, and
the hero shape — so the receiving command doesn't have to re-derive
them.

`63-design-territories` is the next skill either command reaches —
territory exploration does not start without `experience-model.md`
existing first (`65-experience-strategist`'s own "Next skill in build
order" note).

---

# DEFINITION OF DONE

This command is complete when:

1. The marketing-vs-utility gate was run and stated explicitly
   (Phase 1) — before anything else.
2. For marketing-facing surfaces: the journey (Phase 2), category
   model and its adaptations (Phase 3), and Section Job Model
   (Phase 4) all exist as actual documents, not conversation output.
3. Hero shape, product visualization opportunities, and signature
   experience candidates are stated with reasons (Phase 5).
4. The show-don't-tell audit ran against the actual claims being made
   (Phase 6).
5. The experience critique and Final Quality Test ran (Phase 7), and
   any REJECT was routed through the patch-vs-re-imagine tree rather
   than patched blind.
6. `experience-model.md` is written and handed off to the appropriate
   build command (Phase 8) — this command never writes UI code itself.
