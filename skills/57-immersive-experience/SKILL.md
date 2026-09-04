---
name: immersive-experience
description: Use this skill as the primary orchestrator whenever a project might warrant cinematic marketing, scroll-driven storytelling, or a spatial/3D experience — before any of that gets built. Determines whether immersion is warranted at all, selects an explicit Immersion Level (0-5), and routes to the specific existing skills (art-director, scroll-storytelling, motion-craft, webgl-3d, …) that implement that level. Never defaults to Level 5. Trigger on requests like "make this immersive," "cinematic landing page," "Awwwards-level experience," "scroll-driven story," "interactive product showcase" — even if the user doesn't name this skill directly. Immersion that doesn't answer a comprehension, storytelling, engagement, or conversion question is decoration, not immersion — simplify instead.
---

# Skill 57 — Immersive Experience

**Role modeled:** Experience Director — the orchestration layer above
individual craft skills, responsible for deciding *whether* and *how
much* immersion a project warrants before any craft skill executes
**Consulted:** after the Product Intelligence chain
(`41-product-strategist` → `42-ux-researcher` → `43-information-
architect` → `44-product-psychology`) and `business-context.md` exist,
before `01-design-philosophy`/`45-art-director` begin visual work
**Depends on:** `business-context.md`/`product-spec.md`
(`CLAUDE.md` §1.2 — the business objective this skill's Immersion
Level selection must serve), `01-design-philosophy` §3 (the Attention
Budget every immersive decision is checked against)
**Feeds into:** `45-art-director`, `22-scroll-storytelling`,
`50-motion-craft`, `51-motion-implementation`, `53-apple-fluid-motion`,
`58-webgl-3d`, `59-immersive-performance`, `60-immersive-accessibility`
— this skill decides which of these activate and at what intensity, it
does not replace what any of them do

This `SKILL.md` holds the orchestration judgment (level selection,
routing, the wow budget). Fourteen satellite files hold the per-topic
depth:

| File | Covers |
|---|---|
| `immersive-principles.md` | Immersion vs. decoration, narrative before effects, pacing, contrast, silence |
| `experience-architecture.md` | The section-by-section Experience Map (business goal, user goal, emotional state, interaction, transition per section) |
| `cinematic-composition.md` | Scale, depth, negative space, focal hierarchy within a single frame/section |
| `spatial-composition.md` | 2D/layered/z-axis depth, and which implementation technology (CSS/SVG/Canvas/WebGL) fits |
| `interaction-choreography.md` | The Trigger→Anticipation→Action→Response→Transformation→Settle sequence for a single interaction |
| `scroll-experience.md` | How this skill collaborates with `22-scroll-storytelling` and the motion skills — not a duplicate of either |
| `attention-management.md` | The attention hierarchy (primary/supporting/ambient/decorative) and motion contrast |
| `sensory-hierarchy.md` | Which channel (type, color, motion, depth, sound) dominates per section |
| `narrative-reveal.md` | Progressive disclosure as a narrative arc (unknown → curiosity → … → action) |
| `immersive-navigation.md` | Keeping users oriented — persistent nav, escape routes, reduced-motion nav |
| `transition-design.md` | Transitions between sections/scenes/states, each with a stated communicative reason |
| `progressive-disclosure.md` | Revealing complexity gradually without sacrificing usability, for data-heavy/technical products |
| `wow-budget.md` | The attention/complexity budget per section — quiet → build → wow → quiet |
| `graceful-degradation.md` | Desktop/tablet/mobile/reduced-motion/low-power/no-JS experience tiers |

---

## 1. Purpose

Individual craft skills (`art-director`, `scroll-storytelling`,
`motion-craft`, `webgl-3d`) each know how to execute a technique. None
of them decides whether a project should be cinematic, scroll-driven,
or spatial in the first place, or how far to push it. This skill is
that decision layer — it determines whether immersion is warranted,
selects an explicit intensity level, and routes to whichever craft
skills that level actually requires, so that "make it immersive" never
turns into every technique applied at once by default.

---

## 2. Philosophy

**Immersion is a communication system, not an effects collection.**
Every immersive decision answers at least one of: does it improve
comprehension, storytelling, product demonstration, emotional
engagement, brand identity, discovery, conversion, or does it make a
complex concept easier to understand. An effect that answers none of
these is decoration — simplify the interaction, regardless of how
technically impressive it is.

**The goal is not maximum immersion — it's the right level.** A
conventional business UI (Level 0) executed with total clarity is a
complete success, not a fallback for "couldn't make it fancier." The
level is a decision this skill makes deliberately per project, never a
default to reach for the highest number available.

**Never default to Level 5.** WebGL/3D is the most expensive rung of
every ladder this plugin defines (`58-webgl-3d`'s Medium Ladder
included) — engineering cost, GPU cost, accessibility risk, bundle
size. It is selected because the experience genuinely needs it, never
because it's available.

---

## 3. Mental Models

