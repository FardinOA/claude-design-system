# Reference — Nielsen Norman Group (NNG)

Condensed notes on Nielsen Norman Group's usability research. Cited by
`01-design-philosophy`, `07-iconography`, `10-dashboard-design`,
`17-forms`, `37-ux-review`, `42-ux-researcher`, `43-information-
architect`, and `44-product-psychology` as the research backing for
hierarchy, recognition-over-recall, journey mapping, and information
architecture methodology.

---

## The 10 Usability Heuristics (Nielsen's original, still the core reference)

1. **Visibility of system status.** The system should always keep users
   informed about what's going on, through appropriate feedback within
   reasonable time. Ties directly to `23-microinteractions`'s
   trigger/rules/feedback/loop structure — feedback isn't optional
   polish, it's a baseline usability requirement.
2. **Match between system and the real world.** Speak the user's
   language, with words, phrases, and concepts familiar to them, rather
   than system-oriented terms. Follow real-world conventions.
3. **User control and freedom.** Users need a clearly marked "emergency
   exit" — undo and redo, a way to leave an unwanted state without an
   extended process. Directly informs `44-product-psychology`'s
   cancellation-findability rule.
4. **Consistency and standards.** Users shouldn't have to wonder whether
   different words, situations, or actions mean the same thing —
   follow platform and internal conventions (the same principle
   `01-design-philosophy` §2 calls "consistency is a trust signal").
5. **Error prevention.** Even better than good error messages is a
   careful design that prevents a problem from occurring in the first
   place — either eliminate error-prone conditions, or check for them
   and present a confirmation before the user commits to the action.
6. **Recognition rather than recall.** Minimize memory load by making
   objects, actions, and options visible. The user shouldn't have to
   remember information from one part of the interface to another —
   this is `44-product-psychology`'s core Recognition vs. Recall model,
   sourced directly from here.
7. **Flexibility and efficiency of use.** Accelerators — unseen by the
   novice user — may often speed up interaction for the expert user,
   such that the system can cater to both inexperienced and experienced
   users. Directly relevant to `10-dashboard-design`'s "optimize for the
   500th visit, not the first."
8. **Aesthetic and minimalist design.** Interfaces shouldn't contain
   information that is irrelevant or rarely needed — every extra unit
   of information competes with the relevant units and diminishes their
   relative visibility. The direct research basis for
   `40-apple-judge`'s reduction bar.
9. **Help users recognize, diagnose, and recover from errors.** Error
   messages should be expressed in plain language (no error codes),
   precisely indicate the problem, and constructively suggest a
   solution — the standard `18-copywriting` already applies to error
   copy.
10. **Help and documentation.** Even though it's better if the system
    can be used without documentation, it may be necessary to provide
    help — any such information should be easy to search, focused on
    the user's task, and not too large.

---

## Reading & Scanning Patterns

**F-Pattern.** Eye-tracking research shows users scanning text-heavy
pages in an F-shape: a strong horizontal scan across the top, a second,
shorter horizontal scan below, then a vertical scan down the left edge
looking for anchor points. This is the direct research basis for
`03-layout-system` §3's F-pattern mental model.

**The first two words matter disproportionately.** In scanning
research, users disproportionately weight the first 1-2 words of a
heading or link when deciding whether to keep reading — front-load the
meaningful word, don't bury it at the end of the sentence.

**The 3-click myth (debunked).** NNG's own research found no evidence
that users abandon a site if they can't find something in three clicks
— what predicts abandonment is *uncertainty*, not click count. A user
will click many times if each click confidently moves them toward their
goal; they'll abandon after one click if that click feels like a guess.
This directly supports `43-information-architect`'s Findability Test
framing (can the user find something, and would they know where to
start) over a naive click-counting heuristic.

---

## Interaction Laws

**Fitts's Law.** The time to acquire a target is a function of the
distance to it and its size — bigger, closer targets are faster and
easier to hit. The direct research basis for `12-mobile-design`'s touch
target sizing and for placing a primary action within easy reach rather
than requiring a long reach or precise tap.

**Hick's Law.** The time it takes to make a decision increases with the
number and complexity of choices. Directly supports
`44-product-psychology`'s Decision Fatigue Budget — every added choice
has a measurable cost, not just a hypothetical one.

---

## Research Methodology

**Discount usability testing — 5 users find ~85% of usability
problems.** Testing with 5 representative users typically surfaces the
large majority of a design's usability issues; beyond that, additional
users increasingly reveal problems already found. This is the practical
basis for `42-ux-researcher`'s "even informal, small-sample research
beats no research" stance.

**Card sorting** (open: users create their own categories; closed:
users sort into predefined categories) is the standard method for
grounding `43-information-architect`'s Card-Sorting Logic mental model
in actual user mental models rather than internal assumption.

**Cognitive walkthrough.** Step through a task from a first-time user's
perspective, at each step asking: will the user know what to do here,
will they see how to do it, will they understand the feedback after
doing it. This is the methodology `37-ux-review` builds its end-to-end
flow evaluation on.

**Journey mapping stages** (awareness → consideration → first use →
habitual use → advocacy/churn) — the stage structure
`42-ux-researcher`'s Journey Mapping mental model uses directly.

---

## References

- Jakob Nielsen, "10 Usability Heuristics for User Interface Design"
  (nngroup.com) — the foundational reference for this entire document.
- `01-design-philosophy`, `40-apple-judge` — where heuristic 8
  (aesthetic and minimalist design) grounds the reduction discipline.
- `44-product-psychology` — heuristic 6 (recognition over recall) and
  Hick's Law, applied directly.
- `43-information-architect` — card-sorting methodology and the
  3-click-myth debunking, applied directly.
