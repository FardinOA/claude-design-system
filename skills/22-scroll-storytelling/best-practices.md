# Skill 22 — Scroll Storytelling — §8 Best Practices

## 8. Best Practices

- Do §7.1's storyboard the same way a film sequence would be
  storyboarded — on paper/in a doc, before any implementation — so
  pacing problems surface while they're still cheap to fix.
- Provide a visible scroll-progress indicator for long scroll-scrubbed
  sequences so users understand they're in an extended interactive
  section, not stuck.
- Test on both trackpad (smooth, variable-speed) and mouse-wheel
  (discrete, chunkier) scroll input — pacing that feels right on one can
  feel broken on the other.
- Keep pinned sections short in actual scroll distance — long pins feel
  like the page is "stuck" more than they feel cinematic.
- Run the Boredom Test (§7.5) and Scroll Frame Test (§7.7) again after
  implementation, not just on the storyboard — beats can get lost
  between plan and build.
