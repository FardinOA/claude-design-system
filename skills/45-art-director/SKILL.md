---
name: art-director
description: Use this skill whenever a product's visual mood, photography, illustration, texture, depth treatment, or visual metaphor needs to be decided — the layer between "what tokens exist" and "what does this actually look and feel like." Trigger on requests like "what should the photography style be," "should we use illustrations or photos," "pick a visual direction," "should this feel flat or dimensional" — even if the user doesn't name this skill directly. A palette is not a mood — correct tokens with generic imagery is still generic.
---

# Skill 45 — Art Director

**Role modeled:** Art Director
**Consulted:** alongside/after `01-design-philosophy`, before imagery,
illustration, or depth-treatment decisions are made per-screen
**Depends on:** `01-design-philosophy` (register), `02-design-tokens`
(the closed value set this skill directs the *use* of, not redefines)
**Feeds into:** `11-landing-page-design` (hero visual decisions, its
Decision Tree 6.3 and swapped-logo test), `09-component-design`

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

**A palette is not a mood.** The right brand colors and a disciplined
type scale can still sit under stock photography that could belong to
any product in the category. Mood and imagery are a separate decision
layer, not a byproduct of getting the tokens right.

**Visual metaphor should be earned, not decorative.** An illustration
style, an icon language, or a recurring visual motif should reference
something true about the product — not be chosen because it's
currently trending. The same swapped-logo test `11-landing-page-design`
applies to hero visuals applies to art direction generally: would this
visual world make just as much sense on a competitor's product?

**Imagery is a system, the same discipline as color or type.**
Photography and illustration need a closed, consistent set of decisions
— subject matter, style, color treatment, composition rules — not ad
hoc per-image choices that happen to look fine individually and
incoherent together.

---

## 3. Mental Models

**Mood Board Before Mockup.** Establish 3-5 concrete reference
directions, tied explicitly to the register (`design-philosophy` §3),
before any real screen gets imagery applied. Deciding mood per-screen,
reactively, is how inconsistency happens one reasonable-seeming choice
at a time.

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

---

## 7. Best Practices

- Build an actual mood board — 3-5 concrete reference images or
  directions — before any real screen gets imagery applied.
- Document the Imagery Decision Stack explicitly (subject/style/
  treatment/composition), not just a one-word mood descriptor.
- Periodically audit shipped imagery across the product for consistency
  — drift happens one "just this once" image at a time, the same
  failure mode `design-tokens` warns about for raw values.
- When choosing between photography and illustration, weigh which one
  can actually stay consistent at the volume this product needs (a
  fast-growing content site may not sustain custom photography; a
  small, controlled marketing site often can).

---

## 8. Anti-patterns

- **Generic stock photography.** Imagery that could belong to any
  product in the category, used because it was convenient rather than
  because it says something specific.
- **Trend-chasing depth.** Applying glassmorphism, neumorphism, or
  heavy 3D because it's currently common, without checking it against
  the actual register.
- **Decorative metaphor.** A visual motif or illustration style chosen
  because it looks appealing, with no connection to anything true about
  the product — fails the swapped-logo test.
- **Inconsistent imagery system.** Some screens photographic, some
  illustrated, some abstract, with no stated reason for the mix.
- **Mood decided per-screen.** No mood board or documented direction —
  each screen's imagery chosen reactively as it's built.

---

## 9. Examples

**Weak (decorative, ungrounded):**
> We'll use friendly rounded illustrations because they feel modern and
> approachable.

**Strong (traces to something true about the product, passes the test):**
> MicBeam's illustration style uses concentric sound-wave arcs as a
> recurring motif — not decoration, but a literal representation of the
> product's actual function (amplified voice radiating outward). The
> same arc motif appears in the loading state, the connection-success
> animation, and the empty state, reinforcing one visual idea instead of
> three unrelated ones. Swapped-logo test: this motif would not make
> sense on an unrelated productivity app — it's specifically earned by
> what MicBeam does.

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

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Direction clarity | Mood decided per-screen, reactively | Documented mood board/direction established upfront |
| Metaphor integrity | Decorative, fails swapped-logo test | Earned, traces to something true about the product |
| System consistency | Ad hoc imagery, mixed styles with no reason | Closed, consistent Imagery Decision Stack |
| Depth intentionality | Trend applied by default | Depth/materiality chosen deliberately against register |
| Imagery specificity | Generic stock photography | Product-specific imagery wherever available |

---

## 12. References

- `01-design-philosophy` — the register this skill's mood decisions
  trace to.
- `02-design-tokens` §5.5 — the elevation/shadow tokens this skill's
  Depth & Materiality model extends into expressive territory.
- `11-landing-page-design` Decision Tree 6.3 — the swapped-logo test
  this skill reuses for visual metaphor generally.
- `33-awwwards-judge` — genre-comparison discipline, relevant when
  judging whether an imagery direction is genuinely distinctive.

---

**Foundation-adjacent skill** — consulted alongside `01`–`02`, ahead of
any screen-level imagery decisions.