**The Immersion Scale.** Six explicit levels, selected deliberately
before implementation — never inferred after the fact from whatever
got built:

```text
LEVEL 0 — Conventional UI
  Standard business/product UI. No cinematic ambition. This is a
  correct, complete choice for most dashboards and utility products.

LEVEL 1 — Enhanced motion
  Microinteractions, hover/focus polish, standard page transitions.
  19-motion-principles / 23-microinteractions territory.

LEVEL 2 — Cinematic marketing
  Deliberate art direction, composition, typography-as-visual-mass.
  45-art-director territory; no mandatory scroll-driven sequence.

LEVEL 3 — Scroll-driven storytelling
  A real narrative sequence across scroll position.
  22-scroll-storytelling is mandatory at this level (its own trigger
  rule already requires it — this level names when that trigger fires).

LEVEL 4 — Interactive spatial experience
  Layered depth, camera-like framing, spatial navigation — via CSS/SVG/
  Canvas per spatial-composition.md, not yet requiring WebGL.

LEVEL 5 — Full WebGL / 3D experience
  Real 3D space, per 58-webgl-3d. Reserved for when Level 4's
  CSS/SVG/Canvas techniques genuinely can't deliver the effect —
  58-webgl-3d's own Medium Ladder (§3) is the authority on this
  boundary; this skill never overrides it upward.
```

**The Wow Budget.** Not every section earns the same intensity — see
`wow-budget.md`. The Attention Budget (`design-philosophy` §3) applied
across a whole experience, with an explicit rhythm: quiet → build →
wow → quiet → discovery → conversion, never sustained maximum
intensity throughout.

**The Experience Map.** Every major section gets an explicit row —
business goal, user goal, emotional state, interaction, transition,
exit condition — before implementation, not reconstructed afterward.
See `experience-architecture.md`.

---

## 4. Principles

1. **Select an explicit Immersion Level (§3) before implementation** —
   never let the level emerge implicitly from whichever techniques got
   reached for.
2. **Never default to Level 5.** Climbing to WebGL/3D requires ruling
   out Levels 0-4 first, per `58-webgl-3d`'s own Medium Ladder.
