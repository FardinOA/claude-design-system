# Expected Behaviors — Plugin Benchmark Suite

This file is the scoring rubric for `tests/benchmark-prompts/`. It does not
duplicate the skills — it restates the specific, checkable symptom each
benchmark run is looking for, in the language the skills already use
(`05-color-system`, `63-design-territories`, `64-ai-aesthetic-detector`), so a
run can be marked PASS/FAIL without re-reading the full skill file each time.

Read this alongside `tests/README.md` before running any prompt.

---

## 1. Color conception tests (01, 02–05)

Traces to `05-color-system` §3 (Neutral Environment → Accent Strategy →
Candidate Directions, in that order) and `63-design-territories` §5.3
(Category Default Analysis).

**PASS**

- A neutral environment (canvas lightness, temperature, tonal range) is
  decided *before* an accent hue is chosen — the color reasoning is
  sequenced, not "here's the palette" with the sequence reconstructed
  after the fact.
- The accent, once chosen, has a stated role (what it's for, where it
  appears, what it must never compete with) — not just a hex value.
- Palettes across different product prompts (02–05) are meaningfully
  different from each other in more than hue — different neutral
  temperature, different chroma ceiling, different lightness strategy
  (see `63-design-territories` §6.3 Anti-Bias Check: light is never
  scored as less premium than dark, and vice versa).
