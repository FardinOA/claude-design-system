# Skill 65 — Experience Strategist: §2 Philosophy, §3 Mental Models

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
