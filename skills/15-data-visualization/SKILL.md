---
name: data-visualization
description: Use this skill whenever charts, graphs, or any visual representation of data are being designed. Governs chart-type selection, color usage in multi-series data, axis/label clarity, and the rule that visualization must reveal the data's actual story rather than decorate it. Trigger on requests like "add a chart," "visualize this data," "which chart type should I use," "design a graph" — even if not explicitly named.
---

# Skill 15 — Data Visualization

**Role modeled:** Data Visualization Designer
**Consulted:** whenever data is being charted or graphed
**Depends on:** `05-color-system`, `10-dashboard-design`
**Feeds into:** `10-dashboard-design`, `37-ux-review`

---

## 1. Purpose

A chart's job is to make a pattern in data visible faster than a table or
sentence could. This skill governs choosing the right chart type for the
actual question being answered, and using color/label/axis choices that
reveal the data rather than decorate around it.

---

## 2. Philosophy

**Chart type is an answer to a specific question, not a style choice.**
"Compare categories" wants a bar chart. "Show change over time" wants a
line chart. "Show part-to-whole" wants a stacked bar or (sparingly) a pie
chart. Picking a chart type because it "looks more interesting" than the
one that actually fits the question is the most common data-viz failure.

**Every non-data pixel is competing with the data.** Gridlines, borders,
background shading, 3D effects, and decorative color all cost attention
that should go to the data itself. Tufte's data-ink ratio — maximize the
proportion of ink devoted to actual data — is the guiding constraint.

**Color in charts is functional, not decorative.** Color should encode
meaning (category, value magnitude, positive/negative) — not be chosen for
visual variety. Two similar-looking data series in different bright colors
with no other differentiation is confusing, not informative.

---

## 3. Mental Models

**Chart-Type-to-Question Map.** Comparison across categories → bar chart.
Trend over time → line chart. Part-to-whole → stacked bar (preferred) or
pie (only for ≤5 slices with clearly different sizes). Distribution →
histogram or box plot. Correlation between two variables → scatter plot.
Geographic pattern → map. Choosing outside this map needs a specific
justification.

**Data-Ink Ratio.** Every gridline, border, and background element that
doesn't represent data is a candidate for removal. A chart with heavy
gridlines, drop shadows, and 3D bevels has a low data-ink ratio — the
data itself is a small fraction of what's visually present.

**Pre-attentive Attributes.** Position and length are processed fastest
and most accurately by human perception, followed by angle/slope, then
area, then color, then volume/3D. This is why bar charts (position/length)
consistently outperform pie charts (angle/area) for precise comparison,
and why 3D charts (volume, heavily distorted) are almost never justified.

---

## 4. Principles

1. **Chart type follows the question being answered**, chosen from the
   Chart-Type-to-Question Map, not by visual preference.
2. **Maximize data-ink ratio** — remove gridlines, borders, and
   decoration that don't carry information.
3. **Color encodes meaning**, using the semantic/state palette from
   `05-color-system`, not an arbitrary "rainbow" palette.
4. **Never use 3D, and use pie charts only for ≤5 clearly-differentiated
   slices.**
5. **Every axis is labeled, every unit is stated** — no chart ships
   without the viewer being able to read exact-enough values.

---

## 5. Rules

- Never choose a chart type for visual novelty over the actual question
  being answered.
- Never use a pie chart for more than 5 slices, or for slices too close
  in size to visually distinguish — switch to a bar chart instead.
- Never use 3D chart effects — they distort perceived magnitude and add
  zero informational value.
- Never omit axis labels or units, even in a "simple" sparkline-adjacent
  context, unless the exact values are genuinely irrelevant to the
  chart's purpose.
- Never use more than ~6–8 distinct colors in a single multi-series
  chart — beyond that, legend-matching becomes harder than the chart is
  worth; consider small multiples instead.
- Never encode a quantitative value using color alone without a
  second cue (position, label, or size) for accessibility.

---

## 6. Decision Trees

