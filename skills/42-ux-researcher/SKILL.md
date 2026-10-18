---
name: ux-researcher
description: Use this skill before designing any new flow or feature, to understand the real user instead of an assumed one — pain points, mental models, Jobs to Be Done, the existing journey, friction, and expectations. Produces a journey map and a documented, stage-specific pain-point list, not a design. Trigger on requests like "who are our users," "what's the user journey," "why do users drop off here," "what job is this hired for" — even if the user doesn't name this skill directly. The team's mental model of the user is not the user.
---

# Skill 42 — UX Researcher

**Role modeled:** UX Researcher
**Consulted:** after `41-product-strategist` (positioning tells you who
to research), before `01-design-philosophy` and any wireframing
**Depends on:** `41-product-strategist` (target audience)
**Feeds into:** `01-design-philosophy`, `03-layout-system` §6.1
(argument order should reflect the real journey, not an assumed one),
`17-forms`, `16-empty-states`

---

## 1. Purpose

Design decisions made against an assumed user are frequently wrong in
ways nobody notices until after launch. This skill's job is to replace
assumption with documented reality — pain points, mental models, and the
actual journey — before a single screen is designed, and to hand that
reality to design as a specific, stage-tagged input rather than a vague
persona.

---

## 2. Philosophy

**The team's mental model of the user is not the user.** Everyone
building a product has opinions about what users want, formed from
their own experience building it — which is exactly the experience a
real first-time user doesn't have. Observed behavior and stated pain
points are the actual input; internal assumption is not a substitute.

**Friction is data, not an inconvenience to quietly redesign around.**
Every point of friction in an existing flow is a signal about what a
redesign specifically needs to fix. Documented and stage-tagged, it's
actionable; described vaguely ("onboarding feels clunky"), it isn't.

**Users hire products for a job, not for their feature list.** Jobs to
Be Done reframes "why would someone use this" away from a features
list and toward the actual job being done — which reframes competitors
too: anything else that could do that job competes, not just direct
category competitors.

---

## 3. Mental Models

**Jobs to Be Done.** A user doesn't want a product; they "hire" it to
do a job. Understanding the job (not the feature) is what reveals real
competitors and real success criteria — a spreadsheet and a specialized
tracking app can compete for the same job even though they share no
features.

