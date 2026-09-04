---
name: cinematic-scroll-experience
description: The production layer for scroll-scrubbed cinematic experiences — pages where scroll position drives a continuous pre-rendered camera through a chain of scenes rather than triggering discrete reveals. Owns the camera architecture decision (continuous forward take / dive-and-connector / locked glide), the frame-conditioning law that makes chained clips seamless, the provider-capability contract that decides which generation backend can hold a seam at all, the portrait-chain strategy for phones, and the scroll-scrub runtime's required behavior (blob seeking, seek coalescing, crossfade bands, poster-until-paint). Runs only after 57-immersive-experience selects Level 3-4, 22-scroll-storytelling has produced a Scroll Storyboard, and design-dna.md exists — it renders a decided experience, it never decides the art direction. Trigger on requests like "the camera should fly through as you scroll," "an Apple-style scroll-through product page," "turn our process into one continuous shot," "scroll-scrubbed video hero" — but read §6.1 first: most scroll narratives do not need a rendered camera, and this technique's cost, weight, and accessibility burden are real.
---

# Skill 66 — Cinematic Scroll Experience

**Role modeled:** Cinematographer + technical director on a pre-rendered
sequence — the person who decides how the camera moves between beats,
guarantees the cuts are invisible, and gets the footage onto a page
that scrubs it without stuttering.

**Consulted:** after `57-immersive-experience` §6.1 has selected an
Immersion Level of 3 or 4, `22-scroll-storytelling` §7 has produced a
Scroll Storyboard with a Narrative Payload per beat, `65-experience-
strategist` has produced `experience-model.md`, and `63-design-
territories` has produced a binding `design-dna.md`. Never before all
four — this skill produces expensive, irreversible assets against a
visual direction it does not get to choose.

**Depends on:** `design-dna.md` (`63-design-territories` §5.2 — the
world's material, palette, light, and register; every generation
prompt is derived from it, never invented here), `experience-model.md`
(§0 of `CLAUDE.md` — the journey the camera travels), `22-scroll-
storytelling` §7.1/§7.3 (the storyboard and the Asset Sufficiency
Check that decides whether there is enough story to justify a
rendered chain at all), `45-art-director` (imagery/metaphor direction
when the sequence is carried visually), `48-asset-management` (naming,
optimization, licensing of everything this skill generates).

