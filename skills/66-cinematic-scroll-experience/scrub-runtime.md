# The Scrub Runtime

What the page must do to turn scroll position into camera time without
freezing, flashing, or jumping. This is a specification of required
behavior with the load-bearing mechanics written out — not a library
to drop in. Build it in whatever the project already uses; the
behaviors below are the part that is not negotiable.

Keep it separated the way any other system boundary is separated:
**timeline math** (scroll → segment → time), **media control** (load,
seek, coalesce, prime), **presentation** (posters, dissolve bands,
copy, chrome). A runtime that mixes page chrome into playback logic
cannot be reused on the next build, which is how these end up
rewritten per project.

---

## 1. The timeline

Segments and joins occupy consecutive bands of scroll distance.
Distances are expressed in viewport heights, so pacing survives a
resize:

```js
// segments interleaved with joins: s0, j0, s1, j1, s2 …
const bands = [];
let offset = 0;
for (let i = 0; i < segments.length; i++) {
  const h = (segments[i].scroll ?? defaultSegmentScroll) * innerHeight;
  bands.push({ kind: 'segment', index: i, start: offset, length: h });
  offset += h;
  if (joins[i]) {
    const jh = (joins[i].scroll ?? defaultJoinScroll) * innerHeight;
    bands.push({ kind: 'join', index: i, start: offset, length: jh });
    offset += jh;
  }
}
const totalScroll = offset;   // the container's height
```

Given scroll position `y`, find the band, get its local progress
`p ∈ [0,1]`, and set that clip's `currentTime = p × duration`. That
is the entire effect.

**Smooth the progress, not the seeks.** Interpolate the target
progress toward the measured scroll on each animation frame, and issue
seeks from the smoothed value. Raw scroll deltas produce visible
jitter on trackpads and momentum scrolling; a low-pass on the value
costs nothing and is why a good implementation feels like film rather
than like a slider.

**Per-segment pacing.** Two knobs, both in the mapping rather than in
the footage:

- `scroll` — how much distance this segment gets. More distance is a
  longer dwell in that part of the journey.
- `linger` — an easing applied *inside* a band so the camera settles
  mid-segment (where the copy peaks) and moves faster toward the
  edges. It must fix both endpoints, or it moves the seam:

```js
// f(0) = 0 and f(1) = 1 for any k — the join frames never move.
// f'(p) = 1 + k·cos(2πp): slowest at the midpoint (1 − k), quickest at
// the edges (1 + k). Monotonic for k ≤ 1; keep k ≤ ~0.6 in practice.
function linger(p, k) {           // k ∈ [0, ~0.6]; 0 = linear
  return p + k * Math.sin(2 * Math.PI * p) / (2 * Math.PI);
}
```

Any remap is acceptable as long as it is monotonic and pins both ends.
A remap that does not pin them silently breaks every seam in the
chain, and the symptom looks like bad conditioning.

---

## 2. Media: the four behaviors that decide whether this works

### 2.1 Load as a blob

Seeking a streamed video depends on the host serving HTTP byte-range
requests. Many static hosts and most local dev servers do not, which
pins `video.seekable` to `[0, 0]` and clamps *every* seek to frame
zero — the video simply looks frozen, with no error anywhere.

```js
const res  = await fetch(src);
const blob = await res.blob();
video.src  = URL.createObjectURL(blob);   // always fully seekable
```

Revoke the object URL when the segment unloads. This is also why the
encode does not need to be all-intra: the file is local by the time it
is seeked.

Fetch eagerly for the current segment and its immediate neighbours,
lazily for the rest. A chain is tens of megabytes; fetching all of it
on load is a self-inflicted performance failure
(`59-immersive-performance`).

### 2.2 Coalesce seeks

A decoder can service one seek at a time. Queueing a new `currentTime`
while it is still seeking discards work and, on phones, piles up until
the clip stops responding entirely — the "it freezes when I flick"
report:

```js
function requestSeek(state, t) {
  state.pending = t;
  if (state.seeking) return;             // one in flight; keep the latest target
  state.seeking = true;
  state.el.currentTime = state.pending;
}
video.addEventListener('seeked', () => {
  state.seeking = false;
  if (Math.abs(state.pending - video.currentTime) > EPS) requestSeek(state, state.pending);
});
```

Always seek to the *latest* target, never to a queued backlog of
intermediate ones. The visitor cares where they are now.

