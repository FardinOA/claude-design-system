# Brand Rules Template

A one-screen digest of a finished design system, for handing to
another AI tool (a UI generator, a coding assistant, a design tool) or
to a team that will never read `design-dna.md`. The design system
reduced to rules another tool can follow.

**This file decides nothing.** Every line is copied or condensed from
`design-dna.md` and the token files, and cites the section it came
from. If a line here has no source to cite, it does not go in. If this
file and `design-dna.md` disagree, the DNA wins and this file is
regenerated. Never edit it on its own: change the DNA through its
Amendment Log, then derive this file again.

Fill it in only after `02-design-tokens` and `09-component-design`
exist for the project. Before that, sections 3 to 5 have nothing to
cite.

Keep the structure. Do not import the sizes of any example you have
seen. The number of fonts, the number of scale steps and the number of
button levels are whatever this product's DNA and tokens say, and the
digest reports them.

---

```markdown
# <Product> — Brand Rules
Derived from design-dna.md (<date or Amendment Log entry>). Do not edit; regenerate.

## 1. Brand mark                         ← DNA: Brand Mark
- Files: <mark path>, <wordmark path>, <dark-canvas version, if any>
- Clear space: <rule>        Minimum size: <rule>
- Never: <the DNA's "Never" list>

## 2. Typefaces                          ← DNA: Typography Philosophy
- <Role>: <family>, <weights in use>. Used for <what>.
  (one line per family the DNA names, however many that is)

## 3. Type scale                         ← tokens: type scale
| Token | Size / line-height | Used for |
|---|---|---|
(every step the token file defines, by token name, and no others)

## 4. Color roles                        ← DNA: Color Philosophy; tokens: color
| Role | Token | Used for | Never for |
|---|---|---|---|
(roles first, values second. A tool that only sees hex codes will use them anywhere)

## 5. Actions                            ← 09-component-design spec
- Emphasis levels: <the levels defined, and when each is used>
- States: <default, hover, focus, active, disabled, loading: as specified>
- Per view: <the DNA's or spec's rule on how many primary actions may compete>

## 6. Imagery                            ← DNA: Image Direction, Imagery Sources; 07-iconography
- Icons: <set>, <stroke>, <size steps>. Emoji are not icons.
- Photography: <subject>, <mood>, <crop rule>, <source class>
- Illustration / code-made: <what it depicts>, or "none in this system"

## Do not                                ← DNA: Anti-Patterns, Attractor Declaration
- <each default this product's DNA explicitly rejected, with the reason in one clause>
```

---

## Self-check before handing it over

- [ ] Every section header cites a DNA or token section that exists
- [ ] No value appears here that is not in the DNA or the tokens
- [ ] Section 4 lists roles; a bare palette of hex codes fails
- [ ] "Do not" lists this product's rejected defaults, not a generic
      slop list. A rule that would apply to any product belongs in
      `64-ai-aesthetic-detector`, not here
- [ ] Any `[none]` or Evidence Gap in the DNA stays visible as
      "not yet supplied". The digest never fills it in
