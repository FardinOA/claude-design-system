# Immersive Site

The entry point for any project that might warrant cinematic,
scroll-driven, spatial, or 3D treatment — landing pages, marketing
sites, and product-showcase surfaces where `57-immersive-experience`
Level 2+ is a live possibility, not yet decided.

This command does not reimplement `/landing-page` or
`/marketing-site`'s requirements-gathering and design-system routing —
once the Immersion Level is selected, it hands off to whichever of
those commands matches the actual surface type, with the level and
Experience Map as inputs those commands consume. Use `/landing-page`
or `/marketing-site` directly when immersion clearly isn't in question
(a straightforward SaaS landing page, explicitly requested as
conventional) — this command exists for the case where the answer
isn't decided yet.

---

## Sequence

```text
1. business-context.md / product-spec.md          (CLAUDE.md §1.2 —
   run the Product Intelligence chain first if not already done)
2. 57-immersive-experience                          Immersion Level
   selection (§6.1) — the level this whole build routes on
3. templates/immersive-experience-spec.md          filled out, Level 2+
4. Hand off to the matching existing command:
     Level 0-1  → /landing-page or /marketing-site or /dashboard,
                  run exactly as those commands already specify
     Level 2+   → same command, PLUS the immersive routing below
5. (Level 2+ only) Immersive routing layered onto that command's
   normal design-system chain — see below
6. Implementation
7. commands/immersive-gate.md  (which itself runs /aesthetic-gate in
   full — see that command's own Rule)
```

---

## Step 2 — Immersion Level selection

Run `57-immersive-experience` §6.1's Decision Tree against
`business-context.md`. State the level and the one-sentence business
reason. Never default to Level 5 — the tree only reaches it if every
lower level was explicitly ruled out.

## Step 5 — Immersive routing (Level 2+ only)

Layered onto whichever command (`/landing-page`/`/marketing-site`/
`/dashboard`) matches the actual surface, in addition to that
command's own normal chain — not a replacement for it:

```text
(41-product-strategist → 42-ux-researcher → 43-information-architect
 → 44-product-psychology, if not already done)
        ↓
45-art-director
        ↓
57-immersive-experience   (Experience Map — experience-architecture.md)
        ↓
Level 3+:  22-scroll-storytelling (mandatory Scroll Storyboard, per
           that skill's own trigger rule — this level is when it fires)
        ↓
50-motion-craft → 51-motion-implementation → (21-gsap or
20-framer-motion per the implementation fork) → 52-motion-vocabulary
(for naming) → 53-apple-fluid-motion (gesture-driven elements only)
        ↓
Level 4+:  spatial-composition.md's technology selection
        ↓
Level 5:   58-webgl-3d — ONLY once its own Decision Tree §6.1
           independently confirms real 3D is required
        ↓
59-immersive-performance  (budget stated before implementation)
        ↓
60-immersive-accessibility  (checked throughout, not appended after)
        ↓
61-localization-stress-test  (if business-context.md §2 declares
                               multiple locales)
        ↓
staff-frontend-engineer → accessibility-specialist → seo →
performance-engineer            (the underlying command's own chain
                                  continues normally from here)
```

Not every step fires at every level — `58-webgl-3d` only at Level 5,
`22-scroll-storytelling` only at Level 3+, `61-localization-stress-test`
only if multi-locale. Use conditional routing, never activate every
skill blindly regardless of the selected level.

## Step 7 — Gate

Level 0-1: the underlying command's own handoff to `/aesthetic-gate`
applies unchanged. Level 2+: hand off to `commands/immersive-gate.md`
instead, which itself runs `/aesthetic-gate` in full — see that
command for why this isn't a second, competing gate.

---

## Rule

This command's only job is deciding the level and routing correctly
once it's decided — every actual design/engineering/review step still
belongs to the skill or command that already owns it. Do not
duplicate `/landing-page`'s Phase 1-4 structure here; hand off to it.
