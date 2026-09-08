# Custom Cursor Swap on Contextual Hover

**Category:** motion
**Source:** Lusion (lusion.co), case study dated 2026-08-08
**Page/section studied:** homepage/site-wide — an SVG element
(`#video-overlay-cursor-svg`, a close-icon-styled glyph) confirmed
present in the raw HTML, positioned near a `#transition-overlay`
canvas element, associated with video-hover/overlay context.
**Evidence type:** DOM-source evidence (SVG markup and surrounding
element IDs, read directly via `curl`).

## Purpose
Replaces the default cursor with a purpose-specific icon during a
specific, bounded interactive context (here, hovering a video/overlay
element), rather than running a persistent, site-wide custom cursor
for every interaction.

## Why it works
A scoped cursor swap communicates exactly one thing at exactly the
moment it's relevant — "clicking here will close/dismiss this
overlay" — without the maintenance and accessibility burden of
replacing the cursor everywhere on the site. It's a targeted
affordance signal, not a decorative brand flourish applied
indiscriminately.

## When to use
Any specific, bounded interactive context where the default cursor
doesn't communicate the actual available action clearly — a video/
lightbox overlay that closes on click, a drag handle, a custom
zoom/pan area, or similar — where a purpose-built cursor icon
communicates the action more directly than a generic pointer.

## When NOT to use
Generic link/button hover states, where the native cursor (or a
standard `cursor: pointer`) already communicates "this is clickable"
sufficiently — replacing the cursor site-wide for every interactive
element adds engineering and accessibility overhead without a
corresponding communication benefit, and risks feeling gimmicky rather
than purposeful.

## Failure modes
A custom cursor that doesn't clearly communicate its action (an
ambiguous icon, or one that doesn't visually read at cursor size) adds
confusion rather than clarity — the technique depends on the
replacement icon being immediately legible at a glance, not merely
decorative.

## Transferability
★★★☆☆ Context dependent — Works especially well for: a specific,
bounded interactive context (video/lightbox dismissal, drag,
zoom/pan) where a purpose-built icon communicates the action more
directly than a generic pointer. Requires: a genuinely distinct
action the custom cursor clarifies — not just a chance to add a brand
flourish. Does not work well for: generic hover states across a whole
site, or any context where the custom cursor would need to work
identically on touch devices (which have no persistent cursor at
all — a parallel touch-specific affordance is needed there). Why: the
technique's value is context-specific clarity — spread across every
interactive element without a purpose to serve at each one, it becomes
inconsistent decoration rather than a communication tool.

## Confidence
OBSERVED (SVG markup and surrounding element structure read directly
via `curl`). Confidence: HIGH that this specific cursor-swap element
exists and is associated with a video/overlay context; `Unknown`
whether a broader, site-wide custom cursor also exists elsewhere on
the site (only this one context-specific instance was confirmed this
session) — no renderer was available to check other hover states.

## Retrieval metadata
Product category: any site with a bounded, specific interactive
context (video players, lightboxes, drag interfaces, creative/
portfolio sites). Audience: any. Business model: any. Register: any.
Primary UX problem: communicating a specific available action (here,
dismiss/close) more directly than a generic cursor can. Surface:
scoped to a specific interactive element/overlay, not site-wide.
Pattern category: motion / interaction / cursor. Interaction type:
hover-triggered cursor replacement. Complexity: Low-Medium (an SVG
icon plus a hover-state cursor swap, typically via CSS `cursor: url()`
or a JS-positioned custom element). Keywords: custom-cursor,
contextual-affordance, cursor-swap, video-overlay-interaction,
hover-state-icon.

## Implementation notes
Scope the custom cursor narrowly (to the specific element/overlay it
applies to) rather than globally, so it doesn't need to account for
every possible hover target on the site. Ensure the icon is legible at
cursor scale (small, high-contrast, simple silhouette — a close "X"
glyph, as in the source reference, is a good example of this).

## Accessibility considerations
Custom cursors have no equivalent on touch devices — ensure the same
action (e.g. dismissing a video overlay) has a clear, always-visible
touch/tap affordance (a visible close button) independent of the
cursor treatment, not solely communicated through a hover-only cursor
swap. Also ensure keyboard users have an equivalent way to trigger the
same action (e.g. an Escape key handler for dismissing an overlay),
since a cursor-based affordance communicates nothing to non-pointer
input.

## Variation — theme-swapped cursor asset (second source)
**Source:** Parth Sharma (parthh.in), inspiration study dated 2026-09-08.
**Evidence type:** DOM-source evidence — `--app-cursor: url(/cursor.svg)
6 5, auto` and `--app-cursor: url(/cursor-dark.svg) 6 5, auto` were read
directly from the compiled stylesheets, as a light/dark pair.

A second, different reason to swap a cursor asset: not by *context* but by
*theme*. The cursor is the one element definitionally outside the page's
own surface, so a theme change that does not reach it leaves a light-mode
pointer on a dark-mode page. Tokenising the cursor as
`--app-cursor` and pairing it per theme
(`patterns/tokens/paired-theme-token-authoring.md`) puts it under the same
authoring discipline as every other themed asset, including the explicit
hotspot coordinates (`6 5`) which must be re-stated per asset.

This variation strengthens the parent pattern's core claim — that a custom
cursor should be a *scoped, reasoned* swap rather than a site-wide
replacement — by supplying a second legitimate reason for the swap. It
carries the same touch and keyboard caveats: a theme-paired cursor
communicates nothing on touch devices, and nothing to keyboard users, so it
must never be the only signal that the theme changed.
