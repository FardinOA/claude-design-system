# Skill 64 — AI Aesthetic Detector: §11 References

## 11. References

- `63-design-territories` — the territory record this skill checks the
  shipped design against, and the stage the RE-IMAGINE trigger (§6.2)
  returns to; its §5.4 is the territory-stage counterpart to this
  skill's §4.1.
- `05-color-system` §3, §6, §7 — where a gradient, glow, or saturated
  accent's execution (color relationships, palette coherence, explicit
  purpose/placement/intensity) is actually specified, the evidence
  §4.1's "intentional" classification checks against.
- `34-design-review`, `33-awwwards-judge` §3 (Genre Comparison Test) / `/aesthetic-gate` §24.2 — the distinctiveness
  and genre-comparison disciplines this skill draws evidence from
  rather than re-deriving.
- `01-design-philosophy` §8, §9 (Anti-patterns/Examples) — the original
  ad hoc version of the template-shape observation this skill scores
  systematically.
- `19-motion-principles` — the "why did this move" test behind Cluster
  3 (§4).
- `commands/aesthetic-gate.md` §6 — where this skill's post-build run
  is invoked as part of the closed review loop; that section defers to
  this skill's cluster list rather than maintaining its own copy.
- `templates/design-dna-template.md` — the document Section A/B checks
  are run against for "was this earned."

---

**Previous skill:** `63-design-territories` — produces the territory
record and Design DNA this skill checks against, and the destination
this skill's REJECT verdict returns to.
**Used by:** `commands/aesthetic-gate.md` §6 (post-build gate),
`commands/landing-page.md` / `marketing-site.md` / `dashboard.md` /
`saas-product.md` (their "Avoid AI Defaults" rules point here instead
of each keeping an independent list).

---

## Header fields (moved from the top of SKILL.md)

**Depends on:** `63-design-territories` (`design-territories.md`'s
rejected alternatives are the evidence this skill checks the shipped
result against), `34-design-review` and `33-awwwards-judge` (their
distinctiveness/genre-comparison findings are inputs here, not a
competing rubric).

**Feeds into:** `/aesthetic-gate` §6 and §13-equivalent checks, the
"Avoid AI Defaults" rule already present in `commands/landing-page.md`,
`commands/marketing-site.md`, `commands/dashboard.md`, and
`commands/saas-product.md` (this skill is their shared detection logic
rather than four slightly-drifted copies of the same list).
