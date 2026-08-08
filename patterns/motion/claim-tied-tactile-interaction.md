# Claim-Tied Tactile Interaction

**Category:** motion
**Source:** Huly (huly.io), case study dated 2026-08-08
**Page/section studied:** homepage — "Work Together. Like in the
Office." (Virtual Office section) — participant pin markers implement
`cursor-grab`/`cursor-grabbing`, `draggable="false"` on the underlying
image (the standard technique for suppressing native browser drag-
ghost under a custom JS drag handler), and an active-state lift
(`translate-y-[-15px] scale-[1.05]`) with a heavy drop shadow
(`shadow-[0px_6px_25px_0px_#00000080]`).
**Evidence type:** DOM-source evidence (raw HTML/CSS classes read
directly via `curl`).

## Purpose
Demonstrates a specific product claim (a spatial "virtual office"
metaphor) through a real, physical-feeling interaction rather than
through static imagery or copy alone — interaction *as* proof, not
decoration.

## Why it works
The Virtual Office section's entire claim depends on the space feeling
spatial and inhabited, not just described. A draggable pin with a
deliberately dramatic lift-and-shadow press state gives the visitor a
literal hands-on preview of the exact metaphor the copy is asking them
to believe in — this is the one clearly essential (non-decorative)
interaction identified on the whole site, precisely because it's
targeted at the one claim that specifically needs physical/spatial
demonstration to land.

## When to use
When a product has one specific capability whose value depends on a
spatial, physical, or manipulable metaphor (a virtual office, a
whiteboard, a map, a canvas, a draggable board/kanban) — build the
interaction there, deliberately, rather than distributing a page-wide
motion budget evenly across sections that don't need it.

## When NOT to use
Generic dashboard, form, or list-based product sections with no
spatial or physical claim to demonstrate — adding a tactile interaction
there has no claim to serve and reads as decoration, which undercuts
the very reason this pattern works elsewhere on the same page.

## Failure modes
If the interaction's visual feedback (lift/shadow/scale) is too subtle
to register, it fails to deliver its actual job (a felt physical
metaphor) while still costing implementation and testing effort; if
it's the *only* interaction on an otherwise static page, its
prominence can accidentally suggest the product is less interactive
overall than it is.

## Transferability
★★★☆☆ Context dependent — Works especially well for: collaboration or
spatial-metaphor products (virtual offices, whiteboards, map-based
tools, drag-based boards). Requires: an actual spatial/physical claim
in the product to demonstrate — this pattern has nothing to attach to
otherwise. Does not work well for: generic CRUD/dashboard/forms
products with no spatial metaphor. Why: the pattern's whole value is
specificity to one claim; applied without a matching claim it becomes
unmotivated decoration, which this study's own Motion Intelligence
lens treats as a failure mode, not a feature.

## Confidence
OBSERVED (raw HTML/CSS classes) for the interaction's implementation.
Confidence: HIGH that a real drag interaction exists; `Unknown` on how
it actually feels/performs live (no renderer available this session —
see the parent case study's Motion Intelligence section for the full
IMPLEMENTED-vs-OBSERVED-MOTION distinction).

## Retrieval metadata
Product category: collaboration software, virtual-office/spatial
tools, whiteboard/canvas products, kanban/board tools. Audience: any.
Business model: any. Register: any. Primary UX problem: making an
abstract spatial claim feel real and demonstrated, not just described.
Surface: homepage feature-demonstration section. Pattern category:
motion / interaction. Interaction type: drag. Complexity: Medium-High
(custom drag handling, not a one-line CSS transition). Motion
intensity: Medium (single, targeted interaction, not page-wide).
Keywords: drag-interaction, spatial-metaphor, claim-tied-motion,
tactile-feedback, virtual-office.

## Implementation notes
Use `draggable="false"` on the underlying image/element to suppress
native browser drag-ghost artifacts when implementing a custom drag
handler. Pair the drag state with an unmistakable visual lift (a
translate + scale + shadow combination, as observed here) so the
"picked up" feedback reads clearly even at a glance, not just via
cursor change.

## Accessibility considerations
A drag-only interaction with no keyboard equivalent excludes keyboard
and some assistive-technology users from the one interaction meant to
prove the product's core spatial claim — implement a keyboard-
accessible alternative (arrow-key repositioning, or a non-drag
"move to" action) alongside the pointer-drag interaction. Not
confirmed present or absent on Huly's site (`Unknown`); flagged here as
a requirement for anyone implementing this pattern, not as something
verified on the reference.
