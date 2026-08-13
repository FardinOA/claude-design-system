# RTL (Right-to-Left)

RTL is a mirror line, not a blanket flip. Reading direction and layout
flow mirror in RTL. Numerals, media playback controls, brand marks, and
most charts' time axis do not — they're fixed real-world conventions,
not text.

## The Mirror Line test

For every icon or directional element, ask: does this encode *reading
direction* (text flow, an arrow implying next/back, alignment)?

- **Yes** → it mirrors in RTL.
- **No** — does it represent a *fixed real-world convention* (a play
  button, a clock face, a numeral, a logo)?
  - **Yes** → it does not mirror, regardless of container direction.
  - **Uncertain** → check how a shipped RTL product in the same
    category handles it before deciding.

## What actually needs verification, not assertion

"Does this support RTL?" is answered by rendering a real RTL locale
(Arabic or Hebrew) end to end and checking it — never by reading the
component code or reasoning about `direction: rtl` in the abstract.

Specifically check, rendered:

- Layout mirrors (nav order, sidebar position, form-label alignment).
- Icons follow the Mirror Line above — media controls, numerals, and
  logos are *not* mirrored; back/forward/chevron icons *are*.
- Mixed-direction content (an RTL sentence containing an English
  product name or a number) renders with correct bidi behavior — this
  is where naive `direction: rtl` most often breaks, since the
  Unicode Bidirectional Algorithm (UAX #9) has to resolve embedded
  LTR runs correctly, not just flip the whole line.
- Form inputs, especially ones mixing RTL labels with LTR data (email
  addresses, phone numbers) — these are also mixed-direction content.

## Reading order vs. screen-reader order

RTL visual mirroring and screen-reader traversal order are two
different things that can drift independently — see
`30-accessibility-specialist` for how DOM order and visual order
interact. Verify both: sighted RTL reading order (visual) and
screen-reader traversal order (DOM), not just one.

## Rule

Never ship an RTL claim backed only by `direction: rtl` applied
globally with no per-element Mirror Line audit — that's the single
most common RTL anti-pattern (media controls and logos end up mirrored
along with everything else).
