# Skill 64 — AI Aesthetic Detector: §2 Philosophy, §3 Mental Models

## 2. Philosophy

**Slop is defaults nobody chose.** Brand is choices made on purpose.
Every cluster in §4 is a list of defaults that tend to arrive
together, and every test in this skill asks the same thing: did
something choose this, and can the choice be traced to this product?
A technique the product chose is never slop. The same technique that
arrived because nothing else was decided always is.

**Detect combinations, not elements — and for expressive/material
elements, detect execution, not presence.** The presence of one
pattern from §4's cluster list is not automatically a failure. For
structural members (a giant centered hero, a floating product mockup),
the question is whether the *combination* crosses a genericness
threshold. For expressive/material members (dark surfaces, gradients,
glow, glass), presence never counts on its own — §4.1's Intentional vs.
Generic Application test decides whether a given instance even enters
the count, and a well-executed, coherent, on-purpose use of any of
these techniques is not a finding regardless of how many are on
screen.

**A rejected territory reappearing is the strongest signal available.**
`design-territories.md` already contains a specific, on-record
description of the generic-default territory this product's team
considered and explicitly moved past (§6.1's fake-diversity check
exists partly to make sure that record is honest). If the shipped
result resembles that rejected territory more than the one that was
selected, something regressed during build — this is a more precise
signal than any generic checklist, because it's checking against
*this product's own* documented alternative, not a universal list.

**Genericness is graded, not binary.** Report a genericness signal
strength, not a single flag — "3 of 5 cluster members present" is
actionable; "generic: yes/no" is not.

**The fix for genericness is never a patch.** Changing a gradient's
hue, swapping a border-radius value, or renaming a component does not
change the *structure* that reads as generic. If the verdict is
REJECT, the required response is returning to `63-design-territories`
— selecting a different surviving territory or generating a genuinely
new one — never adjusting surface values on the same territory (§6.2
gives the concrete diagnostic for telling these apart).

---

## 3. Mental Models

**The Cluster, Not the Checklist.** A "generic AI aesthetic" isn't one
thing — it's several recognizable clusters, each with its own member
list, and a design can fall into any of them (or none). Treat each
cluster as a named pattern to check for as a whole, not a bag of
independent flags (§4).

**Structure vs. Surface.** Every generic cluster has a *structural*
core (a composition shape, an information architecture, a motion
vocabulary) and a *surface* layer (specific hues, specific radii,
specific copy). Re-decorating the surface while keeping the structure
is why "just change the gradient" doesn't work — the structure is what
a viewer's pattern-matching actually keys on, and it's exactly what
survives a surface-only patch (§6.2).

**Comparative, Not Absolute, Distinctiveness.** "Is this distinctive"
is not answerable by staring at the design alone — it requires an
explicit comparison set: the territories that lost (`design-territories.md`),
5-10 genuinely current genre-relevant sites (reuse `33-awwwards-judge`
§3's Genre Comparison Test and `/aesthetic-gate` §24.2, don't
re-derive it), and — if this session
has produced other builds — whether they're all converging on the same
hero/nav/footer shape regardless of product (§7.3).

**Rubber-Stamping Is the Failure Mode of This Skill Itself.** A
detector that always passes because "it looks nice" or because fixing
it feels like extra work has failed at its one job. §8 names this
explicitly as this skill's own anti-pattern to guard against.
