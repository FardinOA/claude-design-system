# Award-Winning Launch Checklist

The single master gate before calling anything genuinely done. Every
item here traces to a specific skill's rule — this document doesn't
introduce new taste, it synthesizes the hard bars from across all 38
skills into one sequence so nothing gets skipped under deadline
pressure.

Run top to bottom. Don't skip a section because "this is a small
change" — `34-design-review` and `35-code-review` both explicitly
reject that reasoning. A failed item gets fixed and re-checked before
moving to the next section, not noted and deferred.

---

## 0. Before any pixel — foundation

From `01-design-philosophy` §10 and `02-design-tokens` §11:

- [ ] Emotional register written down explicitly: serious↔playful,
      quiet↔loud, premium↔accessible, warm↔clinical
- [ ] Key "moments" (first 5 seconds, core loop, high-stakes flows,
      edge cases) ranked by attention and stakes, craft budget assigned
      accordingly
- [ ] One sentence written: what should this feel like compared to its
      closest competitor
- [ ] Every token this build needs already exists in the closed set, or
      a new one was added to the token doc with a documented reason —
      nothing gets inlined ad hoc

## 1. Structure — before components or copy

From `03-layout-system` §10 and, for conversion pages, `11-landing-page-design` §9:

- [ ] Content's argument order outlined and understood — not the
      generic template order
- [ ] Primary focal point identified per view; attention flow sketched
      1, 2, 3…
- [ ] Centered-vs-asymmetric decision made deliberately, tied to the
      register from §0, not defaulted
- [ ] *(Conversion pages)* Objection Map written; every section traces
      to a real objection or a step toward the one primary CTA
- [ ] *(Conversion pages)* Above-the-fold answers what / who / what's-next
      within one viewport

## 2. Components

From `09-component-design` §9 — a component missing any of these is not
done regardless of how it looks:

- [ ] Purpose documented — what it's for, when to use an alternative
- [ ] Variant matrix defined and closed, no speculative variants
- [ ] All states designed: default, hover, focus, active, disabled,
      loading, error
- [ ] Motion on state changes specified, or explicitly "none"
- [ ] Accessibility (role, keyboard behavior, focus management)
      documented as part of the spec, not left for engineering to guess
- [ ] Responsive behavior defined across breakpoints

## 3. Hierarchy — synthesis check

From `08-visual-hierarchy` §9, run with real content, not placeholder:

- [ ] Squint test passed — the largest, highest-contrast blob is the
      actually most important element
- [ ] Five-second test passed — a first-time viewer names the correct
      primary action
- [ ] No two elements tied for most important
- [ ] Re-verified at the mobile breakpoint, not just desktop

## 4. Accessibility — non-negotiable, not a final pass

From `30-accessibility-specialist` §9. If any of these fail, treat it
with the same severity as a crash — it is one, for the users it affects:

- [ ] Full flow completable via keyboard only, with visible focus at
      every step
- [ ] Native semantic elements used wherever available
- [ ] Every icon-only control has an accessible label
- [ ] No information conveyed by color alone anywhere in the flow
- [ ] Custom widgets follow WAI-ARIA Authoring Practices keyboard
      patterns
- [ ] All text/background pairs meet WCAG AA contrast minimums
- [ ] `prefers-reduced-motion` respected for all non-trivial animation
- [ ] Automated (axe/Lighthouse) **and** manual keyboard/screen-reader
      testing both performed

## 5. Engineering — code review sweep

From `35-code-review` §9:

- [ ] Architecture reviewed against `24-staff-frontend-engineer` /
      `26-react-architect`
- [ ] Types reviewed against `27-typescript-expert`
- [ ] Styling reviewed against `28-tailwind-expert`, if applicable
- [ ] Performance-sensitive changes checked against
      `29-performance-engineer`
- [ ] Security sweep run (`31-security-review`) if this touches auth,
      payments, user input, or file handling — non-negotiable regardless
      of how small the change looks
- [ ] Every review comment labeled with a clear severity
      (blocking/should-fix/suggestion)
- [ ] All blocking issues resolved and **re-verified**, not trusted on
      the author's word

## 6. Performance — measured, not assumed

From `38-performance-audit` §9. "Feels fast" is not a pass criterion:

- [ ] LCP, INP, and CLS each measured individually against this
      project's defined budgets
- [ ] Tested under realistic throttled/mid-tier conditions, not just a
      fast local connection
- [ ] Bundle size checked against budget for the affected route(s)
- [ ] Any over-budget metric traced to a specific cause and fixed, then
      re-measured

## 7. Design review — the scored gate

From `34-design-review` §9. **Every category below 9/10 blocks
completion** — fix and re-review, don't ship with a caveat:

| Category | Traces to |
|---|---|
| Hierarchy | `08-visual-hierarchy` |
| Layout | `03-layout-system` |
| Typography | `04-typography` |
| Color | `05-color-system` |
| Spacing | `06-spacing-system` |
| Component quality | `09-component-design` |
| Motion | `19-motion-principles` |
| Accessibility | `30-accessibility-specialist` |
| Content/copy | `18-copywriting` |
| Distinctiveness | `01-design-philosophy` |

- [ ] All ten categories scored explicitly, each ≥9
- [ ] Reviewed with real content/data, not placeholder copy
- [ ] Re-reviewed after every fix, including adjacent-category re-checks

## 8. The award-caliber bar — hero-driven surfaces only

From `33-awwwards-judge` §9. **Skip this section entirely for
dashboards, internal tools, and utility UI** — applying a spectacle bar
there is itself a failure (`design-philosophy` §6.2). Only run this for
landing pages, marketing sites, portfolios, and other first-impression
surfaces where standing out is the actual job:

- [ ] Section 7 (design review) passed first — this bar layers on top,
      it never substitutes for correctness
- [ ] 5–10 current genre-adjacent competitor sites actually reviewed
      (recent, not from memory) before judging originality
- [ ] A specific, identifiable wow-moment exists — the point a jaded
      viewer would screenshot or mention unprompted
- [ ] Usability floor verified as a hard pass, independent of the
      spectacle score — no visual excuse for a broken CTA or confusing
      flow
- [ ] Re-reviewed from scratch after implementing fixes, not just the
      specific points originally raised

## 9. Final sign-off

From `36-product-review` — the highest-level gate, after everything
above has passed:

- [ ] This actually solves the problem it was meant to solve, not just
      "is well-designed and well-built" in the abstract
- [ ] Empty, loading, and error states received real design attention
      (`design-philosophy` §5) — not "we'll add a spinner"
- [ ] If this is a first launch of a new surface, `37-ux-review` has
      walked the end-to-end flow, not just individual screens

---

**If any section above is failing and the deadline is real:** ship
section 4 (accessibility) and section 6/9's data-loss and security
items regardless — those are the categories every skill in this system
treats as non-negotiable, not negotiable-under-pressure. Everything
else can be sequenced, but should be tracked, not silently dropped.
