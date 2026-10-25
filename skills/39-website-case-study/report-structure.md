# 39-website-case-study — §1 two-outputs paragraph, §7 Report structure and Design Intelligence Record (Output B), §10 Quality Gate

## 1. Purpose (excerpt)

**The output is not a website, it's design intelligence.** A case study
that could be regenerated from memory as "here's what site X looks
like" hasn't done its job. The job is to leave behind two things a
future, unrelated project can actually use: a human-readable case study
(the full reasoning, in narrative form) and a condensed, machine-
reusable **Design Intelligence Record** (§7, end) — decisions,
patterns, relationships, constraints, and the reasons behind them,
tagged for retrieval by product category. Never store the website
itself as a template to be cloned; store why its decisions worked, so a
future session can decide whether the same reasoning applies to a
product this reference never saw (§7's Non-Copying Rule).

## 7. Best Practices (excerpt)

**Report structure** (once exploration and analysis are complete):

1. Executive Summary
2. **Observation Capability** — what this session could and couldn't
   inspect, stated up front so every later claim is read against it
   (§7, Phase 0)
3. Reference Identification (Phase 0.5's fields)
4. Product & Business Context (Phase 1's Product Context block)
5. **Product DNA** (§7, Phase 1.5) — ending in the explicit answer to
   "what makes this feel like *this* product, not a generic one in its
   category?"
6. **Category Context** (§7, Phase 1.5) — primary/secondary category,
   conventions, deviations, differentiation opportunities
7. Experience Map — stage-by-stage, per §7
8. **Experience Arc** — the emotional throughline overlaid on the
   Experience Map's stages, or the site's actual narrative structure if
   it diverges from Arrival→...→Action
9. Emotional Register — the nine axes, each with a stated *why*
10. Information Architecture (full section map, purpose/audience/
    message/order, and the actual attention/argument sequence)
11. **Section-by-Section Design Anatomy** — the per-section deep-dive
    (purpose, strategy per lens, role classification, transitions in/
    out, focal point, why it exists) that the IA map above summarizes
12. **Transition Intelligence** — every section boundary's visual,
    spacing, typography, narrative, motion, density, and emotional
    continuity; static structural relationship even where live
    transition behavior couldn't be verified
13. Storytelling & Narrative Arc — including the scroll-behavior
    classification, cite `22-scroll-storytelling`
14. **Visual Design & Design System Extraction** — typography, color,
    layout, spacing narrative (cite `04`/`05`/`03`/`06`), plus the
    evidence-gated token sheet (typography/color/shape/spacing/
    components/motion) from §7 — never filled in by convention where
    evidence doesn't support a value
15. Components — for each significant reusable component: purpose,
    primary variant, states, interaction, responsive behavior,
    accessibility considerations, why it exists, when an alternative
    would be better
16. **Motion Intelligence** (cite `19`/`23`) — IMPLEMENTED / OBSERVED /
    INFERRED / UNKNOWN MOTION, per §7's per-animation template; never a
    smoothed-over description of unverified live playback
17. **Responsive & Mobile Intelligence** — Desktop/Tablet/Mobile
    breakdown per §7, does structure genuinely reflow at breakpoints or
    just resize (cite `13-responsive-design`'s Reflow Point); touch
    targets, thumb reach, and what got cut for small screens and why
    (cite `12-mobile-design`); "not verified this session" wherever
    breakpoints couldn't actually be checked
18. Accessibility (cite `30`) — per the Five-Level Evidence Scale, never
    asserted as compliant from a screenshot
19. Performance & Engineering Inference — Measured/Observed/Inferred/
    Unknown (cite `29`)
20. Psychology — mechanism-by-mechanism, each with how the design
    creates it, why it may work, when appropriate, when not
21. Conversion Strategy (cite `44-product-psychology`) — CTA hierarchy,
    friction, objection-handling, the removal test per element
22. Distinctive vs. Generic, and Category-Convention Classification
    (§3) — what survives the logo-removal test, and which of the five
    classifications applies to each major decision
23. **Design DNA** — the whole-site synthesis, ending in the
    Product-Specific Signature; cross-check against item 5's Product
    DNA and record any disagreement (§3)
24. **Design Problems & Decisions** — the Extraction Chain written out
    explicitly for every major decision (§7)
25. **Principles (Level 3)** — the underlying reasoning extracted
    independent of this reference's specific visual style
26. **Pattern Library (Level 2)** — the core deliverable; every entry
    has purpose, why it works, when to use, when not to, failure modes,
    transferability rating, confidence, retrieval metadata,
    implementation notes — and is also written to `patterns/`, gated by
    Decision Tree 6.6, with full source traceability (§7)
27. **False Friends** — patterns that look reusable but carry a hidden
    dependency, flagged separately from anti-patterns (§3, §6.5)
28. **Design Anti-Patterns** — the site's own meaningful weak decisions,
    each recording what happens, why it hurts, where it's appropriate/
    not, evidence, confidence, and a better alternative; distinct from
    this skill's own methodology anti-patterns in §8 below, and from
    item 29's Failure Modes, which covers otherwise-good patterns
    misused elsewhere, not the site's own bad decisions
29. Failure Modes — for every major pattern extracted, what goes wrong
    when it's used in the right context but poorly
30. Contradictions Found / Pattern Comparison-Synthesis, if any
    (Decision Tree 6.4)
31. Decision Rules — IF/AND/THEN, synthesizing the strongest findings
32. **Design Decision Graph** — the end-to-end trace per major decision
33. **Reuse Matrix** — the flattened Pattern/Category/Register/Reuse/
    Avoid/Confidence table (§7)
34. Context-Suitability Matrix, plus Context Adaptation notes for
    high-value patterns
35. **Similar Product Retrieval Tags** — the flat keyword list
    companion to Retrieval Metadata (§7)
36. What Should NOT Be Learned, and What Must Not Be Copied — mandatory,
    per reference; the second half is the Non-Copying Rule (§7) applied
    to this specific study, not a generic restatement
37. Weaknesses & Critique — honest, specific, what an Awwwards judge
    (`33-awwwards-judge`) would flag
38. Final Design Intelligence Summary — what should be remembered
    (5–15 lessons), what should not be copied (5–15 items), most
    reusable patterns, most reusable principles, important constraints,
    and one paragraph naming the single deepest lesson this reference
    actually taught
39. Scores — Originality, Storytelling, Hierarchy, Typography, Motion,
    Responsive Craft, Accessibility, Performance, Conversion, Overall
    (1-10 each, every score with stated reasoning, not a bare number)
40. **Design Intelligence Record** — the condensed, machine-reusable
    Output B (§7, below); written last, from what items 1–39 already
    established, never as a shortcut around them

Items 1–39 are the human-readable case study (Output A, §1). Item 40 is
the second, machine-reusable output — see below for its required shape.

**The Design Intelligence Record (Output B).** A future session should
be able to read *only* this section — not the full 39-item report — and
still make a better decision for an unrelated product in the same
category. It consolidates, without re-deriving:

```text
## Design Intelligence Record

Source: (site, URL if applicable, date studied)
Category: (primary/secondary, from item 6)
Product DNA summary: (the one-paragraph signature from item 5)
Category conventions followed / deviated from: (from item 6)
Differentiation opportunities: (from item 6)
Reuse Matrix: (from item 33)
Retrieval tags: (from item 35)
Patterns promoted to patterns/: (list with file path + confidence)
False friends: (name + hidden dependency, one line each)
Anti-patterns to avoid: (name + why, one line each)
What NOT to copy: (the Non-Copying Rule's specific list for this study)
Future Reference guidance: (per the Future Reference / Future
  Recommendation Protocol above — framed as "consider this," never
  "build the same thing")
```

This record lives inside the same `analysis.md` as the rest of the
study (§7's non-fragmentation rule still applies — it is a clearly
demarcated final section, not a separate file), and every field in it
must trace back to a numbered item above — nothing gets introduced here
for the first time.

## 10. Checklists (excerpt)

**Quality Gate, before presenting the case study as finished** —
grouped by what each question actually protects; if the last group's
last item is "no," the study is incomplete:

*Understanding*
- [ ] Do we understand what the product is trying to accomplish?
- [ ] Do we understand who the website is persuading?
- [ ] Do we understand the primary user journey (Experience Map)?

*Reasoning*
- [ ] Did we identify actual design problems, not manufactured ones?
- [ ] Did we explain why important decisions were made (Extraction
      Chain)?
- [ ] Did we state evidence level per the Five-Level Evidence Scale
      throughout?
- [ ] Did we identify tradeoffs for every major decision?

*Transferability*
- [ ] Does every important pattern have a transferability rating?
- [ ] Does every pattern explain when NOT to use it, and its failure
      modes?
- [ ] Did we identify false friends, separately from anti-patterns?
- [ ] Did we classify major decisions as category convention / category
      evolution / product-specific / brand-specific / experimental?

*Knowledge quality*
- [ ] Are we remembering principles rather than screenshots (never
      memorizing pixels)?
- [ ] Are patterns searchable by problem and context (Retrieval
      Metadata attached)?
- [ ] Could another designer use this knowledge without seeing the
      original website?
- [ ] Would applying a pattern blindly, without its stated boundary,
      potentially produce a bad result — and did we say so?
- [ ] Existing knowledge checked for duplicates/contradictions/
      synthesis opportunities (Decision Tree 6.4)?
- [ ] Every pattern proposed for promotion classified A–H (Decision
      Tree 6.7), with no Category H (generic template convention)
      promoted regardless of evidence strength?

*Anti-copying*
- [ ] Does the study teach the underlying problem, not just the
      surface solution?
- [ ] Does it discourage literal imitation?
- [ ] Does it explain how the decision should change for another
      product (Context Adaptation, Future Recommendation Protocol)?
- [ ] "What should NOT be learned" explicitly stated?
- [ ] Non-Copying Rule applied — no encouragement to copy exact
      layouts, copy/microcopy, branding, illustrations, or proprietary
      interactions (§7)?

*Evidence discipline*
- [ ] Observation Capability Check completed and stated up front (§7,
      Phase 0)?
- [ ] No scrolling/hovering/clicking/dragging/live-animation/
      transition-timing/responsive-reflow/interaction-state/loading-
      state/cursor-effect/sticky-behavior/video-behavior claimed as
      observed unless Phase 0 confirmed it was actually inspectable?
- [ ] Every Finding not already carried by a Design Problem/Decision/
      Pattern block states Evidence, Evidence type, Confidence, and Why
      it matters (§7's Evidence Model)?
- [ ] Motion separated into IMPLEMENTED / OBSERVED / INFERRED / UNKNOWN,
      never asserted as smoothly playing from source alone?
- [ ] Responsive behavior separated from inference, marked "not
      verified this session" wherever breakpoints couldn't be checked?

*Design Intelligence completeness*
- [ ] Product understood, category identified, visitor intent
      identified?
- [ ] Product DNA extracted, ending in the "what makes this feel like
      THIS product" answer?
- [ ] Category conventions, deviations, and differentiation
      opportunities documented?
- [ ] Section-by-Section Design Anatomy documented, with role
      classification per section?
- [ ] Experience Arc documented (or its actual substitute structure, if
      different)?
- [ ] Design system extracted where evidence exists, with no invented
      values?
- [ ] Reuse Matrix and Similar Product Retrieval Tags created?
- [ ] Source traceability preserved on every pattern promoted to
      `patterns/` (site, page/section, evidence type, date, confidence)?
- [ ] Design Intelligence Record (Output B) written, and every field in
      it traces back to a numbered report item rather than introducing
      something new?
