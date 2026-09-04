# The Portrait Chain

A wide cinematic composition displayed in a tall viewport shows its
middle third. Everything the composition was doing — the space around
the subject, the destination the camera is heading toward, the
parallax at the edges — is outside the frame. The result is not a
mobile version of the experience; it is a different, worse experience
that happens to use the same footage.

**So the mobile version of a cinematic chain is a second chain,
natively composed vertically — not a crop.** This doubles the asset
count, and that cost is stated to the user and decided by them before
anything renders. It is never assumed in either direction.

---

## The decision

Ask it explicitly, with the cost attached, at planning time:

> The phone version is a second chain rendered natively vertical —
> composed for that frame, not cropped from the wide one. It roughly
> doubles the asset spend (state the number). Do you want it?

- **Yes** → plan `2 × assets`, generate the portrait chain against its
  own portrait keyframes, with its own boundary-frame conditioning
  (`seam-law.md` applies independently to each chain — a portrait clip
  conditioned on a landscape frame is not conditioned), encode
  separately, and run the phone QA in full.
- **No** → ship desktop-only, and say plainly what phones will get:
  the still layer plus whichever clips are served, with the runtime's
  phone hardening on regardless.

## What is *not* the decision

The runtime's phone handling — seek coalescing, poster-until-paint,
priming on first gesture, ignoring URL-bar resizes, safe-area insets
— is always on (`scrub-runtime.md`). That is not "a mobile version";
it is the page not breaking when a phone visits, and it does not
depend on this budget question.

---

## Producing it

The portrait chain is a full parallel run of `scene-chain-pipeline.md`,
not a variant pass over the landscape one:

- **Its own keyframes**, composed vertically. A vertical frame is not
  a crop of a horizontal one — the subject sits differently, the
  camera's destination reads differently, and there is far less
  lateral room for a move to travel through. Some mid-clip moves that
  work wide (long lateral tracks) do not survive the frame at all;
  substitute a move that does rather than shrinking the original.
- **Its own conditioning**, portrait frames throughout.
- **The same World and Do-Not-Change blocks**, byte-identical to the
  landscape chain. Same world, different frame.
- **Explicit aspect on every call.** Backends commonly infer aspect
  from the conditioning image; a portrait chain that inherits a
  landscape aspect by default is the most common way this silently
  fails (`provider-capabilities.md`).

## Encoding for phone decoders

Phone seek cost is dominated by how many frames must be decoded from
the nearest keyframe, so a shorter GOP matters more here than
resolution does:

```bash
ffmpeg -i "raw/portrait_$id.mp4" -an -vf "scale=720:-2" \
  -c:v libx264 -preset slow -crf 23 -pix_fmt yuv420p \
  -g 4 -keyint_min 4 -sc_threshold 0 -movflags +faststart \
  "encoded/${id}-p.mp4"
```

Extract each portrait clip's first frame as its own poster. A
landscape poster under a portrait clip flashes a different composition
at the moment the video paints — visible, avoidable, and a sign the
poster wiring was copied rather than built.

If a phone still stutters on a fast flick after this, tighten the GOP
further before touching resolution.

---

## The crop stopgap

When the portrait budget genuinely is not there, a centre crop of the
landscape chain is a legitimate stopgap — under two conditions:

1. **It is labelled.** The user is told this is the fallback, not the
   mobile version, and agrees to ship it.
2. **It is checked.** Every segment is viewed cropped, and each one's
   focal subject still reads. A crop that loses the subject is worse
   than the still layer alone, which is always the other option.

```bash
ffmpeg -i "raw/$id.mp4" -an \
  -vf "crop=ih*9/16:ih,scale=720:-2" \
  -c:v libx264 -preset slow -crf 23 -pix_fmt yuv420p \
  -g 4 -keyint_min 4 -sc_threshold 0 -movflags +faststart \
  "encoded/${id}-p.mp4"
```

Never ship this silently. A crop presented as the mobile version is a
scope reduction made on the user's behalf without telling them.

---

## Phone QA

For a desktop-only build, one pass is enough: the page loads on a
phone viewport, posters show, nothing overlaps, nothing jumps.

For a portrait build, all of it — on a real device or a throttled
emulation, portrait and landscape:

- [ ] Scroll fast with CPU throttled: the clip tracks, never freezes
- [ ] The first segment shows immediately (poster), and video takes
      over on first scroll — no blank or black frame
- [ ] The portrait encodes are actually being served (check the
      network panel), and they are natively portrait — the video's
      intrinsic width is less than its height, not a downscaled wide file
- [ ] Posters match their clips' first frames — no landscape flash
- [ ] Scrolling so the URL bar collapses does not jump the page
- [ ] Rotation recomposes cleanly
- [ ] Reduced motion shows the still layer and fetches no video
