# 39-website-case-study — §5 pattern rules, §6.1, §6.4–§6.7

## 5. Rules (excerpt — the rest are in `SKILL.md` §5)

- Never extract a "pattern" with no stated when-NOT-to-use boundary, no
  stated failure mode, and no transferability rating — a technique with
  no limit isn't reusable, it's a screenshot with commentary.
- Never assume a popular or widely-copied pattern is automatically
  appropriate — popularity is evidence of frequency, not evidence of
  fit for the next, unrelated product.
- Never silently overwrite an existing pattern or principle that this
  new reference's evidence contradicts — record it as a contradiction
  (§6.4) so the context-dependency gets surfaced, not erased.
- Never treat a pixel-exact value (a hex code, a duration, a border
  radius) as the primary reusable lesson from a pattern, unless the
  study is specifically about that value (§2).
- Never fold a false friend into the generic anti-patterns list — flag
  it with its own hidden-dependency structure (§7) so a future reader
  understands *why* it looks safe to copy and isn't.
- Never promote a finding to `patterns/` without full source
  traceability — source site, page/section, evidence type, date
  studied, confidence (§7, §20-equivalent Pattern Storage rules) — an
  orphan pattern with no provenance doesn't get written.
- Never promote a Category H finding (Decision Tree 6.7 — a generic
  template convention with no deviation, no unusual execution, and no
  decision behind it) to `patterns/`, no matter how strong its
  evidence or confidence rating — good sourcing on a non-decision still
  produces a non-pattern.

## 6. Decision Trees (excerpt — §6.2 is in `SKILL.md`, §6.3 in `phase-3-lenses.md`)

### 6.1 "Is this a reusable pattern, or a one-off?"
```
Would this technique still make sense applied to a different product in
a different register?
├─ Yes → It's a pattern. Run it through the Extraction Chain (§3) and
│        extract with purpose / why-it-works / when-to-use /
│        when-not-to-use / failure modes / transferability rating /
│        confidence / implementation notes.
└─ No, it only works because of this specific brand/content/context →
   Note it as a context-specific choice, not a transferable pattern —
   forcing it into the pattern library teaches the wrong lesson.
```

### 6.4 "Does this contradict existing knowledge, or complete a synthesis?"
```
Check patterns/<category>/ and this reference's closest analogues before
writing anything new.
├─ No close match exists → Write the new pattern/principle normally.
├─ One close match exists and this evidence agrees/adds nuance →
│  Strengthen the existing file: add this source, add the variation,
│  note when the variation is useful — don't create a near-duplicate
│  file.
├─ One close match exists and this evidence conflicts with it → Do not
│  silently pick a winner. Record explicitly: the existing principle,
│  the new evidence, why they appear to differ, the likely context
│  boundary causing the difference, and whether the existing entry's
│  when-to-use/when-not-to-use needs to be narrowed as a result.
└─ Two existing matches already exist and this is the third reference
   on the same underlying problem → Write a synthesis entry (§7):
   common principle + contextual variation + strongest reusable rule +
   known failure modes + a recommended decision tree, not a fourth
   near-identical pattern file.
```

### 6.5 "Pattern, false friend, or anti-pattern?"
```
Does the technique, applied elsewhere, produce a good result?
├─ Yes, reliably, within a statable context → Pattern (6.1).
├─ It looks like it should generalize, but depends on a hidden
│  condition specific to this reference (a capability, an asset, a
│  trust level already established) → False Friend (§7) — flag the
│  hidden dependency explicitly, separate from anti-patterns.
└─ No, it's simply the wrong decision, in this context or generally →
   Anti-pattern (§7) — a violated principle, user problem, or
   measurable consequence must be named; personal taste isn't enough.
```

