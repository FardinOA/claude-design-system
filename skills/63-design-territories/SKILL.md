---
name: design-territories
description: Mandatory step after experience-strategist, before art-director/design-tokens, when visual direction is not yet chosen. Generates 3+ divergent visual territories, scores them against product and journey, picks one, writes the binding design-dna.md. Trigger before any token, layout, or component decision on a new product, landing page, marketing site, or dashboard, even for "make it look premium."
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

→ **Feeds into:** moved to `references.md`.

## Satellite files

Every procedure that runs on every invocation stays in this file. The
satellites hold branch-only material; each moved section keeps its
heading here with a pointer.

| File | Holds | Read when |
|---|---|---|
| `rationale.md` | §1-§2 background; §4 Principles (an index of rules stated in full here); "why" paragraphs from §3, §5, §5.1, §5.3, §5.5, §6.1; §5.4 expressive-technique framing | a rule's intent is unclear, or someone argues it should not apply |
| `examples.md` | worked illustrations from §3, §5.1, §5.2, §5.3; §9 Examples | a check failed and you need the failure's shape. Never as a candidate pool (`CLAUDE.md` §8.1) |
| `field-guide.md` | §6.2 per-field table; §6.3 blank scoring table (both duplicated in `templates/design-territories-template.md`) | a field's intent is unclear after reading the template |
| `findings-and-conflicts.md` | §5.4 fix guidance; §6.4 DESIGN DNA CONFLICT | §5.4 flags generic application, or later work contradicts `design-dna.md` |
| `practice.md` | §7 Best Practices; §8 Anti-patterns | generation stalls, and at §10's pre-handoff recheck |
| `references.md` | "Feeds into"; §12 References; previous/next skill | locating a skill or template named here |

---

## 1. Purpose

→ Opening and closing paragraphs (the convergence background; the register-to-tokens gap) moved to `rationale.md`.

**Premium is not a design style. It is a perception outcome.** The
question this skill exists to force is not "what does premium look
like" — it's "what would make *this* audience, evaluating *this*
product, in *this* context, perceive it as premium, trustworthy,
serious, delightful, or whatever the register actually calls for." The
answer changes per product. A children's literacy app, a surgical
device dashboard, a bespoke furniture maker, and a developer-tools CLI
can all be premium — and should not converge on the same palette,
composition, or material language to get there.

---

## 2. Philosophy

→ moved to `rationale.md`.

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

→ The illustrative thesis table moved to `examples.md`; read it only when §6.1's thesis check fails.

These four are illustrative, not a menu to pick from — a product whose
edge is *relief* or *access* deserves a thesis named for that. What is
required is that no two surviving territories share a thesis. Two
territories arguing "this product wins on proof," one dark and one
light, are one territory rendered twice.

→ "Why this ordering matters" moved to `rationale.md`.

