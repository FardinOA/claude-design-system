# Design Implications: Nawaz Shaikh

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | The hero splits into two links the visitor picks *as a statement about themselves* — "you need a designer" / "you need a developer" | A path split phrased as the visitor's own sentence routes by need without asking them to decode a service taxonomy; it replaces "Design / Development" nav labels with a self-diagnosis | More than two paths (self-identification stops scaling), and audiences who don't yet know which they need — the split then creates the anxiety it was meant to remove |
| hierarchy | The argument is a correction: "You don't just need a website / you need a website that performs. That's the difference between a visitor and a customer." | Where the buyer arrives with a request that is a symptom, the strongest second move is to restate the request correctly and name the gap in one sentence — reframing beats describing | Buyers who are right about what they need; correcting them there is condescension |
| hierarchy | Each service = one promise sentence + one delivery sentence | Two sentences per service is enough: one that states the outcome, one that states how it is produced. A third sentence is almost always restatement | Complex or technical services where the mechanism genuinely needs explaining |
| imagery | Work items tagged only with the build platform, linking to the live site rather than a case study | For implementation-led freelance work, the live site *is* the case study; linking out is more credible than a curated write-up | Design-led work where the outcome depends on context the live site doesn't show; and dead links, which a live-site link is always one client redesign away from |
| hierarchy | The about paragraph leads with an unrelated credential ("a B.Com graduate specializing in Marketing") | **Anti-pattern.** A credential that doesn't support the claim spends the reader's attention and raises the question it was meant to answer. Lead with the strongest relevant evidence and let the rest go | Contexts where the credential *is* relevant (a marketing-strategy offer), where the same sentence would be the strongest opening available |

## Strengths
- **Self-identification path split** in the hero.
- **The reframe.** "You don't just need a website / you need a website
  that performs" states the gap in the visitor's own terms.
- **Two-sentence service blocks** — promise plus delivery, no filler.
- **Live-site links instead of case studies**, appropriate for
  implementation-led work.

## Limitations
- **A decorative marquee is emitted as nine duplicate `<h2>`
  elements** ("webdesign - webflow -"), nine of the page's fourteen
  `<h2>`s. In the accessibility tree that is nine identical headings in
  the document outline, and a screen-reader user navigating by heading
  hits all of them. Decorative repeating text needs `aria-hidden` on the
  duplicates and non-heading markup. This is a **markup anti-example**
  (`67-markup-defect-sweep`; `references/anti-patterns.md` § Build &
  Emitted Markup).
- **The `<h1>` is an incomplete phrase** ("Web designer &") — the
  document's top-level heading does not state what the page is about,
  which affects the accessibility tree, search snippets and social
  previews.
- **Every image ships with an export-tool default filename**
  (`Group 1 (9).svg`, `Frame 2 (13).png`,
  `erasebg-transformed (26).png`) — no alt-supporting naming, no
  maintainability, and a visible tell in the DOM.
- **The visual system is not observable this session** — external Webflow
  stylesheet not fetched; one colour value in the whole document.
- **No `prefers-reduced-motion` handling visible** alongside Webflow
  interactions, Rive and a running marquee.
- **The unrelated lead credential** in the about paragraph.

## Best used for
- Hero path-splitting by visitor self-identification.
- Reframe-shaped positioning copy for symptom-level buyer requests.
- Two-sentence service blocks.
- **As a worked anti-example** for marquee markup, incomplete `<h1>`s and
  export-default asset naming.

## Unsuitable for
- Any visual, typographic or colour reference.
- A markup-quality or accessibility model.
