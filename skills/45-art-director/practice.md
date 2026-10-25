# Skill 45 — Art Director: practice (§7 Best Practices, §8 Anti-patterns)

## 7. Best Practices

- Build an actual mood board — 3-5 concrete reference images or
  directions — before any real screen gets imagery applied.
- Document the Imagery Decision Stack explicitly (subject/style/
  treatment/composition), not just a one-word mood descriptor.
- Periodically audit shipped imagery across the product for consistency
  — drift happens one "just this once" image at a time, the same
  failure mode `design-tokens` warns about for raw values.
- When choosing between photography and illustration, weigh which one
  can actually stay consistent at the volume this product needs (a
  fast-growing content site may not sustain custom photography; a
  small, controlled marketing site often can).
- Audit background treatment section-by-section down the page, not just
  once for the hero — the same richness-decreases-with-density check
  (§3) applies at every scroll depth, and it's easy to let a hero
  decision "leak" into sections that should have dropped back to plain.
- Keep a hover-reveal product image genuinely low-opacity (roughly
  10-20%) and check it against foreground text contrast in both light
  and dark mode — this layer is meant to be felt more than seen.

## 8. Anti-patterns

- **Generic stock photography.** Imagery that could belong to any
  product in the category, used because it was convenient rather than
  because it says something specific.
- **Trend-chasing depth.** Applying glassmorphism, neumorphism, or
  heavy 3D because it's currently common, without checking it against
  the actual register.
- **Decorative metaphor.** A visual motif or illustration style chosen
  because it looks appealing, with no connection to anything true about
  the product — fails the swapped-logo test.
- **Inconsistent imagery system.** Some screens photographic, some
  illustrated, some abstract, with no stated reason for the mix.
- **Mood decided per-screen.** No mood board or documented direction —
  each screen's imagery chosen reactively as it's built.
- **The plain-or-gradient default.** Every product's background
  resolved to the same two options regardless of register — the same
  recolored-template genericism already caught for hero/nav/footer/
  pricing/motion/buttons/cursor, here applied to the surface behind
  everything else.
- **The stacked background.** A grid pattern, a scroll-reactive beam,
  and an ambient gradient all animating in the same viewport at once —
  each individually defensible, together reading as busy rather than
  crafted, which is exactly the "clean" failure mode to check for.
- **Atmosphere that outlives the hero.** Rich background treatment
  copy-pasted into a pricing table, dashboard, or FAQ section because it
  "matches the rest of the page," competing with content the user is
  actually trying to read or decide on.
