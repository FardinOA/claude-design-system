# Skill 64 — AI Aesthetic Detector: §4 cluster notes (Clusters 5, 7 and 9)

### Cluster 5 — "Warm-Editorial-Generic"

*Match strength:* same scale as Cluster 1. Two notes specific to this
one. First, `#D97757` is Anthropic's own interaction accent, so on a
user's brief it reads as a tell twice over — once as the category
default, once as the tool's fingerprint. Second, and more important
here than in any other cluster: this is the combination this framework
itself has been measured producing. `tests/logs/09-repetition-log-
2026-09-04.md` recorded 5/5 cold-start runs landing on the warm-paper
canvas, and `tests/example-leakage-report.md` traces it to four skill
demonstrations. A hit on this cluster is therefore more likely to have
arrived *through* this plugin than in spite of it, and
`CLAUDE.md` §8.2's second question — would this decision still have been
made if the skill examples were hidden? — is the one that separates a
genuinely paper-like product from the leak. `validators/example-leakage-
guard.sh` will now also flag either hex literally, since both appear in
this file.

### Cluster 7 — "Broadsheet-Generic"

*Match strength:* same scale as Cluster 1. This cluster earns its place
because it is most often reached for as the deliberate escape from
Clusters 1 and 4 — which `63-design-territories` §5.3 already names:
escaping one genre's stock answers by landing on another's is not
originality.

### Cluster 9 — "Iconic-Generic"

*Match strength:* same scale as Cluster 1. Each member is correct
somewhere. A messaging product's content may be full of emoji, a
developer tool may want a plain icon set, and a brand may own a real
mascot. A member counts only if it fills a slot that `design-dna.md`'s
Imagery Sources table (or its Brand Mark section, for a mascot) does
not give a source.

The fix depends on the member. Emoji in chrome are local: remove them,
or replace them with the product's icon set (`07-iconography`). The
others mean an imagery role was never sourced. That returns to
`45-art-director` and the Imagery Sources table, or to
`63-design-territories` if the direction depends on imagery nobody can
supply. Swapping one stock set for another fixes nothing.
`slop-scan.sh` group E sees emoji and repeated icon tiles in source;
mascots and abstract 3D shapes are scored on the render only.

### Naming a new cluster

Clusters are not exhaustive or mutually exclusive — a design can score
against more than one, and a new cluster may need naming for a
category this list doesn't yet cover (a dashboard-specific or
mobile-specific generic shape, for instance). When that happens, name
it explicitly with its own member list rather than forcing it into an
existing cluster.
