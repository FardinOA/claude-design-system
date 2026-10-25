# Skill 05 — Color System — §9 Examples

## 9. Examples

**Category-shortcut conception (weak):**
> Prompt: "Design a palette for an AI writing assistant."
> Response: "Purple/violet, since AI products read as futuristic and
> intelligent. Canvas: `#0F0A1E`. Accent: `#8B5CF6`."
> This skips Stage 1–3 entirely — no neutral environment was conceived,
> no accent strategy was decided, no alternative direction was
> generated. It would look identical for any other AI product, because
> nothing about *this* one was actually consulted.

**Staged conception (strong).** Two products, the *same* staged
procedure, deliberately different outcomes — the point of the pair is
that Stage 3's selection is decided by Stage 1's evidence, so a skill
that always lands in the same environment family is not running the
procedure.

> ⚠️ **ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT.** These
> demonstrate the shape of the reasoning. Neither selected direction is
> a recommended starting point, and reproducing either one's environment
> on a different product is the failure mode §3.10 and
> `64-ai-aesthetic-detector` §4 both exist to catch.

> **Product 1 — a field-inspection app used outdoors on phones.**
> Stage 1: content is short checklists and photos, read in
> unpredictable daylight, sessions of a few minutes, often gloved and
> one-handed — the deciding constraint is legibility under glare, not
> reading comfort, which pushes toward maximum lightness separation and
> away from any low-chroma subtlety that direct sun would erase.
> Stage 2: one accent, status role (pass/fail/blocked), concentrated —
> and it must survive being washed out, so chroma is high rather than
> restrained.
> Stage 3: (A) near-achromatic high-contrast canvas / high-chroma status
> accent (lightness contrast, maximum), (B) cool-light canvas /
> saturated warm accent (temperature contrast), (C) dark canvas /
> luminous accent (for glare-free night inspections).
> **(A) selected** — glare tolerance outranks refinement here, and
> lightness contrast is the only mechanism that holds when the screen is
> half-washed out.

> **Product 2 — a live audio-mixing console for stage engineers.**
> Stage 1: used in dark venues for hours, beside physical hardware, with
> the operator's eyes adapting between a lit stage and the screen — a
> light canvas would destroy dark adaptation and blind the operator,
> which is a functional failure, not a stylistic one.
> Stage 2: accents are channel-state signals read peripherally at a
> glance (armed, clipping, muted), so they must be distinguishable by
> hue *and* by lightness, since peripheral vision resolves neither well.
> Stage 3: (A) near-black canvas / single luminous accent, (B) dark
> desaturated-cool canvas / multi-hue state accents at controlled
> chroma, (C) mid-dark neutral canvas / lightness-stepped states.
> **(B) selected** — one accent cannot carry three simultaneous channel
> states, and (A)'s near-black would lose the surface separation the
> console's dense channel strips need.
>
> Note what did *not* decide it: "dark feels professional." Dark was
> selected because dark adaptation is a physical constraint of the
> venue. The same product used in a daylit broadcast studio would run
> this procedure and legitimately land somewhere else.

> In both cases, only now do actual values get generated (§3.6–§3.7).

**Weak state color usage:**
> Error state: input border turns from `gray-300` to `red-500`. Nothing
> else changes. A colorblind user, or a user glancing quickly, has no
> reliable signal that something's wrong.

**Strong state color usage:**
> Error state: input border turns `danger-500`, a small danger-colored
> icon appears at the field's trailing edge, and inline text below the
> field reads the specific error in `danger-700` at `text-sm`. Three
> independent signals (color + icon + text) confirm the same state — see
> `accessibility-specialist` for the underlying non-color-indicator rule
> this satisfies.

**Brand concentration done well:**
> A SaaS dashboard uses `accent-600` in exactly two places on the primary
> screen: the "Create" primary button and the active state of the current
> nav item. Everything else — links, icons, secondary buttons — uses
> neutral grays or a single muted `info` tone. The two accent-colored
> elements are unmistakable at a glance specifically because nothing else
> on screen competes with them.
