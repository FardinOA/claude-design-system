# Skill 66 — Cinematic Scroll Experience: §8 Best Practices and §9 Anti-patterns

Read once `SKILL.md` §6.1 has passed and production starts (§7 stage 1
onward), and again when reviewing a produced chain.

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