**The Swapped-Product Test.** Extend `design-philosophy`'s swapped-logo
test one level up: would this territory's central idea make just as
much sense for a *different* product that happens to share the same
register bucket ("enterprise SaaS," "consumer fintech," "developer
tool")? If yes, the territory has found the register's stock answer,
not this product's specific answer — it needs another pass before it's
a real option, not just a placeholder waiting to win by elimination.

→ "Burden of Proof, Not Prohibition" and "Selection Is Scored, Not Vibed" moved to `rationale.md` (the rules are §5 and §6.3).

---

## 4. Principles

→ moved to `rationale.md`: a one-line index of rules each stated in full in §3, §5 and §6.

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

→ The expressive/material-techniques paragraph moved to `rationale.md`; the rule it introduces is §5.4: presence is never itself a finding, execution is what gets checked.

### 5.1 No Moodboard Reasoning

→ Opening paragraph (why the reason matters more than the element) moved to `rationale.md`.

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

→ The rejected/accepted pair moved to `examples.md`.

This rule is enforced mechanically by `validators/specificity-scan.sh`
against `design-dna.md`, per `CLAUDE.md` §6 — it is not left to
whether a generation pass remembers to be rigorous.

### 5.2 Evidence Binding — claimed vs. evidenced specificity

→ The motivating failure and the claimed-vs-evidenced table moved to `examples.md`.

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

→ Why an enumerated list can be routed around moved to `rationale.md`.

So, before territories exist:

1. **Name the product's actual category** — the honest one, not the
   flattering one.
2. **List the 5 most common visual strategies currently used in it.**
   (Per-category example lists: `examples.md`.)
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

→ What to do once a technique is a finding: `findings-and-conflicts.md`.

---

### 5.5 Attractor Declaration — name the design you would make with no skills loaded

Run this **before** generating territories, immediately after §5.3.

→ Why the model's attractor is not the category's defaults moved to `rationale.md`.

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
→ Item 4 (how `64-ai-aesthetic-detector` and `agents/genericness-detector.md` read the declaration later) moved to `rationale.md`.

5. **The framework has an attractor too** (→ why: `rationale.md`).
   Before territories, run `validators/output-ledger.sh query --brief
   <key> --product <name> --category "<§5.3 category>"` and record the
   output in `design-territories.md` §0.2. At selection, write
   `design-dna.md`'s **Surface Fingerprint**: the seven dimensions as
   concrete values, each tagged `| forced: <Evidence Binding row>`
   (the row rules the alternatives out) or `| open`. Run `query --dna
   design-dna.md` and state `Framework match: N/7 (open: M)`. **Only
   open matches count.** A forced match is evidence convergence
   (`CLAUDE.md` §8.2).

   **At open ≥ 3, do not hand off.** Resolve in this order:
   (a) **product evidence**: each open dimension's Evidence Gaps row
   names what would decide it (a brand asset, real photography,
   audience research, a hard constraint), and those rows go to the
   user. (b) If none can be had, re-decide on §6.3 among territories
   already generated, and **the ledger value does not win a tie**.
   Never invent a value to differ, and never move one inside its band
   (L 97 → L 95 is the same canvas), per `CLAUDE.md` §8.3. An
   `approved` entry for the same product is the accepted brand: cite
   it as `[supplied]`.

`validators/specificity-scan.sh` fails a `design-dna.md` with no
Attractor Declaration, no stated match count, or a count ≥ 4 with no
rule-out statement. It also fails an untagged or missing Surface
Fingerprint or framework match, open ≥ 3, and an open dimension with no
Evidence Gaps row. A hook records the fingerprint on every write.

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

→ Why this rule is symmetric, not a quota: `rationale.md`.

### 6.2 The 15-Field Territory Template

Every territory that survives 6.1 gets all 15 fields filled — this is
the difference between a mood board and a territory a product can
actually be scored against (§6.3). See
`templates/design-territories-template.md` for the fillable version;
the fields, and what each is actually asking:

→ The field table moved to `field-guide.md`. The template's per-field comments ask the same questions; it now lists 16 fields (adds Spatial philosophy, Shape language).

### 6.3 "Which territory wins?"

Score every surviving territory (post-6.1) against the product. Do not
average — identify which criterion actually matters most for *this*
product (usually traceable to `product-psychology`'s named anxiety/
mechanism, or `business-context.md`'s stated goal) and weight toward
it explicitly, stating the weighting as a reason.

→ The blank scoring table (audience fit, positioning, primary anxiety, usability, narrative capacity, distinctiveness, execution risk) is template §4; a copy is in `field-guide.md`.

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

→ moved to `findings-and-conflicts.md`. Read it when a downstream skill's work contradicts `design-dna.md`. The rule (§5.3's list): never resolve it silently.

---

## 7. Best Practices

→ moved to `practice.md`.

---

## 8. Anti-patterns

→ moved to `practice.md`; reread at §10's pre-handoff check.

---

## 9. Examples

→ moved to `examples.md`.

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
- [ ] Output Ledger queried (§5.5 step 5) — result, or "No prior
      entries", recorded in `design-territories.md` §0.2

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
- [ ] Surface Fingerprint written with every dimension tagged forced or
      open; `Framework match: N/7 (open: M)` stated; at open ≥ 3,
      resolved by evidence or by §6.3 without the tie (§5.5 step 5);
      every open dimension has an Evidence Gaps row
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
| Framework-attractor discipline | No Surface Fingerprint, or "forced" claimed for a dimension whose row only permits the value; the surface repeats prior ledger entries on 3+ open dimensions | Every dimension honestly tagged; open matches under 3; each open dimension's Evidence Gaps row was put to the user (§5.5 step 5) |
| Evidence provenance | Evidence Binding cites facts this session wrote into the upstream documents | Every cited fact is `[supplied]` or `[source: …]`; `[assumed]` facts stay in the Assumptions Register (§5.2) |

---

## 12. References

→ moved to `references.md`, with the previous/next skill note.
