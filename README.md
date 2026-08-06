# Claude Design System (CDSF)

**Status: complete — all 38 skills built.**

A production-grade Claude Code plugin: 38 skills, each a standalone
internal-handbook-style document that encodes the mindset, rules, and
review bar of a real specialist — a Design Director, a Staff Frontend
Engineer, a Motion Director, an Awwwards jury member. Not prompts —
philosophy, principles, hard rules, decision trees, anti-patterns,
checklists, and a scored self-review rubric for every one of them.

Drop this into any Claude Code project so Claude behaves like a
coordinated team of specialists instead of a single generalist
assistant.

## Install

**Quick (no marketplace):** copy `skills/*` into your project's
`.claude/skills/` — Claude Code picks them up automatically.

**As a proper plugin:**
```
/plugin marketplace add /path/to/claude-design-system
/plugin install claude-design-system@claude-design-system-marketplace
```

See `CLAUDE.md` for the full routing table — which skills to consult for
which kind of task, and the non-negotiables (nothing ships without its
review skill; tokens before raw values; Server Components first, etc.).

## Structure

```
claude-design-system/
├── .claude-plugin/
│   ├── plugin.json          # plugin manifest, all 38 skills registered
│   └── marketplace.json     # local marketplace catalog
├── CLAUDE.md                 # global operating rules + skill routing table
├── README.md                 # this file
└── skills/                   # all 38 skills, each with SKILL.md
    ├── 01-design-philosophy/
    ├── 02-design-tokens/
    ├── ...
    └── 38-performance-audit/
```

(`templates/`, `checklists/`, `references/`, `prompts/` exist as
placeholders for future expansion — starter project shapes, condensed
notes on external authorities like Refactoring UI/Apple HIG/Material 3,
and cross-cutting checklists. Not required for the skills to function.)

## The 38 skills

### Foundation — the taste and token layer everything else builds on
1. **Design Philosophy** — the mindset/taste filter all downstream design passes through
2. **Design Tokens** — the closed set of color, type, spacing, radius, shadow, motion values
3. **Layout System** — grid, whitespace, asymmetry, attention flow
4. **Typography** — hierarchy from weight/color/spacing, not size alone
5. **Color System** — systematic ramps, state colors, dark-mode tuning
6. **Spacing System** — inset/stack/section spacing roles and rhythm
7. **Iconography** — one icon language, label-unless-universal
8. **Visual Hierarchy** — the synthesis diagnostic (squint test, five-second test)

### Design — applying the foundation to real surfaces
9. **Component Design** — the six required properties every component needs
10. **Dashboard Design** — density and scanability for expert repeat users
11. **Landing Page Design** — argument-driven structure, not template defaults
12. **Mobile Design** — touch targets, thumb reach, content prioritization
13. **Responsive Design** — breakpoints as content decisions, structural reflow
14. **Dark Mode** — token remap, elevation via lightness, no pure black
15. **Data Visualization** — chart type follows the question, not novelty
16. **Empty States** — first-use / zero-results / cleared, each designed distinctly
17. **Forms** — field-necessity audits, validation timing, actionable errors
18. **Copywriting** — clarity over cleverness, one voice, contextual tone

### Motion — movement with a reason
19. **Motion Principles** — every animation answers a "why"
20. **Framer Motion** — variants, AnimatePresence, compositor-only properties
21. **GSAP** — timelines, ScrollTrigger, React-safe scoping
22. **Scroll Storytelling** — narrative budget, trigger-once vs. scroll-scrubbed
23. **Microinteractions** — trigger/rules/feedback/loop for high-frequency moments

### Engineering — building it right
24. **Staff Frontend Engineer** — architecture, derived state, effects-synchronize
25. **Next.js Architect** — Server/Client boundaries, rendering modes
26. **React Architect** — state placement, hook design, composition patterns
27. **TypeScript Expert** — discriminated unions, no `any`, strict mode
28. **Tailwind Expert** — no arbitrary values, cva for variants, semantic utilities
29. **Performance Engineer** — Core Web Vitals, measure-before-optimizing
30. **Accessibility Specialist** — WCAG AA as the floor, checked throughout
31. **Security Review** — never trust the client, validate at every boundary
32. **Testing** — behavior over implementation, the testing pyramid

### Review — the mandatory gates before anything ships
33. **Awwwards Judge** — the subjective spectacle bar for hero surfaces
34. **Design Review** — the scored, 10-category correctness gate
35. **Code Review** — the scored engineering gate (architecture/types/security/a11y)
36. **Product Review** — does this actually solve the problem, calibrated to reversibility
37. **UX Review** — end-to-end flow usability, not just per-screen design
38. **Performance Audit** — measured Core Web Vitals and bundle budgets, pass/fail

## How every skill is written

Every `SKILL.md` follows the same spine:

1. Purpose
2. Philosophy
3. Mental Models
4. Principles
5. Rules
6. Decision Trees
7. Best Practices
8. Anti-patterns
9. Examples (where most illustrative)
10. Checklists
11. Self-Review Rubric
12. References

Each skill also names its dependencies and what it feeds into, so the
routing in `CLAUDE.md` reflects a real dependency graph, not a flat list.
