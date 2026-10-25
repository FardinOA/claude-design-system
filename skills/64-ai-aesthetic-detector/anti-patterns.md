# Skill 64 — AI Aesthetic Detector: §8 Anti-patterns

## 8. Anti-patterns (this skill's own failure modes)

- **Self-certification.** The author runs this skill on its own
  output in the same context and records PASS. Four of five
  cold-start runs did exactly this — 0/N on every cluster, "PASS", no
  re-imagine — while producing the same design as each other
  (`tests/logs/09-repetition-log-2026-09-05-regression.md`, finding
  3). The verdict comes from `agents/genericness-detector.md`,
  dispatched blind; an inline run is a self-review and is labeled as
  one.
- **Certifying by complement.** Treating "no cluster matched" as
  evidence of distinctiveness. An enumerated list certifies whatever
  is not on it; §5 Q9 and the Swappable Design Test are the checks
  that do not, and a PASS rests on them.
- **Flagging on a single element.** Rejecting a design because it uses
  dark mode, or a gradient, or a pill, in isolation — the whole point
  of §4 is combination scoring, not element-banning.
- **Skipping §4.1 and counting expressive/material members on sight.**
  Treating a dark surface, gradient, glow, or glass card as a hit the
  moment it's visible, without checking whether it's executed with a
  defined role and controlled intensity — this reintroduces exactly the
  blacklist behavior §4.1 exists to replace with contextual judgment.
- **False-negative from a surface-only fix.** Accepting a resubmission
  because the flagged gradient's hue changed, without re-checking
  whether the structural cluster members are still present (§6.2's
  worked BAD example).
- **Rubber-stamping because it "looks nice."** Passing §5's questions
  without an actual comparison (§7) behind each answer — "distinctive"
  has to be demonstrated against something, not asserted.
- **Treating this skill as a one-time gate.** Running it only at final
  `/aesthetic-gate` and never against the selected territory before
  build (§1's "(a)" trigger) — by the time implementation is done,
  fixing a structural problem is far more expensive than catching it
  at territory selection.
- **Inventing a genre-comparison set** instead of saying references
  weren't available (mirrors `33-awwwards-judge`'s own rule against
  fabricating comparisons).
- **Skipping the Re-Imagine trigger because it's inconvenient.**
  Recording a REJECT verdict and shipping anyway without running §6.2
  — the verdict is only useful if it's acted on.
