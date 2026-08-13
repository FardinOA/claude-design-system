# Reduced Motion

Define intentional reduced-motion alternatives. Do not simply disable
all animation — replace, don't remove.

## The replacement, not removal, principle

For every effect that depends on large movement, define what state
change communicates the same information without it:

```text
Replace:
  large movement (parallax, camera moves, sliding transitions,
  scroll-scrubbed transformation)

With:
  opacity changes
  color/state changes
  small-scale transitions
  static composition changes (a new layout appears rather than
  animating into place)
```

## Why removal alone fails

Setting `animation: none`/`transition: none` globally under
`prefers-reduced-motion` often leaves *no* signal that a state
changed at all — a card that was going to slide into view now simply
snaps into existence with no transition, which is jarring rather than
calm, and can leave a visitor unsure whether something loaded
correctly. The reduced-motion path needs its own, deliberately
designed transition vocabulary — usually brief opacity/color
crossfades — not zero transition.

## Scoping

Per `19-motion-principles`, `prefers-reduced-motion` should disable
vestibular-trigger motion specifically (parallax, large-scale
movement, continuous background motion, zoom/rotation) while
preserving small, functional feedback (a button's press-state change,
a focus-ring appearance) that doesn't carry vestibular risk and that
users still benefit from as feedback.

## Testing

Toggle `prefers-reduced-motion` in browser devtools and walk the
entire immersive experience specifically under that setting — verify
every state change still communicates clearly, not just that nothing
crashes.

## Rule

The reduced-motion path is reviewed as its own designed experience
(per `57-immersive-experience`'s `graceful-degradation.md`), with its
own pass through `62-immersive-visual-qa`'s testing — never assumed
correct because the "real" experience passed review.
