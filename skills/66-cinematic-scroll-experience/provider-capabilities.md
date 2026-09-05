# Provider Capabilities

This skill does not name a generation service, a model, or a price.
Those change faster than any document can track, and hard-coding one
turns a production method into a vendor integration that quietly
expires. What does not change is the set of capabilities a backend
must have for a chain to be possible at all.

**The selection rule is capability, not preference.** A backend the
user likes, that produces beautiful clips, and that cannot accept a
start frame, cannot build a seamless chain. That is a fact about the
technique, not an opinion about the tool.

---

## The capability contract

Describe whatever backend is in play in these terms before planning
the chain around it:

```text
image
  generate                 can produce the opening keyframes
  aspect_control           output aspect is specified, not inferred
  resolution_control       output size is specified

video
  generate                 can produce a clip
  start_frame              accepts a first frame the output must open on
  end_frame                accepts a last frame the output should land on
  duration_control         clip length is specified
  aspect_control           output aspect is specified, not inferred
  native_portrait          can compose vertically, not just crop
  audio_off                audio can be disabled (or is strippable)

operational
  async_jobs               long renders can be launched and polled
  parallel_jobs            more than one render can be in flight
  deterministic_cost       cost per render is knowable before running it
  retry_semantics          a single failed render can be retried alone
```

---

## What each capability decides

| Capability | If present | If absent |
|---|---|---|
| `video.start_frame` | A chain is possible | **No chain.** Nothing in this skill applies; return to discrete-reveal scroll (`22-scroll-storytelling` + `51-motion-implementation`) |
| `video.end_frame` | Segment + transit is available | Continuous take or locked glide only — transits cannot be built, and a transit without end conditioning is not a transit |
| `video.aspect_control` | The frame is what you asked for | Aspect follows the conditioning image; hand it a canvas already in the target aspect, and verify every output |
| `video.native_portrait` | A real portrait chain is possible | The portrait chain must be produced another way, or the crop stopgap is the only option — and it is stated as such (`portrait-chain.md`) |
| `video.duration_control` | Pacing is planned in advance | Pace from measured durations after the fact; the manifest records what actually rendered |
| `operational.parallel_jobs` | Segment + transit renders in parallel | Everything is sequential; the schedule changes, the method does not |
| `operational.deterministic_cost` | The estimate is trustworthy | Calibrate on one real render, then extrapolate — never quote a guess as an estimate |
| `image.generate` | Keyframes come from the same pipeline | Keyframes come from anywhere consistent — the chain only needs a file |

---

## The qualification probe

Never batch against an unverified capability. Documentation is a claim
about a backend; a probe is a measurement of it. One cheap render at
the lowest resolution, before committing:

**Probe 1 — start conditioning.** Generate one clip from a real
keyframe plus a simple forward-motion prompt. Then:

```bash
ffmpeg -ss 0 -i probe.mp4 -frames:v 1 -q:v 2 probe_first.png
```

Frame 0 must be the conditioning image to within codec noise. If the
frame is *similar but clearly re-rendered*, the backend is treating
the image as a style reference rather than a first frame — it cannot
hold a seam, whatever the parameter is called.

**Probe 2 — end conditioning** (only if transits are planned). Repeat
with a different image supplied as the end frame. The final frame must
land on that composition. Near-misses at prop level are expected and
are what the dissolve absorbs; a different composition is a failure.

**Probe 3 — cost and aspect.** Read back what the probe actually cost
and what aspect it actually produced. Both are commonly not what was
requested, and both are cheaper to discover now than across a batch.

Record the probe results in the manifest. Re-run them when the backend
changes, when a model version changes, or when a build resumes after a
long gap — these platforms gain and lose capabilities in both
directions, and a chain built against last quarter's behavior fails in
ways that look like bad luck.

---

## Rules

- One backend for the entire chain. Position continuity survives a
  swap; grain, motion character, and color response do not, and the
  join reads as a cut even though the frames match.
- The single sanctioned exception is one stubborn clip that a content
  filter or a persistent failure will not let through. A slight
  character shift on one short clip behind a dissolve is better than a
  missing clip — and better still is dropping that transit entirely
  and letting the runtime hold the join directly.
- If a user requests a specific backend that fails the capability
  contract, say which capability is missing and what it costs them, in
  one line. Then either use a backend that qualifies or change the
  architecture. Do not ship a chain with unconditioned joins.
- Price every chain before rendering: assets × per-asset cost ×
  re-roll headroom, plus the portrait chain if it was approved. State
  the total. Get a yes.
- Prefer a cheap complete chain over an expensive partial one when
  validating. The architecture is identical, so approval transfers.

---

## Human-rendered chains

The user may render everything themselves, in tools of their choosing.
Nothing about the method changes — only who runs the generator.

The capability contract still applies and must be confirmed *before*
planning: their video tool must accept a start frame, and for transits
an end frame. If it does not, the architecture changes (`SKILL.md`
§6.2), or they pick a tool that does.

Every handoff is a spec table, never prose — see
`manifest-and-handoff.md`. Validation is unchanged and is not softened
because a human rendered the file: frame 0 must match the frame they
were given, or it goes back.
