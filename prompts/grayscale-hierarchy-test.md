# Prompt: Grayscale + Hierarchy Test

A single-shot spot-check combining `01-design-philosophy`'s grayscale
test with `08-visual-hierarchy`'s squint and five-second tests. Use this
mid-build, before reaching for the full `design-review` gate — it's
fast enough to run after every significant layout change.

---

**Prompt to use:**

> Look at [this screen/component] with color and imagery mentally
> stripped — grayscale, no icons. Does the hierarchy still read clearly
> from type size, weight, and spacing alone? If it collapses without
> color, fix the structure before adding color back — color should
> reinforce hierarchy, not create it (`design-philosophy` §7).
>
> Then run the squint test: blur or squint until only blobs of contrast
> and size remain. Which blob is largest/highest-contrast? Is that
> actually the intended #1 priority on this screen? If not, is the
> mismatch caused by size, contrast, or isolation (`visual-hierarchy`
> §6.1)?
>
> Finally, the five-second test: if someone saw this for five seconds,
> what would they say it's about, and what would they do next? Does
> that match the intended primary action? If not, hierarchy has failed
> regardless of how the individual components were built.
>
> Report: pass/fail on each of the three tests, and if any fail, the
> specific lever (size/contrast/isolation/weight) to adjust — not a
> vague "make it pop more."
