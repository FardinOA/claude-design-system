# The Seam Law

> **A continuation is conditioned on the actual rendered frame it must
> continue from — never on an approximation of that frame, however
> good the approximation is.**

This is the one invariant in this skill. Everything else here is
craft; this is the difference between an unbroken shot and a set of
clips playing in sequence.

---

## Why an approximation always fails

Generation is not deterministic reconstruction. Two renders from the
same description of the same place differ in light, in prop placement,
in surface detail, in the exact position of the camera. Those
differences are invisible when you compare the two clips separately
and unmissable when one is asked to continue the other, because a
join is the only place a viewer sees two frames adjacent in time.

So the failure looks like this:

```text
  WRONG                                     RIGHT

  source still ──▶ clip A                   source still ──▶ clip A
  source still ──▶ clip B                                     │
                                                              ▼
  clip A ends on render_A(scene)            extract A's ACTUAL last frame
  clip B opens on render_B(scene)                             │
  render_A ≠ render_B  ──▶ POP                                ▼
                                            clip B conditioned on that file
                                            clip B opens on exactly A's end
```

The wrong version is not sloppy work. It is the natural thing to do —
the still is right there, it depicts the correct place, and it is
higher quality than a frame grabbed out of compressed video. It is
still wrong, because "depicts the correct place" is not the property
that matters. Identity is.

---

## The extraction

Boundary frames come out of the *rendered files*, at full quality,
before any delivery encode:

```bash
# last frame of the outgoing clip
ffmpeg -sseof -0.15 -i segment_n.mp4  -frames:v 1 -q:v 2 last_n.png

# first frame of the incoming clip
ffmpeg -ss 0       -i segment_n1.mp4  -frames:v 1 -q:v 2 first_n1.png
```

`-sseof -0.15` seeks relative to the end and takes the first frame in
that window, which is robust to clips whose exact duration differs
from what was requested. Extract from the *source* render, not from
the delivery encode — the delivery encode is lossier and, on a short
GOP, may not even contain the exact final frame you think it does.

Archive every boundary frame. They are the evidence a seam was
conditioned rather than claimed, they make partial re-rendering
possible later, and they are what a reviewer compares against.

---

## What each architecture requires

| Architecture | Start conditioning | End conditioning |
|---|---|---|
| Continuous take | previous leg's actual last frame | **none** — an end frame of a wide view drags the camera backward |
| Segment + transit | segment: the scene's still; transit: previous segment's actual last frame | transit only: next segment's actual first frame |
| Locked glide | as continuous take | none |

A backend that cannot accept start conditioning cannot build any of
these. A backend that accepts start but not end conditioning can build
the continuous take and the locked glide, and cannot build transits —
which changes the architecture, it does not become an acceptable
transit (`provider-capabilities.md`).

---

## Where the crossfade belongs, and where it does not

End-conditioning is typically approximate even on backends that
support it: the final frame lands on the right composition, with
prop-level drift. A short dissolve at each join — a few frames' worth
of scroll distance — absorbs that drift and costs nothing.

That is its entire job. A dissolve cannot hide:

- a different composition
- different light or time of day
- a camera at a visibly different position or angle
- a prop that exists on one side and not the other

If a join needs more than a few frames of dissolve to look acceptable,
the conditioning was wrong. Fix the conditioning.

---

## Verification

A join is verified by looking at the two frames that meet, in both
scroll directions, at the actual mounted page — not by trusting the
pipeline that produced them.

**How to judge.** Compare *composition*, not pixel metrics. Video
detail shimmers between adjacent frames even when a seam is perfectly
conditioned, so a numeric similarity score on a correct join can look
mediocre while a wrong join can score respectably on a static scene.
What a defect actually looks like: different props, different light,
the camera somewhere else. What a correct join looks like: the same
frame, slightly softer.

**The three questions at every join:**

1. Do the two frames depict the same instant from the same camera?
2. Is the camera moving the same direction on both sides?
3. Does the join still hold when scrolled through backwards?

A "no" to (1) is a conditioning failure — re-extract and re-render the
incoming clip. A "no" to (2) is an architecture or prompt failure —
re-render with the handoff contract restored, or reconsider the
architecture (`camera-architectures.md`). A "no" to (3) alone is
almost always (2) in disguise.

---

## Accepting a clip

Never chain from a clip that has not been accepted:

- [ ] Frame 0 matches the conditioning frame it was handed
- [ ] The last frame reads as a frame from the motion requested
- [ ] The angle has not drifted (locked glide especially)
- [ ] Duration, aspect, and resolution match the manifest
- [ ] Nothing entered the frame that `design-dna.md` excludes

A clip whose generator ignored the start conditioning cannot hold its
seam and cannot be repaired downstream. It goes back for re-generation.