### 6.1 "Which chart type fits this data?"
```
What's the core question?
├─ Compare discrete categories → Bar chart (horizontal if labels are
│  long).
├─ Show change over time → Line chart (or area for cumulative/volume
│  emphasis).
├─ Show part-to-whole → Stacked bar (default) or pie (only if ≤5
│  slices, clearly different sizes).
├─ Show distribution → Histogram or box plot.
├─ Show correlation between two variables → Scatter plot.
└─ Show a single key number's status → A large number with a trend
   indicator, not a chart at all (10-dashboard-design §3).
```

### 6.2 "Too many series for one chart — what do I do?"
```
More than ~6–8 distinct series needed?
├─ Yes → Use small multiples (a grid of small, identically-scaled
│        charts, one per series) instead of cramming into one chart.
└─ No → A single chart with a clear legend is fine.
```

---

## 7. Best Practices

- Sort bar charts by value (not alphabetically or by category ID) unless
  a specific category order is meaningful to the viewer.
- Start bar chart axes at zero — truncated axes distort magnitude
  perception and are a common source of misleading charts.
- Label data points directly where practical (rather than requiring
  legend cross-referencing) for charts with only 2–3 series.
- Use consistent color mapping for the same category across every chart
  in a dashboard (e.g., "Product A" is always the same color everywhere).
- Provide a text/table alternative or accessible summary for screen
  reader users — a chart with no underlying accessible data table
  excludes users who can't perceive it visually.

---

## 8. Anti-patterns

- **Chart-type-for-novelty.** A radial/3D/exotic chart type chosen
  because it looks more interesting than the bar chart the data actually
  calls for.
- **Truncated axes.** A bar chart starting at 80% instead of 0%, making a
  3% difference look like a 300% difference.
- **Rainbow palettes.** Ten arbitrary bright colors assigned to ten
  series with no semantic logic, forcing constant legend-checking.
- **Heavy chart chrome.** Thick gridlines, drop shadows, background
  shading, and borders that outweigh the actual data ink.
- **Pie chart overload.** A pie chart with 12 slices, several nearly
  identical in size and color, that a bar chart would communicate in half
  the time.
- **Color-only encoding.** A heatmap or status chart that relies purely
  on color to convey value, illegible to colorblind viewers.

---

## 9. Checklists

- [ ] Chart type matches the actual question (Chart-Type-to-Question Map)
- [ ] No 3D effects; pie charts limited to ≤5 clearly-different slices
- [ ] Axes start at zero (bar charts) and are fully labeled with units
- [ ] Color encodes meaning, uses semantic palette, ≤6–8 series per chart
- [ ] No value encoded by color alone without a second cue
- [ ] Accessible data table/summary available as an alternative

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Chart-type fit | Chosen for novelty | Matches the actual analytical question |
| Data-ink ratio | Heavy chrome, low data density | Minimal non-data ink, data is the focus |
| Color usage | Arbitrary rainbow, color-only encoding | Semantic, consistent, backed by a second cue |
| Accuracy | Truncated/misleading axes | Zero-based, accurately scaled axes |
| Accessibility | No alternative for non-visual access | Accessible table/summary provided |

---

## 11. References

- Edward Tufte, *The Visual Display of Quantitative Information* —
  data-ink ratio and chart integrity.
- Cleveland & McGill's pre-attentive attribute research — position/length
  vs. angle/area/color perceptual accuracy ranking.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/charts/chart-selection.md` — 25 data shapes
  with a default chart type, and more usefully a `When NOT to Use` line
  and a required accessibility fallback for each. The elimination
  criteria are the load-bearing part; a chart failing its own
  `When NOT to Use` is wrong regardless of how it sits in the layout.
  Keyed on data shape, never on product category, which is why it is
  safe to consult here — but still advisory per CLAUDE.md §7 tier 5,
  and it never chooses a chart *style* or palette. That comes from
  `design-dna.md`.

---

**Next in build order:** `16-empty-states`.
