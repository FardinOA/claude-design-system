# Skill 01 — Design Philosophy: practice (§7 Best Practices, §8 Anti-patterns)

## 7. Best Practices

- Write the product's emotional register down explicitly (see Mental
  Models §3) before any visual work starts, and reference it in design
  reviews — "this shadow is too loud for our register" is a real, usable
  critique.
- Rank the product's key "moments" by attention and stakes before starting,
  so craft budget is allocated on purpose, not by whoever designed that
  screen last.
- Run Design Precedent Review (§3) before designing any major surface:
  pull 3-7 candidates from `patterns/<category>/` and
  `references/inspiration/`, filter them through Decision Tree 6.4, then
  transform whatever survives through Originality Through Transformation
  (§3) rather than executing it as found. Prefer editing an existing,
  appropriately-transferable pattern to inventing a new one from
  scratch — a new pattern has to earn its place; reuse of a *principle*
  (never a reused execution) is free trust.
- Look at the product with color and imagery temporarily stripped
  (grayscale, no icons). If the hierarchy still reads clearly from type
  size/weight and spacing alone, the structure is sound. If it collapses,
  fix structure before adding color back — color should reinforce
  hierarchy, not create it.
- Sit with a design for a day before calling it final. Flourishes that felt
  necessary in the moment often reveal themselves as noise on a second
  look.
- When stuck between two directions, ask which one is easier to explain in
  one sentence to a new team member. Simplicity of explanation usually
  correlates with simplicity of experience.

## 8. Anti-patterns

- **Template shape by default.** Centered hero, three feature cards,
  logo cloud, testimonial carousel, pricing table, FAQ accordion, footer —
  in that order, on every project, regardless of what the product actually
  needs to communicate. This is the single most common failure mode and the
  fastest way to look like every other AI-generated site.
- **The other template shape.** Badge pill above the headline, a big
  bold headline stacked across 3-5 lines, a gray one-paragraph subhead,
  a solid-brand-color primary button next to an outline/dark secondary
  button, and a floating card or abstract diagram on the right — applied
  to a loud consumer utility app and a calm enterprise SaaS platform
  alike, with only the palette swapped. This is just as generic as the
  centered template; it just doesn't feel that way because it isn't
  centered. Two products with different registers producing this same
  anatomy is the signal, not the color difference between them.
- **Decoration as a substitute for hierarchy.** Adding a gradient or a
  glow to make something "pop" instead of fixing its size, weight, or
  position in the actual hierarchy.
- **Uniform craft.** Spending equal polish on the settings page and the
  landing hero, which either wastes effort or under-serves the moment that
  actually matters.
- **One-off delight.** A single animated mascot or confetti burst that
  never recurs — reads as a demo trick, not a product trait.
- **Copying without understanding why.** Lifting a pattern from a popular
  product (e.g., a glassmorphic card) without understanding what problem it
  solved there, then applying it somewhere the underlying problem doesn't
  exist.
- **Inventing without checking precedent.** The mirror image of copying
  without understanding: designing a surface from scratch without first
  running Design Precedent Review (§3), and so re-solving a problem
  `patterns/` already has a rated answer for — or worse, landing on the
  same generic template shape (§8, "Template shape by default") that
  precedent review would have surfaced and ruled out on purpose.
- **Treating polish as the last 10%.** Leaving accessibility, empty states,
  loading states, and error states unstyled until "later," which
  communicates — accurately — that they were an afterthought.
- **Confusing busy with rich.** Filling whitespace because it "feels
  empty" rather than trusting that whitespace is doing hierarchy work.
