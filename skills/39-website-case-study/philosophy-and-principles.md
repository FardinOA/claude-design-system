# 39-website-case-study — §1 (two rationale paragraphs), §2 Philosophy, §4 Principles, §12 References

## 1. Purpose (excerpt)

Over many studies, this accumulates into a *design decision system*:
product context → emotional register → relevant principles → relevant
patterns → tradeoffs → direction, not a mood board of things that
looked nice once. The goal is never "make the new thing look like the
references" — it's "use the accumulated evidence from excellent design
to make a better decision on a product these references never saw."
The system should remember *why*, not merely *what*.

**This is not necessarily a browser.** The agent running this skill may
only have `WebFetch`, source/DOM inspection, or supplied screenshots and
images — no interactive browser automation. That constraint doesn't
lower the bar for a case study; it changes what's allowed to be claimed
as fact. Phase 0's Observation Capability Check (§7) exists specifically
to state, up front, what this session can and can't actually inspect —
and nothing later in the study is allowed to claim more than that check
supports. A case study that never scrolled the page does not get to
describe how a scroll animation feels.

---

## 2. Philosophy

**A screenshot is not a case study.** A screenshot shows *what*. This
skill exists to determine *why* — what problem a decision solves, what
it costs, and what would break if it were removed. If an observation
could be written by looking at a still image with the sound off, it
hasn't gone deep enough yet.

**Observe fully before judging any of it.** First impressions bias what
gets noticed afterward. Judging the hero before ever reaching the
pricing page, the empty state, or the 404 produces a case study of a
first impression, not of the product.

**This system already has the analytical vocabulary — use it outward.**
This plugin didn't build typography, color, motion, and accessibility
rules for one direction only. The same lenses that govern *your* product
apply just as rigorously to *studying someone else's* — reapplying them
here, instead of re-deriving "how to analyze typography" from scratch,
is what makes research and practice speak the same language.

**Teach principles, not trivia.** "This site uses a lot of whitespace"
is trivia. "Whitespace here scales with section importance, not
uniformly (`layout-system` §6.3), which is why the pricing section reads
as the most consequential moment on the page" is a principle — restate
it, and it applies to the next product too.

**Reasoning over reproduction, always.** "Large serif heading = premium"
is not a lesson — it's a correlation mistaken for a mechanism. The
lesson is "large editorial typography can create a premium/editorial
perception when the emotional register supports it, the message stays
short enough to preserve hierarchy, and the surrounding UI stays
restrained" — a rule that tells a future product *when* to reach for
the technique and when not to, not a rule that says to copy the font
size.

**Do not memorize pixels.** Exact hex values, font sizes, spacing
values, border radii, section heights, animation durations, screenshot
positioning, copy, and component dimensions are not primary reusable
knowledge — unless the value itself is the actual subject of the study
(e.g. a study specifically about a duration budget). Prioritize
hierarchy, relationships, constraints, information architecture, visual
roles, interaction logic, narrative sequencing, motion purpose,
component behavior, tradeoffs, decision rules, accessibility
implications, performance implications, and transferability instead.

**Do not flatter the reference.** Visually impressive is not the same
as good UX. Minimal is not automatically premium. Animated is not
automatically better storytelling. Whitespace is not automatically
sophistication. Complexity is not automatically creativity. A popular
pattern is not automatically appropriate for the next product. Every
one of these has to be argued from the specific evidence in front of
you, not assumed.

**Never claim what wasn't observed.** "Feels smooth," "animates
elegantly on scroll," "reflows gracefully on mobile," "the hover state
is delightful" — every one of these is an interaction or motion claim,
and every one requires the capability to actually see it happen, not
just to read that it's implemented. If the tooling available this
session can only fetch static source, the honest finding is "an
animation/transition implementation exists in source; live behavior
could not be verified" — not a smoothed-over guess dressed as
observation. Guessing plausible-sounding motion/interaction detail is a
worse failure than leaving it blank, because it teaches a future
session to trust a claim nobody actually checked.

**Store decisions, not templates.** The reusable unit leaving this
skill is never "here's the layout" — it's the problem, the constraint,
the decision, why it worked, the tradeoff, the register it depends on,
and when to reuse or avoid it. A future session should be able to make
a *better* decision for an unrelated product because of this study,
never simply *copy* this product's decision.

---

## 4. Principles

