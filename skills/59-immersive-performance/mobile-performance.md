# Mobile Performance

Mobile is not "desktop performance at a smaller viewport" — it's a
distinct hardware and environmental context with its own constraints
this file names explicitly.

## Distinct constraints

- **Thermal throttling** — sustained GPU/CPU load (a long WebGL scene,
  heavy scroll-driven animation) causes mobile devices to reduce clock
  speed to manage heat, meaning performance can degrade *during* a
  session even on a device that benchmarked fine at the start. Test
  sustained sessions, not just initial load.
- **Battery impact** — an experience that's smooth but drains battery
  unusually fast is still a real cost to the visitor; avoid
  continuous, unbounded GPU/CPU work (an idle ambient animation that
  never stops) where a paused or reduced-intensity idle state would
  serve the same purpose.
- **Variable GPU tiers** — the range between a current flagship phone
  and a common mid-tier or older device is far wider on mobile than
  the equivalent range on desktop; a budget validated only against a
  recent flagship device is not validated for mobile generally.
- **Network variability** — mobile connections are more likely to be
  metered, slower, or intermittent — `asset-loading.md`'s
  lazy/progressive strategy matters more here, not less.
- **Touch-specific interaction cost** — touch events and scroll
  behavior on mobile browsers have different performance
  characteristics than mouse/wheel input on desktop; profile the
  actual touch/scroll interaction, not just a simulated equivalent.

## Practical response

- Default to a reduced `adaptive-quality.md` tier on mobile rather than
  attempting the full desktop experience and hoping it holds up.
- Test on real mid-tier Android hardware specifically — iOS devices
  tend to have more GPU headroom per price point, and testing only on
  a recent iPhone will systematically understate the real mobile
  performance floor.
- Reduce or pause ambient/idle animation on mobile more aggressively
  than on desktop, given the battery/thermal concerns above.

## Rule

State the mobile tier's budget as its own explicit target
(`performance-budget.md`), not as "whatever the desktop version does,
scaled down informally" — mobile's constraints are different in kind,
not just degree.
