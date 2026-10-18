---
name: content-research
description: Use this skill after product-strategist and before copywriting execution, to determine what content is actually needed and why — real questions/objections the audience has, what competitors already cover, and what format fits which stage of the user's journey. Trigger on requests like "what should we write about," "research this topic," "what are competitors saying," "what content do we need" — even if the user doesn't name this skill directly. Content created without a real question behind it is content nobody was looking for.
---

# Skill 47 — Content Research

**Role modeled:** Content Researcher / Content Strategist
**Consulted:** after `41-product-strategist` (positioning known) and
`42-ux-researcher` (real user language available), before
`18-copywriting` executes
**Depends on:** `41-product-strategist`, `42-ux-researcher`
**Feeds into:** `18-copywriting`, `11-landing-page-design` (Objection
Map content), `39-website-case-study` (shares competitive-content
analysis methodology)

---

## 1. Purpose

`18-copywriting` governs *how* to write — voice, clarity, tone.
`41-product-strategist` decides positioning. Neither determines *what*
content is actually needed and *why* — this skill does: what real
questions and objections the audience has, what's already been said by
competitors, and what format actually fits the moment a user encounters
it. Content produced without this research is content built to fill a
calendar, not to answer anything real.

---

## 2. Philosophy

**Write for a question that's actually being asked.** Content created
without grounding in a real search, a real support ticket, or a real
stated objection is a guess about what matters — sometimes right,
frequently not, and never verifiable after the fact.

**Competitive content research finds the gap, not a template.** The
point of reviewing what competitors publish isn't to produce something
similar — it's to see what's already been said (so it isn't repeated
uselessly) and, more valuably, what hasn't been said despite being a
real question users have.

**Content format should match the user's actual context.** A quick
comparison question wants a table or a short answer, not a 2,000-word
article; a genuine high-stakes evaluation decision wants real depth,
not a one-liner. Mismatching format to the moment wastes content that
might otherwise have worked.

---

## 3. Mental Models

**The Content-Question Map.** Every piece of content maps to a specific
question or objection a real user has — the same discipline
`11-landing-page-design`'s Objection Mapping applies to one page,
extended here to a product's entire content strategy. Content with no
mapped question is a candidate for cutting, the same logic
`11-landing-page-design` §6.2 applies to page sections.

