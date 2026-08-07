# Review Branch — Full Pipeline Orchestrator

You are running the complete branch review pipeline before a PR opens.

This runs all 8 review agents across the whole branch: the design gate
(3 agents) as a hard stop, then 4 code-review agents in parallel,
reconciled into one consensus list, approved, fixed, and verified.

Use after implementation is done and before opening a PR.

---

# OPERATING PRINCIPLE

Do not let each agent infer intent independently.

If agents judge against different assumed intents, their results
cannot be merged.

Fix the diff scope, counterpart repo (if any), and context once, at
the start, and broadcast the same context to every agent.

Do not confirm intent until the design gate (Phase 1.5) has verified
it. Everything before that phase treats intent as a hypothesis only.

---

# PHASE 1 — GATHER CONTEXT (ONCE)

```bash
git branch --show-current
git log --oneline $(git merge-base main HEAD)..HEAD
git diff --stat $(git merge-base main HEAD)
```

If `git merge-base` fails (no local `main`):

STOP.

Do not proceed.

Command substitution silently returning empty makes `git log ..HEAD`
and `git diff --stat` return empty with no error, and that wrong
briefing propagates to all downstream agents.

Confirm the base branch with the user — `origin/main` is safer than a
possibly-stale local `main`.

If the caller specifies a review range, use that instead of the
default.

If this change pairs with a change in a separate repo (a
backend/client split), get that repo's path from the caller or from
where this project documents it (README, `CLAUDE.md`, a workspace
config) — needed for `cross-repo-consistency` in Phase 2. If there is
no such repo, that agent will report `N/A` and the pipeline continues
normally.

Work down the intent ladder — caller's explanation → a spec/plan doc
this project keeps, if any → branch name + commit messages → diff
inference — to state the intent **as a hypothesis only**, and show the
user one line:

```
Inferred intent (hypothesis): "…" (basis: …, confidence: …) — verifying via design gate.
```

---

# PHASE 1.5 — DESIGN GATE (HARD STOP BEFORE CODE REVIEW)

This is what stops a wrong premise from propagating into all 4 code
reviews.

Treating Phase 1's intent as confirmed and broadcasting it as-is means
nobody catches it if that intent is wrong. Real failure mode: "remove
the intro-image tab" gets treated as confirmed and breaks
initial-onboarding review.

Run the same 3-agent consensus procedure as `/design-gate` inline
here, reusing the context gathered in Phase 1 (skip its own
context-gathering and its own closing handoff).

Follow `/design-gate`'s consensus rules, severity vocabulary, and
fallback dispatch as the single source of truth — do not restate them
here, that is how the two commands drift out of sync with each other.

Dispatch `premise-critic`, `domain-invariant`, and `architecture-critic`
**concurrently in one response**, with Phase 1's hypothesis intent in
each prompt and the explicit instruction:

> "This intent is a hypothesis. Verify it against the code, and
> report a broken premise if it's wrong."

Carry the consensus verdict into the review-branch flow:

* **Premise `broken`** → hard stop. Do not run the 4 code-review
  agents. Report the wrong premise and the correct design to the user
  and get direction.
* **`needs-refinement`** → confirm the refined intent with the user,
  then use it as the Phase 2 briefing.
* **`sound`** → the Phase 1 hypothesis becomes the confirmed Phase 2
  briefing.

**Regardless of verdict**, carry forward any `design-smell`/`question`
findings Phase 1.5 produced into the Phase 3 consensus alongside the 4
agents' results — both `needs-refinement` and `sound` cases. Do not
discard design findings the gate caught just because the overall
verdict passed.

---

# PHASE 2 — PARALLEL INVESTIGATION

Dispatch all 4 agents **concurrently in one response**.

* `qa-regression`
* `ui-ux-reviewer` — returns `N/A` if there's no frontend change
* `cross-repo-consistency` — returns `N/A` if there's no counterpart
  repo
* `code-quality`

Give each prompt the **confirmed/refined intent from the design gate**
— not Phase 1's raw hypothesis — the diff range, and the counterpart
repo path if any.

## Fallback dispatch

