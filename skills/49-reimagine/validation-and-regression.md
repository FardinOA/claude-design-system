# 49-reimagine — §3 Before/After Validation; Regression

§10's checklist in `SKILL.md` is the gate.

## 3. Mental Models

**Before/After Validation Closes the Loop.** A rebuild isn't done when
it ships — it's done when the new version is checked against the
original: is the design actually more coherent, is the user's task
easier, are known accessibility issues resolved, did performance
improve or regress (measured, not assumed), was search visibility
preserved, is the implementation healthier, does the surface still
serve its original purpose. "New = better" is an assumption to verify,
never a conclusion to state without checking.

**Regression Is the Safety Net a Reimagine Owes the Rest of the
Product.** A rebuild of one surface must not silently break something
unrelated. Before the work is called done: existing routes, navigation,
forms, authentication, billing, analytics, indexed SEO URLs and
redirects, responsive behavior, accessibility, performance, and any
shared component the rebuilt surface touches all get checked. A
reimagination that fixes the hero and quietly breaks checkout has not
succeeded.
