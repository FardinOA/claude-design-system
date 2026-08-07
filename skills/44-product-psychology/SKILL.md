---
name: product-psychology
description: Use this skill whenever designing anything meant to persuade, build trust, or manage mental effort — pricing, onboarding, checkout, or any conversion-relevant flow. Covers cognitive load (decision fatigue, recognition vs. recall, visual noise) and conversion psychology (trust, real vs. fabricated urgency, objections) as one lens, always with a stated mechanism — never "this builds trust" left unexplained. Trigger on requests like "why isn't this converting," "reduce cognitive load," "build more trust here," "add urgency" — even if the user doesn't name this skill directly. Fabricated urgency is a rule violation here, not a growth tactic.
---

# Skill 44 — Product Psychology

**Role modeled:** Product Psychologist — cognitive load and conversion
psychology as one lens, applied with a stated mechanism every time
**Consulted:** whenever a flow is meant to persuade, reduce friction, or
manage decision load — pricing, onboarding, checkout, any conversion path
**Depends on:** `01-design-philosophy` (Attention Budget),
`11-landing-page-design` (Objection Mapping — this skill is the
psychology underlying that mapping), `18-copywriting`
**Feeds into:** `11-landing-page-design`, `17-forms`, `16-empty-states`

---

## 1. Purpose

Cognitive load and conversion psychology are treated as one skill here
because they're the same underlying question asked twice: how much
mental effort does this screen demand, and does that effort work for
the product or against it. Every claim this skill makes states the
specific mechanism — "this builds trust" with no explanation is exactly
the kind of unexplained adjective `39-website-case-study` already
forbids, and the same discipline applies here.

---

## 2. Philosophy

**Recognition beats recall, always.** Showing a user their options costs
them almost nothing; asking them to remember or generate those options
from memory costs real cognitive effort — a well-established usability
principle, and a concrete, checkable rule rather than a vague appeal to
"good UX."

**Every additional decision has a cost, even a small one.** Decision
fatigue is cumulative across an entire flow, not a property of any
single screen — a flow with five screens each presenting one easy
choice can still exhaust a user more than expected, because the cost
adds up.

**Trust is built incrementally and destroyed instantly.** Many
consistent, kept promises build trust slowly; one broken promise — a
price that changes at checkout, a cancellation flow that's impossible
to find — destroys it immediately and generalizes: the user now doubts
everything else on the page too.

---

## 3. Mental Models

**Recognition vs. Recall.** Is the user being shown their options, or
asked to remember/generate them unaided? The former is nearly free
cognitively; the latter has a real cost that compounds across a flow.

**The Decision Fatigue Budget.** The same shape as `design-philosophy`'s
Attention Budget, applied to choices instead of attention: count total
decisions across an entire flow, not per screen, when assessing load.
`40-apple-judge`'s One-Fewer Test is the fix mechanism once the count is
known.

