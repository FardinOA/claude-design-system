---
name: motion-vocabulary
description: Reverse-lookup glossary that turns a vague description of a web animation or motion effect into its exact term ("the bouncy thing when a popover opens" → Pop in; "the iOS rubber-band scroll" → Rubber-banding). Use when the user asks "what's it called when…," or describes a motion effect without knowing its name and wants the right word to prompt an AI or designer with. For naming an effect, not designing or building one — see `50-motion-craft` for the underlying values and `51-motion-implementation` for actually building it.
---

# Skill 52 — Motion Vocabulary

**Role modeled:** Motion terminology reference — the naming layer
underneath every other motion skill in this plugin, not a decision or
construction skill itself
**Consulted:** whenever a description of a motion effect needs to
become the precise term for it — prompting an AI, briefing a designer,
or reading someone else's spec that already uses this vocabulary
**Depends on:** nothing — this is a closed, self-contained glossary
**Feeds into:** `19-motion-principles`, `50-motion-craft`,
`51-motion-implementation`, `20-framer-motion`, `21-gsap`,
`23-microinteractions` — every one of those skills already uses this
vocabulary (stagger, spring, ease-out, transform-origin, and so on)
without redefining it; this is where those terms are defined once

---

## 1. Purpose

Turn a vague description of a motion or effect into the precise term,
so the request that follows — to an AI, a designer, or another skill in
this plugin — uses the right word instead of a paragraph of
description. This skill names an effect. It does not decide whether
that effect belongs in a product (`19-motion-principles`), supply the
exact duration/easing/spring value for it (`50-motion-craft`), or write
the implementation (`51-motion-implementation`).

---

## 2. Philosophy

**A name is a compression of intent.** "The bouncy thing when a popover
opens" and "Pop in" describe the same effect, but only one of them is
usable as a precise instruction to a design engineer or an AI. Naming
the effect correctly is what makes the next request — to build it, to
review it, to find it in a spec — fast and unambiguous instead of a
guessing game.

**The glossary is authoritative, not a paraphrase target.** Its
definitions are quoted verbatim because a slightly-off rewording is how
a precise term quietly drifts back into vague description — the entire
value of this skill is that its answers are exact.

**Close terms are close for a reason, and that's worth surfacing.**
*Clip-path* vs. *Mask*, *Pop in* vs. *Bounce*, *Shared element
transition* vs. *Layout animation* — these aren't casually
interchangeable, and picking one silently when the user's description
could mean either hides a decision that should be visible.

---

## 3. Mental Models

**Feel-to-Term Mapping.** Users describe what they *see* or *feel* —
"springy," "slides off," "draws itself in" — not the technical name.
The job is mapping the sensation to the glossary entry, not pattern-
matching on keywords the user happened to use.

