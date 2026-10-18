---
name: product-strategist
description: Use this skill before any design or research work starts, whenever a new product, feature, or landing page needs its positioning, messaging, and success metrics decided. Establishes the one-sentence value proposition, target audience (and who it's explicitly NOT for), primary CTA, and success metrics that every downstream design decision traces back to. Trigger on requests like "what should we build," "define our positioning," "what's our value prop," "what should users remember," or the start of any new product/landing-page effort — even if the user doesn't name this skill directly. Design without strategy is decoration with good taste.
---

# Skill 41 — Product Strategist

**Role modeled:** Product Strategist / Positioning specialist
**Consulted:** first, before `01-design-philosophy` — the business
layer the emotional register is even in service of
**Depends on:** nothing — this is a second root, alongside
`design-philosophy`, upstream of all design work
**Feeds into:** `01-design-philosophy` (register should trace to
positioning), `18-copywriting` (messaging), `11-landing-page-design`
(the primary CTA chosen here is what that skill enforces structurally),
`36-product-review` (closes the loop against the metrics defined here)

---

## 1. Purpose

`design-philosophy` sets what a product should *feel* like. This skill
decides what it's *for* — the problem being solved, why a stranger
would care, and what "done" means in business terms — before any of
that feeling gets designed. Excellent execution of the wrong
positioning is still a failure; this skill exists to make sure the
positioning is decided, explicit, and shared before design starts.

---

## 2. Philosophy

**Design without strategy is decoration with good taste.** A beautifully
executed product with unclear positioning fails exactly as hard as an
ugly one — it just fails more expensively, since more craft went into
the wrong thing.

**One sentence, or it isn't decided yet.** If the team can't state the
value proposition in one sentence a stranger could repeat back, the
design work will silently encode several different, competing answers
across different screens — a pricing page that argues for value, a
hero that argues for speed, an about page that argues for trust, none
of them agreeing on which one is the actual point.

**Success metrics are decided here, not invented after shipping to
justify the result.** A metric chosen after the fact tends to be
whichever one the shipped thing happens to be good at — which measures
nothing.

---

## 3. Mental Models

**The One-Sentence Test.** Positioning stated as: for [audience],
[product] is the [category] that [key benefit], unlike [alternative].
If it can't compress to this without losing meaning, it isn't
positioning yet — it's a features list.

**The Memorability Budget.** Same shape as `design-philosophy`'s
Attention Budget, applied to messaging: there is exactly one thing a
user should remember after leaving. Every additional claim competes
with that one thing for memory, and most products would be stronger
saying one thing well than five things forgettably.

**The CTA Ladder.** Among every plausible action a user could take,
one is chosen as primary — the action that, if it were the *only* thing
a user did, would count as success. Everything else is secondary or
tertiary, decided here, at the strategy layer, before
`11-landing-page-design` enforces "one primary CTA" structurally
downstream.

---

## 4. Principles

1. **Positioning is decided in one sentence, before design starts.**
2. **Every downstream design decision should be traceable to this
   strategy** — the same discipline `design-tokens` requires of
   traceability to register, applied one layer up.
3. **Success metrics are decided here**, not reverse-engineered from
   whatever shipped.
4. **One primary CTA is chosen at the strategy layer** —
   `landing-page-design` structurally enforces it, but doesn't decide it.
5. **Who this is explicitly NOT for is as important as who it's for** —
   audience exclusion is what makes positioning sharp instead of vague.

---

## 5. Rules

- Never start token or layout work without a written, one-sentence
  positioning statement.
- Never let two conflicting value propositions ship across different
  pages or surfaces of the same product.
- Never define success metrics after the fact to match whatever
  shipped — they're decided here, before design.
- Never accept "everyone" as the target audience — that's an absence of
  positioning, not an inclusive one.
- Never let a features list ("we have AI, integrations, analytics")
  stand in for a value proposition (the specific problem, for whom).
- Never write a positioning fact without its provenance. The audience,
  the alternative, the benefit, the metric — each is `[supplied]` (the
  user or brief said it), `[source: …]` (something read this session),
  or `[assumed]` (`templates/business-context-template.md` §0). Untagged
  reads as assumed. An `[assumed]` audience is a question to ask, not a
  positioning to build on — it goes in the Assumptions Register and can
  never be cited as evidence by `design-dna.md`. A brief that names a
  product and nothing else yields a page of questions, not a page of
  findings; that is the correct output.

---

## 6. Decision Trees

### 6.1 "Is this positioning statement actually usable?"
```
Could a stranger repeat this back, correctly, after hearing it once?
├─ Yes → It's real positioning. Proceed to design-philosophy.
└─ No → It's still jargon or a features list. Tighten it against the
   One-Sentence Test template before continuing.
```

### 6.2 "What's the primary CTA?"
```
Among the plausible actions a user could take here, which one, if it
were the ONLY thing they did, would count as success for this product?
That one is primary. Every other action is secondary or tertiary —
demote it explicitly (11-landing-page-design §5).
```

---

## 7. Best Practices

- Write the positioning statement using the One-Sentence Test template
  literally — fill in the blanks rather than freehand, it's harder to
  accidentally write a features list that way.
- Research 2-3 direct competitors' actual positioning before finalizing
  this one — genuine differentiation requires knowing what's already
  being said, not just describing the category in isolation.
- State success metrics as specific and measurable ("40% of signups
  complete onboarding within 24 hours") not aspirational ("users love
  the onboarding experience").
- Revisit the positioning statement explicitly if the product changes
  significantly — it's a living decision, not a one-time document filed
  away.

---

## 8. Anti-patterns

- **Feature-list positioning.** "We have AI, integrations, and
  analytics" instead of a stated problem, audience, and benefit.
- **Retrofitted positioning.** Written after the product is built, to
  match whatever happened to ship, rather than guiding what got built.
- **Easy metrics.** Success metrics chosen because they're easy to hit,
  not because they actually measure whether the strategy worked.
- **Competing north stars.** Different team members or different pages
  of the same product implicitly arguing for different value
  propositions, because none was ever written down and agreed on.
- **Audience-as-everyone.** "This is for everyone who wants to be more
  productive" — too broad to make any design decision easier.

---

## 9. Examples

**Weak (features list, not positioning):**
> MicBeam turns your phone into a Bluetooth microphone with live audio
> processing and works with any speaker.

**Strong (passes the One-Sentence Test):**
> For teachers, tour guides, and fitness instructors who need to project
> their voice without renting gear, MicBeam is the phone-as-microphone
> app that pairs directly with any Bluetooth speaker already in the
> room — unlike a PA system rental, there's nothing to carry, charge, or
> return.
>
> Audience `[supplied — brief §1]` · alternative (PA rental) `[assumed]`
> → Assumptions Register: "Is rental actually what these users do
> today? Verify: 5 customer calls."

The tags are part of the deliverable. Without them the second sentence
is indistinguishable from a researched one, and `design-dna.md` will
cite it.

---

## 10. Checklists

- [ ] One-sentence positioning written and passes the stranger-repeat-
      back test (6.1)
- [ ] Primary CTA chosen; secondary/tertiary actions explicitly demoted
- [ ] Success metrics defined, specific and measurable, before design
      starts
- [ ] "Who this is NOT for" stated explicitly
- [ ] Positioning checked against 2-3 real competitors for genuine
      differentiation

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Positioning clarity | Vague or a features list | One clear sentence, stranger-repeatable |
| CTA discipline | Multiple competing asks | One primary, explicitly chosen and stated |
| Metric grounding | Invented after shipping | Specific, measurable, defined before design starts |
| Differentiation | Generic category description | Genuinely distinct against named competitors |
| Traceability | Design decisions don't trace back to strategy | Every downstream decision traces to this positioning |

---

## 12. References

- `01-design-philosophy` — the register this strategy is in service of.
- `18-copywriting`, `11-landing-page-design` — where this positioning
  becomes actual messaging and CTA structure.
- `36-product-review` — checks the shipped result against the metrics
  defined here.
- `templates/business-context-template.md` §1 / `business/business-
  context.md`'s Economic Mechanism section — the dollar-value path from
  the metrics decided here to what they're actually worth; required for
  high-stakes engagements, not just "will convert better."
- `templates/client-narrative-template.md` — for paying-client
  engagements, the client-readable recap of this positioning once it's
  decided, per its own One-Sentence Test (§3 above).
- April Dunford, *Obviously Awesome* — positioning methodology this
  skill's One-Sentence Test draws from.
- Clayton Christensen, Jobs to Be Done — the "hired for a job" framing
  `42-ux-researcher` extends further.

---

**Next in build order:** `42-ux-researcher`.
