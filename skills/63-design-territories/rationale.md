# Skill 63 — Design Territories: rationale (§1-§4; background from §5, §5.1, §5.3, §5.5, §6.1)

Background moved verbatim out of `SKILL.md`. The rules these paragraphs explain stay in `SKILL.md` under the same section numbers.

## 1. Purpose

Opening paragraph:

Ask an unconstrained system to make something "premium," "modern," or
"high-end" enough times and it converges on the same answer: dark
background, navy/black surfaces, a blue-to-purple gradient, a giant
centered hero, a glowing orb, a floating dashboard mockup, glass cards,
pill badges. Not because that combination is actually premium — because
it's the median of what "premium tech product" looks like in the
training distribution, and nothing in the pipeline ever asked whether
*this* product should look like the median.

Closing paragraph:

`01-design-philosophy` sets the emotional register (serious↔playful,
quiet↔loud, understated↔expressive, warm↔clinical) and the moments worth
craft. It does not yet answer what *visual world* expresses that
register for this specific product — and skipping straight from
register to tokens is exactly how the register gets satisfied only in
the abstract (a "serious, premium" product can validly be a warm-cream
editorial site with serif type, or a high-contrast monochrome
technical interface, or a dozen other things — and the pipeline was
picking whichever one came to mind first, unchallenged). This skill is
the missing stage: generate genuine alternatives, critique them against
the product, and select — instead of writing down a register and
walking straight into the first visual idea that satisfies it.

## 2. Philosophy

**Premium is not a palette.** State it as the litmus test this whole
skill exists to enforce: premium ≠ dark, premium ≠ gradient, premium ≠
glass, premium ≠ huge display type, premium ≠ minimalism, premium ≠
blue, premium ≠ black, premium ≠ "Apple-like." Each of these can be the
*right answer for a specific product* — none of them is the *default
answer for every product*. The burden of proof sits on the choice, not
on its absence (§5).

**Divergence before convergence.** If the "exploration" produces one
territory that gets fully developed and two throwaway strawmen, no real
choice happened. Real divergence means at least two of the territories
could plausibly ship — each is developed seriously enough that killing
it is a decision, not a formality.

**The obvious direction is a hypothesis, not a default.** It is
completely fine for the most conventional-seeming territory to win —
sometimes the audience and content genuinely call for it. What's not
fine is that direction winning *by default*, because it's the only one
that got built out. It has to survive being compared against at least
two territories that are structurally, not just chromatically,
different.

**Constraints come from the product, not from genre osmosis.**
"Fintech is navy," "developer tools are dark mode," "wellness apps are
sage green and rounded" are patterns *observed* in a genre, not laws
*derived* from what that genre's users need. Genre convention is a
candidate territory to test against this specific product — never an
inherited default.

**A light interface is never the "less premium" option.** Restraint,
craft, and typographic discipline read as premium in daylight just as
well as in a dark room. If every territory generated defaults to dark
mode, that's a signal the generation process is reaching for the
trained-in association instead of actually diverging (§6.1).

## 3. Mental Models

**Why this ordering matters:** a thesis constrains the aesthetics
(Evidence pushes toward density and tabular clarity; Provenance pushes
toward photography and texture), but aesthetics never constrain a
thesis. Generating moodboards first and retrofitting theses onto them
produces exactly the fake diversity §6.1 exists to catch, one level
deeper where the axis count can't see it.

**Burden of Proof, Not Prohibition.** The structural-defaults list in
§5 is not a list of things that may never ship. It's a list of
compositional shapes that may never ship *for free* — each one
requires a stated reason that traces to this specific product's
audience, content, or psychology before it earns a place in a
territory. "It looks premium" is not that reason (§4, Principle 6;
mirrors `product-psychology`'s requirement that every persuasion
technique trace to a named mechanism, not "this pattern usually
converts"). Expressive/material techniques (gradient, glow, glass,
dark surfaces, saturated color) sit outside this list entirely — §5.4
evaluates those on execution, not on a proof-of-entry requirement.

**Selection Is Scored, Not Vibed.** The winning territory is chosen by
running every surviving territory through Decision Tree 6.3 — a table
scored against product, audience, positioning, psychology, usability,
and narrative fit — not "which mockup do I personally like more."

## 4. Principles

1. **Generate at least 3 territories, genuinely divergent** — flipping
   3+ axes (§3) between any pair, not a single-axis palette swap
   wearing three names.
