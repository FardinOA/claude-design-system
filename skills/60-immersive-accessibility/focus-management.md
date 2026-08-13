# Focus Management (Immersive)

Focus order and visibility through pinned scenes, transitions, and
custom navigation — the specific ways immersive interaction complicates
what's normally a straightforward DOM-order concern.

## Focus order through scroll-driven sections

A pinned/scroll-driven section that reveals content progressively
should update its focusable elements' tab order to match what's
currently visually meaningful — a visitor tabbing through should reach
elements in something close to the order a sighted visitor
encounters them visually, not the raw DOM order if that order was
authored for animation/layering convenience rather than reading
sequence.

## Focus visibility during transitions

If focus lands on an element mid-transition (e.g. immediately after a
section reveals), the focus indicator must be visible at that moment,
not only once the transition settles — a focus ring hidden behind an
in-progress animation is effectively invisible to the keyboard user
who needs it.

## Managing focus on state changes

When an immersive interaction changes what's on screen substantially
(a configurator update, entering/exiting a full-screen takeover), move
focus deliberately to the most relevant new element (per standard SPA
focus-management practice) rather than leaving focus stranded on an
element that's no longer visible or relevant, or silently resetting to
the top of the page.

## Focus traps, used only when justified

A focus trap (keeping Tab cycling within a defined region) is
appropriate only for genuinely modal states — per
`keyboard-navigation.md`, always paired with an Escape path out. An
immersive section that isn't actually modal (the rest of the page is
still reachable, just visually de-emphasized) should not trap focus at
all.

## Rule

After any transition or state change, verify explicitly: is focus
currently on a visible, sensible element? An immersive experience
frequently moves visual content around in ways a standard app doesn't
— focus needs to be actively managed through those moves, not assumed
to remain sensible by default.
