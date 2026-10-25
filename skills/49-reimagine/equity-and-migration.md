# 49-reimagine — §3 Preserve Equity and Migration; §7 URL-mapping practice

## 3. Mental Models

**Preserve Equity, Rebuild Everything Else.** Three categories of
existing equity deserve a deliberate decision before they're touched,
not an accidental one: **SEO** (indexed URLs, metadata, backlink
targets — changing a URL structure without redirects is a real, often
irreversible ranking loss, see `46-seo`), **brand recognition**
(elements users already associate with the product — a logo mark, a
signature color, a named feature), and **critical muscle memory**
(login, checkout, primary navigation landmarks — flows used often
enough that even a *better* redesign carries real short-term confusion
cost). None of these are permanently off-limits — but changing one
needs a stated reason and a mitigation (redirects, a changelog/
in-product callout, a phased rollout), not a silent swap.

**Migration Is Part of the Design, Not an Afterthought.** Decide
rollout strategy alongside the redesign itself — incremental, parallel,
replacement, migration, or hybrid — the choice depends on how
conversion-critical or equity-carrying the surface is (Decision Tree
6.2), not on which is more convenient to ship. For conversion-critical
or SEO-carrying surfaces, never replace the existing implementation
blindly: URL continuity, redirects, metadata continuity, analytics
continuity, conversion tracking, a rollback plan, and feature flags
(where appropriate) all get decided before implementation starts.

## 7. Best Practices

- For SEO-carrying surfaces, map old URL → new URL and confirm redirects
  before the old routes are ever removed from production.