2. **Every territory gets the full treatment** (§6.2's 15 fields) — a
   one-line mood adjective ("modern and clean") is not a territory.
3. **No unconsidered structural default, and no incoherent expressive
   technique** — the structural-defaults list in §5 requires proof of
   intent, not prohibition; expressive/material techniques (§5.4)
   require coherent execution, not justification for existing.
4. **The selected territory becomes `design-dna.md` — binding**, the
   same way `product-spec.md` is binding per `CLAUDE.md` §1.2.
   Downstream work that contradicts it raises a **DESIGN DNA CONFLICT**
   (§6.4), never a silent reinterpretation.
5. **Neither lightness strategy carries a default advantage.** A light
   interface is never scored as inherently less accomplished than a
   dark one, and dark is never penalized as trying too hard. Whichever
   wins, wins on stated product reasons (§6.1's lightness-strategy
   diversity rule; §6.3's Anti-Bias Check).
6. **Every design decision traces to product + audience + positioning +
   psychology + usability + narrative.** "Because it looks premium" is
   not a sufficient reason for any individual decision, and is
   rejected the same way an unjustified visual element is rejected in
   `01-design-philosophy` §5.
7. **No two surviving territories share a thesis** (§3's Divergent
   Theses; §6.1's second check). Divergent aesthetics carrying one
   unexamined argument is fake diversity that the axis count cannot
   detect.
8. **An adjective is not a reason** (§5.1). Every visual decision pairs
   its description with a mechanism traceable to something concrete
   about this product.
9. **No evidence → no visual decision** (§5.2). Every major visual
   decision cites an input that existed *before* the decision. A reason
   written afterward to explain a choice already made is claimed
   specificity, not evidenced specificity, and a model can generate one
   for any choice on demand.
10. **Category defaults are analyzed before territories are generated**
    (§5.3), because slop is genre-dependent — a check tuned to one
    genre's stock answers waves another genre's straight through.

## 5. Rules — No Default Aesthetic

**Expressive/material techniques** — dark surfaces, gradients,
glassmorphism, glow, saturated accent color, blurred backgrounds, heavy
rounding, oversized display type. These are **not** a banned-defaults
list, and none of them requires a justifying reason merely to be
*present* — a gradient is not guilty until proven innocent. Gradients,
glow, glassmorphism, dark themes, and saturated color are valid,
neutral design tools; treating their presence alone as a defect is
exactly the over-correction this skill exists to avoid, not enforce.
What actually gets checked is execution — §5.4 below, and
`64-ai-aesthetic-detector` §4's Intentional vs. Generic Application
test, which this skill's territory selection should already anticipate.
The real problem was never "this territory has a gradient in it"; it's
"this gradient was reached for by default, with no defined role, and no
coordination with the rest of the system."

### 5.1 No Moodboard Reasoning

The structural-defaults list above bans default *elements*. This bans
the default *reason*, which is the more load-bearing half — a banned
element is easy to swap, but reasoning-by-adjective regenerates the
whole aesthetic from scratch every time it's allowed through. (§5.4
covers the equivalent reasoning failure for expressive/material
techniques, which this section's substitution test doesn't reach on
its own.)

### 5.3 Category Default Analysis — slop is genre-dependent

§5 and §5.4 together enumerate *one genre's* stock combination — giant
centered hero, floating mockup, dark/gradient/glass executed with no
defined role, the cluster AI SaaS converged on. That combination is
useful to name and it is also a liability, because an enumerated
pattern list can be routed around:

> "The detector looks for dark + glow + glass, so: beige + serif +
> oversized whitespace."

That is not a different design. It is a different genre's median. Beige,
serif, thin rules, editorial photography and vast whitespace are exactly
as stock for luxury goods as dark-and-glowing is for developer tools,
and a check tuned to the second waves the first straight through.

### 5.5 Attractor Declaration — name the design you would make with no skills loaded

§5.3 names the *category's* defaults. This names the *model's* — the
design a generation pass produces for this brief if every skill file
were hidden. The two are not the same, and the second is the one that
survived every check in this plugin: five cold-start runs of one brief
avoided every enumerated cluster, passed every hook, each self-scored
as distinctive, and produced one design
(`tests/logs/09-repetition-log-2026-09-05-regression.md`). Deleting
the worked examples that matched it did not move it, because it was
never in the examples. An enumerated list certifies whatever is not on
it; this is the check with no complement.

Item 4 of the numbered list:

4. **The detector reads it.** `64-ai-aesthetic-detector` §5 compares
   the shipped surface against this declaration, and ≥ 4/7 is a
   finding whatever the cluster scores say. `agents/genericness-
   detector.md` additionally writes its own cold attractor before
   reading yours; a declaration written to be easy to beat is itself
   a finding.

Why step 5 exists. The declaration did its job: in
`tests/logs/09-repetition-log-2026-10-26.md` the 09-05 warm-paper shape
was gone from all five runs, and every run declared an attractor and
scored itself honestly at 2–4/7. Four of the clean runs then matched
*each other* on canvas, button, display face and narrative. The
declaration compares a run against the model with no skills loaded. What
converged was the model *with* this framework loaded: the same procedure,
fed the same evidence, makes the same choices wherever the evidence is
silent. A run can only see its own context, so it cannot observe that.
The ledger gives it the other runs.

Why only open matches count. The narrative repeated 5/5, and that repeat
was correct: every run sourced the same Korean prepaid-line rule, and the
product is that sequence. Counting it would push the next run off a true
answer, which is §8.3's variance injection. The canvas, button and type
repeated 4/5 with no evidence behind them; one run wrote that its light
canvas "has no product evidence behind it". The forced/open tag is what
separates the two cases, and the detector re-checks it rather than
trusting it.

Why evidence comes before the tie-break. Thin product documents leave
surface dimensions open, and open dimensions are where defaults land,
whether the model's or the framework's. The durable fix is more product
evidence, so each open dimension names what would decide it and that
becomes a question for the user. The tie-break exists for runs that
cannot ask. It removes a known bias and adds none: it chooses among
territories that were already generated and scored, and it never
invents a value.

### 6.1 "Are these territories genuinely different, or fake diversity?"

This rule is deliberately **symmetric and is not a quota.** It does not
require that a light territory exist before a dark one may be selected;
such a rule would mandate a visual outcome and privilege light, which
is the same error as the dark-is-premium bias, merely inverted, and it
contradicts §6.3's Anti-Bias Check. What is required is that
convergence — in either direction — be *noticed and justified* rather
than absorbed silently. Three light territories are exactly as
suspicious as three dark ones.
