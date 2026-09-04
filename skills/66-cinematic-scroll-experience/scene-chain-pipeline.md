# Scene Chain Pipeline

The operational sequence behind `SKILL.md` §7. Commands here are
`ffmpeg`/shell, which are stable; generation calls are deliberately
written as a `generate_clip` seam you fill in for whatever backend
qualified (`provider-capabilities.md`).

Work in one directory per build, with the manifest at its root
(`manifest-and-handoff.md`). Everything below reads and writes that
directory.

```text
build/
  manifest.json          the contract every stage reads
  contract/              WORLD / CAMERA / DO-NOT-CHANGE blocks, and
                         one SUBJECT file per asset
  keyframes/             one opening image per segment
  raw/                   rendered clips, exactly as returned
  frames/               extracted boundary frames (the seam evidence)
  encoded/               delivery encodes, landscape and portrait
  posters/               keyframes optimized for the web
```

---

## 1. Plan

Segments come from the Scroll Storyboard's beats
(`22-scroll-storytelling` §7.1), one segment per beat that involves
travel. A page with nine headings is frequently a four-segment
journey; do not map segments to section titles.

Write the manifest first, with every asset listed and every join
declared, before anything is generated. Asset count follows from the
architecture:

```text
continuous take / locked glide :  S keyframes,  S clips
segment + transit              :  S keyframes,  S + (S−1) clips
                                  ×2 if the portrait chain is approved
```

State the total, the per-asset cost, and the re-roll headroom to the
user. Get approval before the first paid render.

## 2. Contract

Write `contract/world.txt`, `contract/camera.txt`,
`contract/donotchange.txt` once, from `design-dna.md`
(`generation-contract.md`), and one `contract/subject_<id>.txt` per
asset. Assemble prompts by concatenation so the shared blocks are
provably identical rather than retyped:

```bash
build_prompt() {   # $1 = asset id, $2 = per-asset camera move file
  cat contract/world.txt "$2" "contract/subject_$1.txt" contract/donotchange.txt
}
```

## 3. Keyframes

One image per segment, all from the same World block. Generate them
all, then review them as a set before continuing.

```bash
for id in $SEGMENT_IDS; do
  generate_image "$(build_prompt "$id" contract/camera_still.txt)" \
                 "keyframes/$id.png" &
done
wait
```

Validate each: it opens, the aspect is what was asked for within a few
percent, the long edge clears the resolution floor. Re-roll individual
failures rather than restarting the batch.

## 4. Capability probe

One cheap render, checked as `provider-capabilities.md` describes,
before any batch. Record the result in the manifest.

## 5. The chain

**Continuous take / locked glide — strictly sequential.** Each leg is
conditioned on the previous leg's extracted last frame:

```bash
prev_frame="keyframes/$FIRST_SEGMENT.png"
for id in $SEGMENT_IDS; do
  generate_clip --start-frame "$prev_frame" \
                --prompt "$(build_prompt "$id" "contract/move_$id.txt")" \
                --out "raw/$id.mp4"
  accept_clip "raw/$id.mp4" "$prev_frame" || exit 1   # §"Acceptance" below
  ffmpeg -sseof -0.15 -i "raw/$id.mp4" -frames:v 1 -q:v 2 "frames/last_$id.png"
  prev_frame="frames/last_$id.png"
done
```

The `accept_clip` line is the whole discipline. A leg that is not
inspected before its last frame is extracted will silently condition
everything after it.

**Segment + transit — segments in parallel, then transits.** Segments
are conditioned on their own keyframes, so they are independent:

