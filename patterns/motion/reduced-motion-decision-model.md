# Reduced Motion as a Per-Effect Decision, Not a Global Switch

**Category:** motion
**Source:** Synthesis across three references — Blake Cyze (cyze.dev),
Sreenidhi (sreedesigns.com) and Ayushi Sharma (helloayushi.com),
inspiration studies dated 2026-09-08. Written as a synthesis entry rather
than three near-duplicate files, per `patterns/README.md`.
**Page/section studied:** the compiled stylesheets of all three sites —
specifically their `prefers-reduced-motion` blocks and the keyframes
those blocks govern.
**Evidence type:** DOM-source evidence — every rule quoted below was read
directly from a shipped stylesheet.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** `prefers-reduced-motion` is a request
for less vestibular load, not for less information, so each effect needs
its own decision among *remove it*, *stop it*, *substitute a quieter one*,
or *never start it*.
**Reuse this when:** a page ships more than one motion effect — which is
almost always.

## Purpose
Replacing the single blanket `* { animation: none !important }` rule with
a policy that keeps every state change legible while removing the motion
that causes harm.

## Why it works
A blanket rule treats every animation as the same kind of thing. It is
not. Three distinct decisions appear across the three sources, and each is
correct for a different kind of effect:

1. **Substitute** — Cyze ships dedicated `reduced-fade-in` and
   `reduced-fade-out` keyframes *alongside* the full motion set, with both
   `@media (prefers-reduced-motion: reduce)` and `@media not
   (prefers-reduced-motion: reduce)` present. The state change still
   animates; it just no longer travels. Correct when the motion was
   *communicating* something (an item arriving, a panel opening) —
   deleting it removes information.
2. **Remove or stop, chosen per effect** — Sreenidhi ships two separate
   blocks that make different calls:
   `@media (prefers-reduced-motion: reduce){ .burst-layer{display:none} }`
   deletes a decorative layer outright, while
   `@media (prefers-reduced-motion: reduce){ .glass-line:after
   {animation:none;opacity:0} }` stops an animation *and* zeroes its
   opacity, because a stopped glass sweep frozen mid-travel would be a
   visible artefact. Note that `animation: none` alone would have been a
   bug. The same site also resets its Lenis smooth-scroll hijack at the
   root: `@media (prefers-reduced-motion: reduce){ html{scroll-behavior:
   auto} }`.
3. **Never start** — Ayushi Sharma queries **both** directions,
   `prefers-reduced-motion: reduce` *and*
   `prefers-reduced-motion: no-preference`, attaching motion to the
   `no-preference` branch. Motion becomes opt-in at the platform level:
   a client that reports nothing gets the still version by default,
   rather than getting the animation and then having it taken away.

Together these are a decision model: for each effect, ask what it was
carrying, and choose accordingly.

## When to use
Every page with more than one motion effect. The model scales down
gracefully — a page with one decorative animation needs only decision (1)
or (2).

## When NOT to use
Motion that is essential to comprehension (a progress indicator, a
loading state, a video the user requested) must not be gated behind a
preference query at all; reduce its amplitude instead of removing it.

## Failure modes
The most common failure is `animation: none` on an effect whose resting
state is not its start state, freezing an element mid-travel — the source
that got this right had to add `opacity: 0` alongside. The second is
scoping: a global `*` rule catches library animations, third-party
embeds and the browser's own smooth scrolling, some of which the user did
want. The third is forgetting the scroll hijack: a smooth-scroll library
overrides `scroll-behavior` and must be reset explicitly at the root, or
the preference is silently ignored for the single most vestibular thing on
the page.

## Transferability
★★★★★ Highly reusable. **Works especially well for:** any effect-dense
page — marketing sites, portfolios, scroll narratives. **Requires:**
enumerating the effects, which is the actual work; the CSS is trivial.
**Does not work well for:** nothing — the model degrades to a single
decision on a single-effect page. **Why:** the mechanism is a
classification, not a technique, so it survives any rendering approach.

## Confidence
SOURCE-SUPPORTED across all three sources. Every rule quoted was read
directly from a shipped stylesheet. None of the three sites was rendered
or tested with the preference set, so the *result* of each decision was
not observed — only the decision itself.

## Retrieval metadata
Product category: any. Audience: any, and specifically motion-sensitive
users. Register: any. Primary UX problem: honouring a reduced-motion
preference without discarding the information motion was carrying.
Surface: whole page. Interaction type: all. Complexity: Low per effect;
the cost is the enumeration. Motion intensity: applies at every level.
Keywords: prefers-reduced-motion, vestibular, accessibility, motion-
policy, no-preference, scroll-behavior, lenis, smooth-scroll.

## Implementation notes
Enumerate every effect, then assign one of four decisions:

```css
/* 1. Substitute — the state change still needs to read */
@media (prefers-reduced-motion: reduce) {
  .panel { animation: reduced-fade-in var(--dur-fast) both; }
}

/* 2a. Remove — purely decorative, nothing is lost */
@media (prefers-reduced-motion: reduce) { .burst-layer { display: none } }

/* 2b. Stop AND resolve — the resting state is not the start state */
@media (prefers-reduced-motion: reduce) {
  .glass-line::after { animation: none; opacity: 0 }
}

/* 3. Never start — motion opt-in at the platform level */
@media (prefers-reduced-motion: no-preference) {
  .card { transition: transform var(--dur-base) var(--ease-out) }
}

/* Always: undo any scroll hijack at the root */
@media (prefers-reduced-motion: reduce) { html { scroll-behavior: auto } }
```

For a JavaScript-driven scroll library, also stop the library itself —
the CSS reset alone does not disable Lenis, Locomotive or GSAP
ScrollSmoother, which override scrolling in script.

## Accessibility considerations
This *is* the accessibility pattern. Two things it does not cover and
which must be handled alongside: the preference is a per-user OS setting
that can change mid-session, so query it in JavaScript with
`matchMedia(...).addEventListener('change', …)` rather than reading it
once at load; and reduced motion is one of three independent signals —
`prefers-reduced-motion`, `prefers-reduced-transparency` and
`prefers-contrast` — which must not be conflated
(`53-apple-fluid-motion` §on the three signals).
