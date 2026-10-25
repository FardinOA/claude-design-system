# 53-apple-fluid-motion — §7 Best Practices: multimodal feedback and process

## 7. Best Practices

### Multimodal feedback

Three rules for combining motion, sound, and haptics (from *Designing
Audio-Haptic Experiences*):

1. **Causality** — it must be obvious what caused the feedback; trigger
   it on the actual causal event and match its character to the
   action's physicality.
2. **Harmony** — visual, sound, and haptic fire on the *same frame*;
   latency between them destroys the illusion of one event.
3. **Utility** — add feedback only where it earns its place; reserve
   haptics/sound for meaningful moments (success, error, commit, snap).
   Over-feedback trains people to ignore all of it.

### Process

- Prototype interactively — a working, interactive demo surfaces
  problems "a million static designs" can't, and sets a concrete bar
  that prevents a mediocre final implementation.
- Design interaction and visuals together — motion is not a layer
  added after the pixels are settled.
- Test with real people in real context, and review motion with fresh
  eyes: play it in slow motion or frame-by-frame to catch what's
  invisible at full speed (the same discipline `51-motion-implementation`
  §7 applies to standard UI motion).
