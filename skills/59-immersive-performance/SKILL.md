---
name: immersive-performance
description: Use this skill whenever an experience built via 57-immersive-experience or 58-webgl-3d needs its performance requirements defined and enforced — not as a post-launch audit, but before and during implementation. Extends 29-performance-engineer/38-performance-audit's measure-don't-assume discipline to animation frame rate, WebGL frame budget, mobile-specific constraints, and device-adaptive quality scaling. Trigger whenever Level 2+ immersive work (per 57-immersive-experience) is being built, especially anything WebGL/3D or scroll-driven. Visual ambition never gets to destroy usability — this skill is where that trade gets enforced with numbers, not vibes.
---

# Skill 59 — Immersive Performance

This `SKILL.md` holds the budget-setting and enforcement judgment.
Seven satellite files hold the per-topic depth:

| File | Covers |
|---|---|
| `performance-budget.md` | Explicit targets: load, JS, images, fonts, WebGL assets, frame rate, memory, interaction latency |
| `asset-loading.md` | Lazy/progressive loading strategy for immersive-specific assets |
| `animation-performance.md` | Frame-budget discipline for CSS/JS animation at immersive scale (many concurrent animated elements) |
| `webgl-performance.md` | The GPU-specific budget layer, coordinating with `58-webgl-3d`'s own performance rules rather than duplicating them |
| `mobile-performance.md` | Mobile-specific constraints — thermal throttling, battery, variable GPU tiers |
| `adaptive-quality.md` | Device-capability-driven quality scaling (high-end/mid-range/low-end/reduced-motion tiers) |
| `runtime-monitoring.md` | Detecting and responding to performance degradation live, not just at build/QA time |

**Role modeled:** Performance engineer specializing in animation- and
GPU-heavy experiences
**Consulted:** alongside `57-immersive-experience` from Level 2
upward, and mandatory once `58-webgl-3d` is in scope
**Depends on:** `29-performance-engineer`, `38-performance-audit` (the
measure-don't-assume discipline this skill extends to animation/GPU
work), `58-webgl-3d` §3's GPU Performance Budget (this skill's
`webgl-performance.md` coordinates with, not replaces, that)
**Feeds into:** `62-immersive-visual-qa` (verifies these budgets were
actually met), `/aesthetic-gate` §18 (Performance)

---

## 1. Purpose

`29-performance-engineer` and `38-performance-audit` already own Core
Web Vitals discipline generally. Immersive experiences add failure
modes those skills weren't written with in mind at full depth — dozens
of concurrently animated elements, GPU-bound rendering, and asset
weight from 3D models/textures/video. This skill is where that
additional surface area gets an explicit, enforced budget rather than
becoming a footnote of a generic performance pass.

---

## 2. Philosophy

**Treat performance as part of design, not an afterthought.** A
budget stated after the experience is built is a post-hoc audit,
frequently too late to fix cheaply. State it before implementation,
alongside the Immersion Level selection (`57-immersive-experience`
§3), so the level chosen is one the budget can actually support.

**Visual ambition never destroys usability.** Per this plugin's
priority hierarchy (`CLAUDE.md` §3), performance outranks aesthetic
quality. An immersive experience that scores well on
`33-awwwards-judge` but drops frames on real hardware has failed a
higher-priority bar than the one it passed.

---

## 3. Mental Models

**The Budget-First Sequence.** State numeric targets (§`performance-
budget.md`) before building, the same discipline `58-webgl-3d`'s GPU
Performance Budget already requires for the 3D-specific case, applied
to the whole immersive surface.

**Adaptive, Not Binary.** The choice isn't "full experience" vs.
"no experience" — see `adaptive-quality.md`. Most devices fall between
best-case and worst-case; scale quality continuously rather than
building two fixed versions.

**Real Hardware Over Dev Machines.** A discrete-GPU development laptop
is not representative. Every budget in this skill is verified against
real mid-tier and low-tier hardware, per `38-performance-audit`'s
"local machine feels fast is not evidence" rule.

---

## 4. Principles

1. **State numeric performance targets before implementation** — see
   `performance-budget.md`.
2. **Test on real mid-tier and low-tier hardware**, not just a
   development machine.
