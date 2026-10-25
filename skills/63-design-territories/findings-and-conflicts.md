# Skill 63 — Design Territories: findings and conflicts (§5.4 fix guidance, §6.4)

### 5.4 Expressive/Material Execution Check — after a finding

Only the second case is a finding, and even then the fix is almost
never "remove the technique" — it's usually "give it the role,
consistency, and relationships it's currently missing." A territory is
free to be genuinely atmospheric, dark, saturated, or heavily gradient-
driven when that's the coherent system this product calls for; the
15-field treatment (§6.2, fields 5 and 8) is where that system gets
written down, and `05-color-system` §3 and §7 are where a gradient or
glow gets specified with the same rigor as any other design decision
(purpose, placement, color stops, intensity, scale, interaction with
surfaces and typography, responsive behavior) rather than left as a
vibe.

### 6.4 "Does a downstream discovery contradict the Design DNA?"

```
Does `art-director`, `design-tokens`, `component-design`, or any later
skill discover that what it's building contradicts design-dna.md — a
material/imagery direction that doesn't fit the actual content, a
motion register the DNA didn't anticipate, a constraint that makes a
requested feature impossible as specified?
├─ Yes → Do not silently pick a side. Raise:
│   "DESIGN DNA CONFLICT — design-dna.md §[section] says X. [The
│   specific thing encountered] requires Y. These conflict because
│   [reason]. Which should win?"
│   The user resolves it. Append the resolution to design-dna.md's
│   Amendment Log (add one if the document doesn't have one yet,
│   mirroring product-spec-template.md §6) — never overwrite the
│   original section silently.
└─ No → Proceed; design-dna.md governs.
```
