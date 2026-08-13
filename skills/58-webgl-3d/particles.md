# Particles

Every particle system states an explicit purpose before it states a
count — per the parent skill's Anti-pattern list, "3D as decoration"
applies to particle fields as much as to any other effect.

## Purpose first

A particle system should be doing one of:

- Reinforcing a product metaphor (data, energy, connection, growth).
- Providing ambient atmosphere at a deliberately low intensity
  (comparable to `45-art-director`'s ambient-gradient-blob background
  layer, just in 3D).
- Responding to interaction as feedback (cursor trail, a completion
  burst).

"It looks cool" is not a purpose — see the parent skill's §6.2
Attention Budget gate.

## GPU-friendly technique

- **Instancing** (`InstancedMesh`, or a `Points`-based system with a
  custom shader) — thousands of particles as one draw call, instead of
  one draw call per particle. This is the single highest-leverage
  performance decision for any particle system; a naive per-particle
  mesh approach caps out in the hundreds, an instanced/point-based
  approach can sustain thousands.
- Drive particle position/behavior in a vertex shader (`shaders.md`)
  where the system is large enough that per-frame CPU updates to each
  particle's position would be the bottleneck.

## Density and budget

State an explicit particle-count budget before building, and profile
it against the parent skill's GPU Performance Budget on real mid-tier
hardware — 500–1000 particles sustained at 60fps is the rough ceiling
named in the parent skill's Decision Tree §6.1 for "does this even
need WebGL"; going well beyond that is a deliberate, budgeted decision,
not a default.

## Lifecycle

Particles that are spawned (not just ambient/looping) need an explicit
lifecycle: spawn, live, fade/despawn. Don't let spawned particles
accumulate unbounded — cap the pool size and recycle, don't allocate a
new particle object per spawn event.

## Adaptive quality

Reduce particle count on lower-tier devices rather than shipping one
fixed count everywhere — see the sibling skill `59-immersive-
performance`'s `adaptive-quality.md` for the device-capability-
detection pattern this hooks into.

## Interaction

If particles respond to pointer position, keep the response subtle and
smoothed (lerped toward the target, not snapped) — a particle field
that jitters directly with raw pointer movement reads as noisy, not
responsive.