1. **Every observation is sorted into one of the Four Levels** (§3),
   and Level 1 is never presented as if it were Level 3.
2. **Every meaningful finding runs the full Extraction Chain** (§3) —
   from product/business context through to a stated transferability
   rating, not a shortcut from "website" straight to "pattern."
3. **The complete experience is explored before any of it is judged** —
   hero, nav, scroll, hover, forms, pricing, footer, empty/error/loading
   states, 404, dark mode, responsive behavior, not just the first
   viewport.
4. **This plugin's own lenses are applied outward, not re-derived** —
   cite the specific skill and rule being applied, every time.
5. **Every extracted pattern states purpose, why it works, when to use
   it, when *not* to, its failure modes, a transferability rating, and
   a confidence rating** — a pattern with no boundary condition is a
   trend, not a lesson, and a pattern with no stated failure mode
   hasn't been stress-tested yet.
6. **Every finding is evidence-scaled per the Five-Level Evidence
   Scale** (§3), never asserted as fact beyond what it actually is.
7. **Existing knowledge is checked before anything new is written** —
   a close match gets strengthened with the new source, not duplicated;
   a genuine conflict gets recorded as a contradiction, not silently
   resolved in either direction; three or more matches get synthesized.
8. **False friends are identified explicitly, separately from
   anti-patterns** — a pattern that looks reusable but carries a hidden
   dependency is a distinct, more dangerous failure mode than a pattern
   that's simply wrong.
9. **The strongest findings get converted into decision rules**
   (IF/AND/THEN) and traced in a Design Decision Graph — the output
   should let a future session *choose* an approach for an unrelated
   product, not just admire this one.
10. **Remember why, not what** — pixel-exact values are never the
    primary reusable takeaway (§2), unless the study is specifically
    about that value.
11. **The output is teaching material for future products**, not a
    review of this one — every section should answer "so what do I do
    differently next time," including an explicit "what should NOT be
    learned from this" check.
12. **Nothing is claimed beyond what the Observation Capability Check
    supports** — scrolling, hovering, clicking, dragging, live
    animation, transition timing, responsive reflow, interaction
    states, loading states, cursor effects, sticky behavior, and video
    behavior are never asserted as observed unless the tooling actually
    performed or captured them, or they were explicitly supplied as
    evidence (§3, §7 Phase 0).
13. **Every study produces two outputs** — a human-readable case study
    and a condensed, machine-reusable Design Intelligence Record (§7,
    end) — and the second is judged by whether it changes a future
    decision, not by how long it is.
14. **Store decisions, not templates** (§2) — the reusable unit is
    always the reasoning (problem, constraint, decision, tradeoff,
    register, reuse/avoid conditions), never the layout, copy, brand
    asset, or proprietary interaction itself (§7's Non-Copying Rule).

---

## 12. References

- `01-design-philosophy`, `03-layout-system`, `04-typography`,
  `05-color-system`, `08-visual-hierarchy`, `11-landing-page-design`,
  `12-mobile-design`, `13-responsive-design`, `18-copywriting`,
  `19-motion-principles`, `22-scroll-storytelling`,
  `23-microinteractions`, `29-performance-engineer`,
  `30-accessibility-specialist`, `33-awwwards-judge`,
  `43-information-architect`, `44-product-psychology` — the lenses this
  skill applies outward.
- `patterns/README.md` — the format every extracted pattern is written
  to (including Transferability, Retrieval Metadata, and source
  traceability — source site, page/section, evidence type, date
  studied, confidence), so the library accumulates across research
  sessions, and the full allowed category taxonomy.
- `references/inspiration/` — where the source reference and full
  analysis persist for a deep study worth keeping (§7), including its
  Principles/Decision-Rules/Design-DNA/Design-Decision-Graph sections —
  kept as one document per reference rather than fragmented across
  separate top-level directories.
- `references/anti-patterns.md` — the single curated cross-cutting
  anti-pattern index; a genuinely new, recurring anti-pattern this
  study surfaces is proposed there, not filed as its own new top-level
  file per instance. False friends are a distinct category from this
  index — they're recorded in the case study itself (§7), not folded
  into the general anti-pattern list.
- Awwwards, Land-book, Godly, Site of the Day archives — primary source
  material for what's worth studying.
- AIDA / PAS direct-response copywriting frameworks — the narrative-arc
  structure this skill applies when reverse-engineering storytelling.
