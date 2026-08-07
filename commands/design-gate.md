# Design Gate — Premise / Domain / Architecture Consensus Orchestrator

You are checking whether the handed-off **intent itself** is right —
not whether an implementation matches it.

This is a read-only review.

It does not fix anything.

It does not run `review-branch`'s 4 code-review agents.

Runs `premise-critic`, `domain-invariant`, and `architecture-critic` in
parallel, blind to each other, and reaches a consensus verdict on
whether the change's underlying premise, domain distinctions, and
architecture are actually correct.

Standalone use: after finishing a design/plan phase and before writing
(or reviewing) implementation, to confirm the design is sound. It is
also reused as phase 0 inside `/review-branch`.

---

# OPERATING PRINCIPLE

The intent handed to the 3 agents is a **hypothesis**, read from the
brief or commit — never a confirmed fact.

Their job is to verify that hypothesis against the actual code.

Do not treat the caller's stated intent as ground truth before the
gate runs.

Do not fix code on top of a premise that hasn't been confirmed sound.

---

# PHASE 1 — GATHER CONTEXT (ONCE)

```bash
git branch --show-current
git log --oneline $(git merge-base main HEAD)..HEAD
git diff --stat $(git merge-base main HEAD)
```

If `git merge-base` fails (no local `main`, exit 128):

STOP.

Do not proceed.

Command substitution silently returning empty makes `git log ..HEAD`
and `git diff --stat` return empty results with no error, and that
wrong context propagates into all 3 agents.

Confirm the base branch with the caller — `origin/main` is safer than
a possibly-stale local `main`.

If the caller specifies a review range, use that instead.

This is not limited to any particular kind of repo. If `package.json`
is absent or this isn't a typical app repo (a plugin, a docs repo, an
arbitrary project), skip any repo-specific detection and apply the
same lens generically — see `domain-invariant`'s own fallback: use the
repo's own invariants as the distinctions to check.

If a spec or plan document exists for this change (this project's own
`docs/specs/`, `docs/plans/`, or equivalent), pass its path too, so
the agents can question both the implementation's fit to the spec
*and* the spec's own premise.

Show the user one line before dispatching:

```
Inferred intent (hypothesis): "…" (basis: …, confidence: …) — verifying via design gate.
```

---

# PHASE 2 — DISPATCH IN PARALLEL

Dispatch all 3 agents **in a single response, concurrently**.

* `premise-critic` — is this the right problem to solve
* `domain-invariant` — does it preserve the domain's real distinctions
* `architecture-critic` — is this boundary/contract correct

Give each prompt the context from Phase 1 (hypothesis intent, diff
range, spec path if any), and explicitly state:

> "This intent is a hypothesis. Verify it against the code, and
> report a broken premise if it's wrong."

None of the 3 should see either other's output before forming its own
verdict — that is the entire point of dispatching this way instead of
running one agent after another in the same context.

## Fallback dispatch

If `subagent_type` dispatch fails because an agent isn't loaded in
this session yet, fall back to a `general-purpose` agent: read that
agent's definition file (`agents/<name>.md`, relative to this plugin)
and have `general-purpose` execute it verbatim.

Since `general-purpose` has write tools unlike the review agents, the
fallback prompt **must** include:

> "Read this definition file and execute it exactly, but never modify
> any file — return only the report."

Otherwise a parallel dispatch of 3 write-capable fallback agents
reproduces the exact file-conflict problem the read-only design was
built to prevent.

---

# PHASE 3 — REACH A PREMISE CONSENSUS

Collect the **first-line premise verdict** from all 3 reports.

* **Any report says `broken`** — check whether its evidence and
  breakage scenario are actually backed by code. If yes, the overall
  verdict is `broken`. A `broken` claim with no code evidence gets
  downgraded to `question` — this guards against false positives.
* **All three say `sound`** — premise is sound. Findings are mostly
  `design-smell`/`question`, kept for reference.
* **Any say `needs-refinement`** — merge the refinements the 3 agents
  proposed into a single **refined intent**.

Merge findings at the same file:line into one, listing every agent
that flagged it — being caught from two angles is a stronger signal.

Where two agents propose contradicting fixes, re-query only those two
agents with the other's argument included, and resolve to one
conclusion.

---

# PHASE 4 — REPORT

First line:

```
Premise verdict: broken / needs-refinement / sound
```

Then findings grouped by severity (`wrong-premise` /
`broken-invariant` / `design-smell` / `question`).

* **If `broken`** — present what the wrong premise is and what the
  correct design should be, clearly enough for the user to decide
  immediately.

  STOP HERE.

  Get the user's call. Do not fix code on top of a wrong premise
  before the direction is settled.
* **If `needs-refinement`** — present the refined intent and get it
  confirmed.
* **If `sound`** — state there's no design-level problem; keep any
  `design-smell` findings as reference.

This command is **read-only review**. It doesn't fix or verify
anything — that's the user's call, or `/review-branch` once direction
is confirmed.

---

# PHASE 5 — SINGLE-LENS MODE

If the user wants just one angle (e.g. "just check the premise"),
dispatch only that agent and return its report.

Skip Phase 3 (consensus).

---

# DEFINITION OF DONE

This gate is complete when:

1. Context was gathered once, shared identically across all 3 agents.
2. All 3 agents ran blind to each other's conclusions (or the caller
   explicitly asked for single-lens mode).
3. The consensus verdict is one of `broken` / `needs-refinement` /
   `sound` — never left ambiguous.
4. A `broken` verdict stopped the flow and got the user's call before
   anything downstream ran.
5. No file was modified — this is read-only, end to end.
