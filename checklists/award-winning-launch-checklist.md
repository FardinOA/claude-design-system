# Award-Winning Launch Checklist

The single master gate before calling anything genuinely done. Every
item here traces to a specific skill's rule — this document doesn't
introduce new taste, it synthesizes the hard bars from across all 58
skills into one sequence so nothing gets skipped under deadline
pressure.

**This is the condensed, quick-scan version of `/aesthetic-gate`**
(`commands/aesthetic-gate.md`), section-numbered to match it exactly —
§0 here is §0 there, §23 here is §23 there. For the full procedure,
evidence requirements, `PASS`/`FAIL`/`BLOCKED`/`N/A` discipline, and the
actual apple-judge/awwwards-judge dispatch, run `/aesthetic-gate`
directly; use this file for a fast read under deadline pressure, or as
a printable reference — not as a lighter substitute for actually
running the gate. If a section is added or renumbered in
`/aesthetic-gate`, mirror the change here too.

Run top to bottom. Don't skip a section because "this is a small
change" — `34-design-review` and `35-code-review` both explicitly
reject that reasoning. A failed item gets fixed and re-checked before
moving to the next section, not noted and deferred.

---

## 0. Foundation

From `/aesthetic-gate` §0, `01-design-philosophy` §10, `02-design-tokens` §11:

- [ ] Emotional register written down explicitly: serious↔playful,
      quiet↔loud, premium↔accessible, warm↔clinical
- [ ] Key moments (first 5 seconds, core loop, high-stakes flows, edge
      cases) ranked by attention and stakes; craft budget assigned
      accordingly — not spent equally across every moment
- [ ] One sentence written: what should this feel like compared to its
      closest competitor
- [ ] Every token this build needs already exists in the closed set, or
      was added with a documented reason — nothing inlined ad hoc
- [ ] `validators/token-scan.sh` run against the changed surface and
      exits clean — any leak triaged (swap in a token, or propose one)
      before moving on

## 1. Product correctness

From `/aesthetic-gate` §1:

- [ ] Primary user, primary problem, and primary action all clearly
      defined and functional end-to-end
- [ ] No fabricated claims, metrics, testimonials, logos, or results
- [ ] Placeholder content removed or explicitly marked

## 2. Structure — before components or copy

From `/aesthetic-gate` §2, `03-layout-system` §10, and for conversion
pages `11-landing-page-design` §9:

- [ ] Content's argument order outlined and understood — not the
      generic template order
- [ ] Primary focal point identified per view; attention flow sketched
      1, 2, 3…
- [ ] *(Conversion pages)* Objection Map written; every section traces
      to a real objection or a step toward the one primary CTA
- [ ] *(Conversion pages)* Above-the-fold answers what / who / what's-next
      within one viewport

## 3. Navigation & footer

From `/aesthetic-gate` §3:

- [ ] Nav and footer decided deliberately against the register — not
      defaulted to "logo left, links centered, CTA right" or a generic
      multi-column sitemap
- [ ] Footer passes the swapped-logo test

## 4. Section-by-section justification

From `/aesthetic-gate` §4:

- [ ] Every section has a stated purpose, user question it answers,
      and objection it addresses — "competitors have this section" is
      not a justification
- [ ] Logo clouds, feature grids, testimonials, pricing, FAQ,
      newsletter, and repeated CTA blocks each specifically challenged,
      not defaulted in

## 5. Product-specificity gate

From `/aesthetic-gate` §5:

- [ ] Hero, typography, imagery, navigation, feature presentation,
      pricing, and footer all fail the "could a competitor swap the
      logo and it still make sense?" test
- [ ] A palette change alone does not count as product specificity

## 6. Anti-AI / anti-template gate

From `/aesthetic-gate` §6, `references/anti-patterns.md`:

- [ ] Checked against the known-saturated pattern set (badge + giant
      headline + two buttons + floating card, generic logo wall,
      repetitive feature grid, generic pricing/testimonial/footer,
      excessive scroll-fade-ins) — each pattern present was a
      deliberate choice, not a default

## 7. Content & copy integrity

From `/aesthetic-gate` §7:

- [ ] No invented customer logos, names, testimonials, stats, awards,
      certifications, or integrations
- [ ] Copy states what/who/why-different/what's-next, not generic
      AI/SaaS language chosen because it "sounds premium"
- [ ] *(Multi-locale/RTL products)* Localization Stress Test passed —
      real or pseudo-localized content rendered (not assessed from
      code), RTL checked per-element against the Mirror Line, plural/
      date/currency formatting verified per locale, no raw i18n key
      reachable (`61-localization-stress-test`)

## 8. Components

From `/aesthetic-gate` §8, `09-component-design` §9 — a component
missing any of these is not done regardless of how it looks:

- [ ] Purpose documented — what it's for, when to use an alternative
- [ ] Variant matrix defined and closed, no speculative variants
- [ ] Every applicable state (default/hover/focus/active/disabled/
      loading/success/error/empty/selected) has visual, interaction,
      accessibility, and motion behavior specified — not left to
      accidental browser defaults
