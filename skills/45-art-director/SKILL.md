---
name: art-director
description: Use whenever a product's visual mood, photography, illustration, texture, depth, background, or visual metaphor must be decided. Trigger on "what should the photography style be," "illustrations or photos," "pick a visual direction," "flat or dimensional," even if unnamed. Mandatory alongside 22-scroll-storytelling when imagery or metaphor carries the sequence.
---

# Skill 45 — Art Director

**Role modeled:** Art Director
**Consulted:** immediately after `63-design-territories` has selected a
territory, before imagery, illustration, or depth-treatment decisions
are made per-screen — mandatory (not optional) alongside
`22-scroll-storytelling` whenever imagery or visual metaphor, not just
text and layout, carries a scroll sequence
**Depends on:** `01-design-philosophy` (register), `65-experience-
strategist` (`experience-model.md`'s product-visualization opportunities
and signature-experience candidates — this skill turns those into an
actual visual execution rather than re-identifying them from scratch),
`63-design-territories` (`design-dna.md`'s Image Direction and
Surface/Material Language fields — this skill operationalizes that
brief into the full Imagery Decision Stack and Background Decision
Stack; it does not run a second, competing mood-board process once a
territory is already selected), `02-design-tokens` (the closed value
set this skill directs the *use* of, not redefines)
**Feeds into:** `11-landing-page-design` (hero visual decisions, its
Decision Tree 6.3 and swapped-logo test), `09-component-design`,
`22-scroll-storytelling` (its Asset Sufficiency Check §7.3 checks
coverage against this skill's Imagery Decision Stack)

## Satellite files

Everything that runs on every invocation stays in this file: the
Imagery Decision Stack, Depth & Materiality, the Background Decision
Stack's four layers, the rules (including Imagery Sources), all three
decision trees, the checklist and the rubric. Each moved section keeps
its heading here with a pointer.

| File | Holds | Read when |
|---|---|---|
| `background-recipes.md` | §3's sourced implementations for the Background Decision Stack: "a beam", "an ambient gradient blob", and a process-explainer Reveal layer, each with its `patterns/backgrounds/` file | a section's background has been decided (§6.3) to use a beam, glow blob, or texture reveal and you need a concrete recipe |
| `rationale.md` | §2 Philosophy | a rule's intent is unclear |
| `practice.md` | §7 Best Practices; §8 Anti-patterns | auditing shipped imagery or backgrounds against known failure shapes |
| `examples.md` | §9 Examples (weak vs. strong visual metaphor) | you need to see the swapped-logo test applied. Not a motif to reuse (`CLAUDE.md` §8.1) |
| `references.md` | §12 References | looking up a skill or `patterns/` file this one names |

---

## 1. Purpose

`design-tokens` defines the closed set of values a product can use.
`design-philosophy` sets the emotional register those values should
express. Neither decides what the product's photography looks like,
whether it uses illustration or real imagery, what texture or depth
treatment it has, or what visual metaphor recurs through it — this
skill is that layer, and skipping it is how a product ends up with
correct tokens and completely generic imagery.

---

## 2. Philosophy

→ moved to `rationale.md` (a palette is not a mood; metaphor is earned; imagery is a system).

---

## 3. Mental Models

**Mood Board Before Mockup.** Establish 3-5 concrete reference
directions, tied explicitly to the register (`design-philosophy` §3),
before any real screen gets imagery applied. Deciding mood per-screen,
reactively, is how inconsistency happens one reasonable-seeming choice
at a time. When `design-dna.md` already exists, this step is not a
second divergent search — `63-design-territories` already ran that
process at the whole-product level and selected a direction; this
skill's job narrows to turning that selected direction's Image
Direction and Surface/Material Language fields into 3-5 *concrete*
reference executions (actual photography/illustration examples) of the
territory already chosen, not a fresh set of alternatives competing
with it.

**The Imagery Decision Stack.** Four separate, deliberate decisions,
not one: **subject** (what's actually depicted), **style** (photography
vs. illustration vs. abstract/geometric vs. 3D), **treatment** (color
grade, contrast, texture), **composition** (cropping and framing rules).
Each layer left undecided defaults to whatever's convenient per image.

**Depth & Materiality.** Does this product's visual world feel flat,
layered, or dimensional/tactile? This extends `design-tokens`'
elevation/shadow tokens (functional z-axis meaning) into expressive
territory — glassmorphism, flat design, neumorphism, skeuomorphic
depth are each a deliberate register-driven choice, not a trend applied
by default because it's currently common.

**When Depth Crosses Into True 3D.** Everything above is CSS/SVG-level
depth — layering, blur, shadow direction. If the experience needs a
camera that actually moves through space, GPU-driven particle counts,
or interactive lighting/material response (not just the illusion of
depth via z-axis layering), that's a different medium, not a heavier
version of this one — hand off to `58-webgl-3d`, which owns
scene anatomy, GPU performance budget, and the fallback path that real
3D requires. Don't build a true-3D scene's camera/lighting/material
direction here; this skill decides the register it must match, `58`
decides how to build it.

**The Background Decision Stack — and Why "None" Is Often Correct.**
Backgrounds have converged to two defaults regardless of product (a
plain surface, or a gradient wash) even as the available vocabulary has
gotten much richer — grid/dot patterns, scroll-reactive beams or shapes,
particle fields, hover-reveal product imagery at low opacity. Treat this
the same as the Imagery Decision Stack: four independent, optional
layers, each a deliberate choice, not accumulated because they're all
available.

1. **Base** — the surface token itself (`design-tokens` §5.1). Correct
   as the entire answer for most content-dense sections.
2. **Texture** — none, a subtle grid/dot pattern, or fine noise/grain.
   A grid pattern isn't decoration on a developer-tools or technical
   product — it's a real convention signaling "structured, systematic,
   built for builders," the same way it would read as out-of-place
   texture on a warm consumer-lifestyle product.
3. **Motion element** — none, an ambient gradient blob, a beam, or a
   particle field; and separately, whether it's idle/ambient or
   scroll-reactive. This is `19-motion-principles`' "why" gate applied
   to atmosphere: a moving background element still needs a reason
   (reinforcing scroll position, hinting at depth) beyond "it looks
   alive." (Sourced recipes for "a beam" and "an ambient gradient blob": `background-recipes.md`.)
4. **Reveal layer** — none, or a product screenshot/UI fragment
   surfaced at low opacity (roughly 10-20%) on hover or scroll
   position. The mechanism is credibility, not decoration: it signals
   "there's a real product behind this marketing section" without the
   full commitment of showing the whole interface upfront — which is
   why it belongs on a feature-highlight or transition moment, not
   smeared across every section as ambient wallpaper. (Sourced process-explainer recipe: `background-recipes.md`.)

Which layers a product actually uses, and how much, is a register
decision (Decision Tree 6.3) — but regardless of register, **richness
should decrease as content density/task-seriousness increases within
the same page.** A hero can carry the most atmosphere; a pricing table,
a dashboard body, or an FAQ almost always shouldn't, because that's
where `design-philosophy`'s Signal vs. Noise model bites hardest —
atmosphere behind content someone is trying to actually read or decide
on competes with it rather than setting a mood for it.

---

## 4. Principles

1. **Mood and imagery direction are decided explicitly**, before
   applied ad hoc per screen or per image.
2. **Visual metaphor references something true about the product** —
   checked against the swapped-logo test, same as hero visuals.
3. **Photography/illustration is a closed system** — subject, style,
   treatment, and composition each decided once, applied consistently.
4. **Depth/materiality is register-driven**, not trend-driven.
5. **Generic stock imagery is a last resort**, not a default, wherever
   product-specific imagery could say something more specific.
6. **Background treatment is a deliberate, per-layer decision** (base/
   texture/motion/reveal), not a default plain-or-gradient choice — and
   "none" for a given layer is frequently the correct answer.
7. **Background richness decreases as content density increases** within
   a page — a hero can carry atmosphere that content-dense sections
   usually shouldn't.

---

## 5. Rules

- Never select imagery or illustration ad hoc, per-screen, without a
  documented style direction to check it against.
- Never use a visual metaphor, illustration style, or icon language
  that doesn't trace to something true about the product.
- Never mix photography and illustration styles within one product
  without a stated reason.
- Never default to a currently-trendy depth treatment (glassmorphism,
  neumorphism) without checking it against the register first.
- Never use generic stock photography where custom or product-specific
  imagery is available and would communicate something more specific.
- Never default every product to the same plain-surface-or-gradient
  background — check the full Background Decision Stack (texture,
  motion, reveal) against the register before settling on "plain."
- Never stack more than one animated/ambient background element in the
  same viewport — a grid pattern, a beam, and a gradient blob together
  read as noise, not craft, regardless of how good each looks in
  isolation.
- Never let a scroll-reactive or ambient background element ship without
  a `prefers-reduced-motion` fallback (`19-motion-principles` §5).
- Never let a hover-reveal image or texture layer reduce foreground text
  contrast below WCAG AA (`30-accessibility-specialist`) — a "clean"
  background is also a legible one.
- Never carry hero-level background richness into content-dense sections
  (pricing tables, dashboards, FAQs, docs) — atmosphere there competes
  with what the user is actually trying to read or decide on.
- Never treat a scroll-driven storytelling surface (`22-scroll-storytelling`)
  as covered by generic motion alone — if imagery or visual metaphor is
  meant to carry the sequence (product journeys, brand stories,
  editorial features, immersive landing pages), this skill's Imagery
  Decision Stack (§3) runs alongside the storyboard, not after it. A
  sequence built from text-fade/image-fade/text-slide with no actual
  Imagery Decision Stack behind it has satisfied the motion requirement
  without becoming visual storytelling.
- Never leave an Imagery Decision Stack role without a source class.
  Every role this skill produces is written into `design-dna.md`'s
  Imagery Sources table — `[supplied: path]`, `[generate: method]`,
  `[code-made: technique]` or `[none]` — before a surface is built;
  `validators/asset-sufficiency.sh` reports a `[none]`, an unclassified
  row, or a `[supplied]` path that is not on disk. A role that cannot be
  sourced is resolved where the territory was chosen
  (`63-design-territories`): change the direction, or drop the role.
  Never a placeholder service, a tinted box, or a gradient wash standing
  in for it — that is the direction honoured on paper and substituted
  for in markup, and it is where most of the visible gap between a
  build and art-directed reference work sits: their impact is carried by
  photography, renders and illustration the build had no asset for.

---

## 6. Decision Trees

### 6.1 "What imagery style fits this register?"
```
Where does the product sit on design-philosophy §3's axes?
├─ Playful / accessible / warm → Illustration, bright/saturated
│  treatment, and asymmetric, energetic composition tend to fit —
│  though still a decision to state, not an automatic default.
├─ Serious / premium / clinical → Photography or restrained abstract
│  imagery, muted/controlled treatment, and calm, centered or
│  rule-of-thirds composition tend to fit this register better.
└─ Whatever the answer, state it explicitly as the Imagery Decision
   Stack (§3) — subject, style, treatment, composition — not just a
   single adjective like "modern."
```

### 6.2 "Does this visual metaphor pass the swapped-logo test?"
```
Would this illustration style, icon language, or recurring motif make
just as much sense on an unrelated competitor's product with the logo
swapped?
├─ Yes → It hasn't said anything product-specific yet — reconsider it
│        against what's actually true about this product.
└─ No, it's specifically tied to this product's actual function or
   story → Correct; the metaphor is earned, not decorative.
```

### 6.3 "What background treatment fits this section?"
```
First, how content-dense/task-serious is this specific section (not the
product as a whole)?
├─ Hero, section transitions, feature-highlight moments → Full
│  Background Decision Stack (§3) is in play; pick per-layer below.
└─ Pricing table, dashboard body, FAQ, docs, forms → Base surface only,
   near-always — drop texture/motion/reveal layers regardless of the
   product's register (Signal vs. Noise wins here).

For a section where atmosphere is appropriate, where does the product
sit on design-philosophy §3's axes?
├─ Quiet / premium / clinical / enterprise → Base + at most one subtle
│  layer (a faint grid, or one soft ambient gradient) — restraint is
│  the premium signal here, not richness.
├─ Technical / developer-facing → A grid or dot-grid texture is a real,
│  earned convention (signals "structured, systematic"), not decoration
│  — still just one texture layer, not stacked with motion/reveal. A
│  rotated variant of the same grid, paired with small traveling beam
│  accents, is a documented, higher-craft option here — see §3's
│  Motion element entry and `patterns/backgrounds/
│  rotated-grid-traveling-beam.md`.
├─ Loud / playful / warm / consumer → Gradient blobs, warmer color
│  washes, and a hover-reveal product shot on feature sections are
│  appropriate — still one motion layer at a time (Rule: never stack).
│  A documented, sourced gradient-blob recipe — layered, additively-
│  blended SVG shapes — lives at `patterns/backgrounds/
│  layered-additive-blend-glow.md`; see §3's Motion element entry.
└─ Portfolio / agency / storytelling → The richest tier: scroll-reactive
   beams/particles are an established, expected pattern here — pair
   with `19-motion-principles`' Damping Ceiling for the settle physics
   and `23-microinteractions`' Cursor Personality model, since this is
   the same register where a persistent custom cursor also earns its
   place.
```

---

## 7. Best Practices

→ moved to `practice.md`.

---

## 8. Anti-patterns

→ moved to `practice.md`. Read it when auditing shipped imagery or backgrounds.

---

## 9. Examples

→ moved to `examples.md`.

---

## 10. Checklists

- [ ] Mood board / 3-5 reference directions established before screen
      work begins
- [ ] Imagery Decision Stack (subject/style/treatment/composition)
      documented, not just a one-word mood
- [ ] Visual metaphor passes the swapped-logo test (6.2)
- [ ] Depth/materiality treatment chosen deliberately against the
      register, not defaulted to a trend
- [ ] No generic stock imagery where product-specific imagery would say
      more
- [ ] Background Decision Stack (base/texture/motion/reveal) decided
      per section, not defaulted to plain-or-gradient everywhere
- [ ] No more than one animated/ambient background element per viewport
- [ ] Background richness decreases in content-dense sections
      (pricing/dashboard/FAQ/docs) vs. the hero
- [ ] Scroll-reactive/ambient background motion has a
      `prefers-reduced-motion` fallback
- [ ] Any hover-reveal or texture layer checked against foreground text
      contrast (WCAG AA)
- [ ] Every Imagery Decision Stack role has a source class in
      `design-dna.md`'s Imagery Sources table; no `[none]` remains once a
      surface is built; every stand-in is labeled `data-placeholder`

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Direction clarity | Mood decided per-screen, reactively | Documented mood board/direction established upfront |
| Metaphor integrity | Decorative, fails swapped-logo test | Earned, traces to something true about the product |
| System consistency | Ad hoc imagery, mixed styles with no reason | Closed, consistent Imagery Decision Stack |
| Depth intentionality | Trend applied by default | Depth/materiality chosen deliberately against register |
| Imagery specificity | Generic stock photography | Product-specific imagery wherever available |
| Background restraint | Plain-or-gradient default, or stacked effects reading as busy | Per-layer, per-section decision; richness matched to register and content density |

---

## 12. References

→ moved to `references.md`.

---

**Foundation-adjacent skill** — consulted alongside `01`–`02`, ahead of
any screen-level imagery decisions.
