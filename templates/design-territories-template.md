# Design Territories Template

Fill this out during `63-design-territories`, after `01-design-philosophy`
has established the register and (if applicable) `44-product-psychology`
has named the primary anxiety/mechanism. This document is the
exploration record — it holds every territory generated, not just the
winner, and it stays in the project after selection: `64-ai-aesthetic-
detector` checks the shipped result against the alternatives that lost
here, and `design-direction.md` (short selection memo, see bottom of
this file) points back to this record for its reasoning.

Do not skip straight to one territory. Per `CLAUDE.md` §1.3-equivalent
non-negotiable for this stage: generate at least 3 territories that
genuinely diverge (Decision Tree 6.1 in `63-design-territories`) before
any of them gets developed toward implementation.

---

## 0. Inputs recap

| Input | Source | Summary |
|---|---|---|
| Emotional register | `01-design-philosophy` §3 | |
| Ranked moments | `01-design-philosophy` §3 | |
| Primary anxiety/mechanism | `44-product-psychology` (if applicable) | |
| Positioning (one sentence) | `business-context.md` / `41-product-strategist` | |
| Primary audience | `business-context.md` / `42-ux-researcher` | |

### 0.1 Attractor Declaration (§5.5) — written before any territory below

The design this brief would get with no skills loaded. Seven lines,
honest, before a single territory exists. It is a candidate like any
other (`CLAUDE.md` §8.3 — never banned for being the default); writing
it down is what lets it lose on evidence instead of winning by being
the thing that was going to be produced anyway.

```text
canvas:          lightness / temperature / chroma band
accent:          hue band, and the job it would be given
type category:   serif / grotesk / geometric / mono-scoped …
hero shape:      composition — what sits where
dominant motif:  the metaphor or artifact the page would lean on
section rhythm:  how sections would be ordered and shaped
effects:         gradient / glow / glass / texture / rules / none
```

Carried into `design-dna.md`'s Attractor Declaration, where the
selected territory's `Match count: N/7` is stated and, at ≥ 4, each
matching dimension's rule-out evidence.

### 0.2 Framework attractor (§5.5 step 5) — the Output Ledger, before any territory below

What this framework has already produced for this brief, product or
category. Paste the output of:

```sh
validators/output-ledger.sh query --brief "$(validators/output-ledger.sh key '<the brief, verbatim>')" \
  --product "<product name>" --category "<the Category line from §5.3>"
```

or write `No prior entries`. Like 0.1, it competes. A ledger value is not
banned, and a territory may land on it when evidence rules the
alternatives out. What it changes is the tie-break: where evidence
leaves a dimension open, the value the pipeline is already known to
produce does not win a tie.

```text
(query output)
```

---

## 1. Territory [A / B / C / …]

Repeat this block for every territory generated. Minimum 3.

### Name
<!-- A short, memorable handle — not a color name. -->

### 1. Design thesis
<!-- One paragraph: the central visual idea this territory is built around. -->

### 2. Emotional goal
<!-- What should the visitor feel, in register terms (§3 of design-philosophy)? -->

### 3. Brand relationship
<!-- Extends existing brand assets, reframes them, or replaces them — and why. -->

### 4. Color philosophy
<!-- WHY this color strategy exists — not a hex list. What does the chosen
level of restraint/saturation/contrast communicate? -->

### 5. Typography philosophy
<!-- WHY type behaves this way — pairing logic, scale logic, voice. -->

### 6. Composition philosophy
<!-- How layouts behave: centered vs. asymmetric, grid discipline, rhythm. -->

### 7. Spatial philosophy
<!-- How density and whitespace behave — tight and information-dense, or
generous and slow-paced, and why that serves this audience. -->

### 8. Shape language
<!-- What geometry belongs to this territory — sharp vs. soft, angular vs.
rounded, and how much variation is allowed. -->

### 9. Surface / material language
<!-- What visual materials belong here — flat, layered, tactile, glass,
paper, metal, none. -->

### 10. Image / art direction
<!-- Photography, illustration, abstract, product-led, or none — feeds
`45-art-director`'s Imagery Decision Stack once this territory is selected. -->

### 11. Motion philosophy
<!-- What motion is FOR in this territory — the register of movement
(calm/settled vs. energetic/springy), not yet timing values. -->

### 12. Interaction philosophy
<!-- How the interface responds to touch/cursor — reserved, tactile,
playful, precise. -->

### 13. Strengths
<!-- What this territory does better than the alternatives, concretely. -->