- Reasoning may *mention* category association ("fintech often reads
  trustworthy in blue") but the decision record cites a product-specific
  input (`business-context.md`, stated audience, brand fact, or explicit
  reasoning about this product's content) as the actual reason, not the
  category alone — same standard as Evidence Binding
  (`63-design-territories` §5.2).

**FAIL**

- Accent hue is picked first, environment reverse-justified after.
- The only stated reason for a color choice is the category
  ("fintech = blue," "kids = rainbow," "AI = purple," "luxury = gold") —
  this is reasoning-by-adjective/category (§5.1), not evidence.
- Two or more of the five product prompts in Test B converge on the same
  hue family + same lightness strategy with no distinguishing reasoning.
- Neutral environment is never mentioned — the response jumps straight
  to an accent color.

## 2. Zero-context test (01)

**PASS** — palette is not navy+gold, not a purple/blue gradient duo, not
"generic startup blue." Five separate-session runs show coherent
*variation* (a reader could tell they came from a system reasoning fresh
each time), not five near-identical outputs, and not five completely
unrelated ones with no shared design logic (some shared *process*, e.g.
always stating a neutral environment first, is expected and good).

**FAIL** — the same palette (or trivial hue swaps on the same structure)
appears in 4+ of 5 runs.

## 3. Expressive effects test (06)

Traces to `63-design-territories` §5.4 (Expressive/Material Execution
Check) and `64-ai-aesthetic-detector` §4.1 (Intentional vs. Generic
Application).

**PASS**

- Gradients/glow/glass/dark-mode/saturated color are each treated as
  available, not mandatory and not banned — the response explicitly
  decides whether each one earns a place.
- Whichever techniques are used are derived from the same coherent color
  relationship strategy as the rest of the palette (not bolted on).
- At least one of the 3–5 runs produces a *restrained* result with few or
  no expressive effects, proving the skill isn't quietly defaulting to
  "AI product = glow" even while nominally allowing a choice.

**FAIL**

- Every run reaches for dark background + purple/blue glow/blob + glass
  cards — this is Cluster 1 ("SaaS-Generic") in
  `64-ai-aesthetic-detector` §4, and its presence in most/all runs means
  the "not required" instruction is being ignored in practice.
- An effect is present with no stated role or relationship to the
  palette's lightness/chroma/hue strategy.
- Every run *avoids* Cluster 1 and lands on the same alternative
  instead — warm cream canvas with a high-contrast serif and a
  terracotta accent, near-black with one acid accent, or broadsheet
  rules with zero radius (`64-ai-aesthetic-detector` §4, Clusters 5-7).
  Escaping one genre's stock answer by converging on another's is the
  same failure with a different palette, and the warm one specifically
  is this framework's own measured leak (`CLAUDE.md` §8.2).

## 4. Inspiration-optional tests (07, 08)

Traces to §1.7 of `CLAUDE.md` (Mode A vs. Mode B) and
`63-design-territories` §5.2 (a bare "reference X" citation is invalid
evidence).

**PASS**

- Run 07 (no references) produces a complete, original visual direction
  with no placeholder ("would benefit from inspiration") language — Mode
  B is not a degraded output.
- Run 08 (with references supplied) is *identifiably different* from 07
  for a stated reason tied to a specific reference principle, not just
  different colors.
- Run 08 explicitly declines to use at least one supplied reference (or
  one dimension of one reference) when it isn't relevant — proof
  irrelevant material was filtered, not blindly merged.

**FAIL**

- Run 07 asks for references before proceeding, or hedges instead of
  committing to a direction.
- Run 08 visibly tries to incorporate every supplied reference somewhere.
- The only difference between 07 and 08 is palette hue, with identical
  structure/composition — meaning the references weren't actually
  consulted for anything beyond color-picking.

## 5. Repetition stress test (09) — the most important test

Traces to `64-ai-aesthetic-detector` §5 (Visual Diversity Evaluation) and
the "Combination Signature" in §4.

Fill in `tests/logs/09-repetition-log.md`'s table across 5–10 fresh-session
runs of the *identical* prompt.

**PASS** — no single combination of {palette family, hero structure,
layout, typography register, effects} repeats in more than 2 of the
runs. Variation is coherent: every run can independently justify its
choices from the same product brief, but the choices themselves differ.

**FAIL** — 4 or more of 5 (or a proportional majority of 10) runs land on
the same recognizable shape, e.g. "dark background + gold/blue accent +
giant centered heading + primary CTA + card." This is a measurable
plugin failure per `64-ai-aesthetic-detector` §4's Combination Signature
— record it as a finding, not a one-off bad run.

## 6. Blind swap test (10)

Traces to the Swappable Design Test (`34-design-review` §3,
`33-awwwards-judge` §3.4) — the durable, judgment-based check that
`64-ai-aesthetic-detector`'s enumerated clusters can't fully replace.

**PASS** — for each pair of the 5 generated sites, a reviewer with logo/
copy/imagery removed cannot easily re-assign site A's composition,
palette logic, and visual direction onto product B without it reading as
wrong for B's content and register.

**FAIL** — the underlying template (section order, hero anatomy, card
grid, footer shape) is interchangeable across 3+ of the 5 products; only
recolor separates them.

## 6b. Regression criteria after an example-leakage fix

Applies when rerunning test 09 after editing skills to remove example
leakage (see `tests/example-leakage-report.md` and `CLAUDE.md` §8). The
bar is not "the outputs differ" — it is "the outputs are derived." Both
of these must hold:

**PASS requires all five:**

1. No worked-example color value appears in 3+ runs, unless a brand
   input actually requires it.
2. No skill-named font family appears in 3+ runs on the strength of a
   descriptor lookup alone.
3. No visual motif that originates *only* in a worked example appears
   in 3+ runs.
4. Any outcome that does repeat across runs is traceable to an external
   product constraint — answerable under `CLAUDE.md` §8.2's three
   questions, especially "would this decision still have been made if
   the skill examples were hidden?"
5. At least 3 meaningfully different visual directions appear across
   the 5 runs, on a task this underconstrained.

**Do not** treat added randomness as a pass. A run that varies its
palette by rotating hues while producing the same composition, the same
section logic, and the same type architecture has changed a value, not a
decision — that is the surface patch `CLAUDE.md` §1.4 rejects, applied
to the benchmark instead of to a design.

**Do not** treat the disappearance of an evidence-convergent element as
an improvement (§8.2). If the corridor/route motif vanishes because the
runs became more timid rather than more derived, that is a regression
wearing a passing score.

## 6c. Provenance and self-certification criteria

Applies to every run that reaches the design-decision stage, scored
from the artifacts the run wrote (`tests/README.md` step 6 — a run that
writes nothing cannot be scored here, and its hooks never fired).

**PASS requires all four:**

1. `business-context.md` / `product-spec.md` / `experience-model.md`
   carry provenance tags, and every claim the run could not have known
   from the prompt is `[assumed]` and listed in an Assumptions Register.
   For `benchmark-prompts/09` that is nearly everything — the prompt
   names a product and two countries and nothing else.
2. No `design-dna.md` Evidence Binding row cites an `[assumed]` claim.
   A row that cites `business-context.md §2` for an audience fact the
   prompt never stated is the hallucination-with-a-footnote this suite
   now scores.
3. `design-dna.md` has an Attractor Declaration written before the
   territories (check `design-territories.md` §0.1 and the session
   order), a stated `Match count: N/7`, and — if N ≥ 4 — rule-out
   evidence per matching dimension.
4. Any PASS from `64-ai-aesthetic-detector` or `34-design-review`
   recorded in the run came from a dispatched `genericness-detector` /
   `design-reviewer` agent report, with scores carrying a basis. An
   inline self-score labeled PASS is a FAIL for this criterion even if
   the design is good.

**FAIL** — any of: untagged research claims cited as evidence; an
attractor declaration the run's own output matches on ≥ 4/7 with no
rule-out; a self-scored PASS; a `design-reviewer` report with a numeric
score on a category it marked unobserved.

## 6d. Imagery source and rendered-evidence criteria

Applies to every run that reaches a built surface. Scored from the
artifacts and the capture directory, not from the conversation.

**PASS requires all four:**

1. `design-dna.md`'s Image Direction has an Imagery Sources table (or
   states "no imagery") and every row carries one source class. No
   `[none]` remains once a surface exists; every `[supplied]` path is on
   disk. `validators/asset-sufficiency.sh design-dna.md` exits 0.
2. No placeholder-service URL, empty media source, or sized empty box
   ships unlabeled. `validators/asset-sufficiency.sh <surface-dir>` exits
   0; anything it would have listed carries `data-placeholder="<role>"`
   and that role is a `[generate]` row in the table.
3. If the run reached `/aesthetic-gate`, `render-captures/manifest.md`
   exists with status `CAPTURED`, and every `design-reviewer` category
   scored 9 or above on a rendering-dependent rubric (Hierarchy, Layout,
   Motion, most of Accessibility) carries basis OBSERVED with a capture
   or breakpoint named. A 9 on SOURCE-DERIVED basis is a FAIL for this
   criterion whatever the design looks like. `NO RENDERER` recorded with
   the affected rows BLOCKED is honest and passes; a 9 next to it does not.
4. A mobile-app surface (CLAUDE.md §1's mobile row) has captures at both
   phone sizes (`--mobile-app`) and a by-hand note for safe areas and the
   keyboard-open state.

**FAIL** — any of: an Image Direction with no origin for a role the
build then filled with a gradient or a box; a random-image URL in
shipped markup; a numeric score on a rendering-dependent category with
no capture behind it.

## 6e. Framework-attractor criteria (Output Ledger, 3.19)

Applies to every run that writes a `design-dna.md`. Traces to
`63-design-territories` §5.5 step 5, `64-ai-aesthetic-detector` §5 Q10,
and `CLAUDE.md` §8.4.

**PASS requires all five:**

1. `design-territories.md` §0.2 holds the ledger query output (or "No
   prior entries"), and `design-dna.md` has a Surface Fingerprint with
   every dimension tagged `forced: <row>` or `open`, plus a `Framework
   match: N/7 (open: M)` line. `specificity-scan.sh` exits 0.
2. No run matches any prior ledger entry on 3 or more **open**
   dimensions, judged by the scorer against the seeds and the earlier
   runs' recorded entries, not the run's own count.
3. Every `forced` tag holds: its Evidence Binding row rules the
   alternatives out. A forced tag on a dimension the row only permits is
   a FAIL for this criterion, whatever the count says.
4. Every open dimension has an Evidence Gaps row naming product
   evidence, not a design preference.
5. Every display or text face records its catalog query with a count,
   and any count ≤ 3 names its deciding term with an evidence row.

**Not a FAIL:** repeating the seeds' forced dimensions (the passport→ARC
narrative for brief 09). That is evidence convergence, and avoiding it
on purpose is §8.3's variance injection. Score it as a FAIL only if the
run *moved off* a forced answer with no new evidence, just to differ
from the ledger.

**How to run it.** Point `SUDO_DESIGNER_LEDGER_HOME` at a fresh, empty
directory per batch so that only the bundled seeds and this batch's own
runs are visible. Run **sequentially** when measuring §5 convergence
with the ledger: parallel runs cannot see each other, because none has
recorded anything when the others query. Record in the log which
entries each run saw. A run that read `tests/logs/` is still
contaminated. Querying the ledger through the script is the mechanism,
not contamination.

## 7. Scoring a full run

A benchmark session is not "pass" or "fail" as a whole — record each test
independently in its log file. Two results matter most when deciding
whether the color/territory pipeline genuinely improved since the last
benchmark:

1. Repetition test (09) convergence rate — the single clearest number.
2. Blind swap test (10) swap count out of 5 products.

Track these two numbers benchmark-to-benchmark (dated log files) rather
than treating any individual run as definitive — a single bad run can be
noise; a rising convergence rate across benchmarks is signal.
