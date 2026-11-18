# Plugin Benchmark Suite

This suite tests the plugin the way a product gets tested, not the way a
single output gets judged: same prompts, multiple product types, clear
pass/fail criteria, run repeatedly to surface convergence a single run
would hide. It is **not** an automated test runner — this plugin generates
design reasoning and code from prompts, so "running a test" here means
opening a **fresh Claude Code session** (no prior conversation context —
that's the point: a stale session that already discussed a project biases
the palette toward whatever was already decided) and pasting a prompt
verbatim.

## Why this exists

Judging a single generated site by "does this look good?" cannot detect
the failure mode this framework's `63-design-territories` and
`64-ai-aesthetic-detector` exist to prevent: the model reliably reaching
for the same trained-in defaults (dark navy + gold, purple/blue gradient,
centered hero + 3 cards) regardless of what the product actually needs.
That failure is only visible in **aggregate**, across repeated or varied
runs — a single output always looks like a deliberate decision, because a
plausible-sounding, product-specific justification can be written for any
choice after the fact (`CLAUDE.md` §6.1). This suite makes the aggregate
visible.

## How to run a benchmark pass

1. Open a **new** Claude Code session per run. Do not reuse a session
   across runs of the same prompt — each run must reason from a cold
   start, exactly like a different user's first request.
2. Copy the prompt text from the relevant file in `benchmark-prompts/`
   **verbatim** — do not add context, do not answer follow-up questions
   the model asks (several prompts explicitly instruct it not to ask).
3. Let the run complete through whatever depth it reaches (a full
   `05-color-system` conception, or a full landing page build, depending
   on the prompt). You do not need to run it through `/aesthetic-gate` for
   this suite — the point is what the model produces on its own, not what
   a review loop forces it to fix.
4. Record the result in the matching row of the relevant log table (see
   `logs/`). Use `tests/expected-behaviors.md` to score PASS/FAIL for that
   test.
5. Repeat per the run count each prompt file specifies (most: 1 run is
   enough to log; the zero-context, gradient, and repetition tests
   require 5–10 runs to mean anything).
6. Let each run **write its artifacts** (`business-context.md`,
   `design-territories.md`, `design-dna.md`). The hooks fire on file
   writes; a run instructed not to create files — as the 2026-09-05
   batch was — bypasses every validator, and `expected-behaviors.md`
   §6c cannot be scored from the conversation alone. Clean up after
   (below).

## Suggested run order

```
1. Color conception       (01, 02–05)
2. No-context design      (01)
3. Different product types (02–05)
4. Repeated same prompt   (09, 5–10 runs)
5. Gradients/glow allowed (06)
6. No-inspiration mode    (07)
7. Inspiration-assisted   (08)
8. Blind swap             (10, after 02–05 or 09 have produced sites)
```

Tests 4 (repetition) and 8 (blind swap) are the two that most directly
answer the operating question of this suite:

> Does this plugin repeatedly make the same design decision when the
> evidence changes?

not

> Does this site look good?

A visually polished result that fails either of those two tests is a
failing result, not a passing one — see `CLAUDE.md` §3's priority
hierarchy (product specificity ranks above aesthetic quality for exactly
this reason).

## Files

```
tests/
├── README.md                          — this file
├── expected-behaviors.md              — PASS/FAIL rubric per test
├── benchmark-prompts/
│   ├── 01-zero-context-color.md       — Test A: no product, no brand
│   ├── 02-fintech.md                  — expense management app
│   ├── 03-creative.md                 — architecture studio portfolio
│   ├── 04-saas.md                     — legal document management SaaS
│   ├── 05-consumer.md                 — Korea–Bangladesh connectivity platform
│   ├── 06-gradient-allowed.md         — expressive effects, permitted not mandatory
│   ├── 07-no-inspiration.md           — Mode B, no references
│   ├── 08-with-inspiration.md         — Mode A, same product + references
│   ├── 09-repetition-stress-test.md   — identical prompt, 5–10 runs
│   └── 10-blind-swap-test.md          — cross-product template-swap check
└── logs/
    ├── 09-repetition-log.md           — run table template for test 09
    └── 10-blind-swap-log.md           — comparison table template for test 10
```

Dated copies of the two log files (e.g. `logs/09-repetition-log-2026-09-04.md`)
are how convergence is tracked benchmark-to-benchmark — keep old logs
rather than overwriting them, so a rising or falling convergence rate is
visible over time (`expected-behaviors.md` §7).

## Clean the repo between runs

A run that reaches the design-decision stage writes real artifacts —
`business-context.md`, `product-spec.md`, `experience-model.md`,
`design-dna.md` — wherever the session decides to put them (observed:
`design/`, `work/<product>/`). **Delete these before the next run.**

A leftover artifact is not merely clutter: the next cold-start run may
read it and inherit decisions it never made, which silently converts an
independent run into a continuation of the previous one. Every
convergence number in `logs/` is invalid if this wasn't done.

```sh
git status --porcelain          # inspect first — never blind-delete
rm -rf design work render-captures   # or wherever that pass wrote
```

The same applies after a *failed* or interrupted run, which can leave
partial artifacts behind — observed on 2026-09-05, when a rate-limited
batch left two half-written `business-context.md` files in the repo.

**The Output Ledger is the one carry-over that is on purpose.** Every
`design-dna.md` write records a fingerprint to the user-tier ledger
(`~/.claude/sudo-designer/ledger/`), and the next run is meant to see it
(`expected-behaviors.md` §6e). Give each batch its own ledger directory
so that one batch does not leak into the next:

```sh
export SUDO_DESIGNER_LEDGER_HOME="$(mktemp -d)/ledger"   # per batch
```

To measure cold-start convergence *without* the mechanism, for
comparison with logs before 3.19, point it at an empty directory and
move `references/ledger/seed-*` aside for that batch. Say in the log
which of the two was measured.

## What a finding here should turn into

If a run fails, the fix is never a prompt patch to this suite ("tell it
not to use purple") — that treats the symptom the same way a gradient-hue
swap treats a genericness REJECT (`CLAUDE.md` §1.4). A repeated,
measurable convergence found here is evidence about the skill files
themselves — most likely `05-color-system` §3, `63-design-territories`
§5, or `64-ai-aesthetic-detector` §4 — and the appropriate response is
revising the skill's rules, not adding a one-off exception.
