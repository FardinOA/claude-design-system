# Skill 66 — Cinematic Scroll Experience: §2 Philosophy and §3 Mental Models

Rationale behind the rules in `SKILL.md` §4–§5.

---

## 2. Philosophy

**Scroll is a scrubber, not a trigger.** In this technique scroll
position maps to *time along a single camera path*. Nothing appears,
nothing transitions, nothing animates in — the camera simply is
somewhere else. That is the entire effect, and it is also the entire
constraint: the path must be continuous, must survive being played
backwards, and must never depend on an animation the visitor cannot
interrupt.

**Continuity is manufactured, never hoped for.** Two clips generated
from the same description of the same place will not match. They are
two different renders. Every seam in a chain is held by handing the
next clip the *actual rendered pixels* it must continue from. A seam
that was not conditioned on a real extracted frame is not a seam, it
is a cut with good intentions.

**The world is inherited, not invented.** What the scenes are made of
— material, palette, light quality, register, level of abstraction —
is `design-dna.md`'s decision, made upstream with evidence behind it.
This skill converts that decision into a repeatable generation
contract. A cinematic scroll build that arrives with its own house
look (a particular material, a particular miniature framing, a
particular camera altitude) has smuggled art direction in through the
production door, and is exactly the substitution `CLAUDE.md` §8 names.

**Weight is the cost of the effect.** A chain of pre-rendered clips is
tens of megabytes, a decoder under continuous seek pressure, and a
narrative that a screen reader cannot see. Each of those has a
designed answer here — encode budget, seek coalescing, and a still-image
narrative that carries the same story — or the technique is not ready
to ship.

---

## 3. Mental Models

**The chain.** An experience is an ordered sequence of *segments*,
each backed by one clip, each occupying a band of scroll distance:

```text
  scroll position ─────────────────────────────────────────────▶

  [ segment 0 ][ join ][ segment 1 ][ join ][ segment 2 ] …
       clip 0             clip 1              clip 2
        ▲                   ▲                   ▲
        │                   │                   │
   conditioned on      conditioned on      conditioned on
   the opening         segment 0's         segment 1's
   still               ACTUAL last frame   ACTUAL last frame
```

Whether a *join* is a zero-length handoff between two story segments
or its own rendered transit segment is the architecture decision
(§6.2, `camera-architectures.md`). What never changes is the arrow:
each clip's first frame is a frame that already exists somewhere else.

**Two continuities, and only one of them is free.** *Position*
continuity comes from the frame handoff and is mechanical — do the
extraction and it holds. *Velocity* continuity is a directing decision
— if the camera is moving forward at the end of one clip and backward
at the start of the next, the join reads as a rewind even though the
pixels match perfectly. Position is enforced by the pipeline; velocity
is enforced by the prompt contract and by looking at the footage.

**Inside a clip the camera is free.** There is no seam mid-clip, so
orbits, crane-ups, lateral tracking, and push-in-then-ease-back are
all safe *within* one render. Expressiveness belongs inside segments;
restraint belongs at their edges. This is the inverse of the instinct
to keep every clip simple and get interesting at the transitions.

**Reversibility.** Visitors scroll up. Every move plays backwards for
free, which is not a bug — but it means a join that reads as
acceptable in one direction and jarring in the other is a defect, and
it means nothing in the chain may depend on having been played in
order.

**The still layer is a parallel deliverable, not a fallback
afterthought.** Every segment's opening frame exists as an image
before the clip does, and continues to exist afterwards as the poster,
the reduced-motion experience, the no-JS experience, the printed
experience, and the thing a slow connection sees first. The story must
be legible in that layer alone. If it is not, the chain is decoration
over an untold story — `22-scroll-storytelling` §7.7's Scroll Frame
Test applied to this medium.
