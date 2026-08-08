# Footer Delight Easter Egg

**Category:** footer
**Source:** MANA Yerba Maté (en.manayerbamate.com), case study dated
2026-08-08
**Page/section studied:** site footer — two confirmed trigger buttons
(`startGame`/`btnEspaceDesktop` labeled "Press Space to jump", and a
mobile equivalent `startGameMobile`/`btnEspaceMobile` labeled "Jump
key"), preceded by large, per-letter-animated decorative headings
marked `aria-hidden="true"`, all positioned immediately before the
copyright line.
**Evidence type:** DOM-source evidence (button/element structure and
copy read directly via `curl`).

## Purpose
Rewards a visitor who scrolls all the way to the bottom of the page
with an unexpected, optional, playable moment of delight — extending
the page's narrative/emotional arc past its primary conversion close
without competing with it.

## Why it works
Reaching the footer is, by default, simply "running out of content" —
a neutral or even slightly deflating moment after a page has made its
case. Placing a genuine, playable surprise there instead turns that
same moment into a small payoff specifically for visitors who engaged
enough to scroll to full depth — it's discretionary (skippable,
optional, doesn't block or delay the copyright/legal content it sits
beside) and costs nothing to a visitor who doesn't engage with it,
while giving something extra to one who does.

## When to use
Consumer, D2C, or brand-storytelling products with a warm, playful
register and genuine room for personality — particularly effective
when the rest of the site has already established a craft-conscious,
detail-oriented tone, so the Easter egg reads as a continuation of
that care rather than an isolated gimmick.

## When NOT to use
Enterprise, regulated, financial, or any high-stakes transactional
product — a playful footer distraction is register-inappropriate and
risks undercutting the seriousness or trust those categories need to
project. Also avoid if it would meaningfully delay or obscure access
to actual footer utility content (legal links, contact information) —
the technique only works alongside that content, not in place of it.

## Failure modes
If the Easter egg is discoverable only through an undocumented,
non-obvious trigger with zero visual cue, most visitors will simply
never find it, reducing its value to almost nothing relative to its
production cost — the source implementation avoids this by labeling
the trigger directly ("Press Space to jump"), making the invitation
explicit rather than purely hidden.

## Transferability
★★★☆☆ Context dependent — Works especially well for: consumer/D2C
brands, portfolios, and storytelling-driven sites with an established
playful or craft-conscious register. Requires: a genuine visual/copy
invitation so visitors can actually discover it, and a register
throughout the rest of the site that makes the addition feel
consistent rather than jarring. Does not work well for: enterprise,
regulated, financial, or any product needing to project pure
seriousness/trust throughout. Why: the technique's value depends
entirely on register fit — the same mechanism that reads as delightful
on a playful consumer brand reads as unprofessional on a product where
trust is the primary currency.

## Confidence
OBSERVED (button markup, labels, and surrounding structure read
directly via `curl`). Confidence: HIGH that this trigger exists and
that a desktop/mobile-specific pair of triggers was deliberately built;
`Unknown` on the actual game's mechanics, difficulty, or visual
execution once triggered — no interaction was performed this session.

## Retrieval metadata
Product category: D2C/consumer brands, portfolios, storytelling-
driven sites. Audience: any (register-appropriate for playful/
craft-forward brands specifically). Business model: any. Register:
playful, warm, craft-conscious — explicitly not enterprise/clinical.
Primary UX problem: turning full-page-scroll-depth into a rewarding
moment rather than a neutral or deflating one. Surface: footer, after
all primary content. Pattern category: footer / delight. Interaction
type: click/keypress-triggered (with a confirmed separate mobile
trigger). Complexity: Medium-High (a genuine mini-game requires real
production investment, not just a CSS flourish). Keywords:
easter-egg, footer-delight, scroll-depth-reward, hidden-interaction,
brand-personality-moment.

## Implementation notes
Label the trigger explicitly rather than hiding it entirely (the
source implementation's "Press Space to jump" copy is a direct
invitation, not a silent hidden feature) — discoverability matters
more than mystery for this technique to actually deliver value. Build
a dedicated, appropriately different trigger for touch/mobile
(confirmed present in the source implementation as a separate
"Jump key" button) rather than leaving a keyboard-dependent
interaction unusable on touch devices.

## Accessibility considerations
Ensure the decorative animated heading text preceding the trigger is
correctly marked `aria-hidden="true"` if it's purely visual flourish
(confirmed present in the source implementation) — a good, worth-
replicating detail. Ensure the actual trigger button itself remains
properly labeled and keyboard-focusable (not hidden from assistive
technology), and that the game itself, if triggered, doesn't trap
keyboard focus or require motion/timing precision that would exclude
users with motor impairments from exiting it easily.
