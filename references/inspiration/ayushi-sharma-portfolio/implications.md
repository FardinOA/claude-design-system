# Design Implications: Ayushi Sharma

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| layout | Case studies as problem sentence → action sentence → labelled result rows | Two sentences and a result block is enough for a portfolio case study; the problem sentence earns the action sentence, and the rows make the outcome checkable without a full write-up | Work whose value is in the process rather than the outcome, and NDA'd work where no result can be stated |
| layout | Result-row **labels change per project** (`Conversions` / `CTR` / `Creatives tested` / `Grade` / `Token variables`) | Let each project name its own success measure rather than forcing every project through one metric template — the label itself tells the reader what kind of work this was | Comparison contexts (pricing, benchmarks) where varying labels defeat the comparison |
| layout | The same labelled-row component renders a persona spec (`Name: Miara`, `Ancestry: South Asian`, `Insight: Bone Health Risk`) | A results component can be reused to show a *system's output* — the reader learns the format once and reads both a metric block and a product output with it | Where the two uses could be confused (a spec read as a result), which needs a visual distinction the source may or may not make |
| motion | Both `prefers-reduced-motion: reduce` **and** `no-preference` are queried | Attaching motion to the `no-preference` branch makes animation opt-in at the platform level: a browser that reports nothing gets the still version by default | Motion that is essential to comprehension, which must not be gated behind a preference query |
| typography | A handwriting face (`Nanum Pen Script`) is the *most-used* family on the site, over an Inter/Work Sans interface layer | A handwriting face can carry an annotation voice layered over a neutral interface — a designer marking up their own work — provided it is confined to that role and never used for interface text | Any product where handwriting reads as unprofessional or fails legibility; and any use where the annotation layer carries content a screen reader must get in order |
| hierarchy | The wordmark carries the location ("Ayushi Sharma / San Francisco, US") | For a practitioner whose market is geographic, the location belongs in the persistent wordmark rather than in an About page | Remote-first or global practices, where the location narrows the market for no gain |

## Strengths
- **A two-sentence-plus-rows case-study template** applied consistently
  across five projects.
- **Per-project result labels**, so each project declares its own measure
  of success.
- **The result-row component reused to render a system's output**
  (the ancestra AI persona spec).
- **Motion gated on `no-preference`**, not only disabled on `reduce`.
- **A handwriting annotation layer** over a neutral interface type
  system.
- **Restrained layering** — 11 `backdrop-filter` uses and 7
  `will-change` in 176KB of CSS, low for this batch.

## Limitations
- **A non-metric sits in the metrics row.** `User Satisfaction: Strong!`
  and `Grade: 4.3 GPA` occupy the same slot as `Conversions: +12%` and
  `CTR: 2.4x (5% → 12%)`. One unfalsifiable value in a row of measured
  ones invites the reader to discount the measured ones too. If a project
  has no metric, the honest options are to omit the row or to label what
  it actually is — not to fill the slot.
- **Seven type families** (Nanum Pen Script, Inter, Rubik, Work Sans,
  Mulish, Kanit, Lato, Darker Grotesque) with no legible role assignment
  beyond the handwriting layer. `04-typography`'s Display+Text
  architecture is the counter-position.
- **25 distinct radii including exported measurements** (`14.451px`,
  `28.4px`) — design-tool output shipped as CSS rather than a scale.
- **The `<h1>` ships twice** as a mobile/desktop variant pair.
- Nothing observed rendered; Rive content and the frame-swap device are
  `Unknown`.

## Best used for
- Portfolio case-study structure: the problem/action/results template and
  per-project result labels.
- Reusing a results component to render a system's output.
- Motion gated on `prefers-reduced-motion: no-preference`.
- A handwriting annotation layer confined to one role.

## Unsuitable for
- A type-system reference.
- A radius or spacing scale.
- The metrics row as shipped — the unfalsifiable entries are the defect,
  not the pattern.