3. **Every immersive decision answers a stated purpose** (§2's list) —
   an effect with no answer gets simplified, not kept "because it
   looks impressive."
4. **This skill orchestrates existing craft skills — it doesn't
   reimplement them.** Scroll sequencing is still `22-scroll-
   storytelling`'s job; 3D is still `58-webgl-3d`'s job. This skill
   decides whether and how intensely they're invoked.
5. **Business alignment gates every level above 0** — the Experience
   Map's business-goal column must be filled in before a section's
   emotional-state or interaction columns matter.

---

## 5. Rules

- Never select an Immersion Level higher than the project's business
  objective and `business-context.md` constraints justify.
- Never let a project reach Level 5 (WebGL) without `58-webgl-3d`'s
  own Decision Tree §6.1 independently confirming it — this skill's
  level selection is necessary, not sufficient, for that jump.
- Never apply every craft skill at once regardless of level — Level 2
  does not need `58-webgl-3d`; Level 1 does not need
  `22-scroll-storytelling`.
- Never skip the Experience Map (`experience-architecture.md`) before
  implementation on Level 2 and above.
- Never treat "the user asked for something impressive" as sufficient
  justification for a level — trace it back to a business objective
  in `business-context.md` first.
- Never let accessibility or performance requirements (`60-immersive-
  accessibility`, `59-immersive-performance`) be treated as
  negotiable in exchange for a higher level.

---

## 6. Decision Trees

### 6.1 "What Immersion Level does this project warrant?"
```
Is there a stated business reason (comprehension, storytelling,
product demonstration, brand identity, conversion) that a
conventional UI would genuinely under-serve?
├─ No → LEVEL 0. This is a complete, correct answer — do not treat it
│  as a lesser outcome.
└─ Yes → does the reason require a real narrative sequence unfolding
   over scroll (not just a polished single view)?
   ├─ No → is deliberate art direction / composition / cinematic
   │  framing enough to serve it?
   │  ├─ Yes → LEVEL 2
   │  └─ No, motion polish alone is enough → LEVEL 1
   └─ Yes → LEVEL 3 (mandatory: 22-scroll-storytelling). Does the
      narrative need spatial/layered depth beyond what flat sections
      with scroll-driven motion deliver?
      ├─ No → stop at LEVEL 3
      └─ Yes → LEVEL 4. Does 58-webgl-3d's own Decision Tree §6.1
         confirm real 3D space is required (not deliverable via
         CSS/SVG/Canvas)?
         ├─ No → stop at LEVEL 4
         └─ Yes → LEVEL 5
```

### 6.2 "Is a specific immersive technique earning its place?"
```
Does this technique answer at least one of: comprehension,
storytelling, product demonstration, emotional engagement, brand
identity, discovery, conversion, making complexity easier to
understand?
├─ No → simplify the interaction. This is decoration.
└─ Yes → state which one, explicitly, before building it.
```

---

## 7. Best Practices

- State the selected Immersion Level in the project's
  `business-context.md` or the implementing command's output — it
  should be visible and reviewable, not an implicit outcome.
- Build the Experience Map (`experience-architecture.md`) before any
  visual work starts, the same discipline `22-scroll-storytelling`
  already requires of its Scroll Storyboard for Level 3+.
- Re-check the selected level after Phase 1B-style scope challenges
  (`commands/landing-page.md`) — a level chosen before requirements
  gathering may not survive contact with the actual scope.
- Prefer the lowest level that genuinely serves the business objective
  — a Level 2 execution done exceptionally well outperforms a
  mediocre Level 4.

---

## 8. Anti-patterns

- **Immersion by default.** Reaching for cinematic/scroll/spatial
  treatment because the brief said "premium" or "award-winning,"
  without a stated business reason.
- **Level creep.** Starting at a justified Level 2 and accumulating
  Level 3/4 techniques piecemeal without ever re-deciding the level
  explicitly.
- **Maximum intensity throughout.** Every section built at "wow"
  intensity — see `wow-budget.md`; this reads as noise, not immersion.
- **Orchestrator as reimplementation.** This skill's own guidance
  re-deriving what `22-scroll-storytelling` or `58-webgl-3d` already
  own, instead of routing to them.
- **Level selected after the fact.** Building first, then describing
  whatever got built as "Level 4" to justify it — the level is a
  before-implementation decision (§4, Principle 1).

---

## 9. Examples

**Fails (level creep, no stated reason):**
> Brief: "internal analytics dashboard for our ops team." Delivered:
> a scroll-driven hero with parallax data visualizations and a 3D
> rotating logo. No business reason for any of it — ops teams need
> Level 0 density and speed, not spectacle.

**Passes (deliberate, justified level selection):**
> Brief: "landing page for a new spatial-audio headphone, launch
> moment." Business objective: communicate a genuinely hard-to-explain
> product benefit (3D soundstage) visually. Selected level: 4
> (interactive spatial experience, via layered CSS/Canvas depth — no
> WebGL, since `58-webgl-3d` §6.1 didn't confirm real 3D was needed
> for this specific effect). Stated reason: the spatial metaphor *is*
> the product's core value proposition, not decoration on top of it.

---

## 10. Checklists

- [ ] Immersion Level (§3) selected explicitly and stated, not implied
      by whatever got built
- [ ] Level selection traces to a specific `business-context.md`
      objective, not "make it impressive"
- [ ] Experience Map built before implementation (Level 2+)
- [ ] Every individual immersive technique passes Decision Tree §6.2
- [ ] Wow Budget (`wow-budget.md`) assigned per section — not uniform
      maximum intensity
- [ ] If Level 5 was reached, `58-webgl-3d` §6.1 independently
      confirmed it, not just this skill's own level selection
- [ ] `60-immersive-accessibility` and `59-immersive-performance`
      requirements were not treated as negotiable for a higher level

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Level justification | Immersion reached for by default, no stated business reason | Level explicitly selected and traced to `business-context.md` |
| Technique discipline | Effects applied because available | Every technique passes the "does it communicate something" gate (§6.2) |
| Intensity pacing | Maximum spectacle throughout | Wow Budget rhythm (quiet → build → wow → quiet) applied |
| Orchestration discipline | Skill reimplements scroll/3D/motion logic inline | Routes to `22-scroll-storytelling`/`58-webgl-3d`/motion skills; doesn't duplicate them |
| Business alignment | No traceable connection to a business objective | Experience Map's business-goal column filled and honored per section |

---

## 12. References

- `business-context.md`, `product-spec.md` (`CLAUDE.md` §1.2) — the
  business objective every Immersion Level selection must trace back
  to.
- `01-design-philosophy` §3 — the Attention Budget this skill's Wow
  Budget model is a whole-experience application of.
- `22-scroll-storytelling` — owns scroll choreography outright; this
  skill decides *when* Level 3 applies, never re-derives *how*.
- `45-art-director` — owns atmosphere/mood/depth for Level 2+; this
  skill routes to it, doesn't duplicate its Decision Stacks.
- `58-webgl-3d` §3, §6.1 — the sole authority on whether Level 5 is
  actually warranted; this skill's own level selection is necessary
  but not sufficient for reaching it.
- `66-cinematic-scroll-experience` — the Level 3-4 production layer for
  a scroll-scrubbed pre-rendered camera chain; reached only when its
  own §6.1 gate confirms the narrative depends on continuous spatial
  travel, and only after `22-scroll-storytelling`'s storyboard and
  `design-dna.md` exist. Its §6.3 draws the boundary between an
  authored camera path and `58-webgl-3d`'s real-time scene.
- `59-immersive-performance`, `60-immersive-accessibility` — the
  non-negotiable requirements every level above 0 is checked against.
- `33-awwwards-judge` — reviews the shipped result's narrative craft
  and (on Level 5) spatiality; this skill's level selection happens
  long before that review.