**The Glossary Is Closed.** If a term genuinely isn't in §5, say so
rather than inventing one — though the concept can still be explained
*using* this vocabulary (e.g., "that's a *stagger* of *scale-in*
entrances," combining two real terms rather than fabricating a third).

**Precision Over Coverage.** A naming question wants a name, not an
essay explaining animation theory. Lead with the term; expand only if
asked.

---

## 4. Principles

1. **Read for intent, not keywords** — map the described sensation to
   the glossary entry that actually matches it.
2. **Quote the glossary verbatim** — its descriptions are authoritative;
   paraphrasing them defeats the purpose of having a fixed vocabulary.
3. **Disambiguate close terms explicitly** — when two entries compete,
   contrast them so the choice is visible, not silently made.
4. **Stay within the glossary** — an unlisted term is named as such,
   not invented to seem complete.
5. **Keep it tight** — lead with the term, expand only on request.

---

## 5. The Glossary

*A curated snapshot mirroring the source project's `/vocabulary` page;
keep the two in sync when either changes, if this plugin adopts that
convention.*

### Entrances & Exits — how elements appear and disappear
- **Fade in / Fade out** — Element appears or disappears by changing opacity.
- **Slide in** — Element enters by sliding in from off-screen (left, right, top, or bottom).
- **Scale in** — Element grows from smaller to full size as it appears, often paired with a fade.
- **Pop in** — Element appears with a slight overshoot, like it bounces into place.
- **Reveal** — Content is uncovered gradually, often by animating a clip-path or mask.
- **Enter / Exit** — The animation an element plays when it's added to or removed from the screen.

### Sequencing & Timing — coordinating multiple elements or moments
- **Keyframes** — Defined points in an animation (0%, 50%, 100%) that the browser fills the gaps between.
- **Interpolation / Tween** — Generating all the in-between frames between a start and end value, so motion is continuous.
- **Stagger** — Animate several items one after another with a small delay between each, creating a cascade.
- **Orchestration** — Deliberately timing multiple animations so they feel like one coordinated motion.
- **Delay** — Time before an animation starts.
- **Duration** — How long an animation takes.
- **Fill mode** — Whether an element keeps its first or last frame's styles before the animation starts or after it ends (e.g. forwards).
- **Stepped animation** — An animation that is divided into discrete steps, like a countdown timer.

### Movement & Transforms — changing an element's position, size, or angle
- **Translate** — Move an element along the X or Y axis.
- **Scale** — Make an element bigger or smaller.
- **Rotate** — Spin an element around a point.
- **Skew** — Slant an element along the X or Y axis, shearing it out of its rectangular shape.
- **3D tilt / Flip** — Rotate in 3D space (rotateX / rotateY) to add depth.
- **Perspective** — How strong the 3D effect looks — a lower value exaggerates depth, like the viewer is closer.
- **Transform origin** — The anchor point a scale or rotation grows or spins from.
- **Origin-aware animation** — An element animates out of its trigger, like a popover growing from the button that opened it instead of from its own center, which is the default in CSS.

### Transitions Between States — connecting one state, view, or element to another
- **Crossfade** — One element fades out as another fades in, in the same spot.
- **Continuity transition** — A change that keeps the user oriented by visually connecting before and after. For example, making the same rectangle bigger and smaller.
- **Morph** — One shape smoothly turns into another shape, e.g. Dynamic Island.
- **Shared element transition** — An element travels and transforms from one position into another, like a thumbnail expanding into a card.
- **Layout animation** — When an element's size or position changes, it animates to the new spot instead of snapping.
- **Accordion / Collapse** — A section smoothly expands and collapses its height to show or hide content.
- **Direction-aware transition** — Content slides one way going forward and the opposite way going back, so navigation has a sense of direction.

### Scroll — motion tied to scrolling or navigating between views
- **Scroll reveal** — Elements fade or slide into place as they enter the viewport.
- **Scroll-driven animation** — An animation whose progress is tied directly to scroll position.
- **Parallax** — Background and foreground move at different speeds while scrolling, creating depth.
- **Page transition** — An animation that plays when navigating from one page or route to another.
- **View transition** — The browser morphs between two states or pages, connecting shared elements.

### Feedback & Interaction — responding to the user's actions
- **Hover effect** — Visual change when the cursor moves over an element.
- **Press / Tap feedback** — A subtle scale-down when an element is clicked, so it feels physical.
- **Hold to confirm** — A progress effect that fills up while the user holds a button.
- **Drag** — Moving an element by grabbing it, often with momentum when released.
- **Drag to reorder** — Dragging items in a list to rearrange them, while the others shift to make room.
- **Swipe to dismiss** — Dragging an element off-screen to close it, like a drawer or toast.
- **Rubber-banding** — Resistance and snap-back when you drag past a boundary (the iOS overscroll feel).
- **Shake / Wiggle** — A quick side-to-side jitter signaling an error or rejected input.
- **Ripple** — A circle expanding from the point of a tap, confirming the press.

### Easing — how speed changes over an animation
- **Easing** — The rate at which an animation speeds up or slows down.
- **Ease-out** — Starts fast, ends slow. The default for most UI and anything responding to the user.
- **Ease-in** — Starts slow, ends fast. Usually avoided; can feel sluggish.
- **Ease-in-out** — Slow, fast, slow. Good for elements already on screen moving from A to B.
- **Linear** — Constant speed. Avoid for UI; reserve for spinners or marquees.
- **Cubic-bezier** — A custom easing curve you define for precise control.
- **Asymmetric easing** — A curve that accelerates and decelerates at different rates. Feels more alive than a symmetric one.

### Spring Animations — physics-based motion as an alternative to fixed-duration easing
- **Spring** — Motion driven by physics (tension, mass, damping) rather than a set duration.
- **Stiffness / Tension** — How strongly the spring pulls toward its target. Higher feels snappier.
- **Damping** — How quickly a spring settles. Lower damping means more bounce and oscillation.
- **Mass** — How heavy the animated element feels. More mass makes it slower and more sluggish.
- **Bounce** — A spring that overshoots and settles, adding playfulness.
- **Perceptual duration** — How long a spring feels finished, even though it keeps micro-settling underneath.
- **Momentum** — Motion that carries velocity, especially after a drag or interruption.
- **Velocity** — How fast and in which direction an element is moving. A spring carries it into the next animation when interrupted, so a flicked element keeps its speed.
- **Interruptible animation** — An animation that can be smoothly redirected mid-flight instead of finishing first.

### Looping & Ambient Motion — animations that run on their own
- **Marquee** — Text or content that scrolls continuously in a loop.
- **Loop** — An animation that repeats, a set number of times or infinitely.
- **Alternate (yoyo)** — A loop that plays forward then reverses each iteration, instead of jumping back to the start.
- **Orbit** — An element circling around another in a continuous path.
- **Pulse** — A gentle repeating scale or opacity change to draw attention.
- **Float** — A gentle, continuous up-and-down drift that makes a static element feel alive and weightless.
- **Idle animation** — Subtle motion that plays while an element is just sitting there, waiting to be interacted with.

### Polish & Effects — the small touches that separate good from great
- **Blur** — A blur filter used to soften an element or mask tiny imperfections.
- **Clip-path** — Clipping an element to a shape, used for reveals, masks, and before/after sliders.
- **Mask** — Hiding or revealing parts of an element using a shape or gradient — like clip-path, but with soft, fadeable edges.
- **Before / after slider** — A draggable divider that wipes between two overlaid images to compare them.
- **Line drawing** — An SVG path that draws itself in, like an invisible pen tracing it.
- **Text morph** — Text that animates character by character when it changes, drawing attention to the new value.
- **Skeleton / Shimmer** — A placeholder with a moving sheen shown while content loads.
- **Number ticker** — Digits rolling or counting up to a value.
- **Tabular numbers** — Fixed-width digits so numbers don't shift around as they change. Essential for tickers, timers, and counters.
- **Typewriter** — Text appearing one character at a time, as if being typed.

### Performance — what keeps motion smooth instead of stuttering
- **Frame rate (FPS)** — Frames drawn per second. 60fps is the baseline for smooth motion; 120fps on newer displays.
- **Jank** — Visible stutter when the browser drops frames because it can't keep up with the animation.
- **Dropped frame** — A frame the browser missed its deadline to draw, causing a tiny hitch in motion.
- **Compositing** — Letting the GPU move or fade an element on its own layer without redoing layout or paint.
- **will-change** — A CSS hint that an element is about to animate, so the browser can promote it to its own layer ahead of time.
- **Layout thrashing** — Animating properties like width, height, top, or left that force the browser to recalculate layout every frame, causing jank.

### Principles to Know — concepts that guide when and how to animate
- **Purposeful animation** — Motion should serve a function — orient, give feedback, show relationships — not just decorate. See `19-motion-principles`.
- **Anticipation** — A small wind-up in the opposite direction before a move, hinting at what's about to happen.
- **Follow-through** — Parts of an element keep moving and settle slightly after the main motion stops, adding weight.
- **Squash & stretch** — Deforming an element as it moves to convey weight, speed, and flexibility.
- **Perceived performance** — The right animation makes an interface feel faster, even when it isn't.
- **Frequency of use** — The more often a user sees an animation, the shorter and subtler it should be. See `50-motion-craft` §3's Frequency Gates Animation model.
- **Spatial consistency** — Animating so an element keeps its identity and position across states, so users never lose track of where things went.
- **Hardware acceleration** — Animating transform and opacity lets the GPU keep motion smooth.
- **Reduced motion** — Respecting the user's `prefers-reduced-motion` setting by toning down or removing motion.

---

## 6. Rules

- Never paraphrase a glossary definition — quote it verbatim; a
  reworded definition is how a precise term quietly drifts back into
  vague description.
- Never invent a term that isn't in §5 — name the closest real term and
  say plainly it's an approximation, or describe the effect by
  combining glossary terms, rather than fabricating a new one.
- Never return only one term when two genuinely compete for the same
  description — disambiguate (§7).
- Never expand a naming answer into an animation-theory essay unless
  asked — lead with the term, stop there by default.
- Never match on the user's literal words over their described intent
  — "the thing that bounces" and "the springy overshoot" both point at
  *Pop in* or *Bounce*, regardless of which word they used.

---

## 7. Decision Trees

### 7.1 "Does a term match, and how closely?"
```
Does a glossary entry's description match the described sensation
exactly?
├─ Yes → Return that term, quoted verbatim.
└─ No, only approximately →
   Name the closest term, state plainly that it's an approximation, or
   compose the effect from two real terms (e.g. "a stagger of scale-in
   entrances") rather than inventing a new one.
```

### 7.2 "Do two terms compete for this description?"
```
Could the description reasonably point at more than one glossary entry
(Clip-path vs. Mask; Pop in vs. Bounce; Shared element transition vs.
Layout animation)?
├─ Yes → Lead with the best match, then list 1–2 alternates with a
│  one-line note on how each differs — don't silently pick one.
└─ No → Return the single matching term.
```

---

## 8. Best Practices

- Lead every answer with the term itself, bolded, followed by its
  quoted definition — the format in §10's examples, not a lead-in
  paragraph before the answer.
- When the user's description mixes two effects ("it grows out of the
  button and bounces a little"), name both terms that apply
  (*Origin-aware animation* + *Pop in* / *Bounce*) rather than picking
  the one that seems primary.
- If the request is really "what value should this use" or "build
  this," not "what is this called," redirect to `50-motion-craft` or
  `51-motion-implementation` respectively rather than answering a
  naming question that wasn't actually asked.

---

## 9. Anti-patterns

- **Paraphrasing the glossary.** Rewording a definition instead of
  quoting it verbatim — erodes the fixed vocabulary this skill exists
  to provide.
- **Inventing a term.** Naming something that isn't in §5 as if it
  were a real, established term.
- **Silent disambiguation.** Picking one of two competing terms without
  surfacing that a choice was made.
- **Essay instead of answer.** Explaining animation theory at length
  when the user asked what one effect is called.
- **Keyword matching over intent.** Fixating on the specific words the
  user used ("springy") instead of the sensation they're describing,
  and missing a better-fitting term as a result.

---

## 10. Examples

**Feel-based:**
> User: "What's it called when a popover seems to grow out of the
> button you clicked instead of from its middle?"
>
> **Origin-aware animation** — An element animates out of its trigger,
> like a popover growing from the button that opened it instead of
> from its own center, which is the default in CSS.

**Disambiguation:**
> User: "The thing where one image turns into another image."
>
> **Morph** — One shape smoothly turns into another shape, e.g. Dynamic
> Island.
>
> Close alternates:
> - **Crossfade** — if they simply fade over each other in the same spot.
> - **Shared element transition** — if an element travels and transforms
>   from one position into another.

**Physics feel:**
> User: "That iOS scroll where it resists and snaps back when you pull
> too far."
>
> **Rubber-banding** — Resistance and snap-back when you drag past a
> boundary (the iOS overscroll feel).

---

## 11. Checklists

- [ ] Answer led with the term itself, not a paragraph before it
- [ ] Definition quoted verbatim from §5, not paraphrased
- [ ] Competing terms disambiguated when more than one could fit
- [ ] Approximation stated plainly when nothing matches exactly
- [ ] No term used that isn't actually in §5
- [ ] Response stayed tight — expanded only if the user asked for more

---

## 12. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Accuracy | Wrong or approximate term presented as an exact match | Term genuinely matches the described sensation, or the approximation is stated plainly |
| Fidelity | Glossary definition paraphrased | Definition quoted verbatim |
| Disambiguation | Competing terms silently resolved to one | Close terms contrasted explicitly when more than one could fit |
| Economy | Answer padded into an explanation of animation theory | Tight: term first, expansion only on request |

---

## 13. References

- `19-motion-principles`, `50-motion-craft`, `51-motion-implementation`
  — every one of these already uses this glossary's vocabulary
  (stagger, spring, ease-out, transform-origin, reduced motion) without
  redefining it; this skill is where those terms are defined once.
- `20-framer-motion`, `21-gsap`, `23-microinteractions` — implementation
  skills whose own terminology traces back to this glossary.
- Sourced from the same design-engineering tradition as `50-motion-
  craft`/`51-motion-implementation` (Emil Kowalski's published
  material) plus standard animation-principle vocabulary (anticipation,
  follow-through, squash & stretch) from classical animation theory.

---

**Next in build order:** none — skill 52 is the most recently added.
Consult it alongside `50-motion-craft` and `51-motion-implementation`;
see `CLAUDE.md`'s Animation row for where the Motion family sits in the
routing chain.
