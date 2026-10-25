# Skill 02 — Design Tokens — §5.5 Elevation / Shadow craft notes and §5.7 Motion worked example

### 5.5 Elevation / Shadow

(The level list stays in `SKILL.md`; these are the craft notes that follow it.)

The three notes below are **craft guidance, not enforced values** — no
validator checks them, and the exact numbers are a register decision
(`design-philosophy` §3), not a recipe. Components still reference a
single `shadow-*` token regardless of how the stack is composed.

**Compose each level as a layered shadow, not one drop shadow.** A lone
`0 4px 12px rgba(0,0,0,0.15)` reads as a hard slab hovering over the
page. Depth comes from 2–3 stops per level: a tight, near-opaque
contact shadow (small offset, small blur) for where the element meets
the surface below, plus a wide, heavily blurred, low-opacity ambient
shadow for dispersed light. A quiet/premium register keeps every stop
shallow and low-contrast; a louder register can push the ambient stop
further.

**Tint shadows toward the brand hue rather than pure black.** Pure-black
or pure-gray shadows look muddy and cut-out against any surface that
isn't neutral. Mixing roughly 2–5% of the brand hue into each stop's
color makes elevation feel part of the same palette. This is a
qualitative nudge — the test is whether the shadow reads as integrated
or as dirt, not whether it hits a percentage.

**Map elevation tiers to interaction states, not to taste.** §9's
shadow-as-decoration anti-pattern covers static misuse; the dynamic
version is changing elevation arbitrarily on interaction. An element
rests at one tier, lifts one tier on hover to signal "pickable," and
drops to a lower or inset/`shadow-none` tier on press to signal
"pushed" — the movement through the scale mirrors the physical action.

---

### 5.7 Motion

(The duration, easing and spring tokens stay in `SKILL.md`; this is the worked example that follows them.)

Worked example: `spring-snappy` (stiffness 500) in a controlled register
→ damping = 0.85 × 2 × √500 ≈ 38 → very little overshoot. The same
`spring-snappy` tier in an energetic register → damping = 0.6 × 2 ×
√500 ≈ 27 → the same speed, but a visibly livelier settle. Same
mechanism, different personality — which ceiling to reach for is
`19-motion-principles`' Damping Ceiling decision (§3), tied directly to
`design-philosophy` §3's register axes. **Neither ceiling is the
default for every product** — defaulting every product to the
controlled/Apple-calibrated feel regardless of register is the exact
genericism failure this token system exists to prevent everywhere else
(§9).
