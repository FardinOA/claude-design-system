# Manifest and Handoff

## The scene-chain manifest

One file, at the root of the build directory, that every stage reads
and writes. It is the contract between planning, generation,
validation, encoding, and the runtime — and the reason a chain can be
resumed, partially re-rendered, or handed to someone else.

```jsonc
{
  "architecture": "continuous-take",     // | "segment-transit" | "locked-glide"
  "designDna": "../design-dna.md",       // the binding source for the world
  "experienceModel": "../experience-model.md",
  "aspect": { "primary": "16:9", "portrait": "9:16" },
  "portraitChain": true,                 // decided with the user, never assumed

  "backend": {
    "id": "<whatever qualified>",
    "probe": {
      "startFrame": "pass",              // required for any chain
      "endFrame": "pass",                // required only for transits
      "aspectHonored": true,
      "costPerClip": "<measured, not quoted>",
      "verifiedAt": "<date>"
    }
  },

  "segments": [
    {
      "id": "<beat id from the Scroll Storyboard>",
      "beat": "<the narrative payload this segment carries>",
      "keyframe": "keyframes/<id>.png",
      "poster": "posters/<id>.webp",
      "clip": "encoded/<id>.mp4",
      "clipPortrait": "encoded/<id>-p.mp4",
      "posterPortrait": "posters/<id>-p.webp",
      "scroll": 1.0,                     // viewport-heights of dwell
      "linger": 0.0,                     // mid-band settle, 0 = linear
      "move": "contract/move_<id>.txt",
      "conditionedOn": "frames/last_<previous id>.png",
      "boundaryFrames": {
        "first": "frames/first_<id>.png",
        "last":  "frames/last_<id>.png"
      },
      "accepted": { "firstFrameMatches": true, "reviewedAt": "<date>" },
      "copy": { "eyebrow": "", "title": "", "body": "", "tags": [] }
    }
  ],

  "joins": [
    {
      "from": "<segment id>",
      "to": "<segment id>",
      "clip": null,                      // null on a direct handoff
      "startFrame": "frames/last_<from>.png",
      "endFrame": "frames/first_<to>.png",
      "crossfade": 0.1,                  // viewport-heights of dissolve
      "verified": { "forward": true, "reverse": true }
    }
  ]
}
```

Notes on fields that carry weight:

- **`conditionedOn` and `boundaryFrames` are the seam evidence.** A
  segment with an empty `conditionedOn` on anything but the first
  segment is an unconditioned join, whatever the footage looks like.
- **`accepted` is set by a human looking at the clip**, not by the
  generation call returning success.
- **`joins[].clip: null` is legitimate** — it means the runtime holds
  that join directly with a dissolve. It is the correct outcome when a
  transit cannot be produced acceptably, and better than a mismatched
  substitute.
- **`copy` lives here, not in the footage.** Text baked into video
  cannot be selected, translated, restyled, or read aloud
  (`generation-contract.md`).
- **`verified` is filled at QA**, per direction, because a join can
  pass forward and fail in reverse.

The runtime consumes this manifest directly. If it needs a different
shape, transform it at build time rather than maintaining two sources
of truth about what the chain is.

---

## Human-rendered handoff

When the user renders the assets themselves
(`provider-capabilities.md`), the handoff is **always a spec table**,
never a prose description of what to do. They will work through it
offline, out of order, over days; the table is the contract for what
is still outstanding.

One row per asset, with a status column kept current as files arrive:

| Prompt file | Conditioning frame(s) | Output filename | Spec | Status |
|---|---|---|---|---|
| `contract/…_<id>.txt` | `keyframes/<id>.png` | `raw/<id>.mp4` | 16:9, ~8s, no audio, highest quality | pending |
| `contract/…_<id2>.txt` | `frames/last_<id>.png` | `raw/<id2>.mp4` | as above | pending |
| `contract/…_transit_0.txt` | start `frames/last_<a>.png`, end `frames/first_<b>.png` | `raw/transit_0.mp4` | 16:9, ~5s, no audio | pending |

State the acceptance rule alongside it, because it is the part that
gets skipped:

> The start frame must be obeyed exactly — the clip has to *open* on
> that image, not resemble it. The end frame only needs to land on the
> same composition; small differences are absorbed by the dissolve.

And the sequencing constraint, when it applies:

> On a continuous take, the rows are sequential. Each row's
> conditioning frame comes out of the previous row's finished file, so
> the table is filled in one row at a time — that frame does not exist
> until you deliver the clip before it.

Validate each delivered file against `seam-law.md`'s acceptance list
before marking it accepted. A file rendered by a person gets exactly
the same scrutiny as one rendered by a pipeline: a clip whose tool
ignored the start frame cannot hold its seam, and no dissolve repairs
it.
