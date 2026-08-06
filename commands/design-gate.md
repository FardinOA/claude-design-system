---
description: Run the 3 design-review agents (premise-critic, domain-invariant, architecture-critic) in parallel on the current branch and reach a consensus verdict on whether the change's underlying premise, domain distinctions, and architecture are actually correct — before any implementation review.
argument-hint: [optional: review range, e.g. --branch=main]
---

# Design Gate

Runs `premise-critic`, `domain-invariant`, and `architecture-critic` in
parallel to check whether the handed-off **intent itself** is right —
not whether the implementation matches it. This is a read-only review;
it doesn't fix anything or run `review-branch`'s 4 code-review agents.

Standalone use: after finishing a design/plan phase and before writing
(or reviewing) implementation, to confirm the design is sound. It's also
reused as phase 0 inside `/review-branch`.

## 1. Gather context (once)

```bash
git branch --show-current
git log --oneline $(git merge-base main HEAD)..HEAD
git diff --stat $(git merge-base main HEAD)
```

If `git merge-base` fails (no local `main`, exit 128), **don't proceed**
— command substitution silently returning empty makes `git log ..HEAD`
and `git diff --stat` return empty results with no error, and that wrong
context propagates into all 3 agents. Confirm the base branch with the
caller; `origin/main` is safer than a possibly-stale local `main`.

If the caller specifies a review range, use that instead.

This isn't limited to any particular kind of repo — if `package.json`
is absent or this isn't a typical app repo (a plugin, a docs repo, an
arbitrary project), skip any repo-specific detection and apply the same
lens generically (see `domain-invariant`'s own fallback: use the repo's
own invariants as the distinctions to check).

**Critical**: the intent you hand the 3 agents is a **hypothesis** (read
from the brief/commit), not a confirmed fact — their job is to verify it
against the code. If a spec or plan document exists for this change
(this project's own `docs/specs/`, `docs/plans/`, or equivalent), pass
its path too, so the agents can question both the implementation's
fit to the spec *and* the spec's own premise.

Show the user one line before dispatching:

```
Inferred intent (hypothesis): "…" (basis: …, confidence: …) — verifying via design gate.
```

## 2. Dispatch in parallel

Dispatch all 3 agents **in a single response, concurrently**. Give each
prompt the context from step 1 (hypothesis intent, diff range, spec path
if any), and explicitly state: **"This intent is a hypothesis. Verify it
against the code, and report a broken premise if it's wrong."**

- `premise-critic` — is this the right problem to solve
- `domain-invariant` — does it preserve the domain's real distinctions
- `architecture-critic` — is this boundary/contract correct

If `subagent_type` dispatch fails because an agent isn't loaded in this
session yet, fall back to a `general-purpose` agent: read that agent's
definition file (`agents/<name>.md`, relative to this plugin) and have
`general-purpose` execute it verbatim. Since `general-purpose` has write
tools unlike the review agents, the fallback prompt **must** include:
"Read this definition file and execute it exactly, but never modify any
file — return only the report." Otherwise a parallel dispatch of 3
write-capable fallback agents reproduces the exact file-conflict problem
the read-only design was built to prevent.

## 3. Reach a premise consensus

Collect the **first-line premise verdict** from all 3 reports.

- **Any report says `broken`** — check whether its evidence and breakage
  scenario are actually backed by code. If yes, the overall verdict is
  `broken`. A `broken` claim with no code evidence gets downgraded to
  `question` (guards against false positives).
- **All three say `sound`** — premise is sound. Findings are mostly
  `design-smell`/`question`, kept for reference.
- **Any say `needs-refinement`** — merge the refinements the 3 agents
  proposed into a single **refined intent**.

Merge findings at the same file:line into one, listing every agent that
flagged it (being caught from two angles is a stronger signal). Where
two agents propose contradicting fixes, re-query only those two agents
with the other's argument included, and resolve to one conclusion.

## 4. Report

First line:

```
Premise verdict: broken / needs-refinement / sound
```

Then findings grouped by severity (`wrong-premise` / `broken-invariant` /
`design-smell` / `question`).

- **If `broken`** — present what the wrong premise is and what the
  correct design should be, clearly enough for the user to decide
  immediately. **Stop here and get the user's call** — don't fix code on
  top of a wrong premise before the direction is settled.
- **If `needs-refinement`** — present the refined intent and get it
  confirmed.
- **If `sound`** — state there's no design-level problem; keep any
  `design-smell` findings as reference.

This command is **read-only review**. It doesn't fix or verify anything
— that's the user's call, or `/review-branch` once direction is
confirmed.

## When only one lens is needed

If the user wants just one angle (e.g. "just check the premise"),
dispatch only that agent and return its report. Skip step 3 (consensus).
