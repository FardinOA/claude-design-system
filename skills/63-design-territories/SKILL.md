---
name: design-territories
description: Mandatory stage between experience-strategist and art-director/design-tokens, whenever a product's visual direction hasn't been chosen yet. Generates at least 3 genuinely different visual territories (diverging on light/dark, warm/cool, editorial/technical, dense/spacious, geometric/organic, and more — not just hue), critiques each against the product AND against the journey experience-strategist defined, selects one with stated reasons, and produces the binding Design DNA contract every downstream skill must build from. Trigger before any token, layout, or component decision on a new product, landing page, marketing site, or dashboard — even when the request just says "make this look premium." This is the stage that stops "premium" from silently meaning "dark navy with a blue gradient" on every project.
---

# Skill 63 — Design Territories

**Role modeled:** Design Director running a divergent concepting phase —
the way an agency produces three real concept boards before a client
picks one, not the way a single designer free-associates to their
first idea and polishes it.

**Consulted:** immediately after `65-experience-strategist` has
produced `experience-model.md` (journey, category experience model,
section-job map — itself built on `01-design-philosophy`'s emotional
register and psychology), before `45-art-director` or
`02-design-tokens` touch anything — this is the gap in the pipeline
where the generic aesthetic used to enter by default.

**Depends on:** `01-design-philosophy` (register, ranked moments,
principles), `65-experience-strategist` (`experience-model.md` — the
journey and narrative every territory must be capable of carrying;
see §7's note on this), `business-context.md` / `product-spec.md` if
they exist (`templates/business-context-template.md`,
`templates/product-spec-template.md`), `44-product-psychology` if a
conversion flow is involved (the anxiety/mechanism this skill's
territories must each be able to resolve).

**Feeds into:** `45-art-director` (imagery/material operationalization
of the selected territory — not a second, competing mood-board
process), `02-design-tokens` (the closed token set is *derived from*
the winning territory, not invented independently),
`64-ai-aesthetic-detector` (checks the selected territory, and later
the shipped build, against this record), every other Design/Motion
skill downstream (`03-layout-system` through `23-microinteractions` all
inherit the Design DNA this skill produces).

---

## 1. Purpose

Ask an unconstrained system to make something "premium," "modern," or
"high-end" enough times and it converges on the same answer: dark
background, navy/black surfaces, a blue-to-purple gradient, a giant
centered hero, a glowing orb, a floating dashboard mockup, glass cards,
pill badges. Not because that combination is actually premium — because
it's the median of what "premium tech product" looks like in the
training distribution, and nothing in the pipeline ever asked whether
*this* product should look like the median.

**Premium is not a design style. It is a perception outcome.** The
question this skill exists to force is not "what does premium look
like" — it's "what would make *this* audience, evaluating *this*
product, in *this* context, perceive it as premium, trustworthy,
serious, delightful, or whatever the register actually calls for." The
answer changes per product. A children's literacy app, a surgical
device dashboard, a bespoke furniture maker, and a developer-tools CLI
can all be premium — and should not converge on the same palette,
composition, or material language to get there.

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

---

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

---

## 3. Mental Models

**The Territory, Not the Palette.** A territory is a full stance across
many independent dimensions — not a hue swap. At minimum, state where
it sits on each of these axes, and *why*:

```
Light vs. Dark              Warm vs. Cool
Editorial vs. Technical     Dense vs. Spacious
Geometric vs. Organic       Photographic vs. Interface-led
Human vs. Technological     Architectural vs. Expressive
Tactile vs. Digital         Monochrome vs. Chromatic
```

This list is a starting vocabulary, not a closed set — a territory is
free to introduce an axis specific to the product (e.g. "handmade vs.
manufactured" for a craft goods brand, "clinical vs. bedside" for a
health product) when one of the ten doesn't capture what actually
distinguishes it.

**Axis Independence Is What Makes Diversity Real.** Two territories
that differ only on "warm vs. cool" (dark blue vs. dark purple) are one
territory with a hue slider, not two territories. Genuine divergence
means at least 3 axes flip between any pair of surviving territories —
this is the concrete, checkable version of Non-Negotiable Rule #2's
"substantially different" requirement (Decision Tree 6.1).

**Divergent Theses, Not Divergent Moodboards.** Axis independence is
necessary but *not sufficient*, and this is the failure mode that
survives every other check in this skill. All ten axes above are
aesthetic. Three territories can flip light/dark, warm/cool, and
geometric/organic — clearing the ≥3-axis bar cleanly — and still be
three moodboards for the same unexamined argument, because nothing so
far has asked what each territory is *claiming about the product*.

Every territory's `thesis` field must therefore state a different
**argument the design makes on the product's behalf**, derived from
`01-design-philosophy` §3's Product Argument. Not a mood. A claim:

| Territory | Thesis (the argument) | Wins if the product's edge is |
|---|---|---|
| Evidence | Composition is information-led and dense; the design's job is to let a skeptic verify | proof, data, track record |
| Instrument | The product's own interface *is* the visual language; the design gets out of its way and shows it working | behavior, capability |
| Editorial | Content and narrative lead; typography and rhythm carry authority | knowledge, judgment, taste |
| Provenance | Material, process, and origin are shown; texture and photography do the arguing | craft, sourcing, making |

These four are illustrative, not a menu to pick from — a product whose
edge is *relief* or *access* deserves a thesis named for that. What is
required is that no two surviving territories share a thesis. Two
territories arguing "this product wins on proof," one dark and one
light, are one territory rendered twice.

**Why this ordering matters:** a thesis constrains the aesthetics
(Evidence pushes toward density and tabular clarity; Provenance pushes
toward photography and texture), but aesthetics never constrain a
thesis. Generating moodboards first and retrofitting theses onto them
produces exactly the fake diversity §6.1 exists to catch, one level
deeper where the axis count can't see it.

**The Swapped-Product Test.** Extend `design-philosophy`'s swapped-logo
test one level up: would this territory's central idea make just as
much sense for a *different* product that happens to share the same
register bucket ("enterprise SaaS," "consumer fintech," "developer
tool")? If yes, the territory has found the register's stock answer,
not this product's specific answer — it needs another pass before it's
a real option, not just a placeholder waiting to win by elimination.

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

---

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

---

## 5. Rules — No Default Aesthetic

This section checks two genuinely different things, and treating them
as one list is itself a failure mode this skill used to have. Keep them
separate:

**Structural/compositional defaults** — the shape of the page, not its
material. None of the following may enter a territory, or survive into
`design-dna.md`, without a stated reason that connects to *this*
product's audience, content, psychology, or usability — genre
convention or "it looks premium" alone does not clear the bar. This
mirrors how `landing-page-design` already treats the eyebrow pill
("defaults to off, not depends on register") — extended here to
composition, before a single component exists:

- A floating dashboard/product mockup as the assumed hero visual
- Giant centered hero composition as the assumed layout
- Pill-shaped badges as the assumed label/eyebrow treatment
- Fade-up-on-scroll as the assumed (or only) motion vocabulary
- A generic 3-card feature grid as the assumed content composition
- A generic testimonial-carousel/logo-strip pairing as assumed proof

Each is a legitimate choice **when the product earns it** — the rule is
the burden of proof, run through Decision Tree 6.2, not a blacklist.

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

These words carry no design information on their own and may never
stand as the justification for a decision:

```
premium        sophisticated   elegant       modern
sleek          luxurious       high-end      polished
clean          refined         striking      stunning
futuristic     cutting-edge    immersive     cinematic
beautiful      impressive      professional  award-worthy
```

They are not banned from the vocabulary — they are banned from the
*because* position. Each must be followed by a mechanism that traces
to something concrete and checkable about this product: its actual
behavior, its real content structure, its audience's documented
context, brand history, a physical metaphor the product genuinely
involves, an industry convention being deliberately broken, an
existing brand asset, a real data shape, or a specific competitive
distinction.

The test is substitution: **if the sentence would still be true after
swapping in a different product in the same category, it is a
moodboard sentence, not a reason.**

> ❌ "Warm ivory creates a sophisticated editorial feel."
>
> True of any editorial product. Says nothing. Rejected.

> ✅ "The primary surface is warm ivory rather than white because this
> is a research workspace used for hour-long reading sessions, and the
> paper association pulls it away from the dashboard category its
> users are actively trying to escape."
>
> Traces to product behavior (long reading sessions), audience context
> (escaping dashboards), and a physical metaphor (paper). Swapping in
> a different product breaks the sentence. Accepted.

Note the second example still contains no banned adjective at all —
that is typical. Reasoning that starts from the product rarely needs
the words in the first place; reaching for them is usually the signal
that the product wasn't consulted.

This rule is enforced mechanically by `validators/specificity-scan.sh`
against `design-dna.md`, per `CLAUDE.md` §6 — it is not left to
whether a generation pass remembers to be rigorous.

### 5.2 Evidence Binding — claimed vs. evidenced specificity

§5.1 stops reasoning-by-adjective. It does not stop the harder failure,
and this section exists because that failure is the one that survives
every other check in this plugin:

> "The asymmetric layout reflects the product's non-linear workflow."

Nothing in §5.1 catches this. It names a mechanism, it references
product behavior, it reads as thoroughly product-specific — and it is
worthless if the product has no non-linear workflow. A language model
can generate a convincing product-specific reason for *any* visual
decision, after the fact, on demand. Requiring "a product-specific
reason" therefore constrains the prose, not the design.

The distinction that matters:

| | |
|---|---|
| **Claimed specificity** | "This is asymmetric because the product has a non-linear workflow." Unfalsifiable. Written after the decision. |
| **Evidenced specificity** | "The product lets users branch from any research node into a new investigation (`experience-model.md` §2, journey step 4), so the primary navigation deliberately avoids a linear sequence." Points at something a reader can go check. |

**The rule: every major visual decision cites an input that existed
*before* the visual decision was made.** "Before" is the whole
mechanism. Prose can be generated to fit any choice; a citation into a
document already on disk either resolves or it doesn't. This is the
first constraint in this skill that cannot be satisfied by writing
better text — only by the product actually having the property claimed,
recorded somewhere the user could contest it.

Valid sources are prior artifacts and real-world inputs:
`business-context.md`, `product-spec.md`, `experience-model.md`, user
research, an existing brand asset, a real data shape, a documented
product behavior.

**Circular citations are rejected**: `design-dna.md` itself,
`design-territories.md`, `design-direction.md`, "the register," "the
brand," "best practice." Each is produced at or after the moment of the
visual decision, so citing one proves nothing about whether the reason
predated the choice. `validators/specificity-scan.sh` checks for these
by name.

**A resolving citation into a fact this session wrote is circular at
one remove.** `business-context.md` existed before the decision; the
audience claim in its §2 may not have — a run handed a three-sentence
brief fills that document with specific, plausible, invented prose, and
then cites it. The upstream artifacts therefore carry provenance tags
(`templates/business-context-template.md` §0): a row may cite only a
`[supplied]` or `[source: …]` fact. An `[assumed]` fact is a hypothesis
in that document's Assumptions Register; it may shape a question to the
user, never a visual decision. `specificity-scan.sh` rejects a citation
into an `[assumed]` or untagged section, and `provenance-scan.sh`
reports the untagged claims when the upstream file is written.

Recorded in the Evidence Binding table of
`templates/design-dna-template.md`, filled out *before* the philosophy
sections rather than back-filled to explain them. **No evidence → no
visual decision.** A decision with no prior evidence is a finding: find
the evidence, add it to the upstream artifact where the user can see
and contest it, or drop the decision.

### 5.3 Category Default Analysis — slop is genre-dependent

Run this **before** generating territories (§6.1), not as a review
afterward.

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

So, before territories exist:

1. **Name the product's actual category** — the honest one, not the
   flattering one.
2. **List the 5 most common visual strategies currently used in it.**
   For AI SaaS: giant hero, product screenshot, logo wall, feature
   cards, dark gradient, glowing orb. For luxury goods: serif display
   type, oversized whitespace, editorial photography, cream/beige, thin
   rules, asymmetric grid. For developer tools: near-black terminal,
   monospace, code blocks, blue/purple accent, grid, technical diagram.
3. **Check every generated territory against that list.** A territory
   that merely recombines its category's five defaults has found the
   genre's median, not this product's answer — this is the
   Swapped-Product Test (§3) applied to the category rather than to a
   single competitor.

Using a category default is permitted; arriving at one by default is
not. Each one used needs a row in the Evidence Binding table, on the
same terms as any other decision.

- Never let two territories in the same set differ on fewer than 3 of
  §3's axes — that's a palette swap, not a territory (Decision Tree 6.1).
- Never advance a territory to selection (§6.3) without the full
  15-field treatment (§6.2) filled out — a mood board is not a
  territory.
- Never select a territory before at least one other has been
  developed far enough to plausibly ship — a strawman that was never a
  real option isn't real divergence.
- Never let a territory pass the Swapped-Product Test's failure
  condition (§3) into the final selection without another pass.
- Never assume "dark mode" is free of the lightness-convergence check —
  if every surviving territory reads dark (or every one reads light),
  that convergence needs a stated reason, in either direction (the
  Anti-Bias Check in §6.3). This is a check on the *set*, not a tax on
  using dark mode in any one territory — see §5.4.
- Never finalize `design-dna.md` without every section of
  `templates/design-dna-template.md` filled with reasoning, not
  adjectives.
- Never let downstream work (art-director, design-tokens, component
  design, motion) silently redefine a decision `design-dna.md` already
  made — that's a DESIGN DNA CONFLICT (§6.4), resolved by the user, not
  by whichever skill hit it first.

### 5.4 Expressive/Material Execution Check

This is where expressive/material techniques (dark surfaces, gradients,
glow, glassmorphism, saturated color, blur, heavy rounding, oversized
type) actually get evaluated — not by whether they appear, but by
whether they're executed as part of a coherent system. Run this per
technique, per territory:

**Intentional expressive technique** — earns its place:
- Has a defined visual role (draws focus, signals depth, marks a state,
  sets atmosphere) — not "it's in the territory."
- Applied consistently — the same gradient logic, the same glow
  treatment, the same surface material recur on purpose, not
  reinvented per component.
- Intensity is controlled — opacity, blur radius, saturation, and scale
  are deliberate values, not whatever the first attempt produced.
- Color relationships are considered — hue/saturation/lightness chosen
  in relation to the rest of the palette, not an arbitrary stock or
  hex value dropped in (`05-color-system` §3's Color Strategy).
- Serves the composition — strengthens hierarchy, focal direction, or
  depth rather than sitting on top of it decoratively.

**Generic application** — the actual finding:
- Present because it's the default the generation reached for, with no
  stated role.
- No relationship to this product's register, content, or brand.
- Multiple unrelated effects compete for attention in the same view
  (a glow, a grid, and a gradient all animating with no shared logic —
  `45-art-director` §5's never-stack-ambient-elements rule is the
  concrete version of this for backgrounds specifically).
- Removing it would not change the design's underlying logic — it was
  layered on top, not built into the system.
- It substitutes for hierarchy or composition instead of supporting an
  already-sound one — e.g. a glow used to fake a focal point a layout
  should have created through scale and placement instead.

Only the second case is a finding, and even then the fix is almost
never "remove the technique" — it's usually "give it the role,
consistency, and relationships it's currently missing." A territory is
free to be genuinely atmospheric, dark, saturated, or heavily gradient-
driven when that's the coherent system this product calls for; the
15-field treatment (§6.2, fields 5 and 8) is where that system gets
written down, and `05-color-system` §3 and §7 are where a gradient or
glow gets specified with the same rigor as any other design decision
(purpose, placement, color stops, intensity, scale, interaction with
surfaces and typography, responsive behavior) rather than left as a
vibe.

---

### 5.5 Attractor Declaration — name the design you would make with no skills loaded

Run this **before** generating territories, immediately after §5.3.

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

Write it in seven lines, honestly, before any territory exists:

```text
## Attractor Declaration

canvas:          lightness / temperature / chroma band
accent:          hue band and the job it would be given
type category:   serif / grotesk / geometric / mono-scoped …
hero shape:      composition — what sits where
dominant motif:  the metaphor or artifact the page would lean on
section rhythm:  how sections would be ordered and shaped
effects:         gradient / glow / glass / texture / rules / none
```

Record it in `design-territories.md` §0.1 and carry it into
`design-dna.md`. Then:

1. **It competes.** The attractor is a candidate, not a banned answer —
   `CLAUDE.md` §8.3: do not reject a direction for resembling it if
   this product's evidence genuinely points there. Develop it as a
   territory if it is plausible, so that it loses or wins on the §6.3
   table rather than by omission.
2. **A match is counted, not felt.** When a territory is selected,
   state its match against the declaration, dimension by dimension:
   `Match count: N/7`.
3. **≥ 4/7 raises the evidence bar.** For every matching dimension the
   Evidence Binding row must show evidence that *rules out* the
   plausible alternatives (`CLAUDE.md` §8.2, question 3) — not
   evidence that merely permits this one. A constraint that admits
   several executions, met by the attractor's execution, is the
   attractor operating inside the space the evidence left open.
4. **The detector reads it.** `64-ai-aesthetic-detector` §5 compares
   the shipped surface against this declaration, and ≥ 4/7 is a
   finding whatever the cluster scores say. `agents/genericness-
   detector.md` additionally writes its own cold attractor before
   reading yours; a declaration written to be easy to beat is itself
   a finding.

`validators/specificity-scan.sh` fails a `design-dna.md` with no
Attractor Declaration, no stated match count, or a count ≥ 4 with no
rule-out statement.

---

## 6. Decision Trees

### 6.1 "Are these territories genuinely different, or fake diversity?"

Run this pairwise across every pair of candidate territories before
spending further effort on any of them.

```
For each pair of territories, count how many of §3's axes have a
different stance (light/dark, warm/cool, editorial/technical,
dense/spacious, geometric/organic, photographic/interface-led,
human/technological, architectural/expressive, tactile/digital,
monochrome/chromatic, plus any product-specific axis introduced).

Axes differing ≥ 3
├─ Yes → Necessary bar cleared. Continue to the thesis check below —
│        do NOT stop here.
└─ No, 0-2 axes differ →
   FAKE DIVERSITY. This is one territory with a color/type slider.
   Example of exactly this failure:
     Direction A: dark blue
     Direction B: dark purple
     Direction C: dark black
   All three share: dark, cool, technological, digital, geometric,
   interface-led — only "warm vs. cool" hue moved. Discard two of the
   three, generate a genuinely different replacement (e.g. flip
   light/dark AND editorial/technical AND photographic/interface-led
   simultaneously), and re-run this check.
```

**Then, the check the axis count cannot make** (§3's Divergent Theses):

```
Do any two surviving territories share a THESIS — the same argument
about what the product wins on?

├─ No, every thesis is a different argument → Genuinely distinct
│  territories. Proceed to scoring (6.3).
└─ Yes →
   DEEPER FAKE DIVERSITY — the kind that clears the axis count.
   Example of exactly this failure:
     Territory A: dark, technical, dense    → "wins on proof"
     Territory B: light, editorial, spacious → "wins on proof"
     Territory C: warm, organic, photographic → "wins on proof"
   Nine axes moved. All three make the same argument, so all three
   are the same territory wearing different clothes, and whichever
   wins will produce a design interchangeable with the other two.
   Keep the strongest one, and generate replacements arguing something
   genuinely different about the product (§3's table for the shape of
   a real alternative).
```

**Lightness-strategy diversity.** If two or more surviving territories
share the same lightness strategy (all dark, or all light), that set
requires an explicit stated reason before selection proceeds — the
convergence is evidence of a reach for a default until shown otherwise.

This rule is deliberately **symmetric and is not a quota.** It does not
require that a light territory exist before a dark one may be selected;
such a rule would mandate a visual outcome and privilege light, which
is the same error as the dark-is-premium bias, merely inverted, and it
contradicts §6.3's Anti-Bias Check. What is required is that
convergence — in either direction — be *noticed and justified* rather
than absorbed silently. Three light territories are exactly as
suspicious as three dark ones.

### 6.2 The 15-Field Territory Template

Every territory that survives 6.1 gets all 15 fields filled — this is
the difference between a mood board and a territory a product can
actually be scored against (§6.3). See
`templates/design-territories-template.md` for the fillable version;
the fields, and what each is actually asking:

| # | Field | What it actually answers |
|---|---|---|
| 1 | Name | A short, memorable handle for this territory — not a color name. |
| 2 | Design thesis | One paragraph: the central visual idea this territory is built around. |
| 3 | Emotional goal | What should the visitor *feel*, in `design-philosophy` §3 register terms? |
| 4 | Brand relationship | How does this territory relate to any existing brand assets — extends, reframes, or replaces them, and why? |
| 5 | Color philosophy | *Why* this color strategy — not a hex list. What does restraint, saturation, or contrast communicate here? |
| 6 | Typography philosophy | *Why* type behaves this way — pairing logic, scale logic, voice. |
| 7 | Composition philosophy | How layouts behave: centered vs. asymmetric, grid discipline, rhythm. |
| 8 | Surface/material language | What visual materials belong here — flat, layered, tactile, glass, paper, metal, none. |
| 9 | Image/art direction | Photography, illustration, abstract, product-led, or none — and the Imagery Decision Stack implications (`45-art-director` §3) this territory sets up. |
| 10 | Motion philosophy | What motion is *for* in this territory — not yet timing values, the register of movement (calm/settled vs. energetic/springy). |
| 11 | Interaction philosophy | How the interface responds to touch/cursor — reserved, tactile, playful, precise. |
| 12 | Strengths | What this territory does better than the alternatives, concretely. |
| 13 | Risks | Where this territory could fail — genericness risk, execution risk, audience mismatch risk. |
| 14 | Why it fits the product | Traced to product + audience + positioning + psychology + usability + narrative (§4, Principle 6). |
| 15 | Why it does NOT fit the product | State the honest counter-case — every territory has one; naming it is what makes the eventual selection defensible. |

### 6.3 "Which territory wins?"

Score every surviving territory (post-6.1) against the product. Do not
average — identify which criterion actually matters most for *this*
product (usually traceable to `product-psychology`'s named anxiety/
mechanism, or `business-context.md`'s stated goal) and weight toward
it explicitly, stating the weighting as a reason.

| Criterion | Territory A | Territory B | Territory C |
|---|---|---|---|
| Fits audience's actual expectations/context | | | |
| Communicates positioning (vs. closest competitor) | | | |
| Resolves the primary anxiety (`product-psychology`) | | | |
| Usability — does it serve or compete with hierarchy | | | |
| Narrative capacity — can it carry the content honestly | | | |
| Distinctiveness — passes Swapped-Product Test (§3) | | | |
| Execution risk — buildable at the required quality/budget | | | |

**Anti-Bias Check** (mandatory, run once against whichever territory
is winning before finalizing): if the winning territory is dark, ask
explicitly whether a light territory in the set was scored down for
"feeling less premium" rather than on the criteria above — if so,
re-score honestly. The same check runs in reverse if the winner is
light and a dark territory was dismissed as "trying too hard." Neither
direction gets a scoring advantage that isn't backed by a row above.

The winner is documented in `design-direction.md` — a short, decisive
memo: which territory won, the criterion that mattered most, and the
one or two sentences that would explain the choice to a new team
member. This is not a fourth territory description; it's the
selection's rationale, kept separate from `design-territories.md` so
the exploration record and the decision record don't blur together.

### 6.4 "Does a downstream discovery contradict the Design DNA?"

```
Does `art-director`, `design-tokens`, `component-design`, or any later
skill discover that what it's building contradicts design-dna.md — a
material/imagery direction that doesn't fit the actual content, a
motion register the DNA didn't anticipate, a constraint that makes a
requested feature impossible as specified?
├─ Yes → Do not silently pick a side. Raise:
│   "DESIGN DNA CONFLICT — design-dna.md §[section] says X. [The
│   specific thing encountered] requires Y. These conflict because
│   [reason]. Which should win?"
│   The user resolves it. Append the resolution to design-dna.md's
│   Amendment Log (add one if the document doesn't have one yet,
│   mirroring product-spec-template.md §6) — never overwrite the
│   original section silently.
└─ No → Proceed; design-dna.md governs.
```

---

## 7. Best Practices

- Do the axis-stance pass (§3) for every territory *before* writing
  full prose for any of them — deciding all ten stances first prevents
  a territory from drifting back toward the default mid-write.
- Write the honest "why it does NOT fit" field (§6.2, field 15) before
  the "why it fits" field — it's easier to be honest about the
  weaknesses first, before getting attached to a direction.
- Before locking in a territory's expressive/material choices, briefly
  test at least one alternative within the same territory — a different
  tonal relationship, a different accent concentration, a lighter
  field instead of dark, a gradient-based atmosphere instead of flat
  color, a more image-led composition — and state why the original
  choice still wins. This is exploration, not a requirement to change
  the answer: a dark canvas with a concentrated gold accent can survive
  this test and still be exactly right — the point is that it was
  actually tested against an alternative, not that the model's first
  obvious solution was accepted uninspected.
- When stuck generating a genuinely different third territory, pick
  two axes the first two territories agree on and deliberately flip
  both — that guarantees at least one structurally different option
  exists to score against.
- Pull 1-2 territory-relevant candidates from `patterns/` and
  `references/inspiration/` per `design-philosophy`'s Design Precedent
  Review, but keep territories as *original combinations of principles*,
  not reskins of a single reference — see `design-philosophy` §3's
  Originality Through Transformation.
- Keep `design-territories.md` even after selection — the rejected
  territories are the evidence `64-ai-aesthetic-detector` uses later to
  check that the shipped result didn't quietly regress into the
  generic option that lost fairly.
- Re-run the Anti-Bias Check (§6.3) out loud, not silently — state the
  answer explicitly in the selection memo, even when the answer is
  "no bias found."

---

## 8. Anti-patterns

- **Fake diversity.** Three territories that are the same dark
  interface wearing a different accent hue — see Decision Tree 6.1's
  worked failure example.
- **The strawman territory.** Two throwaway one-paragraph options next
  to one fully-developed favorite — no real choice happened, only a
  formality.
- **Adjective-only territories.** "Modern," "clean," "bold" standing in
  for the 15-field treatment (§6.2) — not enough to score, not enough
  to build from.
- **Winning by elimination instead of merit.** Selecting a territory
  because the other two were obviously bad, rather than because it
  scored highest on the criteria that matter for this product (§6.3).
- **Genre inheritance disguised as reasoning.** "Fintech products use
  navy" stated as if it were a product-specific reason — it's an
  observation about a genre, not evidence about this audience.
- **Silent default advantage for dark mode** — or, just as much a
  failure, automatic penalty for it. Both directions must clear the
  Anti-Bias Check (§6.3) on stated criteria.
- **Skipping straight to `design-dna.md`** without `design-territories.md`
  existing first — the DNA without the rejected alternatives on record
  reads as confident but is actually unverifiable; nobody downstream
  can tell whether real divergence happened.
- **Treating the structural-defaults list (§5) as permission** to reach
  for those elements once one reason is stated, rather than as a
  genuine burden of proof scored per Decision Tree 6.2's spirit — a
  token one-line justification ("this feels techy") is not a
  product-specific reason.
- **Flagging a gradient, glow, glass surface, dark theme, or saturated
  color for merely being present.** This is the inverse failure — §5.4
  exists specifically so an expressive technique is judged on defined
  role, consistency, controlled intensity, and coherent color
  relationships, never on whether it appears in the territory at all.

---

## 9. Examples

**Weak (fake diversity, would fail 6.1):**
> Territory A: "Nightfall" — deep navy background, blue gradient
> accents, glassmorphic cards.
> Territory B: "Aurora" — deep charcoal background, purple gradient
> accents, glassmorphic cards.
> Territory C: "Eclipse" — near-black background, teal gradient
> accents, glassmorphic cards.

Every axis but hue is identical across all three. This is one
territory, not three — it fails Decision Tree 6.1 before it ever
reaches selection.

**Strong (genuine divergence — the shape, not the directions):**

A strong set is deliberately not shown here as three finished
territories. The previous version of this example was measured being
selected in 5/5 cold-start runs on an unrelated product, quarantine
label and all (`tests/logs/09-repetition-log-2026-09-05-regression.md`);
per `CLAUDE.md` §8.1 a concrete demonstration becomes the candidate
pool, and a label does not stop that. What a strong set has is
describable without naming a single canvas, accent, typeface, or motif:

- **Three different theses** (§3) — three different claims about what
  this product wins on, each traceable to `01-design-philosophy` §3's
  Product Argument. Not three moods for one claim.
- **≥ 3 axes flipped per pair** (§6.1), where the flips *follow from*
  the theses rather than the other way round. A thesis about proof
  pushes toward density and tabular clarity; one about making pushes
  toward texture and photography; one about behavior pushes toward
  the product's own interface as the visual language. The aesthetics
  are consequences.
- **A named risk per territory**, including the one the Anti-Bias
  Check (§6.3) exists for: which territory would be picked on
  instinct, and whether its product reason still holds with the
  instinct subtracted.
- **The Attractor Declaration (§5.5) developed honestly as one of the
  candidates** when it is plausible, so that if it wins it wins against
  real alternatives on evidence that discriminates — and if it loses,
  the record shows what beat it.
- **No winner.** Selection is §6.3's job, against a real audience.

Wanting a worked instance to copy from is the signal this example was
rewritten to remove. Generate from the product in front of you.

---

## 10. Checklists

**Before generating territories:**
- [ ] `design-philosophy`'s register (§3) and ranked moments are
      written down and available
- [ ] `product-psychology`'s named anxiety/mechanism is available, if
      this is a conversion-relevant surface
- [ ] `business-context.md` / `product-spec.md` read, if they exist —
      and their facts carry provenance tags; an `[assumed]` fact is
      noted as unusable for Evidence Binding (§5.2)
- [ ] Category Default Analysis (§5.3) written
- [ ] Attractor Declaration (§5.5) written, seven lines, before any
      territory exists — recorded in `design-territories.md` §0.1

**Before selecting a territory:**
- [ ] At least 3 territories generated, each with all 15 fields (§6.2)
- [ ] Every pair checked against Decision Tree 6.1 — genuine divergence
      confirmed, not fake diversity
- [ ] Every structural default (§5) present in any territory has a
      stated, product-specific reason
- [ ] Every expressive/material technique (§5.4) present has a defined
      role and controlled execution — not flagged merely for being
      present
- [ ] Scoring table (§6.3) completed against product/audience/
      positioning/psychology/usability/narrative
- [ ] Anti-Bias Check run explicitly, in either direction
- [ ] Selected territory scored against the Attractor Declaration:
      `Match count: N/7` stated; at ≥ 4, rule-out evidence per matching
      dimension (§5.5)
- [ ] `design-territories.md` written (all territories, kept even
      after selection) and `design-direction.md` written (the
      selection + rationale)

**Before handing off to `art-director`/`design-tokens`:**
- [ ] `design-dna.md` completed using
      `templates/design-dna-template.md`, every section reasoned, not
      adjective-only
- [ ] Anti-patterns (§8) rechecked against the finished document

---

## 11. Self-Review Rubric

Score each 1–5. Anything below 4 needs another pass before handoff to
`45-art-director` / `02-design-tokens`.

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Divergence | Territories differ only in hue/accent | Territories diverge on 3+ structural axes each pair |
| Completeness | Territories are mood adjectives | Full 15-field treatment per territory |
| Justification | "Looks premium" as the stated reason | Every decision traces to product/audience/positioning/psychology/usability/narrative |
| Anti-default discipline | Structural defaults present with no stated reason, OR expressive techniques flagged merely for being present | Structural defaults earn their place with a product-specific reason; expressive techniques earn theirs through coherent execution (§5.4) |
| Selection rigor | Winner picked by elimination or instinct | Winner scored against explicit criteria, weighted to what matters for this product |
| Bias check | Dark/light scored on genre instinct | Anti-Bias Check run and stated explicitly, either direction |
| Bindingness | DNA treated as a suggestion, quietly overridden downstream | DNA treated as binding; contradictions raise DESIGN DNA CONFLICT (§6.4) |
| Attractor discipline | No declaration, or the selected territory matches it on 4+/7 with evidence that merely permits it | Declaration written before territories; match counted; at ≥ 4/7 every matching dimension cites evidence that rules the alternatives out (§5.5) |
| Evidence provenance | Evidence Binding cites facts this session wrote into the upstream documents | Every cited fact is `[supplied]` or `[source: …]`; `[assumed]` facts stay in the Assumptions Register (§5.2) |

---

## 12. References

- `01-design-philosophy` — the register and moments this skill's
  territories are built to express.
- `65-experience-strategist` — produces `experience-model.md`: the
  journey, category experience model, and section-job map every
  territory generated here must be capable of carrying. This skill's
  Narrative capacity scoring row (§6.3) is checked directly against
  that document, not against the product in the abstract.
- `44-product-psychology` — the named anxiety/mechanism a territory's
  narrative capacity (§6.3) is scored against.
- `45-art-director` — takes the winning territory's Image/Art
  Direction field (§6.2, field 9) and operationalizes it into the full
  Imagery Decision Stack and Background Decision Stack; does not
  re-run a competing mood-board process once `design-dna.md` exists.
- `02-design-tokens` — derives the closed token set from `design-dna.md`
  rather than inventing it independently; see that skill's updated §2.
- `64-ai-aesthetic-detector` — checks the selected territory (before
  build) and the shipped result (after build) against
  `design-territories.md`'s record of what was rejected and why; its §4
  Intentional vs. Generic Application test is the shipped-surface
  counterpart to this skill's §5.4.
- `05-color-system` §3 (Color Strategy), §6 (Palette Relationship
  Testing), §7 (gradient/glow as explicit system components) — where an
  expressive/material technique named in a territory's Color philosophy
  or Surface/Material Language field (§6.2, fields 5 and 8) actually
  gets specified, not left as a mood word.
- `templates/design-territories-template.md`,
  `templates/design-dna-template.md` — the fillable artifacts this
  skill produces.
- `templates/product-spec-template.md` §5 — the SPEC CONFLICT protocol
  this skill's DESIGN DNA CONFLICT (§6.4) is modeled on.
- `CLAUDE.md` §1.2 — the binding-artifact pattern (`business-context.md`
  / `product-spec.md`) this skill's `design-dna.md` extends into the
  visual-direction layer.

---

**Previous skill:** `65-experience-strategist` — produces the journey,
category experience model, and section-job map this skill's territories
must be capable of carrying (built, in turn, on `01-design-philosophy`'s
register and psychology).
**Next skill in build order:** `45-art-director` (imagery/material
operationalization) and `02-design-tokens` (token derivation) — both
now build from `design-dna.md` rather than deciding mood or values
independently.
