# 49-reimagine — §8 Anti-patterns

## 8. Anti-patterns

- **The reskin masquerading as a reimagine.** New colors, new fonts, same
  generic hero/nav/footer/pricing/button/background structure —
  cosmetic change with none of the underlying rethink.
- **The undiagnosed rebuild.** Deciding what to redo from a first
  impression ("this looks dated") instead of running the actual review
  lenses first — ends up rebuilding things that were fine and missing
  things that weren't.
- **The silent fourth bucket.** Surfaces quietly left neither explicitly
  kept nor explicitly rebuilt — they just don't get touched, and nobody
  decided that on purpose.
- **The fence torn down blind.** Removing a weird-looking component or
  an oddly-placed design element without checking why it was there,
  discovering the reason only after something breaks in production or a
  conversion metric drops.
- **New-equals-better.** Shipping a rebuild without checking it against
  the original across design/UX/accessibility/performance/SEO/code —
  assuming a more recent build is automatically an improvement.
- **Scope creep mid-implementation.** Quietly expanding a Rebuild task
  to cover adjacent surfaces that were triaged Keep, without stopping to
  formally revise the triage.
- **The highest-scoring pattern, wrong product.** Picking a pattern from
  the library because it's visually impressive rather than because it
  fits this product's register and constraints.
- **Unmeasured performance claims.** Reporting a Core Web Vital or
  bundle-size number as fact when it was estimated, not measured.
- **The big-bang cutover on a live, conversion-critical flow.** Replacing
  checkout or signup in one irreversible deploy with no flag, no
  monitoring, and no rollback plan.
- **The silently broken URL structure.** Changing indexed page paths as
  part of a "clean redesign" with no redirect plan, quietly forfeiting
  accumulated search ranking.