### 2.3 Poster until paint

A video element that has been given a source but has not yet painted a
frame is blank. Keep the segment's still image on top until the
element has actually rendered something — the `seeked` or
`loadeddata` event, not `loadedmetadata`, which fires before there is
anything to look at.

This is also the fix for a specific iOS Safari behavior: a muted video
that has never been played will not paint a seeked frame at all.
Prime each element with a muted `play()` immediately followed by
`pause()` on the first user gesture:

```js
function prime(v) { const p = v.play(); if (p) p.then(() => v.pause(), () => {}); }
addEventListener('pointerdown', primeAll, { once: true, passive: true });
addEventListener('touchstart',  primeAll, { once: true, passive: true });
```

Keep `muted` and `playsinline` on every element. Removing either — a
common casualty of porting this into a framework — brings the blank
scene back, on phones only, where it is least likely to be noticed
during development.

### 2.4 Cross-dissolve the joins

At the boundary between two bands, dissolve over a short distance so
the sub-pixel drift end-conditioning leaves behind is absorbed
(`seam-law.md`). A few frames' worth of scroll is enough; a long
dissolve is a symptom of a conditioning problem, not a style choice.

---

## 3. Layout and input hygiene

- **Do not relayout on height-only resizes on touch devices.** Mobile
  browsers fire `resize` when the URL bar shows or hides. Recomputing
  band offsets there makes the page jump under the visitor's finger.
  Gate the handler on a *width* change; keep `orientationchange` for
  real rotation.
- **Recompute on width change and orientation change**, since bands
  are expressed in viewport heights.
- **Passive scroll listeners**, with the read scheduled on an
  animation frame — never work inline in the scroll handler.
- **Never hijack scroll.** The visitor's scroll is the transport. No
  auto-advance, no snapping that fights them, no fixed-duration
  playback they cannot exit.

---

## 4. Degradation is designed, not detected

```text
prefers-reduced-motion: reduce  → still layer only. Do not fetch a
                                  single clip; this is a bandwidth and
                                  vestibular decision at once.
no JavaScript                   → still layer, in document order, with
                                  its copy. The narrative survives.
slow connection / save-data     → posters first, chain opportunistically
video unsupported / fetch fails → still layer, silently
keyboard / screen reader        → the copy per segment is real DOM in
                                  reading order, focusable, and not
                                  dependent on scroll position to exist
```

The still layer is the same set of keyframes the chain was built from
(`generation-contract.md`), so this path costs nothing extra to
produce — only the discipline to wire it first and verify it.

`60-immersive-accessibility` owns the requirements here; this file
owns making sure the runtime has somewhere to fall back to.

---

## 5. Wrapping it in React / Next.js

The runtime is imperative and owns DOM nodes, so it goes behind a ref
and an effect rather than being reimplemented as state:

```tsx
'use client';

export function CinematicScroll({ manifest }: { manifest: SceneChain }) {
  const hostRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const host = hostRef.current;
    if (!host) return;
    const controller = mountChain(host, manifest);   // the runtime above
    return () => controller.destroy();               // revoke blobs, remove listeners
  }, [manifest]);

  return <div ref={hostRef} />;
}
```

- **Client boundary, deliberately.** This is one of the cases
  `CLAUDE.md` §2 has in mind: it needs media elements, scroll
  position, and an animation loop. Keep the boundary tight — the
  section copy should render on the server and be handed to the
  runtime, not generated inside it (`25-nextjs-architect`).
- **`destroy()` is not optional.** Revoke every object URL, remove
  every listener, cancel the animation frame. Without it, navigating
  away from the page leaks tens of megabytes per visit.
- **Do not re-mount on every render.** Key the effect on the manifest
  identity, not on props that change with scroll.
- Server-render the still layer so it exists before hydration, and
  before the runtime decides whether to fetch anything at all.

---

## 6. Verifying the runtime

- `video.seekable.end(0) > 0` for every loaded clip — if it is zero,
  the blob path is not actually being used.
- `currentTime` tracks scroll continuously across each band, including
  through joins, in both directions.
- A fast flick on a throttled phone emulation does not freeze the
  clip.
- The first paint is a poster, never a blank box; the video takes over
  without a visible flash of a different composition.
- The page does not jump when the URL bar collapses.
- With reduced motion on, the network panel shows no video requests at
  all.
- Navigating away releases memory (no retained blobs).
