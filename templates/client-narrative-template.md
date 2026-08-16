# Client Narrative Template

**Optional.** Use this only for engagements with a paying external
client who needs to understand and sign off on strategy before build —
not for internal products, side projects, or work where the "client"
is just future-you. Fill it out once `business-context-template.md`
and `product-spec-template.md` exist, and again once `experience-
model.md` and `design-dna.md` exist (§3 below), per `CLAUDE.md` §1.2's
Product Intelligence chain and §1.4's territory sequence.

**What this is not.** This document does not decide anything. Every
fact in it is recapped from a document that already decided it —
`business-context.md`, `product-spec.md`, `experience-model.md`,
`design-dna.md`, `success-metrics.md`. If something here and the
source document it recaps disagree, the source document is correct and
this one is stale, never the reverse — the same single-source-of-truth
rule `product-spec-template.md` §5 already applies to design/
engineering conflicts, extended to this document specifically so a
client narrative can never quietly become the thing decisions get
checked against instead of the actual contract.

**Why it exists anyway.** `business-context.md` and `design-dna.md`
are written for the skills and agents that consult them next — dense,
structural, full of internal references. A client evaluating whether
strategy work justifies its cost needs the same decisions in a form a
stranger can read once and repeat back, the same bar `41-product-
strategist` §3 sets for positioning itself. Translating already-made
decisions into that form is this document's entire job.

---

## 1. The problem and the opportunity

Recap from `business-context.md` §1 (goals) and `41-product-
strategist`'s positioning statement — in plain language, not jargon.

**What isn't working today, or what gap exists:**

**Positioning (one sentence):**

## 2. What we found

Recap from `42-ux-researcher` (real pain points, JTBD) and `47-
content-research` if it ran. Name the specific evidence, not a general
claim — "3 of 5 interviewed users abandoned onboarding at the
integration step" beats "onboarding is confusing."

| Finding | Source | Why it matters for this build |
|---|---|---|
| | | |

## 3. The strategic bet

Recap from `experience-model.md` (the chosen journey, category
experience model, hero shape) and `design-dna.md` (the selected
territory and why it won against the alternatives that were also
built, per `63-design-territories` §1.4). State the bet as a sentence
a stranger could repeat back — not "we made it look premium," but what
specifically changes about how a visitor experiences the product and
why that's the right bet for this audience.

**Territory selected, and why it won:**

**What a visitor will experience differently:**

## 4. What this is expected to do for the business

Recap `business-context.md`'s Economic Mechanism section verbatim —
this is the same chain, restated in narrative prose for a reader who
wasn't in the room when it was derived: [design decision] → [behavior
that changes] → [what that's worth]. If the source document states
"a number isn't knowable yet," say that here too — an invented number
is worse than an honest absence of one, for exactly the reason
`business-context.md`'s Economic Mechanism section names.

## 5. What we're measuring, and when we'll know

Recap from `success-metrics.md` / `business-context.md` §1 — the
primary metric, stated specifically and measurably, plus the date or
milestone at which it becomes checkable. Secondary metrics only if
they have a stated reason for being secondary (not a longer list for
its own sake).

| Metric | Primary/secondary | Checkable by |
|---|---|---|
| | | |

## 6. What happens after launch

Recap whatever handoff, iteration, or measurement plan is already
decided elsewhere in the project — this section never invents a new
process. If no such plan exists yet, say so as an open question
(matching `product-spec-template.md` §4's Decided/Open split) rather
than filling the gap with something that sounds complete.

**Decided:**
-

**Open questions:**
-

---

**Once filled out**, treat this the way `product-spec-template.md`
treats its own frozen sections: update it only by re-recapping from
the source document it summarizes, never by editing it directly ahead
of that source. A stale narrative is a signal that a source document
changed and this one wasn't refreshed — not a second thing to reconcile
against the source.