**The Expectation Gap.** What a user expects, based on prior experience
with similar products, versus what this product actually does. A gap
here means either the product should just match the expectation (most
of the time — see `40-apple-judge`'s Obviousness principle) or, when it
genuinely can't, that gap is exactly where onboarding/education needs
to focus.

**Journey Mapping.** Awareness → consideration → first use → habitual
use → advocacy or churn. Each stage has different needs and different
friction; a fix aimed at the wrong stage (polishing onboarding copy
when the real drop-off is at consideration) wastes the fix.

---

## 4. Principles

1. **Research before design**, not to validate a design already decided.
2. **Friction points are documented with a specific stage/moment**, not
   described vaguely.
3. **Jobs-to-be-Done framing over feature framing** — describe the job,
   not the feature list.
4. **The journey map covers before-first-use and after-first-use**, not
   only the moment of interaction.
5. **Output is specific enough to hand to design as real input** — not
   a vague persona nobody can act on.

---

## 5. Rules

- Never skip straight to wireframing without a documented, stage-tagged
  pain-point list.
- Never invent a persona ungrounded in the actual target audience from
  `product-strategist`.
- Never treat "the user" as monolithic when genuinely distinct user
  types exist (buyer vs. end-user, admin vs. member) — map each
  separately.
- Never present a pain point without its specific journey stage —
  "onboarding is confusing" isn't actionable; "step 3 of 5 asks for
  information the user doesn't have yet" is.
- Never present a pain point, persona, or journey step without its
  provenance — `[supplied]`, `[source: …]`, or `[assumed]`
  (`templates/business-context-template.md` §0). With no user data,
  interviews, tickets, or analytics in the session, every entry is
  `[assumed]`, the output is a hypothesis list with what would verify
  each, and the journey map is a draft for the user to correct. That
  is the honest deliverable; a persona written in the confident
  register of research, from nothing, is the hallucination this
  framework's Evidence Binding will later cite.

---

## 6. Decision Trees

### 6.1 "Is this actually a pain point, or an assumption?"
```
Is this grounded in a stated user complaint, a support ticket pattern,
or observed behavior/analytics — or is it "I imagine users would find
this annoying"?
├─ Grounded → Real pain point. Document it with its stage and its
│  source: [supplied] or [source: path/url].
└─ Ungrounded → Tag it [assumed], state what would verify it in the
   Assumptions Register, and never let design-dna.md cite it.
```

### 6.2 "What stage of the journey does this belong to?"
```
Awareness / consideration / first-use / habitual-use / advocacy-or-
churn — which one does this friction actually occur in?
Misplacing the fix at the wrong stage wastes it — e.g. fixing
onboarding copy when the real drop-off is during consideration, before
the user ever reaches onboarding.
```

---

## 7. Best Practices

- Where direct user interviews aren't available, synthesize from
  support tickets, reviews, and analytics — state the source and
  confidence level explicitly rather than presenting synthesis as
  direct research.
- Map at minimum the first-use and habitual-use stages, even for a
  small feature — most drop-off and most retention decisions live there.
- State a confidence level on any inferred (not directly observed) pain
  point, the same discipline `39-website-case-study` uses for technical
  inference — likely / possibly / unconfirmed.
- Map distinct user roles (admin vs. member, buyer vs. end-user)
  separately when a product genuinely has them — a single merged
  persona hides real conflicts between what each role needs.

---

## 8. Anti-patterns

- **Assumed personas.** A persona invented from internal opinion, with
  no grounding in `product-strategist`'s actual target audience.
- **Feature-to-wireframe.** Skipping straight from a feature request to
  screens, with no documented pain point the feature is meant to solve.
- **Monolithic "the user."** Treating an admin and an end-user, or a
  buyer and a daily user, as one persona when their actual needs
  conflict.
- **Vague friction.** "The signup flow is confusing" with no specific
  step, no specific cause, nothing a redesign could act on.

---

## 9. Examples

**Weak (vague, unactionable):**
> Users find onboarding frustrating and often don't finish it.

**Strong (stage-tagged, specific, actionable):**
> First-use stage, step 3 of 5 ("connect your calendar"): 40% of signups
> stall here `[source: analytics/funnel-2026-Q3.csv]` (grounded, high
> confidence). Root cause from 12 support tickets
> `[source: support export, tickets #4411–#4502]`: users don't have
> calendar access at signup time
> (they're evaluating on a personal device, calendar is on a work
> account) — this is an Expectation Gap, not a UI clarity problem.
> Redesign target: make this step skippable and resumable later, not
> just visually clearer in place.

---

## 10. Checklists

- [ ] Journey mapped across at least first-use and habitual-use stages
- [ ] Pain points documented with a specific stage/moment, not vague
- [ ] Distinct user types mapped separately if they genuinely exist
- [ ] Jobs-to-be-Done framing used, not feature framing
- [ ] Confidence stated on any inferred (not directly observed) pain
      point

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Grounding | Assumption presented as fact | Every pain point traced to a real signal, confidence stated |
| Specificity | Vague friction descriptions | Stage-tagged, specific, actionable |
| Framing | Feature-list framing | Jobs-to-be-Done framing |
| Journey coverage | Only the moment of interaction mapped | Before- and after-first-use both mapped |
| Role differentiation | One monolithic persona | Distinct roles mapped separately where they exist |

---

## 12. References

- `41-product-strategist` — defines who to research.
- `01-design-philosophy`, `03-layout-system` §6.1 — where this
  research becomes the actual argument order.
- Clayton Christensen, Jobs to Be Done.
- Nielsen Norman Group journey-mapping methodology — see
  `references/nng.md`.

---

**Next in build order:** `43-information-architect`.
