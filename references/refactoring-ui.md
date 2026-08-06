# Reference — Refactoring UI (Wathan & Schoger)

Condensed, chapter-organized notes on *Refactoring UI* by Adam Wathan and
Steve Schoger. This is backing material cited by several skills —
`01-design-philosophy`, `02-design-tokens`, `03-layout-system`,
`04-typography`, `05-color-system`, `06-spacing-system`, and
`08-visual-hierarchy` — as the source for practical, tactical techniques
that support the systematic rules those skills define. Where a skill's
principle needs a concrete "how do I actually do this by hand" technique,
it's likely here.

This is reference material, not a skill in its own right — it isn't
routed to directly from `CLAUDE.md`. Consult it when a citing skill
points here for a specific technique.

---

## Starting from Scratch

**Start with a feature, not a layout**
- Don't start by designing the "shell" (nav bar, sidebar, container width, logo placement) — you don't have enough information yet to make those decisions.
- An "app" is a collection of *features*. Start with one piece of actual functionality (e.g., "searching for a flight": departure city, destination city, departure date, return date, search button) and design just that.
- You might not even need the shell — see Google's homepage as the extreme example of a single feature needing almost no chrome.

**Detail comes later**
- In early stages, don't get hung up on typefaces, shadows, icons, etc. — that stuff matters eventually, not right now.
- If a high-fidelity tool tempts you into premature detail, sketch on paper with a thick Sharpie — a Sharpie makes it physically impossible to obsess over small details, which forces you to explore layout ideas quickly.
- **Hold the color.** Even in higher fidelity, resist introducing color right away. Designing in grayscale forces spacing, contrast, and size to do the hierarchy work, producing a clearer interface that's easy to enhance with color later.
- Don't over-invest in sketches/wireframes — they're disposable. Use them to explore ideas, then leave them behind once a decision is made.