**Feeds into:** `51-motion-implementation` (the runtime lands in the
codebase through it), `59-immersive-performance` (the byte and decode
budget this skill's encodes must fit), `60-immersive-accessibility`
(the reduced-motion and no-video path is designed here and enforced
there), `62-immersive-visual-qa` (seam evidence is a required artifact
in its scroll-state matrix), `/aesthetic-gate`.

This `SKILL.md` holds the gate, the architecture decision, and the
stage sequence. Eight satellite files hold the depth:

| File | Covers |
|---|---|
| `camera-architectures.md` | The three chain shapes, the motion-handoff contract, and the mid-leg grammar chosen from the product's own logic |
| `seam-law.md` | The frame-conditioning invariant, why regenerating an approximation fails, and how a seam is verified rather than assumed |
| `scene-chain-pipeline.md` | The end-to-end stage sequence: plan → stills → legs → boundary frames → conditioned continuation → validate → encode → mount |
| `provider-capabilities.md` | The capability contract a generation backend must satisfy, and how a missing capability changes the architecture instead of being papered over |
| `generation-contract.md` | The prompt contract (World / Camera / Continuity / Do-Not-Change), derived from `design-dna.md` rather than from a house style |
| `portrait-chain.md` | Why phones get a natively-composed vertical chain rather than a centre crop, and what to do when that budget does not exist |
| `scrub-runtime.md` | The runtime's required behavior — blob seeking, seek coalescing, poster-until-paint, crossfade bands, pacing remap — and how to wrap it in React/Next |
| `manifest-and-handoff.md` | The scene-chain manifest every downstream stage reads, and the spec-table handoff when a human renders the assets |
| `attribution.md` | Provenance of the pipeline knowledge imported into this skill |

---

## 1. Purpose

`22-scroll-storytelling` decides what story a scroll tells and what
each beat must deliver. `57-immersive-experience` decides how intense
the treatment should be. Neither answers the production question that
follows when the answer is *a camera moves continuously through this
world*: what shape is the camera path, how are the pieces of footage
made so their joins are invisible, and what does the page have to do
to scrub them without freezing.

That question has exactly one failure mode that matters — a visible
pop, stutter, or freeze at a join — and it is a failure of process,
not of taste. This skill exists to make that process explicit, so a
cinematic scroll experience is either produced correctly or is
correctly declined before any asset is paid for.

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

---

## 4. Principles

- **Condition on reality.** Every continuation is conditioned on an
  extracted frame from the rendered file that precedes it — never on
  the source still, never on a re-render of the same description.
- **One renderer for the whole chain.** Each generation backend has
  its own grain, motion character, and color response. Mixing them
  preserves position continuity and destroys perceptual continuity.
- **Capability, not preference, selects the backend.** A backend that
  cannot accept a start frame cannot hold a seam, and no amount of
  post-processing changes that (`provider-capabilities.md`).
- **The architecture follows the world, not the demo.** A pull-back-
  and-fly-over transit reads as intentional in a map-like or miniature
  register and as a stutter in a grounded, embodied one. Pick from the
  register `design-dna.md` already established.
- **Validate before continuing, not at the end.** A bad boundary frame
  poisons every segment generated after it. Each clip is inspected and
  accepted before it becomes the input to the next.
- **Budget before generating.** Asset count, per-asset cost, re-roll
  headroom, and the total are stated to the user and approved before
  the first paid render — with the cheap-tier preview path offered
  when the total is significant.
- **The page never depends on byte-range support.** Seekability is the
  runtime's own responsibility (`scrub-runtime.md`), not the host's.

---

## 5. Rules

- Never enter this skill without `design-dna.md`, `experience-model.md`,
  and a Scroll Storyboard already in place. This skill has no art
  direction of its own and must not develop one under time pressure.
- Never propose a default world, material, framing, or camera altitude
  independent of `design-dna.md`. Illustrative values anywhere in this
  skill's files are marked as such and are not candidates.
- Never generate a continuation from a still or a description when the
  preceding rendered file exists — that is the one error the whole
  technique is built to prevent (`seam-law.md`).
- Never ship a join that was not verified against real frames. "The
  crossfade will cover it" is a repair for sub-pixel drift, not for a
  content mismatch.
- Never accept a clip whose first frame does not match the frame it
  was handed. Send it back; a wrong start cannot be fixed downstream.
- Never let the reduced-motion, no-JS, or slow-connection path be an
  empty container. It is the still layer, and it tells the same story.
- Never ship a centre crop of the landscape chain as "the mobile
  version" without saying so explicitly and getting the user's
  agreement that it is a stopgap (`portrait-chain.md`).
- Never spend the user's money without an approved estimate, and never
  silently render a second chain (the portrait one) they did not ask
  for.
- Never trap the visitor: the chain is scrubbed by their own scroll,
  never auto-advanced, never scroll-hijacked into a fixed-duration
  playback they cannot leave (`60-immersive-accessibility`).
- Never let this skill's output bypass the gate — a finished cinematic
  scroll build still goes through `62-immersive-visual-qa` and
  `/aesthetic-gate` like anything else.

---

## 6. Decision Trees

### 6.1 "Does this experience actually need a rendered camera chain?"

Run this before anything else. The honest answer is usually no, and
answering no here is a success, not a failure of ambition.

```text
Has 57-immersive-experience selected Level 3 or 4?
  NO  → stop. Levels 0-2 do not use this technique.
        Level 5 is 58-webgl-3d's real-time territory instead; a
        pre-rendered chain and a live 3D scene are different answers
        to different questions (§6.3).
  YES ↓

Does the storyboard's narrative depend on CONTINUOUS SPATIAL
TRAVEL — the visitor being carried through a place, a process, or
an object, where the connection between beats is itself the point?
  NO  → stop. Discrete reveals, pinned sequences, image sequences,
        and transform-driven scroll (22-scroll-storytelling +
        51-motion-implementation) tell most scroll stories better,
        cost a fraction, and degrade gracefully by default.
  YES ↓

Does the world genuinely exist to be photographed or rendered —
real footage you can shoot, an existing 3D asset, or a generated
world design-dna.md actually calls for?
  NO  → stop. A rendered chain of a world nobody decided on is
        atmosphere in search of a subject.
  YES ↓

Can the same story be told in the still layer alone, legibly?
  NO  → fix the story first (22-scroll-storytelling §7.6). A chain
        cannot supply narrative the beats do not have.
  YES ↓

Is there budget for the assets AND the re-rolls AND the portrait
chain if phones matter — and is the byte weight acceptable under
59-immersive-performance's budget?
  NO  → either reduce the segment count to what the budget covers
        (a short chain done properly beats a long one done cheaply),
        or return to the discrete-reveal answer above.
  YES → proceed to §6.2.
```

### 6.2 "Which camera architecture?"

The full comparison, trade-offs, and prompt-level consequences are in
`camera-architectures.md`. The selection question is short:

```text
Is the visitor positioned INSIDE the world (embodied, grounded,
walking/driving/flying through a place at human or vehicle scale)?
  YES → CONTINUOUS TAKE. One camera that only ever advances; each
        segment continues the previous one's last frame; there are no
        transit clips because the segments themselves are the journey.
        Sequential to produce, cannot be parallelized.

Is the visitor positioned ABOVE the world (looking at it as an
object, a map, a model, a system seen whole)?
  YES → SEGMENT + TRANSIT. Each scene gets its own approach clip;
        between them, a transit clip lifts out and travels to the
        next. Parallelizable, and the direction reversal at each join
        reads as intentional at this vantage — and only at this
        vantage.

Does the register call for the camera itself to be invisible —
a fixed vantage the world moves past, rather than a camera that
moves through it?
  YES → LOCKED GLIDE. The continuous take with the angle pinned in
        every segment. Calmest, cheapest to re-roll, least
        expressive; verify the angle has not drifted at each
        boundary rather than assuming it held.
```

The answer is recorded in `design-dna.md`'s Evidence Binding table
with a citation into `experience-model.md` or `design-dna.md` §register
— it is a visual decision like any other, and "it looks better" is not
a reason (`63-design-territories` §5.1).

### 6.3 "Pre-rendered chain, or real-time 3D?"

```text
Is the camera path FIXED and authored?
  YES, and the visitor only travels along it     → pre-rendered chain
                                                    (this skill)
  NO — the visitor steers, or the scene responds
  to input/state/data in ways a fixed path can't  → 58-webgl-3d
Does content need to change per user/session/data?
  YES → 58-webgl-3d (a pre-rendered chain is frozen at build time)
Is the device budget hostile (low-end phones dominant)?
  → a chain is often kinder: decode is cheaper than a live GPU scene,
    but the bytes are larger. Measure both against
    59-immersive-performance rather than assuming either.
```

---

## 7. The Production Sequence

Nine stages. Full commands, validation criteria, and the manifest
schema are in `scene-chain-pipeline.md`; this is the shape and the
gate at each step.

```text
1  PLAN        Segment list derived from the Scroll Storyboard —
               one segment per beat, not per section heading. Camera
               architecture selected (§6.2). Manifest scaffolded.
               ── gate: segment count × cost estimated and approved
2  CONTRACT    The generation contract written from design-dna.md —
               World / Camera / Continuity / Do-Not-Change blocks,
               reused byte-identically across every asset.
               ── gate: nothing in it originates here rather than in
                  design-dna.md
3  KEYFRAMES   One opening image per segment, all from the identical
               World block. These are the posters and the still-layer
               story, so they ship regardless of what happens next.
               ── gate: read as one world; the still layer alone
                  tells the story
4  CAPABILITY  Confirm the chosen backend accepts the conditioning
               the architecture requires, on a single cheap probe,
               before batching. (provider-capabilities.md)
               ── gate: probe output's first frame matches the input
5  CHAIN       Generate each clip conditioned on the real frame(s)
               extracted from its neighbours (seam-law.md). Continuous
               take is strictly sequential; segment+transit renders
               segments in parallel, then transits.
               ── gate: every clip inspected before it becomes an
                  input to the next
6  BOUNDARIES  Extract and archive every boundary frame. These are
               the evidence a seam was conditioned, not just claimed.
7  ENCODE      Native resolution, short GOP, no audio, faststart.
               Portrait chain if it was approved (portrait-chain.md).
               ── gate: total bytes inside 59-immersive-performance's
                  budget
8  MOUNT       Wire the manifest into the runtime (scrub-runtime.md);
               still layer and reduced-motion path wired first, chain
               second, so the degraded path is never an afterthought.
9  VERIFY      Seam evidence, scrub tracking, phone behavior,
               reduced-motion, keyboard and screen-reader path.
               ── gate: 62-immersive-visual-qa, then /aesthetic-gate
```

**Preview before committing.** When a backend offers a cheap tier,
run the entire chain there first at low resolution. A cheap complete
chain answers questions a single expensive clip cannot — pacing,
whether the joins land, whether the story survives being travelled —
and the architecture is identical, so approved work translates
directly. Suggest this unprompted whenever the estimate is
significant relative to what the user has.

---

## 8. Best Practices

- Derive segments from narrative beats, never from a section list. A
  page with nine headings may be a four-segment journey.
- Give the beats that matter more scroll distance, and let the camera
  settle mid-segment exactly where the copy peaks — pacing lives in
  the scroll mapping as much as in the footage (`scrub-runtime.md`).
- Keep the focal subject where the camera is actually going. A
  composition whose subject drifts to the frame edge fights every
  crop, poster, and portrait render downstream.
- Look at every boundary frame as a human before feeding it forward.
  It should look like a frame from the motion you asked for — the
  cheapest quality gate in the whole pipeline.
- Archive prompts, seeds, conditioning frames, and manifest together.
  A chain that cannot be partially re-rendered six months later is a
  one-shot asset, and `48-asset-management` treats it accordingly.
- Budget re-rolls explicitly (a fixed headroom per expressive
  segment), because expressive moves fail more often than plain ones.
- When a single clip is repeatedly refused or unusable, dropping that
  transit and letting the runtime hold the join directly is a better
  outcome than a mismatched substitute.
- Encode once at native resolution with a short GOP and let the
  runtime's seeking strategy do the rest — softness introduced by
  downscaling to "help scrubbing" cannot be recovered.

---

## 9. Anti-patterns

- **Conditioning on the still instead of the rendered frame.** The
  single most common failure; produces a visible pop at exactly the
  moment the effect is supposed to be invisible.
- **Trusting the crossfade.** A dissolve hides codec-level drift. It
  cannot hide different props, different light, or a different camera
  position.
- **Mixing renderers to save money.** Position continuity survives;
  grain and motion character do not, and the join reads as a cut.
- **Reversing direction at a join in an embodied register.** Pixel-
  perfect and still wrong — this is a velocity failure, not a position
  failure, and no amount of re-extraction fixes it.
- **Treating the still layer as a fallback.** It is the accessible,
  no-JS, slow-connection, reduced-motion experience. A container with
  a spinner in it is not a story.
- **A chain with no story.** Beautiful continuous travel through
  beats that carry no narrative payload is `CLAUDE.md` §4's beautiful
  emptiness with a bigger download.
- **Auto-advancing the camera.** The moment the chain plays itself,
  the visitor is a passenger in an animation they cannot exit.
- **Shipping the desktop chain to phones and calling it responsive.**
  A tall viewport shows the middle third of a wide composition; the
  story was composed for a different frame (`portrait-chain.md`).
- **Deciding the world here.** Choosing material, palette, or framing
  at production time because the storyboard did not specify it — go
  back to `63-design-territories` and get a decision with evidence
  behind it.

---

## 10. Checklists

**Before generating anything**
- [ ] Immersion Level 3-4 selected; §6.1 passed on its own terms
- [ ] Scroll Storyboard exists, with a narrative payload per beat
- [ ] `design-dna.md` exists; the generation contract derives from it
- [ ] Camera architecture selected and evidence-bound
- [ ] Backend capability probe passed for the required conditioning
- [ ] Asset count, cost estimate, and re-roll headroom approved
- [ ] Portrait chain explicitly decided — in or out, stated either way

**Per clip, before it becomes an input**
- [ ] First frame matches the frame it was conditioned on
- [ ] Last frame reads as a frame from the motion that was asked for
- [ ] Duration, aspect, and resolution match the manifest
- [ ] Velocity at both ends is compatible with its neighbours

**Before mounting**
- [ ] Every boundary frame extracted and archived
- [ ] Encodes inside the performance budget
- [ ] Still layer complete and legible on its own
- [ ] Manifest validates: segment count, join count, asset paths

**Before calling it done**
- [ ] Seam evidence captured at every join, both scroll directions
- [ ] Scrub tracks scroll continuously; no freeze on a fast flick
- [ ] Phone: correct assets served, no layout jump, no blank first paint
- [ ] Reduced-motion path shows the still layer, no video fetched
- [ ] Keyboard and screen-reader users get the narrative
- [ ] `62-immersive-visual-qa` and `/aesthetic-gate` passed

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Necessity | A chain because it looks impressive | §6.1 passed on narrative grounds, with the cheaper answer explicitly considered and ruled out |
| Seam integrity | Joins assumed correct, or hidden under dissolves | Every join conditioned on extracted frames and verified against evidence in both directions |
| Architecture fit | The showy architecture picked by default | Architecture traced to the register in `design-dna.md`, with the reversal trade-off stated |
| Art-direction discipline | The world invented at production time | Every generation prompt derived from `design-dna.md`; nothing originates here |
| Degradation | Reduced-motion/no-JS path is an empty frame | Still layer tells the same story; no video fetched when motion is not wanted |
| Runtime behavior | Freezes on fast scroll, blank first paint, page jumps on phones | Seek coalescing, poster-until-paint, and stable layout verified on a real device |
| Cost discipline | Assets generated, then priced | Estimate approved first; preview tier used; re-roll headroom budgeted |
| Story density | Long, beautiful, empty travel | Every segment carries a narrative payload; the scroll distance is earned |

---

## 12. References

- `22-scroll-storytelling` §7 — owns the storyboard, narrative payload,
  Asset Sufficiency Check, and Scroll Frame Test this skill executes
  against; it decides what the story is, this skill renders it.
- `57-immersive-experience` §6.1 — the Level selection that gates this
  skill; Level 3-4 only.
- `63-design-territories` §5.2 — `design-dna.md` and Evidence Binding;
  the camera architecture is a visual decision recorded there.
- `45-art-director` — imagery, metaphor, depth and materiality for the
  world this skill photographs.
- `58-webgl-3d` §3, §6.1 — the real-time alternative and the Medium
  Ladder; §6.3 above is the boundary between them.
- `59-immersive-performance` — the byte, decode, and frame budget the
  encodes must fit.
- `60-immersive-accessibility` — reduced motion, escape routes, and the
  non-visual narrative path.
- `62-immersive-visual-qa` — the scroll-state and viewport evidence
  matrix seam verification feeds.
- `48-asset-management` — naming, optimization, provenance, and
  licensing for everything generated here.
- `attribution.md` — provenance of the pipeline knowledge imported
  into this skill.
