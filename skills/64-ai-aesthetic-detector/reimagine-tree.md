# Skill 64 — AI Aesthetic Detector: §6.1 Cluster 8 exception, §6.2 "Is this a patch-able bug, or does it require re-imagining?"

### 6.1 Combined verdict — the Cluster 8-only exception (read first)

One exception to "proceed to 6.2": a REJECT carried **only** by Cluster
8 does not enter the re-imagine tree. Chrome is removable without
touching the structure underneath it — §4's Cluster 8 strip test is what
establishes that — so the fix is removing the members that failed the
strip test and re-running §4, not returning to `63-design-territories`.
A Cluster 8 REJECT that arrives *alongside* any other cluster's REJECT
is not this case: the other cluster decides the branch, and the chrome
gets removed on the way through.

### 6.2 "Is this a patch-able bug, or does it require re-imagining?"

This is the decision that actually prevents the failure mode named in
Non-Negotiable Rule #14 — teams that "fix" a generic verdict by
changing a gradient hue and re-submitting the same structure.

```
Does the REJECT verdict trace to the STRUCTURE (composition shape,
information architecture, which elements exist and where) or only to
a SURFACE VALUE (a specific color, a specific radius, a specific
duration) that's inconsistent with an otherwise-sound, already-distinct
structure?

├─ Structure is the problem (Section A found 4+ cluster members, or
│  Section B found the composition/hero/rhythm itself unoriginal) →
│  RE-IMAGINE. Return to `63-design-territories`. Either select a
│  different territory that already survived Decision Tree 6.1 in
│  `design-territories.md`, or generate a genuinely new one if none of
│  the existing alternatives resolve the finding. Rebuild the affected
│  sections against the (new or reselected) design-dna.md — not just
│  the flagged element.
│
└─ Only a surface value is inconsistent with an already-sound,
   already-distinct structure (e.g., one component quietly used a
   raw hex instead of the territory's actual token) → This is a
   `design-tokens` §7.1 leak, not a genericness verdict — fix the
   value, re-run §4/§5 to confirm the fix didn't mask a structural
   issue underneath.
```

Worked example of the failure this tree exists to prevent:

> **BAD:** Detector flags Cluster 1 at 4/6 members (dark navy, blue
> gradient, glow orb, floating dashboard). Team changes the gradient
> from blue/purple to orange/pink and resubmits. Detector still finds
> 4/6 members — the gradient's *presence*, giant centered hero,
> glowing orb, and floating dashboard were never addressed, because
> the hue was never the actual finding. Structure unchanged, verdict
> unchanged.
>
> **GOOD:** Same finding. Team returns to `design-territories.md`,
> where an editorial, light, asymmetric territory had already been
> developed and scored (§6.3 in `63-design-territories`) but lost on a
> closer-but-not-dominant margin. They re-select it, and rebuild the
> hero and affected sections against its actual Composition and Surface/
> Material fields — not just its color. Re-running §4 against the
> rebuilt hero finds 0/6 Cluster 1 members, because the structure
> itself changed.