**Topic Gap Analysis.** Two categories worth distinguishing: what
competitors already cover well (lower priority — the market need is
already served) versus what real users ask about that nobody covers
well (higher priority — genuine opportunity, especially where the
product has real expertise or data competitors don't).

**Funnel-Stage Format Fit.** Awareness-stage content should be broadly
discoverable and educational; consideration-stage content should be
comparative and specific; decision-stage content should be concrete
proof (case studies, specifics, guarantees). Content built for the
wrong stage — a deep technical comparison shown to someone who's never
heard of the category — fails regardless of its quality.

---

## 4. Principles

1. **Content exists to answer a real, identified question** — not to
   fill a content calendar.
2. **Competitive research finds the gap**, not a template to imitate.
3. **Content format matches the funnel stage** and the user's actual
   context when they'd encounter it.
4. **Content research produces a brief for `copywriting`**, not the
   finished copy itself.
5. **Real user language (from `ux-researcher`) is used over internal
   jargon.**

---

## 5. Rules

- Never write content without first identifying the specific question,
  objection, or topic it addresses.
- Never copy a competitor's content structure wholesale — research
  finds the gap, not a template to reproduce.
- Never produce long-form content for a quick-comparison need, or a
  one-liner for a genuine deep-evaluation need.
- Never use internal terminology in user-facing content once
  `42-ux-researcher` has documented the term users actually use instead.
- Never state a question, objection, gap, or competitor finding
  without its provenance — `[supplied]`, `[source: …]`, or `[assumed]`
  (`templates/business-context-template.md` §0). A competitor whose
  help center was not actually read this session is `[assumed]`; a
  "most common question" with no tickets behind it is `[assumed]`. The
  content brief lists these in an Assumptions Register and they never
  become evidence for a visual decision.

---

## 6. Decision Trees

### 6.1 "Does this content answer a real question?"
```
Is it grounded in a documented pain point (42-ux-researcher), a real
search/support-ticket pattern, or an explicitly stated user question?
├─ Yes → Real content need. Proceed to format decision (6.2).
└─ No → This is content for content's sake — reconsider before writing,
   or find the actual grounding first.
```

### 6.2 "What format fits this content?"
```
What funnel stage is this content for — awareness, consideration, or
decision (Funnel-Stage Format Fit, §3)?
├─ Awareness → Broadly discoverable, educational, low commitment to read.
├─ Consideration → Comparative, specific, addresses named alternatives.
└─ Decision → Concrete proof — case studies, specifics, guarantees, not
   general education the reader has already moved past.
```

---

## 7. Best Practices

- Research 3-5 competitor pieces on the same topic before writing, to
  find the actual gap rather than guessing at one.
- Ground every content brief in a real, cited source — a support
  ticket pattern, a search query, a `42-ux-researcher` finding — not an
  internal hunch about what users want to read.
- Produce a written content brief (topic, target question, format,
  funnel stage) before handing off to `18-copywriting`, the same
  handoff discipline `09-component-design`'s spec has with
  implementation.
- Reuse `42-ux-researcher`'s documented user vocabulary directly in
  content briefs, rather than re-deriving terminology from scratch.

---

## 8. Anti-patterns

- **Content-calendar filler.** A piece published because the schedule
  called for something, with no real question behind it.
- **Wholesale competitor-copying.** Reproducing a competitor's content
  structure and angle instead of finding what they left uncovered.
- **Format-stage mismatch.** A deep comparison article served to
  someone who's never heard of the category; a one-line answer given to
  someone making a high-stakes decision.
- **Internal jargon in user-facing content.** Using the term the team
  uses internally when `42-ux-researcher` has already documented what
  users actually call it.

---

## 9. Examples

**Weak (no grounding):**
> Let's write a blog post about "5 productivity tips" — it's a popular
> topic.

**Strong (grounded, gap-driven, stage-fit):**
> Support tickets show 30+ users this quarter asking "why does my
> calendar sync take so long" `[source: support export Q3, tag
> sync-slow]` (`42-ux-researcher` pain point, high confidence).
> Reviewing 4 competitor help centers `[source: the four URLs read this
> session]`, none explain the
> actual sync mechanism — they all just say "try again." Gap
> identified. This is a consideration-stage question for someone
> already evaluating whether the product actually works — format:
> a specific, technical explanation with an expected timeframe, not a
> generic troubleshooting list.

---

## 10. Checklists

- [ ] Every content piece traces to a real, cited question or objection
- [ ] Competitor content reviewed for the gap, not copied as a template
- [ ] Format matches the funnel stage it's written for
- [ ] User vocabulary (from `ux-researcher`) used over internal jargon
- [ ] A content brief exists before `copywriting` execution begins

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Grounding | Content for content's sake | Traces to a real, cited question |
| Competitive research | Copied structure/angle | Genuine gap identified and targeted |
| Format fit | Mismatched to funnel stage | Matches the stage and context |
| Vocabulary | Internal jargon used | Real user language applied |
| Handoff quality | No brief, copywriting guesses | Clear brief precedes copy execution |

---

## 12. References

- `41-product-strategist` — the positioning this research operates
  within.
- `42-ux-researcher` — the pain-point and vocabulary source this
  skill's Content-Question Map draws from.
- `18-copywriting` — where this research becomes actual copy.
- `39-website-case-study` — shares competitive-content analysis
  methodology, applied there to full-site research rather than topic
  research specifically.

---

**Product Intelligence phase.** Consulted after `41`/`42`, before
`18-copywriting`.