**The Trust Ledger.** Trust accumulates through consistency and kept
promises; single failures withdraw disproportionately. This is why
trust-critical moments — price consistency, error recovery, the
cancellation path — deserve craft disproportionate to how often they're
seen (`design-philosophy` §6.2's craft-allocation model, applied here).

**Real Urgency vs. Manufactured Urgency.** Actual scarcity (a real
deadline, real limited capacity) builds trust when it holds up. Fake
urgency (a countdown timer that resets, a fabricated "3 people viewing
this") builds trust right up until the moment a user notices it's fake
— and then destroys more trust than it ever built.

**Shape Psychology — the stated mechanism behind radius, not decoration.**
Sharp angles are processed, pre-consciously, as a mild threat cue (the
same low-level visual system that flags a knife or a shard reacts to any
acute angle, a well-established finding in visual perception research);
rounded, curved forms carry no such cue and read as safer, softer,
friendlier. This is the actual mechanism behind why a dating app,
wellness app, or anything else asking a user to be vulnerable benefits
from pill-shaped buttons and soft radii — not "rounded looks cute," but
"rounded doesn't trigger the same low-level wariness sharp corners do."
The same mechanism runs in reverse for a product that needs to signal
precision or authority (fintech, security tooling, developer tools):
sharper corners read as more serious/exact, and over-rounding them
undercuts that. This is `09-component-design`'s Button Personality model's
justification, not a separate claim — like every persuasion claim in this
skill, it names its mechanism rather than asserting an unexplained
"builds trust."

---

## 4. Principles

1. **Recognition over recall** — show options, don't require memory of
   them.
2. **Count decisions across the whole flow**, not per screen, when
   assessing cognitive load.
3. **Trust-critical moments get disproportionate craft** — price
   consistency, error recovery, cancellation — since trust is destroyed
   faster than it's built.
4. **Urgency must be real** — fabricated scarcity is a rule violation,
   not an acceptable growth tactic.
5. **Every psychology claim states its specific mechanism** — never an
   unexplained "this builds trust."

---

## 5. Rules

- Never use fabricated urgency or scarcity — fake countdown timers, fake
  low-stock claims, fake "X people are viewing this right now."
- Never require a user to remember information from an earlier screen
  when it could simply be shown again.
- Never let the price or terms shown early in a flow differ from what's
  shown at the actual commitment point.
- Never bury a cancellation or downgrade path harder to find than the
  upgrade path — users generalize distrust from this immediately.
- Never claim a design "builds trust" or "reduces anxiety" without
  stating the specific mechanism responsible.

---

## 6. Decision Trees

### 6.1 "Is this urgency real or fabricated?"
```
Would this claim still be true if a user checked it directly (refreshed
the page, waited out the timer, asked support)?
├─ Yes → Real urgency. Using it is fine.
└─ No → Fabricated. Remove it — it's a trust violation waiting to be
   discovered, not a growth lever.
```

### 6.2 "Recognition or recall?"
```
Is the user being asked to remember something shown on an earlier
screen, or is it being shown to them again when they need it?
├─ Asked to remember → Redesign to show it again at the point of need.
└─ Shown again → Correct as-is.
```

---

## 7. Best Practices

- Audit a flow's total decision count end-to-end, not screen by screen —
  the cumulative number is what predicts fatigue, not any single step's
  count.
- Specifically test whether cancellation/downgrade is as easy to find as
  upgrade — this is one of the highest-leverage, most commonly-violated
  trust checks in real products.
- Verify price and terms consistency across every touchpoint a user
  might see them: marketing page, checkout, confirmation email, receipt.
- When adding a persuasive element (urgency, social proof, a trust
  badge), write down the specific mechanism it's supposed to work
  through before shipping it — if no mechanism can be stated, it's
  decoration, not psychology.

---

## 8. Anti-patterns

- **Fake countdown timers** that reset on refresh or don't correspond to
  any real deadline.
- **Fabricated scarcity or social proof** — invented low-stock counts,
  invented "X people viewing" claims.
- **Buried cancellation.** A downgrade or cancel flow requiring
  significantly more steps or digging than the upgrade path.
- **Price bait-and-switch.** A number shown on the marketing page that
  differs from what appears at checkout, even if the difference is
  "explained" in fine print.
- **Recall-dependent flows.** Asking a user to remember a code, a
  choice, or information from three screens back instead of showing it
  again.
- **Unexplained trust claims.** "This badge builds trust" or "this copy
  reduces anxiety" with no stated mechanism — the same violation
  `website-case-study` already forbids, applied to persuasion design
  specifically.

---

## 9. Examples

**Weak (unexplained claim):**
> Adding a security badge near the payment button will build trust.

**Strong (mechanism stated, testable):**
> The payment button sits directly below the price with no visible
> distance between "what I'm agreeing to pay" and "the button that
> commits me" — this removes a recall step (the user doesn't have to
> hold the price in memory while deciding to click) and closes the gap
> where second-guessing usually happens. A security badge alone doesn't
> address this; proximity does. If a badge is added, it should be
> tested for whether it changes conversion at all, not assumed to.

---

## 10. Checklists

- [ ] No fabricated urgency or scarcity anywhere in the flow
- [ ] Cancellation/downgrade findability checked against upgrade
      findability
- [ ] Price and terms consistent across every touchpoint
- [ ] Total decision count assessed across the whole flow, not per screen
- [ ] Every trust/persuasion claim states its specific mechanism

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Urgency integrity | Fabricated scarcity/urgency present | All urgency claims verifiably real |
| Recall burden | User asked to remember prior-screen info | Information re-shown at point of need |
| Trust consistency | Price/terms drift across touchpoints | Fully consistent across every touchpoint |
| Decision load | Assessed per-screen only | Assessed across the whole flow cumulatively |
| Mechanism clarity | "Builds trust" left unexplained | Every claim states its specific mechanism |

---

## 12. References

- `01-design-philosophy` — the Attention Budget model this skill's
  Decision Fatigue Budget extends.
- `11-landing-page-design` — Objection Mapping, the structural
  application of this skill's trust/objection lens.
- `39-website-case-study` — the same explain-the-mechanism discipline,
  applied there to reverse-engineering someone else's product.
- Nielsen Norman Group — recognition-over-recall as a core usability
  heuristic; see `references/nng.md`.
- Robert Cialdini, *Influence* — the standard reference distinguishing
  real social proof/urgency from manufactured versions.

---

**Product Intelligence phase complete (`41`–`44`).**