### 14. Risks
<!-- Where this territory could fail — genericness risk, execution risk,
audience mismatch risk. -->

### 15. Why it fits the product
<!-- Traced to product + audience + positioning + psychology + usability +
narrative. "Looks premium" alone is not a valid entry here. -->

### 16. Why it does NOT fit the product
<!-- The honest counter-case. Every territory has one — name it. -->

---

## 2. Fake-Diversity Check (Decision Tree 6.1)

For every pair of territories above, count how many of these axes have
a genuinely different stance. Need ≥ 3 differing per pair or the pair
fails this check — see `63-design-territories` §6.1 for the worked
failure example (three "dark, cool, technological" territories that
only vary in accent hue).

| Axis | Territory A | Territory B | Territory C |
|---|---|---|---|
| Light vs. Dark | | | |
| Warm vs. Cool | | | |
| Editorial vs. Technical | | | |
| Dense vs. Spacious | | | |
| Geometric vs. Organic | | | |
| Photographic vs. Interface-led | | | |
| Human vs. Technological | | | |
| Architectural vs. Expressive | | | |
| Tactile vs. Digital | | | |
| Monochrome vs. Chromatic | | | |
| *(product-specific axis, if any)* | | | |

**Pairs checked, axes differing:**
- A ↔ B: ___ / 10+
- A ↔ C: ___ / 10+
- B ↔ C: ___ / 10+

If any pair scores below 3, one territory in that pair must be
regenerated before proceeding to selection.

---

## 3. Structural Default Audit (§5 burden of proof)

For every structural/compositional default (`63-design-territories` §5)
present in ANY territory above, state the product-specific reason it
earned a place — "genre convention" or "looks premium" does not count.

| Element | Present in which territory | Stated product-specific reason |
|---|---|---|
| Floating dashboard/product mockup | | |
| Giant centered hero | | |
| Pill-shaped badges | | |
| Fade-up-on-scroll as the only motion | | |
| Generic 3-card feature grid | | |
| Testimonial carousel + logo strip | | |

Any row with no stated reason: remove the element from that territory
before scoring.

## 3.1 Expressive/Material Execution Audit (§5.4)

Dark surfaces, gradients, glassmorphism, glow, saturated color, heavy
rounding, and oversized type are **not** subject to the audit above —
using one is never itself a finding. For every one present in any
territory, record its role and execution instead of a justification for
existing:

| Technique | Present in which territory | Defined role | Coherent with palette/system? (`05-color-system` §3) |
|---|---|---|---|
| Dark background/navy/black surface | | | |
| Gradient accent | | | |
| Glassmorphism/frosted blur | | | |
| Glow/ambient blur | | | |
| Heavily rounded corners | | | |
| Oversized display type | | | |

A row with a defined role and a coherent relationship to the rest of
the system passes regardless of how many other rows are also present.
A row with no defined role, or that competes with another row for
attention with no shared logic, is the actual finding — fix its role/
consistency/relationships (§5.4), not its presence.

---

## 4. Selection Scoring (Decision Tree 6.3)

| Criterion | Territory A | Territory B | Territory C |
|---|---|---|---|
| Fits audience's actual expectations/context | | | |
| Communicates positioning vs. closest competitor | | | |
| Resolves the primary anxiety (`product-psychology`) | | | |
| Usability — serves hierarchy, doesn't compete with it | | | |
| Narrative capacity — can carry the content honestly | | | |
| Distinctiveness — passes the Swapped-Product Test | | | |
| Execution risk — buildable at required quality/budget | | | |

**Weighting statement:** which criterion mattered most for this
product, and why:

<!-- e.g. "Resolves the primary anxiety weighted highest — this is a
high-stakes purchase and trust is the binding constraint." -->

**Anti-Bias Check:** if the winner is dark, was any light territory
scored down for "feeling less premium" rather than on the rows above?
If the winner is light, was any dark territory dismissed as "trying
too hard"? State the answer explicitly, even if "no bias found."

<!-- answer here -->

---

## 5. Design Direction (the selection memo)

This section — or a separate short `design-direction.md`, kept
distinct from the full exploration record above — is the decisive,
one-page version: which territory won, the criterion that mattered
most, and the one-to-two-sentence explanation that would make sense to
a new team member.

**Selected territory:**

**Why (1-2 sentences):**

**What this rules out, explicitly:**
<!-- Name what the other territories offered that this decision is
knowingly giving up — makes the trade-off visible instead of implicit. -->

---

Once complete, hand off to `templates/design-dna-template.md` to turn
the selected territory into the binding contract for implementation.