### 6.6 "Does this observation get promoted to `patterns/`, or stay in the case study only?"
```
Does it represent a meaningful, reusable design decision — not just an
attractive detail (a nice photo, a pleasant color someone happened to
pick)?
├─ No → Keep it in the case study only.
└─ Yes →
   Is there sufficient evidence — a stated Evidence type and Confidence
   (§3, §7)?
   ├─ No → Keep it in the case study only, flagged for re-study if a
   │       stronger source turns up later.
   └─ Yes →
      Is it reusable outside this specific site, with context, register,
      and limitations documented (6.1)?
      ├─ No → Keep it in the case study only — it's a context-specific
      │       choice, not a transferable pattern.
      └─ Yes → Promote to `patterns/<category>/`, with full source
              traceability attached: source site, page/section,
              evidence type, date studied, confidence. No pattern file
              is written without all five.
```

### 6.7 "Pattern, or generic template convention?" (the A–H classifier)

Run this on anything that survives 6.6, before writing the file — 6.6
gates *whether* something is well-evidenced and reusable in principle;
this gates whether it's actually a **decision** worth teaching, versus
merely what every site in the category does with no decision behind
it. A finding can pass 6.6 (well-evidenced, technically transferable)
and still be Category H — evidence and genericism are independent
axes. Classify into exactly one of eight categories:

```
A — Product-specific mechanism. Solves a problem unique to this
    product's actual constraints (not just its brand). Highest pattern
    value — extract in full.
B — Category-defining convention, executed with unusual craft. It's
    the standard move for this category, but the execution reveals a
    real, statable technique (a specific mechanism, not just "did it
    well"). Extract it, but label it explicitly as convention-plus-
    craft, not invention — the reusable lesson is the execution
    technique, not "have this section at all."
C — Brand-specific variation on a category convention. Diverges from
    the norm for identity reasons, not a functional constraint.
    Extract as a documented variation, with the brand-specific
    reasoning stated so it doesn't get mistaken for a universal
    upgrade.
D — Category evolution / emerging convention. The genre is visibly
    shifting and this is an early, still-uncommon instance. Extract
    and timestamp it explicitly as early-stage — its transferability
    may look different in two years.
E — Cross-category transferable principle. The underlying mechanism
    generalizes past this product's own category entirely. Rare;
    when genuinely found, this is the highest-value output the whole
    skill produces.
F — Execution-quality signal only. Proof of baseline competence
    (consistent spacing, correct contrast, no layout bugs) with no
    distinct decision behind it. Worth noting as evidence the site is
    well-built; not a pattern-library entry — competence isn't a
    technique.
G — Aesthetic preference with no stated mechanism. "This color looks
    nice," "this photo is appealing" — no causal link to a user
    problem or design decision. Not a pattern. If a mechanism can be
    named, it isn't actually Category G — reclassify.
H — Generic template convention. This is simply how every site in the
    category does it, full stop — no deviation, no unusual execution,
    no craft signal, no decision to point to. Carries no design
    intelligence.
```

```
Does the finding show evidence of an actual decision (a constraint it
solves, a deliberate deviation, or an unusually well-executed
mechanism) — or would literally any competent site in this category
have produced the same thing by default?
├─ Shows a real decision or a distinct mechanism → Classify A–E per
│  the branches above; promote per 6.6's evidence/reusability gates.
├─ Shows competence but no distinct decision (consistent, correct,
│  unremarkable) → F. Note in the case study as evidence of quality;
│  do not promote to `patterns/`.
├─ Shows appeal but no stated mechanism connecting it to a user
│  problem → G. Do not promote; if a mechanism later becomes statable,
│  reclassify and reconsider.
└─ No deviation, no craft signal, no decision at all — pure category
   default → H. Never promote to `patterns/`, regardless of how well
   the evidence is sourced or how confidently it was observed. Note it
   in the case study only, if at all, as "category convention, not a
   design decision" — this is the specific case the Category
   Convention vs. Product-Specific classifier (§3) exists to catch
   before it gets mistaken for a lesson.
```

---