If `subagent_type` dispatch fails because an agent isn't loaded in
this session yet, fall back to a `general-purpose` agent: read that
agent's definition file (`agents/<name>.md`, relative to this plugin)
and have `general-purpose` execute it verbatim.

Since `general-purpose` has write tools unlike these agents, the
fallback prompt **must** include:

> "Read this definition file and execute it exactly, but never modify
> any file — return only the report."

Otherwise a parallel dispatch of 4 write-capable fallback agents
reproduces the exact file-conflict problem the read-only design exists
to prevent.

---

# PHASE 3 — CONSENSUS

Do not just concatenate the agents' output.

1. **Merge duplicates** — the same file:line, same issue, from more
   than one agent gets merged into one finding, listing every agent
   that flagged it (caught from two angles is a stronger signal).
2. **Drop findings with no repro scenario.**
3. **Demote intent-conforming findings** — a finding that flags
   something the design gate's confirmed/refined intent explicitly
   called for gets downgraded to `needs intent confirmation`.

   Exception: a `blocker`-level finding (data loss, lost review
   coverage, a permission hole, a crash, type breakage) backed by code
   evidence stays a `blocker` even if it matches the confirmed intent.
   If the gate missed something (a false negative) and one of the 4
   agents catches it here, swallowing that signal reproduces exactly
   the incident the gate exists to prevent — leave it as `blocker` and
   reconsider the gate's premise itself (return to Phase 1.5 if
   needed).
4. **Resolve conflicts** — where two agents give contradicting advice
   (e.g. UI says "remove this condition," QA says "that condition
   guards against data loss"), re-query only those two agents with the
   other's argument included, and settle on one conclusion.

Confidence is one of `confirmed` / `high` / `medium` / `low`.

Severity is one of `blocker` / `should-fix` / `nit` / `needs intent
confirmation` — the same taxonomy every agent uses.

---

# PHASE 4 — APPROVE AND APPLY

Show the consensus list grouped by severity and get approval.

```
blocker (2) / should-fix (5) / nit (3) / needs intent confirmation (2)
```

* Default is **approve, then apply** — the user decides what gets
  fixed.
* If the user says "fix everything," apply `blocker` + `should-fix`.
* **This session applies fixes sequentially, not the agents.** Do not
  have agents make the fixes — parallel edits conflict with each other
  and nothing tracks what changed.
* If a fix belongs in a different repo, make it in that repo's
  worktree and say explicitly which repo was touched.

  **Check that worktree's current branch before editing it**
  (`git -C <path> branch --show-current`). If Phase 1 fell back to a
  `*-central`-style or base checkout, it may not be this change's
  actual paired branch — if it isn't, don't edit it; ask the user
  which worktree the fix should land in.

---

# PHASE 5 — VERIFY

If anything was fixed, actually run it.

```bash
cat package.json | grep -A6 '"scripts"'
npm run typecheck 2>/dev/null; npm test 2>/dev/null   # or the equivalents this project actually defines
```

**Report the real output.**

If it fails, say it failed.

Never claim it passed without having actually run the command.

---

# PHASE 6 — DELIVERABLE

Leave a checklist of anything that needs a human to run it by hand.

If this project already keeps this kind of artifact somewhere (e.g. a
`docs/` convention), follow that convention.

Otherwise, present the checklist directly in the response rather than
inventing a new file path this project doesn't already use — format:
branch + verification context first, then checkboxes grouped by area.

---

# SINGLE-AGENT MODE

If the user wants just one perspective (e.g. "just check the UI"),
dispatch only that agent and return its report.

Skip Phase 3–5 (consensus, apply, verify).

---

# DEFINITION OF DONE

This pipeline is complete when:

1. Context was gathered once and broadcast identically to every agent.
2. The design gate ran as a hard stop before any code-review agent,
   and a `broken` verdict actually stopped the pipeline.
3. All 4 code-review agents ran concurrently against the confirmed
   intent, not the raw hypothesis.
4. Findings were deduplicated, repro-checked, and conflicts resolved
   — not concatenated.
5. The consensus list was approved before any fix was applied.
6. Fixes were applied sequentially by this session, never by agents in
   parallel.
7. Anything fixed was actually re-run, with real output reported.
8. A human-verification checklist was left for anything that couldn't
   be automatically verified.
