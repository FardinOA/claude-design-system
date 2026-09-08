# Problem / Action / Labelled-Result Case-Study Block

**Category:** layout
**Source:** Ayushi Sharma (helloayushi.com), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the five project blocks (Paytm Bonds
App, Paytm Bonds Campaign, ancestra AI, Toniq AI, Shi+ne).
**Evidence type:** Copy-content evidence read directly, repeated across
five projects. Paytm Bonds App: "Bonds in India had high barrier to
entry." / "Created a visual language and design system that made bonds as
intuitive as stocks." / `Timeline: 16 months`, `Conversions: +12%`,
`User Satisfaction: Strong!`. Paytm Bonds Campaign: `Timeline: 3 months`,
`CTR: 2.4x (5% → 12%)`, `Creatives tested: 500+ on 20+ properties`.
ancestra AI: `Name: Miara`, `Ancestry: South Asian`, `Goal: Healthy
aging`, `Insight: Bone Health Risk`, `Linked to: Vitamin D genes`,
`Action: DEXA scan`, `Timeline: 4 weeks`, `Grade: 4.3 GPA`.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Two sentences and a labelled result
block is enough for a portfolio case study, and letting each project name
its own result labels makes the labels themselves informative.
**Reuse this when:** a portfolio has more projects than the reader will
read full write-ups of.

## Purpose
Giving each project a complete, checkable account in the space a
paragraph of set-up usually takes.

## Why it works
The full case-study format — context, research, process, iterations,
outcome — is written for a reader who has already decided to invest ten
minutes. Most readers have not. The compressed alternative usually goes
the other way and gives only a name and an image, which is unfalsifiable.

Three parts carry the whole argument. The **problem sentence** ("Bonds in
India had high barrier to entry") establishes that there was a real
constraint, which is what makes the work design rather than decoration.
The **action sentence** ("Created a visual language and design system that
made bonds as intuitive as stocks") states what was done and, crucially,
*names the mechanism* — the comparison to stocks is the design idea in
seven words. The **result rows** make the outcome checkable.

The strongest decision is that the **labels vary per project**.
`Conversions` on a product, `CTR` and `Creatives tested` on a campaign,
`Grade` on academic work. A fixed metric template would force every
project through the same frame and reveal nothing; varying labels means
the label itself tells the reader what kind of work this was before they
read a single value. `Creatives tested: 500+ on 20+ properties` is a
sentence about how the person works, disguised as a metric.

The source also reuses the same component for a non-metric purpose — the
ancestra AI block renders a **persona specification** (`Name: Miara`,
`Insight: Bone Health Risk`, `Linked to: Vitamin D genes`,
`Action: DEXA scan`) in the identical label/value form. The reader learns
the format once and reads both a result block and a product output with
it, which is an efficient reuse — provided the two uses are visually
distinguishable.

## When to use
Portfolio indexes and project cards where several projects must each be
legible in seconds; also change logs, client rosters, and any list of
work needing per-item evidence.

## When NOT to use
Work whose value is in the process rather than the outcome (research,
strategy, systems work with no shipped metric), and NDA'd work where no
result can be stated — the format then has a visibly empty third part.

## Failure modes
The failure this source demonstrates is the important one: **a non-metric
in the metrics row.** `User Satisfaction: Strong!` and `Grade: 4.3 GPA`
occupy the same slot as `Conversions: +12%` and `CTR: 2.4x (5% → 12%)`.
One unfalsifiable value in a row of measured ones invites the reader to
discount the measured ones too — the row's whole credibility comes from
every entry being checkable. If a project has no metric, the honest
options are to omit the row or to relabel it as what it actually is
(`Feedback:` rather than `User Satisfaction:`), never to fill the slot.

Second failure mode: an action sentence that states the deliverable
without the mechanism ("Redesigned the app") is a label, not an argument.
Third: reusing the results component for a non-result (the persona spec)
without a visual distinction risks the reader parsing a specification as
an outcome.

## Transferability
★★★★★ Highly reusable. **Works especially well for:** portfolio indexes,
project cards, case-study summaries, client rosters.
**Requires:** an action sentence that names the mechanism, and result
labels that are each falsifiable — with the row omitted where they are
not. **Does not work well for:** process-led work, NDA'd work.
**Why:** the mechanism is compression around a claim/evidence pair, which
needs a stateable claim and real evidence.

## Confidence
SOURCE-SUPPORTED. All five projects' problem sentences, action sentences
and result rows were read directly from the document. The page was never
rendered, so the visual treatment of the result rows — and whether the
persona spec is visually distinguished from the metric rows — is
`Unknown`.

## Retrieval metadata
Product category: portfolios, personal sites, agencies, design practices.
Audience: hiring managers and clients scanning several projects. Register:
plain, evidential. Primary UX problem: making several projects each
legible and checkable in seconds. Surface: portfolio index, project card.
Interaction type: read, then optionally open. Complexity: Low — an
editorial discipline. Keywords: case-study, portfolio-card,
problem-action-result, metrics, labelled-rows, falsifiability.

## Implementation notes
```
<problem>   One sentence naming the constraint that existed.
<action>    One sentence naming what was done AND the mechanism.
<results>   2–4 rows, label: value — every label falsifiable.
```

Choose the labels per project from what the project actually produced. A
useful test: could a stranger dispute this value? `+12%` yes; `Strong!`
no. Where the answer is no, cut the row rather than softening it — three
checkable rows beat four with one that is not.

Prefer a value that shows its working (`2.4x (5% → 12%)` rather than
`2.4x`), and let a label carry qualitative information when the value is
genuinely countable (`Creatives tested: 500+ on 20+ properties`).

If the same label/value component is reused for a non-result — a
specification, a spec sheet, a persona — give it a distinct heading or
visual treatment so it is not read as an outcome.

## Accessibility considerations
Label/value pairs belong in a `<dl>` with `<dt>`/`<dd>`, not in two
columns of `<div>`s: the association between label and value then exists
in the accessibility tree, and a screen-reader user hears "Conversions,
plus 12 percent" rather than two disconnected fragments. Do not rely on
column position to convey which is the label. Where a value contains a
transition (`5% → 12%`), the arrow glyph is announced inconsistently or
not at all — write it as text or provide an `aria-label` ("from 5 percent
to 12 percent"). Keep the result rows in the same order across projects so
a screen-reader user can predict the sequence.