**Don't design too much**
- Don't try to design every feature and every edge case before implementation — it's better if you don't. Figuring out "how should this look with 2000 contacts?" or "where does the error message go?" is hard in the abstract.
- **Work in cycles**: design a simple version of the next feature → build it for real → iterate on the working version until problems are solved → move to the next feature. Don't design everything up front in the abstract.
- **Be a pessimist**: don't imply functionality in your designs that you aren't ready to build (e.g., don't mock up a file-attachment UI for comments if attachments aren't being built yet — you'll end up shipping nothing while blocked on the "nice-to-have"). Design the smallest useful, shippable version of a feature; **design the nice-to-have part later**.

**Choose a personality**
- Every design communicates a personality (secure/professional vs. fun/playful) through a few concrete, controllable factors — not just "vibes."
- **Font choice**: serif → elegant/classic; rounded sans-serif → playful; neutral sans-serif → plain, lets other elements carry personality.
- **Color**: blue = safe/familiar; gold = expensive/sophisticated; pink = fun/not serious. Pick based on how colors feel to you, but understand *why* a color feels right.
- **Border radius**: small radius = neutral; large radius = playful; no radius = serious/formal. Stay consistent — don't mix square and rounded corners in the same interface.
- **Language/copy**: formal, less personal tone = official/professional; casual, friendly tone = approachable. Word choice is as important as color or typeface for personality.
- To decide what personality you want, look at other sites used by the same audience — but don't borrow too directly from direct competitors.

**Limit your choices**
- Unconstrained choice (should this be 12px or 13px? 10% or 15% opacity? medium or semibold?) is "torture" — with no constraints there's always more than one plausible right answer, so decisions stall.
- **Define systems in advance**: pick a constrained set of 8–10 shades of blue rather than reaching for the color picker each time; define a restrictive type scale up front rather than nudging font-size pixel by pixel.
- **Design by process of elimination**: with a constrained scale (e.g., 12/16/24/32px), guess a starting value, then compare it against its neighbors. Usually two options will look obviously wrong, leaving the correct one. If an "edge" option wins, re-compare it against the next value out to confirm it's truly optimal.
- **Systematize everything**: build predefined systems for font size, font weight, line height, color, margin, padding, width, height, box shadows, border radius, border width, opacity — anywhere you catch yourself laboring over a low-level decision.

---

## Hierarchy is Everything

**Not all elements are equal**
- Visual hierarchy — how important elements appear relative to one another — is the single most effective tool for making something look "designed," more so than superficial styling talent.
- Deliberately de-emphasizing secondary/tertiary information (without changing color scheme, fonts, or layout) is often enough to transform a noisy, competing-for-attention UI into a calm, clear one.

**Size isn't everything**
- Relying only on font size for hierarchy tends to produce primary content that's too large and secondary content that's too small.
- Use **font weight** or **color** instead of/in addition to size — making a primary element bolder often communicates importance just as well while allowing a smaller, more reasonable font size.
- Similarly, use a **softer color** for secondary text instead of shrinking the font size drastically — this preserves readability better.
- Stick to **two or three text colors**: dark for primary content, grey for secondary, lighter grey for tertiary.
- Stick to **two font weights** for most UI work: normal (400/500) for most text, heavier (600/700) for emphasis. Avoid weights under 400 in UI work — too hard to read at small sizes.

**Don't use grey text on colored backgrounds**
- Lightening text to grey de-emphasizes it on white backgrounds by reducing contrast — but on colored backgrounds, straight grey looks wrong.
- Using semi-transparent white (e.g., `hsla(0,0%,100%,0.6)`) *does* reduce contrast but often looks dull, washed-out, or disabled — and on images/patterns the background shows through the text.
- **Hand-pick a new color** based on the background: choose a color with the same hue as the background, then adjust saturation/lightness by eye. This reduces contrast without looking faded, and creates hierarchy by bringing the text color *closer to the background color*, not just lighter/greyer.

**Emphasize by de-emphasizing**
- When a primary element won't stand out no matter how much you emphasize it, stop trying to boost it further — instead **de-emphasize the elements competing with it** (e.g., give inactive nav items a softer color instead of trying to make the active item "pop" more).
- Applies at larger scale too: if a sidebar competes with main content, don't give the sidebar a background color — let it sit directly on the page background so the content area reads as primary.

**Labels are a last resort**
- Presenting data as naive `label: value` pairs gives every piece of data equal visual weight and makes hierarchy hard to achieve.
- **You might not need a label at all** — format alone often communicates meaning (`janedoe@example.com` is obviously an email; `$19.99` is obviously a price); context can substitute too (e.g., "Customer Support" under a name in a directory reads as department without a label).
- **Combine labels and values** into natural language when a label is genuinely needed for clarity: "In stock: 12" → "12 left in stock"; "Bedrooms: 3" → "3 Bedrooms". This lets you style the data meaningfully as a single unit.
- **Labels are secondary** when you do need them (e.g., dense/scannable dashboards): de-emphasize the label (smaller size, reduced contrast, lighter weight, or a combination) and let the *data* carry the visual weight.
- **Exception**: on information-dense pages where the user is scanning *for* the label itself (e.g., product spec sheets — "Depth" not "7.6mm"), emphasize the label instead of the value. Don't over-de-emphasize the data even here — a darker label color plus a slightly lighter value color is often enough.

**Separate visual hierarchy from document hierarchy**
- Semantic markup (h1–h6) has a default size hierarchy that's useful for document content but can encourage bad decisions in application UI — using `<h1>` for a page title like "Manage Account" doesn't mean it needs to render large.
- A lot of the time section titles act more like *labels* than headings — they're supporting content, and the content itself should be the visual focus, meaning titles should often be small (e.g., 16px, not 24px).
- Taken to the extreme, you can include section titles in markup for accessibility but completely hide them visually if content speaks for itself.
- **Pick elements for semantic purposes, and style them however creates the best visual hierarchy** — don't let the tag choice dictate the styling.

**Balance weight and contrast**
- Bold text feels emphasized because it covers more surface area (roughly 90px² for a bold letterform vs. ~50px² for regular, in the book's example) — more pixels of "ink" relative to background.
- **Icons are visually "heavy"** (especially solid ones) and tend to feel emphasized next to text purely from surface-area coverage, even unintentionally.
- **Use contrast to compensate for weight**: since icons can't be made lighter in "weight" the way text can, de-emphasize them by lowering contrast (a softer color) to rebalance them against adjacent text.
- **Use weight to compensate for contrast**: conversely, increasing weight/width can rescue a low-contrast element — e.g., a soft-colored 1px border that's barely visible can be bumped to 2px to stay soft-looking but be clearly perceivable, rather than darkening the color (which reads as harsh).

**Semantics are secondary**
- Semantics (button meaning) matter for button design but shouldn't override hierarchy — every page typically has one true primary action, a couple of secondary actions, and a few rarely-used tertiary actions.
- **Primary actions should be obvious**: solid, high-contrast background colors.
- **Secondary actions should be clear but not prominent**: outline styles or lower-contrast background colors.
- **Tertiary actions should be discoverable but unobtrusive**: style like links.
- **Destructive actions**: being destructive/high-severity doesn't automatically mean big-red-bold. If a destructive action isn't the primary action on the page, give it secondary or tertiary treatment instead — then apply the big-red-bold styling only at the confirmation step, where the destructive action *is* the primary action of that (smaller) UI.

---

## Layout and Spacing

**Start with too much white space**
- The easiest way to clean up a design is to give elements more room to breathe — but web design habitually *adds* space only until something stops looking "actively bad," which is the minimum, not the optimum.
- **White space should be removed, not added**: start every element with *way too much* space, then remove it until you're happy — you'll typically land on more space than you would have added incrementally, and the result looks noticeably better.
- **Dense UIs have their place** — e.g., dashboards where a lot of information needs to be visible at once can deliberately favor a busier, more compact layout. The important thing is that density is a *deliberate decision*, not a default — it's a lot more obvious when you need to remove white space than when you need to add it.

**Establish a spacing and sizing system**
- Don't nitpick between arbitrary pixel values (120px vs 125px) one at a time — this is slow and produces inconsistent designs. Constrain yourself to a predefined set of values.
- **A linear scale won't work.** Relative difference matters, not absolute difference: at the small end (icon size, button padding), a couple of pixels is huge — 12px → 16px is a 33% jump. At the large end (card width, hero spacing), a couple of pixels is imperceptible — 500px → 520px is only 4%, eight times less significant than the 12→16px jump.
- **Rule of thumb**: make sure no two values in your scale are ever closer than about 25%.
- **Defining the system**: start with a sensible base value — 16px is a great choice since it divides nicely and is the default browser font size — then build a scale using multiples/factors of it. Example practical scale: 4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384, 512, 640, 768px (all multiples of 16 × 0.25, 0.5, 0.75, 1, 1.5, 2, 3, 4, 6, 8, 12, 16, 24, 32, 40, 48).
- **Using the system**: once defined, you design far faster (especially in-browser, where typing a value from the scale is easier than eyeballing with a mouse) and get subtle, consistent-looking cleanliness for free.

**You don't have to fill the whole screen**
- Just because you have 1200–1400px+ of canvas doesn't mean you need to use it. If you only need 600px, use 600px — spreading things out unnecessarily makes an interface *harder* to interpret, and extra space around the edges never hurts.
- This applies to individual sections too — you don't need to make everything full-width just because something else (like navigation) is.
- **Give each element just the space it needs** — don't make one element worse just to match another's width.
- **Shrink the canvas**: if you're struggling to design something small on a huge canvas, shrink the canvas itself. Try starting with a ~400px canvas and design the mobile layout first; when you bring it to a larger screen, you'll likely change less than you'd expect.
- **Think in columns**: if content works best narrower but feels unbalanced/awkward in a wide UI, consider splitting it into columns instead of just widening it (e.g., break a narrow settings form's supporting/help text into its own separate column rather than stretching the form itself).
- **Don't force it**: just as you shouldn't feel obligated to fill the screen, don't cram things into a small area unnecessarily either — if you need a lot of space, use it.

**Grids are overrated**
- A grid system (e.g., 12-column) is useful for simplifying layout decisions and creates visual order — but outsourcing *all* layout decisions to a grid can do more harm than good.
- **Not all elements should be fluid.** Grids fundamentally give elements fluid, percentage-based widths. There are many situations (e.g., a sidebar) where a *fixed* width makes far more sense than a relative one.
- Example failure mode: a sidebar at 25%/main content at 75% gets awkwardly wide on large screens (wasting space that should go to content) and awkwardly narrow on small screens (causing text wrapping/truncation). Better: give the sidebar a fixed width optimized for its content, and let the main content area flex to fill remaining space using its *own* internal grid.
- **Don't use percentages to size something unless you actually want it to scale** — this applies within components too (e.g., avatar image widths should usually be fixed, not percentage-based).
- **Don't shrink an element until you need to.** If you know 500px is the optimal card width, don't let a naive grid-column approach make it *wider* on medium screens than on large screens just because column percentages are fluid (a documented failure mode when swapping column-spans at breakpoints). Instead, give elements a `max-width` so they don't grow past their ideal size, and only let them shrink once the viewport is actually smaller than that max-width.
- **Don't be a slave to the grid** — give components the space they need and don't compromise until it's actually necessary.

**Relative sizing doesn't scale**
- It's tempting to define one element's size as a multiple of another's (e.g., headline = `2.5em` when body copy is 18px) so they "scale together" — but that relationship isn't stable across screen sizes.
- If you reduce body copy to 14px on small screens to control line length, a headline still fixed at `2.5em` renders at 35px — way too big; there was never a real relationship, just an artifact of the desktop sizes.
- **General rule**: large elements need to shrink *faster* than small elements as screens shrink — the difference between big and small elements should be less extreme on small screens than on large ones.
- **This applies within a single component too** (not just across screen sizes). Don't define button padding as `em` units of its own font-size assuming it'll auto-scale proportionally — proportional scaling (padding literally scales with font-size) can look like the same button just "zoomed," rather than actually feeling larger/smaller. Instead let padding grow more generously at large sizes and get disproportionately tighter at small sizes, so a large button *feels* large and a small button *feels* small, not just zoomed.
- **Avoid `em` units when building a type scale** — because `em` is relative to the *current* (possibly already-scaled) font size, nesting causes computed sizes to drift off your intended scale (e.g., 1.25em context makes a nested 0.875em element compute to 17.5px, not a real scale value). **Stick to `px` or `rem`** to guarantee you're actually sticking to your system.

**Avoid ambiguous spacing**
- When groups are explicitly separated by a border/background color, it's obvious what belongs to what. Without a visible separator, ambiguity creeps in.
- Example: in a form with stacked label/input pairs, if the margin below the label equals the margin below the input, the label doesn't read as clearly "belonging" to its input — increase the space between form groups (relative to the label-to-input space) so the pairing is unambiguous.
- Same problem appears above section headings (not enough space above vs. below the heading text) and in bulleted lists (space between bullets shouldn't equal a bullet's own line-height, or bullets don't read as separate items).
- Also applies horizontally, e.g. icon/count pairs in a social post's action bar (like/comment/share) — the gap *between* icon-count pairs should be visibly larger than the gap *within* a pair.
- **Rule of thumb**: whenever spacing alone is what connects a group of elements, always make sure there's *more space around the group* than *within* it.

---

## Designing Text

**Establish a type scale**
- Most interfaces use far too many font sizes — without a rigid system, teams end up using nearly every pixel value from 10–24px somewhere. This causes inconsistency and slows down decision-making.
- **Modular scales** (ratio-based, e.g., 4:5 "major third," 2:3 "perfect fifth," 1:1.618 golden ratio) starting from a base like 16px are mathematically elegant but have two practical downsides: (1) they produce ugly fractional pixel values requiring manual rounding to avoid subpixel rendering issues across browsers; (2) they often don't give you *enough* sizes for UI work — a 3:4 scale yields only 12/16/21/28px, leaving obvious gaps.
- **Hand-crafted scales** are more practical for interface design: pick values by hand, avoiding subpixel issues and giving full control. Example recommended scale: **12, 14, 16, 18, 20, 24, 30, 36, 48, 60, 72px** — constrained enough to speed decisions, but not so sparse you feel you're missing a useful size.
- **Avoid `em` units for a type scale.** Because `em` is relative to current font-size, nested elements can compute to sizes not actually on your scale (e.g., a 1.25em context turning a nested 0.875em into 17.5px). Use `px` or `rem`.

**Use good fonts**
- Choosing typefaces is hard to develop an eye for; use these heuristics as shortcuts:
  - **Play it safe**: for UI design, a neutral sans-serif (something like Helvetica) is your safest bet. If unsure, rely on the system font stack: `-apple-system, Segoe UI, Roboto, Noto Sans, Ubuntu, Cantarell, Helvetica Neue;`
  - **Ignore typefaces with fewer than five weights.** As a general rule, families with more weights tend to be crafted with more care. In font directories (e.g., Google Fonts), filter to "10+ styles" (to account for italics too) — on Google Fonts this cuts the list to well under 50 quality sans-serifs.
  - **Optimize for legibility.** Fonts are designed with a purpose: headline fonts tend to have tighter letter-spacing and shorter x-heights; fonts meant for body/smaller sizes have wider letter-spacing and taller x-heights. Avoid condensed typefaces with short x-heights for your main UI text.
  - **Trust the wisdom of the crowd**: sort font directories by popularity — popular fonts are usually good, and this is especially useful when picking a characterful serif (harder to evaluate than a neutral sans).
  - **Steal from people who care**: inspect the CSS of well-designed sites you admire (`font-family` in dev tools) to see what typefaces professional teams choose.
  - Over time, you'll develop the intuition to label a typeface as awesome or terrible on sight — this advice is a bridge until then.

**Keep your line length in check**
- Fitting text to the layout instead of the reading experience usually produces lines that are too long and harder to read.
- **Target 45–75 characters per line.** The easiest way to hit this on the web is to constrain paragraph width using `em` units (relative to current font size) — roughly **20–35em** lands in the right range. Going wider than 75 characters is "risky territory"; stick to 45–75 to play it safe.
- **Dealing with wider content**: if paragraph text is mixed with images/other wide components, still constrain the *paragraph's* own max-width even if the overall container needs to be wider (e.g., `max-width: 34em` on the paragraph within a wider hero section). Using different widths within the same content area can look counterintuitive but almost always looks more polished.

**Baseline, not center**
- When mixing multiple font sizes on a single line (e.g., a card's large title next to a smaller list of actions), the instinct is to vertically center them (`align-items: center`) for "balance."
- This looks fine when there's a lot of horizontal space between the differently-sized text, but becomes visibly awkward when the text sits close together.
- **Align mixed font sizes by their baseline instead** (`align-items: baseline`) — the imaginary line letters rest on. This takes advantage of an alignment cue your eyes already perceive naturally, producing a simpler, cleaner look than centering with offset baselines.

**Line-height is proportional**
- The common advice of "line-height ≈1.5" is a fine starting point but not a universal constant — the right line-height depends on context.
- **Accounting for line length**: line-height and paragraph width should be proportional. The point of line spacing is to help the eye find the next line after a wrap; the wider the line, the further your eyes must jump horizontally back to the left edge, so wider lines need *more* line-height to avoid losing your place. Narrow content can use a shorter line-height (~1.5); wide content might need a line-height as tall as ~2.
- **Accounting for font size**: line-height and font size are *inversely* proportional. Small text needs extra line spacing to help the eye find the next line; large text (e.g., headlines) needs little to none — a line-height of 1 is often perfectly fine for large headline text. Use a taller line-height for small text and a shorter one for large text.

**Not every link needs a color**
- In a block of otherwise non-link paragraph text, links do need visual emphasis (color/underline) so they read as clickable.
- But in an interface where *almost everything* is a link (e.g., a grid of video cards), applying that same "pop" treatment everywhere becomes overbearing and noisy.
- **Emphasize most links more subtly** — a heavier font weight or darker color rather than a saturated link color.
- **Some links don't need default emphasis at all**, especially if they're ancillary/not part of the main user path — consider adding an underline or color change *only on hover*. They stay discoverable to users who try, without competing for attention with more important actions on the page.

**Align with readability in mind**
- Text should generally be aligned to match the reading direction of the language — for English, that means the vast majority of text should be **left-aligned**.
- **Don't center long-form text.** Center-alignment looks great for headlines or short, independent blocks (e.g., 2–3 line feature blurbs), but anything longer than two or three lines almost always looks better left-aligned.
- If you have several short blocks you want centered but one runs long, **rewrite the content to make it shorter** rather than switching alignment — this fixes the alignment problem *and* makes the design feel more consistent.
- **Right-align numbers** in tables — with the decimal point always in the same place, values become much easier to compare at a glance.
- **Hyphenate justified text.** Justified text can look great (especially for a print-like feel) but creates awkward gaps between words without special care. If you justify text, also enable `hyphens: auto` to reduce those gaps. Justified alignment works best when mimicking a print/magazine look; left-aligned text works fine there too, so it's mostly a matter of preference.

**Use letter-spacing effectively**
- As a general rule, trust the typeface designer and leave letter-spacing alone — but there are two common exceptions worth adjusting for:
  - **Tightening headlines**: font families designed for legibility at small sizes (e.g., Open Sans) have wider default letter-spacing than families designed specifically for headlines (e.g., Oswald). If you want to use a wide-spaced family for a headline, decreasing letter-spacing (e.g., `-0.05em`) can mimic the condensed look of a purpose-built headline font. Don't try to go the other direction — headline fonts rarely work well at small sizes even with increased spacing.
  - **Improving all-caps legibility**: normal letter-spacing is optimized for sentence-case text, which has lots of visual variety (x-height, ascenders like b/f/t, descenders like y/g/p). All-caps text lacks that variety (every letter is the same height), making default spacing harder to read. **Increase letter-spacing for all-caps text** (e.g., `letter-spacing: 0.05em`) to improve readability.

---

## Working with Color

**Ditch hex for HSL**
- Hex/RGB are the most common web color formats but aren't the most *useful* ones — colors that are visually related look nothing alike in hex/RGB code.
- **HSL represents color the way the human eye intuitively perceives it**: Hue (position on the color wheel, measured in degrees — 0°=red, 120°=green, 240°=blue), Saturation (how colorful/vivid — 0% = grey/no color, 100% = vibrant), Lightness (how close to black/white — 0%=black, 100%=white, 50%=a pure color at that hue).
- Without saturation, hue is irrelevant — rotating hue at 0% saturation doesn't change the color at all (it stays grey).
- **Don't confuse HSL with HSB.** In HSB, 0% brightness is always black, but 100% brightness is only white when saturation is 0%; when saturation is 100%, 100% brightness in HSB equals 100% saturation + 50% lightness in HSL. Browsers only understand HSL, so for web work, HSL is the format to use.

**You need more colors than you think**
- Five-hex-code "perfect palette" generators are seductive but not useful for building anything real — you can't build a real interface with 5 hex codes.
- A useful palette breaks down into three categories:
  - **Greys**: used almost everywhere (text, backgrounds, panels, form controls). You need more shades than you'd think — 3–4 sounds like plenty but you'll quickly want something between shade #2 and #3. **In practice, aim for 8–10 grey shades.** True black tends to look unnatural — start from a very dark grey and work up to white in steady increments.
  - **Primary color(s)**: most sites need one, maybe two colors for primary actions and active navigation elements — the colors that define the site's overall look. Like greys, you need a range (5–10) of lighter/darker shades; ultra-light shades work well as tinted backgrounds (e.g., for alerts), darker shades work well for text.
  - **Accent colors**: needed to communicate different things to the user — an eye-grabbing color (yellow/pink/teal) to highlight a new feature, or colors for semantic states (red for destructive confirmation, yellow for warnings, green for positive trends). These also need multiple shades even though they're used sparingly.
- **All told, it's not uncommon to need as many as ten different colors with 5–10 shades each** for a complex UI.

**Define your shades up front**
- Don't get clever with CSS preprocessor `lighten()`/`darken()` functions to generate shades on the fly — that's how you end up with 35 slightly different, indistinguishable blues.
- Instead, **define a fixed set of shades up front** you choose from as you work.
- **Choose the base color first** — the color in the middle that lighter/darker shades are based on. No scientific formula for this; a good rule of thumb for primary/accent colors is to pick a shade that would work well as a button background (test it as a "Get Started" button — not too dark, not too washed out).
- **Find the edges next**: pick your darkest and lightest shade based on where they'll be used — darkest shade is usually reserved for text; lightest shade might tint an element's background (e.g., an alert component uses both).
- **Fill in the gaps**: for most projects you need at least 5 shades per color, often closer to 10. **Nine is a great number** because it divides evenly — label your darkest shade 900, base 500, lightest 100; pick 700 and 300 next (the midpoints of the remaining gaps, as "perfect compromises" between their neighbors); this leaves four more gaps (800/600/400/200) to fill the same way.
- **For greys**, the base color matters less, but the process is the same: pick darkest based on your darkest text color, lightest based on a good subtle off-white background, then fill gaps.
- **It's not a science** — once you actually use your colors, you'll likely want to tweak saturation or nudge a shade lighter/darker. Trust your eyes, not the numbers — but avoid adding *new* shades too often, or you lose the benefit of having a constrained system at all.

**Don't let lightness kill your saturation**
- In HSL, as a color approaches 0% or 100% lightness, the *perceived* impact of saturation weakens — the same saturation value looks more colorful at 50% lightness than at 90% lightness.
- **To avoid washed-out light/dark shades, increase saturation as lightness moves further from 50%.**
- **Use perceived brightness to your advantage** when your base color is already at/near 100% saturation (so you can't simply increase saturation further). Every hue has an inherent *perceived* brightness due to how the human eye perceives color — you can calculate it via `√(0.299·r² + 0.587·g² + 0.114·b²) / 255`. At 100% saturation/50% lightness, perceived brightness has three local minimums (red, green, blue) and three local maximums (yellow, cyan, magenta) around the hue wheel — yellow is much brighter than blue at identical HSL "lightness."
- **Change brightness by rotating hue** instead of only adjusting lightness (which can wash out intensity, making a color look closer to white/black rather than just lighter/darker): to make a color *lighter*, rotate hue toward the nearest bright hue (60°, 180°, or 300°); to make a color *darker*, rotate hue toward the nearest dark hue (0°, 120°, or 240°). This is especially useful for a light color like yellow — gradually rotating toward orange as lightness decreases keeps darker shades feeling warm/rich instead of dull/brown.
- **Don't rotate the hue more than about 20–30°**, or the color starts to read as a totally different color rather than lighter/darker.

**Greys don't have to be grey**
- True grey has 0% saturation — no color at all — but colors we perceive as "grey" in real interfaces are often actually saturated fairly heavily; that saturation is what makes some greys feel cool and others feel warm.
- **Color temperature**: to make greys feel **cool**, saturate them with a bit of blue; to make greys feel **warm**, saturate them with a bit of yellow/orange.
- To maintain a consistent temperature across a grey scale, remember to increase saturation for lighter and darker shades too (per the lightness/saturation relationship above) — otherwise those shades look washed out relative to shades near 50% lightness. How much to saturate is a matter of taste — a little to tip the temperature slightly, more to make it lean strongly one way.

**Accessible doesn't have to mean ugly**
- WCAG recommends a contrast ratio of at least **4.5:1 for normal text** (under ~18px) and at least **3:1 for larger text**.
- Dark-text-on-light-background is easy to satisfy, but it gets much trickier once color enters the mix.
- **Flipping the contrast**: white text on a colored background often requires the background to be surprisingly dark to hit 4.5:1 — which can create hierarchy problems when that element isn't supposed to be the focal point (a dark badge/pill grabs too much attention). **Solution: flip the contrast** — use dark-colored text on a light-colored background instead of light text on a dark background. The color still supports the text but is far less in-your-face and interferes less with other elements on the page.
- **Rotating the hue** helps when you need colored secondary text on a colored (often dark) panel. Simply adjusting lightness/saturation of the panel's own hue to build a secondary text color often can't hit the target ratio without getting very close to pure white (making primary and secondary text look too similar). Instead, **rotate the hue toward a brighter color (cyan, magenta, or yellow)** to increase contrast without pushing all the way to white — keeping the text colorful while staying accessible.

**Don't rely on color alone**
- Color enhances information but shouldn't be the *only* way information is communicated — users with color blindness (e.g., red-green or blue-yellow) may not be able to interpret color-only UI.
- Example: metric cards using only red/green pills for negative/positive change are unreadable to red-green colorblind users (both pills look the same color/value). **Fix: also communicate the information another way** — e.g., add an up/down arrow icon alongside the color.
- For things like multi-line/multi-segment charts where each series has a distinct color, **rely on contrast (light vs. dark shades of one hue) instead of hue difference alone** — it's much easier for colorblind users to distinguish light from dark than to distinguish between two distinct colors.
- **Rule**: always use color to support something your design is already communicating some other way; never use color as the *only* means of communication.

---

## Creating Depth

**Emulate a light source**
- Elements can be made to feel raised off the page or inset into the background just by mimicking how light interacts with objects in the real world — this is the one fundamental rule underlying all of it.
- **Light comes from above.** On a raised element (e.g., a door panel), the top edge angled toward the (overhead) light source is lighter, and the bottom edge angled away is darker. On an inset element (e.g., a cabinet panel), it's the reverse: the top has a shadow (blocked from light by the lip above), and the bottom edge is lighter (angled upward, catching more light).
- **Simulating light in a UI — raised elements**: because people look slightly downward at screens, reveal a bit of the top edge and hide the bottom edge for the most natural look. Make the top edge slightly *lighter* than the face (using a top border or an inset box-shadow with a slight vertical offset) — **choose the lighter color by hand rather than using semi-transparent white**, since overlaying white can suck the saturation out of the underlying color. Then add a small, dark, sharp-edged box-shadow with a slight vertical offset appearing only below the element, to represent the raised element blocking ambient light from the surface below. Keep blur radius small (a couple of px) — these ambient-blocking shadows should have fairly sharp edges (think the shadow under a wall outlet or window frame).
- **Simulating light in a UI — inset elements**: looking slightly downward, only the bottom lip of a "well" would be visible — give that edge a slightly lighter color (bottom border, or inset shadow with a *negative* vertical offset). Then add a small dark inset box-shadow with a slight *positive* vertical offset at the top so light doesn't poke through at the bottom of that shadow. Same treatment applies to any element that should read as inset, e.g. text inputs, checkboxes.
- **Don't get carried away.** Tinkering to mimic the real world perfectly can lead to busy, unclear interfaces. Borrowing some visual cues is great; there's no need to aim for photorealism.

**Use shadows to convey elevation**
- Shadows aren't just a flashy effect — used thoughtfully, they let you position elements on a virtual z-axis, and the closer something feels to the user, the more it attracts focus.
- Small, tight-blur-radius shadows = only slightly raised (e.g., a button: `0 1px 3px hsla(0,0%,0%,.2)`) — noticeable but not page-dominating.
- Medium shadows = elements that need to sit further above the rest of the UI (e.g., dropdowns: `0 4px 6px hsla(0,0%,0%,.1)`).
- Large shadows = modal dialogs, where you want to strongly capture the user's attention (e.g., `0 15px 35px hsla(0,0%,0%,.2)`).
- **Establish an elevation system**: like color/typography/spacing, define a fixed set of shadows in advance — five options is usually plenty. Start with your smallest and largest shadow, and fill the middle with shadows that increase in size fairly linearly (example scale: `0 1px 3px`, `0 4px 6px`, `0 5px 15px`, `0 10px 24px`, `0 15px 35px`, all `hsla(0,0%,0%,.2)`).
- **Combine shadows with interaction**: shadows aren't only for static positioning — use them as interactive cues. E.g., adding a shadow to a list item when clicked (for drag-to-reorder) makes it feel like it pops forward, signaling it's draggable. A button can feel "pressed into the page" on click by switching to a smaller shadow or removing the shadow entirely.
- **Design principle**: don't think about the shadow value itself — think about where you want the element to sit on the z-axis, and assign a shadow accordingly.

**Shadows can have two parts**
- Nicely-crafted shadows on polished sites often actually combine *two* shadows, each doing a specific job — not random experimentation.
- **First shadow — larger and softer**, considerable vertical offset, large blur radius: simulates the shadow cast behind an object by a direct light source (e.g., `0 4px 6px hsla(0,0%,0%,.7)` softened/scaled appropriately).
- **Second shadow — tighter and darker**, less vertical offset, smaller blur radius: simulates the shadowed area directly *underneath* an object, where even ambient light struggles to reach (e.g., `0 5px 15px hsla(0,0%,0%,.1)`).
- Using two shadows gives more control than a single shadow — you can keep the larger shadow subtle while still making the shadow near the element's edges nice and defined.
- **Accounting for elevation**: as an object moves further from the surface below it, the tight/dark "contact" shadow (from lack of ambient light reaching underneath) fades away. So when using the two-shadow technique across an elevation scale, make the tight/dark shadow more subtle (or nearly invisible) at higher elevations, and quite distinct at the lowest elevation.

**Even flat designs can have depth**
- "Flat design" (no shadows/gradients/realistic light effects) doesn't mean depth has to disappear entirely — the most effective flat designs still convey depth, just through different means.
- **Creating depth with color**: in general (especially among shades of the same color), lighter objects feel closer, darker objects feel further away. Make an element lighter than the background to feel raised; darker than the background to feel inset (like a well). This applies to non-flat designs too — color is just another tool for conveying distance.
- **Using solid shadows**: another flat-friendly depth technique is a short, vertically-offset shadow with **zero blur radius** (e.g., `box-shadow: 0 3px 0 hsl(220,7%,83%)`) — a great way to make a card or button stand off the page slightly without sacrificing the flat aesthetic.

**Overlap elements to create layers**
- One of the most effective ways to create depth is overlapping different elements so the design feels like it has multiple layers.
- Instead of containing a card entirely within another element, offset it (e.g., `margin-bottom: -60px`) so it crosses the transition between two different backgrounds.
- Elements can be made taller than their parent so they overlap on both sides (e.g., `margin: -60px 0 -60px 0`) for a card that "pops" out of a colored section.
- This technique works at smaller scale too — e.g., overlapping carousel prev/next controls partially onto the image (`margin-left: -24px` / `margin-right: -24px`).
- **Overlapping images** needs extra care since overlapping images can visually clash. **Give images an "invisible border"** — one that matches the surrounding background color (e.g., `border: 4px solid #FFFFFF`) — so there's always a small gap between images, preserving the layered look without ugly clashing.

---

## Working with Images

**Use good photos**
- Bad photos will ruin an otherwise-great design, even if everything else is well executed.
- Two viable paths if you need photography and aren't a skilled photographer yourself: **(1) hire a professional photographer** — great photography isn't just about an expensive camera, it requires lighting/composition/color skill that takes years to develop; or **(2) use high-quality stock photography** — there are great paid resources, and free options too (e.g., Unsplash).
- **Don't design with placeholder images expecting to swap in your own smartphone photos later** — it never works out well.

**Text needs consistent contrast**
- Placing a headline on a busy hero photo often results in text that's unreadable no matter what color you try — because **the problem isn't the text color, it's the image's dynamic range** (very light areas + very dark areas within the same photo). White text disappears in light areas; dark text disappears in dark areas.
- To fix this, you need to **reduce the dynamics in the image** so contrast between text and background is more *consistent*:
  - **Add an overlay**: a semi-transparent black overlay tones down the light areas so light text stands out everywhere; a white overlay brightens dark areas so dark text stands out everywhere (e.g., `background-color: hsla(0,0%,0%,.55)`).
  - **Lower the image's contrast** (e.g., brightness +40%, contrast −70%) for more localized control than an overlay — this changes overall lightness/darkness, so adjust brightness to compensate.
  - **Colorize the image**: (1) lower image contrast to balance it out, (2) desaturate the image to remove existing color, (3) add a solid color fill using the "multiply" blend mode — this also helps a photo pair more nicely with your existing brand colors.
  - **Add a text shadow**: to preserve more of an image's natural dynamics, a text shadow increases contrast only right where it's needed. Make it look like a subtle glow rather than a literal shadow — large blur radius, no offset (e.g., `text-shadow: 0 0 50px hsla(0,0%,0%,.4)`). Still reduce overall image contrast somewhat, but you can reduce it *less* when combined with a text shadow.

**Everything has an intended size**
- Everyone knows scaling bitmap images *up* beyond their native resolution makes them fuzzy — but there are other, less obvious scaling mistakes.
- **Don't scale up icons.** Even though vector (SVG) icons don't lose technical quality when enlarged, icons drawn at 16–24px will never look professional blown up to 3–4× their intended size — they lack detail and feel disproportionately "chunky." If small icons are all you have, enclose them inside a larger shape with a background color instead of scaling the icon itself — this fills the larger space while keeping the icon near its intended size.
- **Don't scale down screenshots.** Shrinking a full-size app screenshot to fit a small space crams too much detail into too little room — 16px text can become effectively 4px, illegible. Instead: (1) take the screenshot at a smaller *source* screen size (e.g., tablet layout) so you don't need to shrink it as much; (2) take a partial/cropped screenshot of just the relevant area, displayed at native size; or (3) if you truly need a whole-app screenshot in a tight space, draw a **simplified illustration** of the UI with details removed and small text replaced by simple lines — this still communicates the big-picture design without inviting users to try (and fail) to read details.
- **Don't scale down icons either** — icons meant for larger sizes look choppy/fuzzy when shrunk (the most extreme case: shrinking a 128px logo down to favicon size turns it to mush as the browser tries to cram all that detail into 16px). Instead, **redraw a super-simplified version of the icon/logo at the target size**, so you control the compromises rather than leaving them to the browser's scaling algorithm.

**Beware user-uploaded content**
- With user-uploaded images you don't get to fine-tune contrast, adjust colors, or crop the perfect frame — but there are still mitigations.
- **Control the shape and size**: displaying uploaded images at their native aspect ratio can throw off a layout, especially with many images on screen at once. Instead, **center images inside fixed containers and crop anything that doesn't fit** — trivially done in CSS by setting the image as a `background-image` with `background-size: cover`.
- **Prevent background bleed**: when a user-uploaded image's background color is close to the surrounding UI's background color, the image can visually bleed into the page and lose its shape. A plain border often clashes with the image's own colors and looks bad. **Use a subtle inset box-shadow instead** (e.g., `box-shadow: inset 0 0 0 1px hsla(0,0%,0%,.1)`) — most people won't even consciously notice the shadow is there, but it prevents the bleed. A semi-transparent inner border works too if you don't like the slight "inset" look a shadow gives.

---

## Finishing Touches

**Supercharge the defaults**
- You don't always need to add new elements to add polish — you can often "supercharge" elements that are already there.
- Replace plain bullets in a bulleted list with **icons** — generic checkmarks/arrows work broadly, or something content-specific (e.g., a padlock icon for a list of security features).
- "Promote" pull-quotes/testimonials into visual elements: increase their size and change their color, and add stylized quotation marks.
- Style **links** with more than default blue — heavier font weight/color change, or a thick colorful custom underline that partially overlaps the text.
- Use **custom checkboxes and radio buttons** with a brand color for the selected/checked state instead of leaving the browser default — often enough on its own to take a form from boring to polished.

**Add color with accent borders**
- If you're not a graphic designer, adding a dash of visual flair without photography or illustration can be as simple as a **colorful accent border** on an otherwise-bland element.
- Works well: across the top of a card (e.g., pricing card), to highlight the active navigation item (a colored underline/bottom-border), along the side of an alert message, as a short accent line underneath a headline, or even across the top of an entire page layout.
- Adding a colored rectangle takes no graphic-design talent and can go a long way toward making something feel "designed."

**Decorate your backgrounds**
- Even with great hierarchy, spacing, and typography, a design can still feel plain — decorating a few backgrounds can break up monotony without drastically altering the design.
- **Change the background color** — even simply swapping a card or section's background from white/neutral to a saturated brand color adds excitement, and helps emphasize individual panels or distinguish page sections.
- **Use a gradient** for a more energetic look — for best results, keep the two hues no more than about **30° apart** on the color wheel.
- **Use a repeating pattern** (e.g., subtle SVG patterns from resources like Hero Patterns) — doesn't have to repeat across the whole background; a pattern designed to repeat along just one edge can look great too. Keep contrast between background and pattern low to ensure readability.
- **Add a simple shape or illustration**: simple geometric shapes (e.g., a small dot grid) placed in specific positions, small chunks of a repeatable pattern, or something more complex like a simplified world map. As with full patterns, keep contrast low so it doesn't interfere with content.

**Don't overlook empty states**
- It's easy to spend a lot of time designing beautiful "full" sample-data states and neglect what a brand-new user actually sees first: a barren "No contacts found." message.
- **If a feature depends on user-generated content, the empty state should be a design priority, not an afterthought.**
- Incorporate an image/illustration to grab attention, and emphasize the primary call-to-action to encourage the user to take the next step (e.g., "Add a new contact and start messaging" + a prominent "+ Add contact" button, instead of a bare "No contacts found").
- If a feature has a lot of supporting UI (tabs, filters, etc.), **consider hiding that UI entirely in the empty state** — there's no point presenting actions that do nothing until content exists.
- **Empty states are a user's first interaction with a new feature — treat them as an opportunity to be interesting and exciting, not an afterthought to settle for plain/boring.**

**Use fewer borders**
- When you need to create separation between two elements, resist immediately reaching for a border — borders overused can make a design feel busy/cluttered.
- Alternatives:
  - **Use a box shadow** instead — it outlines an element like a border would, but more subtly and less distracting (e.g., `box-shadow: 0 5px 15px hsla(0,0%,0%,.15)`). Works best when the element you're applying it to isn't the same color as the background.
  - **Use two different background colors** for adjacent elements — often all you need for distinction (e.g., a slightly darker page background behind a white card). If you're already using different background colors *in addition to* a border, try removing the border — you may not need it.
  - **Add extra spacing** — simply increasing the separation between elements is a great way to create distinction without introducing any new UI at all.

**Think outside the box**
- Most people have preconceived notions of how a given component "should" look (e.g., a dropdown = a plain white box with a drop-shadow and a stacked list of links) — but that's a convention, not a rule.
- A dropdown is just a floating box; you can break it into sections, use multiple columns, add supporting text or colorful icons — do something interesting with it.
- A table doesn't need every column to hold exactly one atomic piece of data — if a column doesn't need to be independently sortable, combine it with a related column to introduce useful hierarchy (e.g., combine "Role" under "Name" as a secondary line rather than a separate column). Table content doesn't have to be plain text either — add images, or use color to enrich existing data (e.g., colored status pills).
- Radio buttons don't have to be a boring stack of labeled circles — for an important choice (e.g., choosing a plan), try **selectable cards** instead, which can show far more information (price, storage, tier name) in a more scannable, visually rich way.
- **Don't let existing conventions/beliefs hold back your designs — constraints are powerful, but sometimes a bit of freedom is exactly what's needed to take an interface to the next level.**

---

## Leveling Up

- **Look for decisions you wouldn't have made.** Whenever you encounter a design you really like, ask: *"Did the designer do anything here that I never would have thought to do?"* — e.g., an inverted (dark) background color on a datepicker's selected-range highlight, a button positioned *inside* a text input rather than beside it, or a headline using two different font colors within the same line. Paying attention to these unintuitive decisions is a great way to discover new ideas to apply to your own work.
- **Rebuild your favorite interfaces.** The best way to notice the small details that make a design look polished is to recreate it from scratch — *without* peeking at developer tools. Trying to figure out why your recreation looks different from the original will surface tricks on your own: e.g., reduced line-height on headings (`line-height: 1.2`), cropped images (`overflow: hidden`), combining multiple shadows (`box-shadow: 0 4px 6px hsla(0,0%,0%,.7), 0 5px 15px hsla(0,0%,0%,.1)`), letter-spacing on uppercase text (`letter-spacing: 0.05rem`/`0.08rem`).
- By continually studying work that inspires you with a careful eye, you'll keep picking up new design tricks for years to come.