- [ ] Responsive behavior defined across breakpoints

## 9. Visual hierarchy

From `/aesthetic-gate` §9, `08-visual-hierarchy` §9, run with real
content, not placeholder:

- [ ] Squint test passed — the largest, highest-contrast blob is the
      actually most important element
- [ ] Five-second test passed — a first-time viewer names the correct
      primary action
- [ ] Re-verified at the mobile breakpoint, not just desktop

## 10–12. Typography, color, spacing & layout

From `/aesthetic-gate` §10–§12, `04-typography`, `05-color-system`,
`03-layout-system`, `06-spacing-system`:

- [ ] Hierarchy built from weight/contrast/spacing, not font-size alone;
      rendered line breaks checked at desktop/tablet/mobile
- [ ] Color roles semantic (primary/secondary/state), not decorative;
      dark/light behavior verified where applicable
- [ ] Spacing traces to the scale, section rhythm is intentional — not
      every section solved with the same centered-container-plus-padding

## 13. Motion & interaction

From `/aesthetic-gate` §13, `19-motion-principles`:

- [ ] Every significant animation answers state-change, spatial
      relationship, attention-direction, or feedback — never present
      merely because it "looks impressive"
- [ ] Trigger, duration, easing, and reduced-motion behavior defined
      per animation, not assumed

## 14. Responsive composition

From `/aesthetic-gate` §14:

- [ ] Desktop/tablet/mobile composition decided per major section, not
      "desktop layout + smaller widths" — reordering or dropping an
      element on mobile is a stated decision, not an accident

## 15. Accessibility — non-negotiable, not a final pass

From `/aesthetic-gate` §15, `30-accessibility-specialist` §9. If any of
these fail, treat it with the same severity as a crash — it is one, for
the users it affects:

- [ ] Full flow completable via keyboard only, with visible focus at
      every step
- [ ] Native semantic elements used wherever available; icon-only
      controls have accessible names
- [ ] No information conveyed by color alone; all text/background pairs
      meet WCAG AA
- [ ] `prefers-reduced-motion` respected for all non-trivial animation
- [ ] Automated (axe/Lighthouse) **and** manual keyboard/screen-reader
      testing both performed

## 16. Engineering

From `/aesthetic-gate` §16, `35-code-review` §9:

- [ ] Architecture, types, styling, and performance-sensitive code
      reviewed against the matching specialist skill
- [ ] All blocking review comments resolved and **re-verified**, not
      trusted on the author's word

## 17. Security

From `/aesthetic-gate` §17:

- [ ] `31-security-review` run if this touches auth, payments, user
      input, or file handling — non-negotiable regardless of how small
      the change looks

## 18. Performance — measured, not assumed

From `/aesthetic-gate` §18, `38-performance-audit` §9. "Feels fast" is
not a pass criterion:

- [ ] LCP, INP, and CLS each measured against this project's budgets,
      under realistic (not fast-local) conditions
- [ ] Every finding classified Measured / Observed / Potential risk —
      never reported as measured when it wasn't
- [ ] Any over-budget metric traced to a specific cause, fixed, and
      re-measured
- [ ] *(WebGL/3D surfaces)* GPU budget profiled on real mid-tier
      hardware; `prefers-reduced-motion`/no-WebGL/context-loss fallback
      tested; Medium Ladder climbed deliberately
      (`58-webgl-3d`)

## 19. Conversion quality

From `/aesthetic-gate` §19, for marketing/landing/conversion surfaces:

- [ ] Primary CTA obvious and unambiguous; unnecessary CTAs removed
- [ ] Forms ask only necessary information; post-action state is clear

## 20. SEO

From `/aesthetic-gate` §20, `46-seo`, for public indexable pages only:

- [ ] Title, meta description, canonical URL, heading hierarchy, and
      structured data present and page-specific, not templated

## 21. Empty / loading / error states

From `/aesthetic-gate` §21:

- [ ] First-use, zero-results, loading, error, and retry states each
      received real design attention — "we'll add a spinner" is not a
      loading-state strategy
- [ ] Error copy states what the user should do next, not just that
      something went wrong

## 22. Browser & interaction verification

From `/aesthetic-gate` §22 — do not call this done from source reading
alone:

- [ ] Actually rendered and checked at desktop (1440/1280) and mobile
      (390/375): first paint, headline wrapping, CTA visibility, hover/
      focus states, forms, animations, footer, overflow
- [ ] Primary journey walked manually — arrive, understand, explore,
      interact, decide, convert — with attention to whether each
      interaction communicates what just happened

## 23. Storytelling surface check

From `/aesthetic-gate` §23, `22-scroll-storytelling` §7 — applicable
only where scroll drives a sequence, reveal, or story, `N/A` otherwise:

- [ ] Scroll Storyboard existed *before* implementation, not
      reconstructed after the fact
