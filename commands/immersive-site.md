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
   Either way that command's design-territories stage (its Phase
   2A-prime) runs in full — the Immersion Level changes how much
   visual surface a territory has to carry, never whether one gets
   chosen. See Step 5.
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
01-design-philosophy      (register + Product Argument — §3)
        ↓
63-design-territories     MANDATORY, and BEFORE art-director:
  §5.3 Category Default Analysis (this product's real category and its
       5 stock visual strategies, named before any territory exists)
        ↓
  ≥3 territories, divergent on BOTH the aesthetic axes (§6.1) and the
       thesis (§3) — no two arguing the same thing about the product
        ↓
  selection + Anti-Bias Check (§6.3) → design-direction.md
        ↓
  design-dna.md, Evidence Binding table filled FIRST (§5.2) — every
       decision citing an input that predates it
        ↓
45-art-director           (operationalizes the SELECTED territory;
                           it does not choose one)
        ↓
57-immersive-experience   (Experience Map — experience-architecture.md)
        ↓
Level 3+:  22-scroll-storytelling (mandatory Scroll Storyboard, per
           that skill's own trigger rule — this level is when it fires)
        ↓
Level 3-4: 66-cinematic-scroll-experience — ONLY if its §6.1 gate
           confirms the narrative depends on a continuous pre-rendered
           camera rather than discrete reveals. Expect it to say no;
           the transform-driven answer below is the usual one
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
`22-scroll-storytelling` only at Level 3+,
`66-cinematic-scroll-experience` only when a rendered camera chain is
genuinely the medium (its own §6.1), `61-localization-stress-test`
only if multi-locale. Use conditional routing, never activate every
skill blindly regardless of the selected level.

**Territories are not optional at any Immersion Level, and they come
before art direction, not after.** This chain previously opened at
`45-art-director`, which inverted `CLAUDE.md` §1.4's mandatory
ordering: art direction *operationalizes* a selected visual direction,
it does not choose one. Starting there means the direction gets decided
implicitly, by whatever the art-direction pass reaches for — and what
it reaches for, unconstrained, is the trained-in median for
"immersive," which is precisely the dark/cinematic/glow cluster
`64-ai-aesthetic-detector` exists to reject.

A high Immersion Level makes this *more* important, not less. Level 3-5
surfaces carry more visual surface area, more motion, and more
atmosphere — every one of which is somewhere a default can hide. An
immersive build with no territory stage is not a bolder design; it is
the genre median with a scroll sequence attached.

For agency, studio, and portfolio surfaces specifically, run
`63-design-territories` §5.3's Category Default Analysis with real
rigor: this is the most converged category on the web, and its stock
answers (oversized display type, custom cursor, horizontal scroll,
project thumbnail grid, vast whitespace, reveal-on-scroll) are
well-established enough that assembling them reads as ambition rather
than as the median. See `65-experience-strategist` §6's Agency/Studio
model — *"a services page that could belong to any competitor with the
logo swapped has failed this model regardless of how polished it
looks."*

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
