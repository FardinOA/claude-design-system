# Output Ledger — bundled tier

What this framework has already produced, one entry per `design-dna.md`,
read by `validators/output-ledger.sh query` as a **second attractor**
(`63-design-territories` §5.5 step 5, `64-ai-aesthetic-detector` §5 Q10).

This is negative data. An entry says "the pipeline has already landed
here", never "land here". Nothing in this directory is a candidate, an
example or evidence for a visual decision (`CLAUDE.md` §8.1). Citing a
ledger entry in Evidence Binding fails the same way citing
`references/knowledge/` does.

## Why it exists

`tests/logs/09-repetition-log-2026-10-26.md`: four of five clean runs of
one brief matched each other on canvas, button, display face and
narrative. Each run had honestly scored only 2–4/7 against its own
Attractor Declaration. The declaration describes the *model's* default.
What converged was the *framework's* default, which no single run can
see because it never sees the other runs. The ledger is how it sees them.

## Tiers

| Tier | Path | Written by |
|---|---|---|
| bundled | `references/ledger/` (this directory) | hand, from `tests/logs/` |
| user | `~/.claude/sudo-designer/ledger/` (`SUDO_DESIGNER_LEDGER_HOME`) | the PostToolUse hook, on every `design-dna.md` write |
| project | `<project>/.sudo-designer/ledger/` | hand, optional |

## The seeds

The `seed-09-*` entries are the ten runs recorded in
`tests/logs/09-repetition-log-2026-09-05-regression.md` and
`-2026-10-26.md` for benchmark brief 09, keyed by that brief's text
(`output-ledger.sh key`). Values and `forced`/`open` tags come from the
logs' own verdicts: the passport→ARC narrative was evidence convergence,
so it is `forced`. The cool canvas, the ink button, the display face and
the 09-05 warm-paper shape were not, so they are `open`.

Add a seed only from a logged benchmark run, and only with the log's own
verdict as the tag. A seed written from imagination is an invented
attractor and teaches the detector to fight a default that never existed.

## Entry format

```text
# Output Ledger entry
entry:          id (hash of the DNA's path, or seed-<brief>-<date>-r<n>)
recorded:       YYYY-MM-DD
status:         draft | approved
source:         path the fingerprint came from
brief-key:      output-ledger.sh key "<brief text>"
product:        product slug
category:       the DNA's Category Default Analysis line
canvas … effects:   value | forced: <evidence row>   or   value | open
```

An `approved` entry for the same product is the user's accepted brand.
`query` lists it apart, as brand evidence the user can confirm, not as an
attractor.
