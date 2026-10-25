# 50-motion-craft — §12 References

## 12. References

- `19-motion-principles` — the "why" layer this skill's "how" serves;
  every animation this skill helps implement must already have passed
  that skill's purpose test.
- `51-motion-implementation` — the construction skill that actually
  writes the code, running a build sequence that cites this skill's
  tables rather than re-deriving them; consult that skill when the task
  is "build this animation," not "what value should I use."
- `52-motion-vocabulary` — the reverse-lookup glossary for naming an
  effect described in feel rather than technical terms; consult that
  skill when the task is "what is this called," not "what value should
  I use."
- `20-framer-motion`, `21-gsap` — the library-specific implementation
  skills this one supplies exact duration/easing/spring values for.
- `53-apple-fluid-motion` — the deeper, gesture-specific layer for
  anything a user can grab mid-flight (drag, swipe, sheets); this skill
  covers standard, non-interruptible UI motion, that one covers springs
  as the default, velocity handoff, and momentum projection.
- `54-motion-opportunity-audit` — the read-only sweep that finds
  candidates for this skill's tables to begin with; it gates every
  candidate against this skill's frequency/duration model before
  reporting it.
- `/improve-animations` (`commands/improve-animations.md`) — audits
  already-shipped motion across a codebase; every one of its 8 audit
  categories cites this skill's values rather than re-deriving them.
- `23-microinteractions` — the trigger/rules/feedback/loop structure;
  this skill is where that structure's actual timing values come from.
- `09-component-design` — states (hover/focus/active/loading) this
  skill's button/popover/tooltip techniques attach motion to.
- `29-performance-engineer` — the transform/opacity-only and
  off-main-thread discipline this skill enforces at the CSS/JS level.
- `30-accessibility-specialist` — `prefers-reduced-motion` and
  touch/hover gating requirements this skill's Rules restate at the
  implementation level.
- `35-code-review` — where this skill's Before/After/Why table format
  is the expected shape for any motion-specific finding.
- Sourced from Emil Kowalski's published design-engineering practice
  (Sonner; Vercel) — the frequency-gating model, the easing/duration
  tables, the clip-path and gesture techniques, and the Sonner-specific
  component-building principles in §7 all originate there.

---

**Next in build order:** none — skill 50 is the most recently added.
Consult it alongside `19-motion-principles`, `20-framer-motion`/
`21-gsap`, and `23-microinteractions` rather than in strict sequence;
see `CLAUDE.md`'s Animation row for where it sits in the routing chain.
