# Immersive Principles

The foundational vocabulary every other file in this skill assumes.
"Immersion is a communication system, not an effects collection" —
`SKILL.md` §2 — is the single sentence all of the following unpacks.

## Immersion vs. decoration

Immersion changes what a visitor understands, feels, or does.
Decoration changes only what a visitor sees. The same technique
(parallax, a particle field, a camera move) can be either — the
difference is whether it's traceable to one of the purposes in
`SKILL.md` §6.2's gate. Test every candidate technique against that
gate before building it, not after.

## Narrative before effects

Decide what's being communicated and in what order before choosing
how it moves. Building the effect first and retrofitting a narrative
justification afterward reliably produces effects that don't actually
serve the story — see `experience-architecture.md`'s Experience Map,
which exists specifically to force this ordering.

## Interaction as communication

An interaction should tell the user something (what happened, what
changed, what's now possible) — see `interaction-choreography.md`.
Interaction that exists only to demonstrate technical capability
teaches the user nothing and is a decoration failure in interactive
form.

## Visual hierarchy inside motion

`08-visual-hierarchy`'s rules don't suspend during an animated
sequence — at every moment of a transition, there's still one thing
that should read as most important. A sequence where hierarchy
flickers or inverts mid-animation disorients rather than guides.

## Spatial continuity

An object's identity should survive a transition — if it moves,
scales, or changes state, the visitor should be able to track that
it's the same thing, not perceive a cut to something new. This is what
separates a transformation from a scene change (see
`transition-design.md`'s Continuity vs. Contrast/Cut distinction).

## Anticipation, reveal, transformation

Three distinct beats, not one blurred "the thing animates in" motion.
**Anticipation** signals something is about to happen. **Reveal**
shows it. **Transformation** is the state change reveal causes. Skipping
anticipation makes reveals feel abrupt; skipping transformation makes
reveals feel inert (something appeared, but nothing actually changed).

## Pacing, contrast, silence

Not every moment is peak intensity — see `wow-budget.md`. Silence
(a genuinely quiet section, no motion, no effect) is a legitimate,
necessary beat, not empty space to be filled. Contrast between quiet
and intense sections is what makes the intense sections register as
intense at all — sustained intensity flattens into noise.

## Surprise vs. controlled complexity

A surprise is a deliberate, single deviation from an established
pattern (see `narrative-reveal.md`). Controlled complexity is
information revealed in a sequence the user can follow (see
`progressive-disclosure.md`). Uncontrolled complexity — multiple
unexplained things happening at once — is neither; it's cognitive
overload, and it's a failure mode this whole skill exists to prevent.

## Meaningful interaction vs. intentional friction

Most interaction should reduce friction toward understanding. A small
number of moments may use *intentional* friction — a deliberate pause,
a required interaction before a reveal continues — specifically to
make a moment land with more weight than it would if it were
automatic. The distinction: intentional friction is chosen for a
stated reason (per `SKILL.md` §6.2); accidental friction is a bug.

## Cognitive load management

At any moment, the visitor is processing a finite amount at once — the
same Attention Budget principle `01-design-philosophy` §3 applies to a
single screen, applied across a moving experience. Sequence
information rather than presenting it simultaneously whenever the
volume would otherwise overload a single moment.
