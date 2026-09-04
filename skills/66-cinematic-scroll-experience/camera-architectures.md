# Camera Architectures

Three chain shapes. The choice is made in `SKILL.md` §6.2 from the
register `design-dna.md` established, recorded in its Evidence Binding
table, and then *implemented* here — this file never re-decides it.

---

## A. Continuous take

One camera that only ever advances, from the first beat to the last,
as a single unbroken move. There are no transit clips: each segment
*is* a leg of the journey, and it begins exactly where the previous
one ended.

```text
 still ──▶[ segment 0 ]──▶[ segment 1 ]──▶[ segment 2 ]──▶ …
              last frame ─┘   last frame ─┘
              conditions the next leg's first frame
```

- **Conditioning:** each leg's start = the previous leg's *actual last
  frame*. No end-frame conditioning — an end frame that depicts a wide
  establishing view forces the camera to pull backward to reach it,
  which is the primary cause of stutter in this architecture.
- **Production:** strictly sequential. Leg *n* cannot start until leg
  *n−1* has rendered and been accepted. Plan the schedule around this;
  it is the architecture's real cost.
- **Register fit:** embodied, grounded, human- or vehicle-scale. The
  visitor is inside the world.
- **Failure mode:** one bad leg poisons everything after it, because
  its last frame becomes the next input. Inspect before continuing.

## B. Segment + transit

Each scene gets its own approach clip. Between consecutive scenes, a
transit clip lifts out of one and travels to the next.

```text
 still_0 ──▶[ segment 0 ]──▶[ transit 0 ]──▶[ segment 1 ]──▶ …
                  last ─────┘        └───── first frame of segment 1
                                            (end-conditioning)
```

- **Conditioning:** the transit is conditioned on *both* sides — start
  = segment *n*'s actual last frame, end = segment *n+1*'s actual
  first frame. This requires a backend that accepts end-frame
  conditioning; without it, this architecture is not available
  (`provider-capabilities.md`).
- **Production:** parallelizable. All segments render at once from
  their stills; transits render afterwards once the boundary frames
  exist.
- **Register fit:** the visitor is *above* the world, looking at it as
  an object, map, model, or system. The direction reversal at each
  join (forward into a scene, backward out of it) reads as an
  intentional "zoom out to see where we are, then travel" only from
  this vantage.
- **Failure mode:** used in an embodied register, every join reads as
  a rewind — pixel-perfect and still wrong. If the register and the
  architecture disagree, say so before rendering; this is not a
  preference to accommodate quietly.

## C. Locked glide

Architecture A with the camera angle pinned for the entire experience.
The camera does not rotate, orbit, or tilt; it travels level and the
world passes it.

- **Conditioning:** identical to A.
- **Register fit:** systematic, diagrammatic, or deliberately
  unshowy registers where an expressive camera would be the wrong
  voice — and any case where the calmest possible motion is the point.
- **Cost:** the cheapest to re-roll and the least likely to produce an
  unusable boundary frame.
- **Failure mode:** generators drift the angle over long clips. The
  boundary-frame inspection must check the *angle* explicitly, not
  just the composition; re-roll a leg whose view has rotated.

---

## The motion-handoff contract

Position continuity is mechanical. Velocity continuity is directed,
and this contract is how it is directed. Both clauses appear verbatim
in every leg or segment prompt:

1. **Open by continuing.** The clip begins by continuing the same
   steady motion its conditioning frame was taken from.
2. **Close by settling.** In its final beat, the clip settles back
   into a slow, steady advance toward where the next one goes.

Everything between those two clauses is free. That is where
expressiveness belongs, because there is no seam inside a single
render — a reversal mid-clip is safe, a reversal across a join is not.

Keep both clauses byte-identical across every prompt in a chain. They
are the part of the prompt doing load-bearing work.

---

## Mid-clip grammar

Pick the move from the product's own logic, not from a menu of
cinematic gestures. The question is *what does this beat want the
visitor to notice*, and the camera answers it:

| The beat is about… | The camera… |
|---|---|
| A single object's form or craft | circles it, keeping it centred, and continues past |
| Scale, or a space larger than expected | rises, and the extent reveals below |
| A sequence, a line, a process in order | tracks alongside it, level, with foreground parallax |
| Detail, precision, a small moment | pushes in close, then eases back out and carries on |
| Terrain, journey, distance covered | climbs in an arc, then descends toward the next focus |
| The world as a system seen whole | (architecture B) the transit itself is the grammar |

*ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT.* This table is a way
of reasoning from a beat to a move, not a lookup of correct answers.
A beat not in this table is normal; derive its move the same way.

**The honest cost:** expressive moves raise the re-roll rate, because
a generator can end a complex move in a state that is not a clean
forward advance. Mitigations, in order — keep the settle clause
verbatim, inspect every boundary frame before feeding it forward, and
budget roughly one extra attempt per expressive segment. A plain
advance is the zero-risk option and is the right answer wherever the
scene itself is the thing worth watching.

---

## Consequences for pacing

Two knobs live in the runtime rather than in the footage
(`scrub-runtime.md`): the scroll distance allotted to each segment,
and a mid-segment easing that lets the camera settle exactly where the
copy peaks before picking up speed toward the join. Prefer expression
in the clip and restraint in the mapping — applied to the same
segment, they compound into something neither produces alone.

Remember that everything here plays backwards too. A join that is
correct forward and stuttering in reverse is a defect, and it is
almost always a velocity mismatch rather than a position one.
