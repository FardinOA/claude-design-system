# 52-motion-vocabulary — §9 Anti-patterns, §10 Examples

## 9. Anti-patterns

- **Paraphrasing the glossary.** Rewording a definition instead of
  quoting it verbatim — erodes the fixed vocabulary this skill exists
  to provide.
- **Inventing a term.** Naming something that isn't in §5 as if it
  were a real, established term.
- **Silent disambiguation.** Picking one of two competing terms without
  surfacing that a choice was made.
- **Essay instead of answer.** Explaining animation theory at length
  when the user asked what one effect is called.
- **Keyword matching over intent.** Fixating on the specific words the
  user used ("springy") instead of the sensation they're describing,
  and missing a better-fitting term as a result.

---

## 10. Examples

**Feel-based:**
> User: "What's it called when a popover seems to grow out of the
> button you clicked instead of from its middle?"
>
> **Origin-aware animation** — An element animates out of its trigger,
> like a popover growing from the button that opened it instead of
> from its own center, which is the default in CSS.

**Disambiguation:**
> User: "The thing where one image turns into another image."
>
> **Morph** — One shape smoothly turns into another shape, e.g. Dynamic
> Island.
>
> Close alternates:
> - **Crossfade** — if they simply fade over each other in the same spot.
> - **Shared element transition** — if an element travels and transforms
>   from one position into another.

**Physics feel:**
> User: "That iOS scroll where it resists and snaps back when you pull
> too far."
>
> **Rubber-banding** — Resistance and snap-back when you drag past a
> boundary (the iOS overscroll feel).
