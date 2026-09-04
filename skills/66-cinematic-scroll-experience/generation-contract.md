# The Generation Contract

Every asset in a chain is generated from four blocks. Three of them
are byte-identical across the entire chain; only one changes per
asset. That asymmetry is what makes a set of independently generated
clips read as one world.

```text
┌─ WORLD ──────────── identical in every asset ──────────────────────┐
│  Material, palette, light quality, level of abstraction, exclusions │
│  ── derived from design-dna.md. Nothing originates here.            │
├─ CAMERA ─────────── identical shape, per-asset move ───────────────┤
│  The handoff clauses (verbatim) + this asset's mid-clip move        │
├─ SUBJECT ────────── the only per-asset block ──────────────────────┤
│  What is in THIS beat, and where the camera is going within it      │
├─ DO NOT CHANGE ──── identical in every asset ──────────────────────┤
│  The invariants: what must not drift between assets                 │
└────────────────────────────────────────────────────────────────────┘
```

---

## WORLD — derived, never invented

Every clause in this block traces to a row in `design-dna.md`. If a
property the generator needs is not decided there — the material a
surface is made of, whether light is warm or neutral, how abstract the
world is — that is a gap in the design direction, and it is filled by
returning to `63-design-territories`, not by choosing something here
that looks good.

What the block has to pin down, because a generator will otherwise
choose differently every time:

- **Material and finish** of the world's surfaces
- **Palette**, as explicit values, in the terms `design-dna.md` uses
- **Light** — direction, hardness, temperature, time of day
- **Level of abstraction** — how far from literal the world sits
- **Ground and backdrop** — what is behind and beneath everything,
  stated positively (what it *is*), and locked (it does not change
  between assets)
- **Exclusions** — text, lettering, logos, watermarks, and anything
  `design-dna.md` rules out

Write it once. Reuse it byte-for-byte. Resist the urge to improve the
wording partway through a chain: a "better" World block on segment
four is a different world from segments one to three.

**Self-containment.** Assume every asset may be generated in a
different session, or by a different person, in a different tool. So
aspect ratio, resolution floor, backdrop lock, and palette live in the
prompt *text*, never only in a tool's settings panel. A prompt that
depends on a setting you cannot guarantee will drift the moment
anything about the run changes.

---

## CAMERA

Two clauses verbatim in every clip prompt (`camera-architectures.md`):

1. Continue the motion this clip's conditioning frame came from.
2. In the final beat, settle into a slow steady advance toward where
   the next clip goes.

Between them, this asset's move, chosen from the beat's own logic. For
the locked glide, the move slot instead carries the angle-pinning
clause, identically, in every asset.

---

## SUBJECT

The only block that changes. It describes what is in this beat and
where within it the camera is heading. Two things make it work:

- **Concrete nouns.** Specific objects anchor a scene; adjectives
  float. The props that signal *this* stage of *this* product are what
  make a beat identifiable, and they come from `experience-model.md`'s
  section-job map, not from an idea of what the category usually
  contains.
- **A named focal point.** "The camera moves toward X" needs an X. A
  clip with no destination wanders, and its last frame is unusable as
  a conditioning input.

Compose for the centre. Everything downstream — the poster, the
portrait render, every `object-fit: cover` box the runtime puts the
video in — is kinder to a composition whose subject sits centrally
with a little headroom, and hostile to one whose subject lives at an
edge.

---

## DO NOT CHANGE

The explicit invariant list, repeated in every asset. Generators drift
on exactly these, and naming them is cheaper than re-rolling:

- palette and material
- light direction and temperature
- the identity of any recurring object, character, or product
- world scale (how big things are relative to each other)
- the backdrop
- the exclusions

---

## Keyframes

One image per segment, all from the identical World block, generated
before any clip. They are three deliverables at once: the conditioning
input for the opening clip, the poster the runtime shows until video
paints, and the still layer that *is* the experience under reduced
motion, no JS, and slow connections.

Review them together, as a set, before generating a single clip. They
must read as one place — same light, same material, same distance from
literal. One off-style keyframe is cheap to re-roll now and expensive
after it has conditioned an entire leg.

**One source for all keyframes in a build.** Two generators, or two
substantially different sessions, render with different character.
Mixing them across segments reads as style drift, for the same reason
the chain uses one video backend throughout.

---

## What must never appear in this contract

- A material, palette, framing, or camera altitude that came from an
  example rather than from `design-dna.md`
- A house style of any kind — this skill has none, deliberately
  (`CLAUDE.md` §8)
- Text, lettering, or logos rendered into the footage: copy is the
  page's job, it needs to be selectable, translatable, and legible to
  a screen reader, and baked-in text cannot be any of those
- Anything that would need to change if the product changed but the
  category did not — that is a category default wearing a prompt
  (`63-design-territories` §5.3)