- [ ] Every section's scroll distance matches its narrative density —
      no unresolved emptiness (`34-design-review` §6.3)
- [ ] Scroll Frame Test passes against the shipped result: at least
      4–6 of the mentally-screenshotted frames are meaningfully
      different from their neighbors
- [ ] Boredom Test passes at 0/10/20/…/100% against the shipped result
- [ ] Every major visual state has a Narrative Payload — heading + one
      sentence + animation is not a finished section

Additionally, where scroll scrubs a pre-rendered camera chain
(`66-cinematic-scroll-experience`) — `N/A` for every other scroll
surface:

- [ ] Its §6.1 gate was answered before assets were produced, and the
      cheaper discrete-reveal answer was explicitly ruled out
- [ ] Every join was conditioned on an extracted frame from its
      neighbour, with the boundary frames archived as evidence
      (`seam-law.md`) — not on a still, and not on a re-render
- [ ] Every join verified at the shipped page in **both** scroll
      directions: same instant, same camera, same direction of travel
- [ ] Scrub tracks scroll continuously — no freeze on a fast flick with
      a throttled phone decoder
- [ ] First paint is a poster, never a blank frame; no composition
      flash when the clip takes over
- [ ] Phones are served a natively-composed vertical chain, or the
      centre-crop stopgap was explicitly agreed with the user
      (`portrait-chain.md`)
- [ ] Reduced motion shows the still layer and fetches no video at all;
      the story is legible in that layer alone

## 24. Award-caliber review — hero-driven surfaces only

From `/aesthetic-gate` §24, `33-awwwards-judge` §9, `40-apple-judge`.
**Skip entirely for dashboards, internal tools, and utility UI** —
applying a spectacle bar there is itself a failure
(`design-philosophy` §6.2):

- [ ] §25 (design review) passed first — this bar layers on top, it
      never substitutes for correctness
- [ ] `awwwards-judge` and `apple-judge` both run — spectacle
      (wow-moment, genre comparison, usability floor) and reduction
      (is every element/screen/word actually necessary) are two
      distinct bars, neither optional
- [ ] 5–10 current genre-adjacent competitor sites actually reviewed
      before judging originality
- [ ] A specific, identifiable wow-moment exists
- [ ] Any conflict between the two judges reported explicitly and
      resolved per `CLAUDE.md` §3 — never silently split down the
      middle
- [ ] *(Scroll/story-driven surfaces)* Narrative Craft scored — strip
      the animation; does the story still read, or was motion
      compensating for a section with no real content?

## 25. Final design review — the scored gate

From `/aesthetic-gate` §25, `34-design-review` §9. **Every category
below 9/10 blocks completion** — fix and re-review, don't ship with a
caveat:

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

- [ ] All ten categories scored explicitly, each ≥9, with real
      content/data, not placeholder copy
- [ ] Re-reviewed after every fix, including adjacent-category checks

## 26. UX review

From `/aesthetic-gate` §26, `37-ux-review`:

- [ ] End-to-end flow walked, not just individual screens — dead ends,
      expectation gaps, and inconsistent terminology surfaced

## 27–29. Reconciliation, cross-system review, fix loop

From `/aesthetic-gate` §27–§29:

- [ ] Every judge/reviewer's findings collected into one table; no
      finding silently overwritten by another
- [ ] Product → strategy → visual → engineering → accessibility →
      performance all checked as one system, not scored in isolation
- [ ] Every blocking issue fixed, browser-verified again, and adjacent
      categories re-checked (a typography fix re-checks hierarchy and
      responsive wrapping; a layout fix re-checks mobile; and so on)

## 30. Final sign-off

From `/aesthetic-gate` §30, `36-product-review`:

- [ ] This actually solves the problem it was meant to solve, not just
      "is well-designed and well-built" in the abstract
- [ ] `/aesthetic-gate` has been run in full and returned `RELEASED` —
      not skipped, not replaced with a lighter inline check

---

## If the deadline is real

Ship §15 (accessibility) and §17/§18's data-loss, security, and
critical-performance items regardless — those are the categories every
skill in this system treats as non-negotiable, not
negotiable-under-pressure. Everything else can be sequenced, but should
be tracked, not silently dropped.

---

## Final report shape

When this checklist (or `/aesthetic-gate`) completes, report:

**A.** What was audited **B.** What changed **C.** What was
deliberately left unchanged, and why **D.** Section-by-section findings
for anything that failed **E.** Motion/animation changes **F.**
Accessibility fixes **G.** Performance findings (Measured/Observed/
Potential risk) **H.** Conversion findings **I.** Final score table
(§25's ten categories, plus Apple Judge / Awwwards Judge / Storytelling
/ Performance where applicable) **J.** Remaining issues, with severity
**K.** Anything marked `NEEDS HUMAN / BROWSER VERIFICATION` rather than
asserted from source alone **L.** Final verdict — `RELEASED` or
`BLOCKED`, matching `/aesthetic-gate`'s own terms.

Never report `RELEASED` while a blocking issue remains.
