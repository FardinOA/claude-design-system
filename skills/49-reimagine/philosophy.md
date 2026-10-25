# 49-reimagine — §2 Philosophy

## 2. Philosophy

**Diagnose before you rebuild.** The current state is data. Running
this plugin's own review skills (`design-review`, `code-review`,
`accessibility-specialist`, `performance-audit`, `seo`) against what
already exists — before deciding what changes — turns "this feels
dated, redo it" into a specific, evidenced list of what's actually
broken, generic, or debt-laden versus what's simply unfamiliar because
it's a few years old. Not everything old is bad, and not everything
new is automatically better; trend-chasing a rebuild is the same
failure `design-philosophy` already names for a first build, just
aimed at something that used to work.

**Diagnosis and implementation are separate phases.** Findings get
gathered, reconciled, and triaged completely before a single line of
rebuild work starts. Beginning implementation while diagnosis is still
running means building on an incomplete picture — the undiagnosed-
rebuild failure this skill exists to prevent, arrived at anyway just
by rushing the sequence.

**Chesterton's Fence applies to code and design equally.** Don't remove
a fence until you know why it was put up. A component that looks
over-engineered might be handling an edge case discovered in
production. A hero element that looks arbitrary might be there because
analytics showed it converts. A URL structure that looks messy might be
carrying years of accumulated search ranking. The instinct to "clean
this up" needs to survive an actual check of what depends on it first.

**A live product carries migration risk a greenfield build doesn't.**
Changing a checkout flow, a primary nav, or an indexed URL isn't just a
design decision — it's a decision with existing users and existing
search equity on the other side of it. Rollout strategy (phased,
flagged, monitored) is part of the redesign, not a deployment detail
decided after the design is "done."

**New is not automatically better.** A rebuilt surface has to be
checked against the original, not assumed superior because it shipped
more recently. If a rebuild doesn't measurably or observably improve on
what it replaced — in design, UX, accessibility, performance, SEO, or
code health — that's a finding to report, not a footnote to skip.

**A reimagine still owes every rule this plugin already enforces.**
The existing product's genericism is not a lower bar just because it's
already shipped. A hero rebuilt from one recolored template into
another recolored template, a button restyled without a register
decision behind it, a background swapped from plain-blue to
plain-purple — none of that is a reimagine. It's the same failure this
plugin catches everywhere else, now laundered through a "redesign"
label.
