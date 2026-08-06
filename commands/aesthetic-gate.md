---
description: Dispatches apple-judge and awwwards-judge in parallel, blind to each other, on a hero-driven surface — reduction vs. spectacle are two bars that can genuinely conflict, and judging one first can anchor the other. Reconciles both verdicts explicitly rather than letting one silently win. Use after design-review has passed, before calling a landing page or marketing surface done.
argument-hint: [optional: path or description of the surface to review]
---

# Aesthetic Gate

Reduction (`apple-judge`) and spectacle (`awwwards-judge`) are
different bars that can pull in opposite directions. Judging them
serially risks the second judgment anchoring on the first — decide a
page needs less, and you're primed to also downgrade whether it needs
a wow-moment; decide it needs a bigger moment, and you're primed to
wave through elements reduction would have cut. Dispatching both blind,
then reconciling explicitly, is what prevents that.

## 1. Gather context once

```bash
git diff $(git merge-base main HEAD)
```

If `git merge-base` fails (no local `main`), confirm the base branch
with the caller — `origin/main` is safer than a stale local one. If the
caller specifies a target instead (a path, a description), use that.

Confirm this has already passed `design-review` (or `/design-gate` if
not yet run) — this gate is a *higher* bar layered on top, not a
substitute for correctness.

## 2. Dispatch both, blind, in parallel

Dispatch `apple-judge` and `awwwards-judge` **in a single response,
concurrently**. Each gets the same source context from step 1. Neither
should see the other's output before forming its own verdict — that's
the entire point of dispatching them this way instead of running one
skill after the other in the same context.

If `subagent_type` dispatch fails because an agent isn't loaded yet,
fall back to `general-purpose`: read the agent's definition file
(`agents/apple-judge.md` or `agents/awwwards-judge.md`, relative to
this plugin) and have `general-purpose` execute it verbatim, with the
same "never modify any file — return only the report" instruction the
other orchestrating commands use, since `general-purpose` has write
tools the review agents don't.

Note: `awwwards-judge` will return `N/A` if the surface isn't
hero-driven (dashboards, utility UI). If it does, treat this as
`apple-judge`-only — there's no conflict to reconcile.

## 3. Reconcile

Read both verdicts.

- **No conflict** (both pass, or `awwwards-judge` returned `N/A`) →
  Report both score tables as-is. Done.
- **Conflict** — `apple-judge` flags something as removable/excessive
  that `awwwards-judge` is counting toward (or wants for) the
  wow-moment, or vice versa → Resolve per `CLAUDE.md` §3 and
  `apple-judge` §6.3: favor whichever the product's actual emotional
  register (`design-philosophy` §3) calls for, and **state explicitly
  which bar won and why** — don't quietly split the difference into
  something that clears neither bar fully.

## Output

Both score tables, followed by:

```
Conflict: none / resolved

[If resolved:] apple-judge flagged <X> as removable. awwwards-judge
counts <X> as part of the wow-moment. Register (design-philosophy §3):
<serious/playful, quiet/loud, ...>. Resolution: <which bar wins and
the one-sentence reason>.
```

Anything either agent flagged as needing human/rendered verification is
merged into one `## Needs human verification` list.
