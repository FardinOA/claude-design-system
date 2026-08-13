# Scroll State Testing

Verifying `22-scroll-storytelling`'s beats actually render as planned,
at real scroll speed — the gap this file exists to close between "the
Storyboard document says X happens at 40% scroll" and "X actually,
observably happens at 40% scroll in the built page."

## What to verify per beat

For each interval point in the Scroll Storyboard (`22-scroll-storytelling`
§7.1):

- The visual state matches what the Storyboard specified — not
  approximately, specifically (per `screenshot-testing.md`'s captured
  evidence).
- The Narrative Payload (`22-scroll-storytelling` §7.2) is actually
  present at that point — the heading/content/animation combination
  the Storyboard called for, not a placeholder or a simplified
  version that shipped instead.
- Timing feels right at realistic scroll speed — a beat that reads
  correctly when scrolled through slowly for careful review can pace
  wrong (too fast to register, or lagging behind the visitor's actual
  scroll position) at a normal scroll speed.

## Testing at realistic speed

Scroll through the sequence at a pace matching how a real visitor
would actually scroll (moderate, continuous, not deliberately slow
frame-by-frame) — a sequence tuned and verified only by scrolling
slowly for inspection can fail at real speed in ways that slow
inspection wouldn't surface (a transform that hasn't finished before
the next beat starts, a scroll-scrubbed animation that visibly lags).

## Pinned sections specifically

For any pinned/scroll-hijacked section (`57-immersive-experience`'s
`scroll-experience.md`), verify:

- The pin engages and releases at the correct scroll positions, with
  no visible jump or snap.
- The content inside genuinely progresses with scroll input during the
  pin — not stuck, not racing ahead of the visitor's actual scroll
  distance.
- The escape route (`immersive-navigation.md`) actually works —
  tested, not assumed present because it's documented.

## Rule

"Implements the Storyboard" is a code-review claim; "verified against
the Storyboard, rendered, at realistic scroll speed" is what this
skill requires before sign-off — the two are not interchangeable.