3. **Scale quality adaptively** rather than shipping one fixed
   experience regardless of device capability.
4. **Coordinate with, don't duplicate, `58-webgl-3d`'s own performance
   rules** — this skill is the broader immersive-experience layer;
   WebGL-specific GPU budget detail still lives in that skill.
5. **Performance regressions block release** the same way any other
   `/aesthetic-gate` blocking finding does — never shipped as "a known
   tradeoff for the visual quality."

---

## 5. Rules

- Never ship an immersive experience without a stated frame-rate
  target and measured result against it.
- Never treat a development-machine "feels smooth" as sufficient
  evidence — profile on real mid-tier hardware.
- Never let asset weight (models, textures, video, fonts) grow without
  a stated budget checked at build time.
- Never apply the same quality tier to every device — see
  `adaptive-quality.md`.
- Never let a performance finding get overridden by an aesthetic one —
  per `CLAUDE.md` §3's priority hierarchy, performance outranks
  aesthetic quality by default.

---

## 6. Decision Trees

### 6.1 "Does this immersive surface need its own performance budget beyond the standard one?"
```
Is this Level 2+ per 57-immersive-experience, with more than a
handful of concurrently animated elements, or any WebGL/3D content?
├─ No → 29-performance-engineer's standard budget is sufficient.
└─ Yes → this skill's performance-budget.md applies; if WebGL/3D is
   involved, webgl-performance.md and 58-webgl-3d §3 both apply.
```

---

## 7. Best Practices

- Set the performance budget alongside the Immersion Level selection,
  not after implementation.
- Profile early and continuously, not only right before launch — a
  budget violation caught mid-build is cheap to fix; caught at launch,
  it usually means cutting content that was already relied upon.
- Prefer CSS/compositor-only properties for the highest-frequency
  animated elements (per `50-motion-craft`), reserving JS-driven
  animation for cases that genuinely need it.

---

## 8. Anti-patterns

- **Performance as a final pass.** Budget defined, if at all, only
  after the experience is fully built.
- **Dev-machine-only testing.** Every performance claim verified only
  on the machine it was built on.
- **Fixed quality regardless of device.** One experience shipped
  identically to a flagship phone and a five-year-old mid-tier device.
- **Aesthetic override.** A measured performance regression accepted
  "because it looks so much better" without executive/user sign-off
  on that explicit tradeoff, contradicting `CLAUDE.md` §3's default
  ordering.

---

## 9. Examples

**Fails:** A scroll-driven hero with a WebGL particle field, no stated
particle-count budget, tested only on the engineer's M-series laptop,
shipped at 15fps on a representative mid-tier Android device.

**Passes:** Same hero, particle count capped and profiled against a
stated 60fps target on a mid-tier Android reference device, with an
`adaptive-quality.md`-driven reduced-particle tier for lower-end
devices detected at runtime.

---

## 10. Checklists

- [ ] Numeric performance targets stated before implementation
      (`performance-budget.md`)
- [ ] Profiled on real mid-tier and low-tier hardware, not just a dev
      machine
- [ ] Adaptive quality tiers implemented and tested
      (`adaptive-quality.md`)
- [ ] WebGL-specific budget coordinated with `58-webgl-3d` §3, not
      duplicated or contradicted
- [ ] No performance finding overridden by an aesthetic preference
      without explicit sign-off

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Budget discipline | No stated targets, or stated only after building | Numeric targets stated before implementation |
| Hardware realism | Dev-machine-only testing | Profiled on real mid-tier/low-tier hardware |
| Adaptivity | One fixed experience for every device | Quality scales per device capability |
| Priority discipline | Performance regression accepted for aesthetics silently | Regressions blocked or explicitly, visibly signed off on |

---

## 12. References

- `29-performance-engineer`, `38-performance-audit` — the general
  performance discipline this skill extends to immersive-specific
  cases.
- `58-webgl-3d` §3, `asset-optimization.md` — the WebGL-specific
  budget this skill's `webgl-performance.md` coordinates with.
- `57-immersive-experience` §3 — the Immersion Level whose budget this
  skill enforces.
- `CLAUDE.md` §3 — the priority hierarchy that places performance
  above aesthetic quality by default.