```bash
for id in $SEGMENT_IDS; do
  generate_clip --start-frame "keyframes/$id.png" \
                --prompt "$(build_prompt "$id" "contract/move_$id.txt")" \
                --out "raw/$id.mp4" &
done
wait

# boundary frames on both sides of every join
for id in $SEGMENT_IDS; do
  ffmpeg -sseof -0.15 -i "raw/$id.mp4" -frames:v 1 -q:v 2 "frames/last_$id.png"
  ffmpeg -ss 0        -i "raw/$id.mp4" -frames:v 1 -q:v 2 "frames/first_$id.png"
done

# transits, conditioned on BOTH neighbours' real frames
for j in $JOIN_INDEXES; do          # a = outgoing segment, b = incoming
  generate_clip --start-frame "frames/last_$a.png" \
                --end-frame   "frames/first_$b.png" \
                --prompt "$(build_prompt "transit_$j" contract/move_transit.txt)" \
                --out "raw/transit_$j.mp4"
done
```

**Shell hygiene.** Keep every array-driven chain step in a real script
run with `bash script.sh`. Array indexing differs between shells, and
an off-by-one in this loop conditions a clip on the wrong scene's
frames — which looks like a generation problem and is not.

## 6. Acceptance

Before any clip becomes an input to another, and before it is encoded:

```bash
accept_clip() {   # $1 = rendered clip, $2 = the frame it was conditioned on
  ffmpeg -ss 0 -i "$1" -frames:v 1 -q:v 2 /tmp/actual_first.png
  # compare /tmp/actual_first.png against "$2" — by eye, and/or numerically
  ffprobe -v error -show_entries stream=width,height,duration \
          -of default=noprint_wrappers=1 "$1"
}
```

Judge the comparison by composition, not by a similarity score
(`seam-law.md`). What you are ruling out is *a different render of the
same place*, and that shows up as moved props and changed light, not
as a number.

## 7. Encode

Scrubbing sets `currentTime` from scroll position. Two things matter,
and both are commonly gotten backwards:

- **Seekability is the runtime's job, not the encode's.** Fetching
  each clip as a blob makes it fully seekable regardless of whether
  the host serves byte ranges (`scrub-runtime.md`). Because of that,
  all-intra encoding is unnecessary — it multiplies file size for no
  benefit here.
- **Do not trade quality for smoothness.** Downscaling to "help
  scrubbing" produces a soft chain and does not fix seek cost; a short
  GOP does.

```bash
ffmpeg -i "raw/$id.mp4" -an \
  -c:v libx264 -preset slow -crf 20 -pix_fmt yuv420p \
  -g 8 -keyint_min 8 -sc_threshold 0 -movflags +faststart \
  "encoded/$id.mp4"
```

Same settings for every clip in a chain — mixed encode quality reads
as unevenness across the journey. Strip audio (it is muted anyway).
Keep the raw renders: they are the only source for a re-encode, and
the only frames worth re-extracting from.

A light sharpen (`-vf unsharp=5:5:0.8:5:5:0.0`) counters the softness
generated video tends to carry. Judge it on the actual footage rather
than applying it reflexively.

Optimize the keyframes into `posters/` as well — they are shipped
assets, not intermediates (`48-asset-management`).

Portrait encodes: `portrait-chain.md`.

## 8. Mount

Wire the manifest into the runtime (`scrub-runtime.md`). Order
matters: still layer and reduced-motion path first, verified working,
then the chain on top. Built the other way around, the degraded path
is whatever is left over.

## 9. Verify

`SKILL.md` §10's final checklist, `seam-law.md`'s three questions at
every join, then `62-immersive-visual-qa` and `/aesthetic-gate`.

---

## Resuming and re-rolling

Chains fail partway through — a refused render, an exhausted balance,
an unusable leg. The manifest plus the archived boundary frames are
what make that recoverable: finished clips are still valid, and a
resumed run starts from the last accepted frame.

Two things protect this:

- **Never delete `raw/` or `frames/`.** They are the resume point.
- **Download results immediately.** Hosted result URLs commonly
  expire within a day or two.

A single re-rolled segment in the middle of a continuous take
invalidates every leg after it, because its last frame changes. A
re-rolled segment in a segment+transit chain invalidates only its two
adjacent transits. That asymmetry is worth weighing at §6.2 when the
budget is tight and the story is still moving.
