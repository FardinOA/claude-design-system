# Chart Selection — imported reference

> **Status: advisory, not authoritative.** This is imported craft knowledge,
> tier 5 in CLAUDE.md §7's Knowledge Layer Priority. It records what is
> generally known about a *problem*, never what a given product should look
> like. It is consulted during implementation and review — never during
> `63-design-territories`, and it never overrides case-study evidence
> (`patterns/`), `design-dna.md`, or an anti-slop finding. If this file and
> the product's art direction disagree, the art direction wins and the
> disagreement is worth recording.
>
> **Source:** [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
> v2.13.0 (MIT) — see `references/knowledge/ATTRIBUTION.md`.

25 data-shape-keyed entries. The primary key is the **shape of the data** ("Trend Over Time", "Part-to-Whole"), never the product category — which is what makes this safe to consult. The `When NOT to Use` and accessibility columns are the load-bearing parts; the chart-type recommendation is the least interesting column in each row.

**How to use it.** `15-data-visualization` owns the decision. This file supplies the elimination criteria — a chart type that fails its own `When NOT to Use` line is wrong regardless of how it looks in the layout, and an accessibility fallback is required, not optional (CLAUDE.md §3 puts accessibility above aesthetic quality).

## Quick index

| Data shape | Default | Alternatives | A11y risk |
|---|---|---|---|
| Trend Over Time | Line Chart | Area Chart, Smooth Area | risk:low |
| Compare Categories | Bar Chart (Horizontal or Vertical) | Column Chart, Grouped Bar | risk:low |
| Part-to-Whole | Pie Chart or Donut | Stacked Bar, Waffle Chart | risk:high |
| Correlation / Distribution | Scatter Plot or Bubble Chart | Heat Map, Matrix | risk:conditional |
| Heatmap / Intensity | Heat Map or Choropleth | Grid Heat Map, Bubble Heat | risk:conditional |
| Geographic Data | Choropleth Map or Bubble Map | Geographic Heat Map | risk:conditional |
| Funnel / Flow | Funnel Chart or Sankey | Waterfall (for flows) | risk:conditional |
| Performance vs Target | Gauge Chart or Bullet Chart | Dial, Thermometer | risk:low |
| Time-Series Forecast | Line with Confidence Band | Ribbon Chart | risk:conditional |
| Anomaly Detection | Line Chart with Highlights | Scatter with Alert | risk:conditional |
| Hierarchical / Nested Data | Treemap | Sunburst, Nested Donut, Icicle | risk:high |
| Flow / Process Data | Sankey Diagram | Alluvial, Chord Diagram | risk:conditional |
| Cumulative Changes | Waterfall Chart | Stacked Bar, Cascade | risk:low |
| Multi-Variable Comparison | Radar / Spider Chart | Parallel Coordinates, Grouped Bar | risk:conditional |
| Stock / Trading OHLC | Candlestick Chart | OHLC Bar, Heikin-Ashi | risk:conditional |
| Relationship / Connection Data | Network Graph | Hierarchical Tree, Adjacency Matrix | risk:high |
| Distribution / Statistical | Box Plot | Violin Plot, Beeswarm | risk:low |
| Performance vs Target (Compact) | Bullet Chart | Gauge, Progress Bar | risk:low |
| Proportional / Percentage | Waffle Chart | Pictogram, Stacked Bar 100% | risk:low |
| Hierarchical Proportional | Sunburst Chart | Treemap, Icicle, Circle Packing | risk:high |
| Root Cause Analysis | Decomposition Tree | Decision Tree, Flow Chart | risk:low |
| 3D Spatial Data | 3D Scatter / Surface Plot | Volumetric Rendering, Point Cloud | risk:high |
| Real-Time Streaming | Streaming Area Chart | Ticker Tape, Moving Gauge | risk:conditional |
| Sentiment / Emotion | Word Cloud with Sentiment | Sentiment Arc, Radar Chart | risk:high |
| Process Mining | Process Map / Graph | Directed Acyclic Graph (DAG), Petri Net | risk:conditional |

---

## Trend Over Time

**Default:** Line Chart
**Alternatives:** Area Chart, Smooth Area

**Use when** — Data has a time axis; user needs to observe rise/fall trends or rate of change over a continuous period
**Do not use when** — Fewer than 4 data points (use stat card); more than 6 series (visual noise); no time dimension exists

| | |
|---|---|
| Data volume | <1000 pts: SVG; ≥1000 pts: Canvas + downsampling; >10000: aggregate to intervals |
| Color guidance | Primary: #0080FF. Multiple series: distinct colors + distinct line styles. Fill: 20% opacity |
| Accessibility risk | risk:low |
| Accessibility notes | Use solid, dashed, and dotted line styles plus direct series labels; never distinguish series by hue alone. |
| A11y fallback | Visible data table plus concise trend summary. Keyboard: focus reveals hover values; +/- buttons zoom; Reset restores the full range. |
| Library | Chart.js, Recharts, ApexCharts |
| Interactivity | Hover + Zoom |

---

## Compare Categories

**Default:** Bar Chart (Horizontal or Vertical)
**Alternatives:** Column Chart, Grouped Bar

**Use when** — Comparing discrete categories by magnitude; ranking or ordering is the core insight; categories ≤ 15
**Do not use when** — Categories > 15 (use table or search); data has time dimension (use line); showing proportions (use waffle/stacked)

| | |
|---|---|
| Data volume | <20 categories: vertical bar; 20–50: horizontal bar; >50: paginated table |
| Color guidance | Each bar: distinct color. Grouped: same hue family. Always sort descending by value |
| Accessibility risk | risk:low |
| Accessibility notes | Use direct category/value labels and group outlines or patterns; never encode category solely by bar color. Do not rely on color alone. |
| A11y fallback | Visible sortable data table plus concise comparison summary. Keyboard: focus reveals hover values; focusable headers with Enter/Space sort and aria-sort reports direction. |
| Library | Chart.js, Recharts, D3.js |
| Interactivity | Hover + Sort |

---

## Part-to-Whole

**Default:** Pie Chart or Donut
**Alternatives:** Stacked Bar, Waffle Chart

**Use when** — ≤5 categories; one dominant segment vs rest; emphasis on visual proportion over exact values
**Do not use when** — Categories > 5; slice differences < 5% (visually indistinguishable); user needs precise values; accessibility-first context

| | |
|---|---|
| Data volume | Max 6 slices; beyond that switch to stacked bar 100% |
| Color guidance | 5–6 max colors. Contrasting palette. Largest slice at 12 o'clock. Always label slices with % |
| Accessibility risk | risk:high |
| Accessibility notes | Pie charts do not inherently fail WCAG; unlabeled color-only slices are inaccessible. Use direct labels and patterns, with a non-pie fallback. Do not rely on color alone. |
| A11y fallback | Percentage data table and concise part-to-whole summary; offer a stacked bar view. Keyboard: focus reveals slice values; Enter/Space drills in; Back button returns. |
| Library | Chart.js, Recharts, D3.js |
| Interactivity | Hover + Drill |

---

## Correlation / Distribution

**Default:** Scatter Plot or Bubble Chart
**Alternatives:** Heat Map, Matrix

**Use when** — Exploring relationship between two continuous variables; identifying clusters or outliers in a dataset
**Do not use when** — Variables are categorical (use grouped bar); fewer than 20 points (patterns aren't meaningful); mobile-primary context

| | |
|---|---|
| Data volume | <500 pts: SVG; 500–5000: Canvas at 0.6–0.8 opacity; >5000: hexbin or aggregate first |
| Color guidance | Color axis: gradient (blue → red). Bubble size: relative to 3rd variable. Opacity: 0.6–0.8 to show density |
| Accessibility risk | risk:conditional |
| Accessibility notes | Combine marker shapes with direct group labels; color may reinforce but must not be the only distinction. |
| A11y fallback | Visible data table plus correlation summary. Keyboard: focus reveals point values; labeled start/end range inputs replace brush dragging. |
| Library | D3.js, Plotly, Recharts |
| Interactivity | Hover + Brush |

---

## Heatmap / Intensity

**Default:** Heat Map or Choropleth
**Alternatives:** Grid Heat Map, Bubble Heat

**Use when** — Showing intensity/density across a 2D grid; time-based patterns (e.g., activity by hour × day)
**Do not use when** — Fewer than 20 cells (use bar); user needs to read exact values; colorblind users without pattern fallback

| | |
|---|---|
| Data volume | Up to 10,000 cells efficiently; beyond that aggregate; calendar heatmap: 365 cells max per SVG |
| Color guidance | Gradient: Cool (blue) to Hot (red). Divergent scale for ±data. Always include numeric color legend |
| Accessibility risk | risk:conditional |
| Accessibility notes | Print values or symbols in cells and use texture/labels in addition to the color scale. Do not rely on color alone. |
| A11y fallback | Grid data table plus intensity summary. Keyboard: focus reveals cell values; +/- buttons zoom; Reset restores the grid. |
| Library | D3.js, Plotly, ApexCharts |
| Interactivity | Hover + Zoom |

---

## Geographic Data

**Default:** Choropleth Map or Bubble Map
**Alternatives:** Geographic Heat Map

**Use when** — Data has a regional/location dimension; spatial distribution is the core insight for the user
**Do not use when** — Regions have very different sizes making visual comparison misleading (use bar); mobile-primary context

| | |
|---|---|
| Data volume | <1000 regions: SVG; ≥1000: Canvas/WebGL (Deck.gl); global maps: tile-based rendering |
| Color guidance | Single color gradient per region group. Categorized colors for discrete types. Legend with clear scale breaks |
| Accessibility risk | risk:conditional |
| Accessibility notes | Label regions directly and pair fills with boundaries or patterns; location meaning cannot depend on color alone. |
| A11y fallback | Sortable region table plus geographic summary. Keyboard: arrow keys or labeled pan buttons move the map; +/- buttons zoom; Enter drills into a focused region; Back returns. |
| Library | D3.js, Mapbox, Leaflet |
| Interactivity | Pan + Zoom + Drill |

---

## Funnel / Flow

**Default:** Funnel Chart or Sankey
**Alternatives:** Waterfall (for flows)

**Use when** — Sequential multi-stage process; showing conversion or drop-off rates between defined stages
**Do not use when** — Stages aren't sequential; values don't decrease monotonically (use bar); fewer than 3 stages

| | |
|---|---|
| Data volume | 3–8 stages optimal; beyond 8 stages group minor steps into 'Other' |
| Color guidance | Stages: single color gradient (start → end). Show conversion % between each stage. Highlight biggest drop |
| Accessibility risk | risk:conditional |
| Accessibility notes | Keep stage names and values visible and distinguish stages with text and boundaries, not only a gradient. Do not rely on color alone. |
| A11y fallback | Linear stage table/list plus conversion summary. Keyboard: focus reveals stage values; Enter/Space drills in; Back returns. |
| Library | D3.js, Recharts, Custom SVG |
| Interactivity | Hover + Drill |

---

## Performance vs Target

**Default:** Gauge Chart or Bullet Chart
**Alternatives:** Dial, Thermometer

**Use when** — Single KPI measured against a defined target or threshold; dashboard summary context
**Do not use when** — No target or benchmark exists; comparing multiple KPIs at once (use bullet chart grid)

| | |
|---|---|
| Data volume | Single metric per gauge; for 3+ KPIs use bullet chart grid layout |
| Color guidance | Performance: Red → Yellow → Green gradient. Target: marker line. Threshold zones clearly differentiated |
| Accessibility risk | risk:low |
| Accessibility notes | Place the number and target text beside the gauge and label threshold zones; red/yellow/green alone is insufficient. |
| A11y fallback | Visible KPI/target text and a one-row data table plus status summary. Keyboard: focus reveals the same detail as hover. |
| Library | D3.js, ApexCharts, Custom SVG |
| Interactivity | Hover |

---

## Time-Series Forecast

**Default:** Line with Confidence Band
**Alternatives:** Ribbon Chart

**Use when** — Historical data + model predictions; communicating uncertainty range to non-technical stakeholders
**Do not use when** — No historical baseline; prediction confidence is too low to be useful; audience is not data-literate

| | |
|---|---|
| Data volume | Keep historical window to 30–90 days for readability; forecast horizon ≤ 30% of visible x-axis range |
| Color guidance | Actual: solid line #0080FF. Forecast: dashed #FF9500. Confidence band: 15% opacity fill same hue |
| Accessibility risk | risk:conditional |
| Accessibility notes | Use solid actual and dashed forecast lines, direct labels, and a named confidence range; hue alone is insufficient. |
| A11y fallback | Visible forecast table plus uncertainty summary. Keyboard: focus reveals hover values; buttons toggle actual/forecast; +/- buttons zoom; Reset restores range. |
| Library | Chart.js, ApexCharts, Plotly |
| Interactivity | Hover + Toggle |

---

## Anomaly Detection

**Default:** Line Chart with Highlights
**Alternatives:** Scatter with Alert

**Use when** — Monitoring a time-series for outliers; alerting users to unexpected spikes or dips in operational data
**Do not use when** — Anomalies are predefined categories (use bar with highlight); real-time context without a pause control

| | |
|---|---|
| Data volume | Stream at ≤60fps with Canvas; batch: up to 10,000 pts; mark anomalies as a separate data layer |
| Color guidance | Normal: #0080FF solid line. Anomaly marker: #FF0000 circle + filled. Alert band: #FFF3CD background zone |
| Accessibility risk | risk:conditional |
| Accessibility notes | Mark anomalies with a distinct shape and text annotation as well as color. Do not rely on color alone. |
| A11y fallback | Anomaly event list/table plus narrative alert summary. Keyboard: focus reveals point details; alerts are available in the persistent list without hover. |
| Library | D3.js, Plotly, ApexCharts |
| Interactivity | Hover + Alert |

---

## Hierarchical / Nested Data

**Default:** Treemap
**Alternatives:** Sunburst, Nested Donut, Icicle

**Use when** — Showing size relationships within a hierarchy; overview of proportional structure (e.g., budget breakdown)
**Do not use when** — Hierarchy depth > 3 levels (too complex to read); user needs to compare sibling values precisely

| | |
|---|---|
| Data volume | <200 nodes: SVG; 200–1000: Canvas; >1000: paginate or pre-filter before rendering |
| Color guidance | Parent nodes: distinct hues. Children: lighter shades of same hue. White separator borders: 2–3px |
| Accessibility risk | risk:high |
| Accessibility notes | Label hierarchy nodes and use borders/patterns as well as hue; make the tree table the primary accessible view. Do not rely on color alone. |
| A11y fallback | Collapsible tree table plus hierarchy summary; treemap remains supplementary. Keyboard: focus reveals hover values; Enter/Space drills or expands; Back collapses/returns. |
| Library | D3.js, Recharts, ApexCharts |
| Interactivity | Hover + Drilldown |

---

## Flow / Process Data

**Default:** Sankey Diagram
**Alternatives:** Alluvial, Chord Diagram

**Use when** — Showing how quantities flow between nodes; multi-source multi-target distribution
**Do not use when** — Flow directions form loops (use network graph); fewer than 3 source-target pairs; mobile-primary context

| | |
|---|---|
| Data volume | <50 flows: SVG; ≥50: Canvas; >200 flows: aggregate minor flows into 'Other' node |
| Color guidance | Gradient from source to target color. Flow opacity: 0.4–0.6. Node labels always visible |
| Accessibility risk | risk:conditional |
| Accessibility notes | Label source, target, and value; use line style or node symbols in addition to gradient color. Do not rely on color alone. |
| A11y fallback | Source-to-target flow table plus flow summary. Keyboard: focus reveals hover values; Enter/Space drills into a node; Back returns. |
| Library | D3.js (d3-sankey), Plotly |
| Interactivity | Hover + Drilldown |

---

## Cumulative Changes

**Default:** Waterfall Chart
**Alternatives:** Stacked Bar, Cascade

**Use when** — Showing how individual positive/negative components add up to a final total (e.g., P&L, budget variance)
**Do not use when** — Changes are not additive; more than 12 bars (readability breaks); audience expects a simple total

| | |
|---|---|
| Data volume | 4–12 bars optimal; beyond 12 aggregate minor items into a single 'Other' bar |
| Color guidance | Increases: #4CAF50. Decreases: #F44336. Start total: #2196F3. End total: #0D47A1. Running total line: dashed |
| Accessibility risk | risk:low |
| Accessibility notes | Pair increase/decrease bars with signed values and directional icons, not red/green alone. Do not rely on color alone. |
| A11y fallback | Running-total table plus variance summary. Keyboard: focus reveals the same value as hover. |
| Library | ApexCharts, Highcharts, Plotly |
| Interactivity | Hover |

---

## Multi-Variable Comparison

**Default:** Radar / Spider Chart
**Alternatives:** Parallel Coordinates, Grouped Bar

**Use when** — Comparing multiple entities across the same fixed set of attributes (e.g., product feature comparison)
**Do not use when** — Axes > 8 (unreadable); values need precise comparison (use grouped bar); audience unfamiliar with radar charts

| | |
|---|---|
| Data volume | 2–3 datasets maximum per chart; 5–8 axes; beyond 8 axes switch to parallel coordinates |
| Color guidance | Single dataset: #0080FF at 20% fill. Multiple: distinct hues with 30% fill. Border: full opacity |
| Accessibility risk | risk:conditional |
| Accessibility notes | Use line styles, point shapes, and direct series labels in addition to color. Do not rely on color alone. |
| A11y fallback | Raw data table and grouped-bar alternative plus comparison summary. Keyboard: focus reveals values; buttons toggle series. |
| Library | Chart.js, Recharts, ApexCharts |
| Interactivity | Hover + Toggle |

---

## Stock / Trading OHLC

**Default:** Candlestick Chart
**Alternatives:** OHLC Bar, Heikin-Ashi

**Use when** — Financial time-series with Open/High/Low/Close data; trading or investment product context only
**Do not use when** — Non-financial audience; no OHLC data available (use line chart); accessibility-first context

| | |
|---|---|
| Data volume | Real-time: Canvas required. Historical: paginate by time range. Max 500 candles visible at once |
| Color guidance | Bullish: #26A69A. Bearish: #EF5350. Volume bars: 40% opacity below. Body fill vs hollow for OHLC style |
| Accessibility risk | risk:conditional |
| Accessibility notes | Use filled versus hollow candles and OHLC text values; bullish/bearish meaning cannot depend on color. Do not rely on color alone. |
| A11y fallback | Sortable OHLC table plus daily-change summary. Keyboard: focus reveals candle values; +/- buttons zoom; Reset restores range; live updates do not steal focus. |
| Library | Lightweight Charts (TradingView), ApexCharts |
| Interactivity | Real-time + Hover + Zoom |

---

## Relationship / Connection Data

**Default:** Network Graph
**Alternatives:** Hierarchical Tree, Adjacency Matrix

**Use when** — Mapping connections between entities; network topology or social graph exploration context
**Do not use when** — Node count > 500 without clustering pre-applied; user needs precise connection counts; mobile context

| | |
|---|---|
| Data volume | ≤100 nodes: SVG; 101–500: Canvas; >500: must apply clustering/LOD before rendering |
| Color guidance | Node types: categorical colors. Edges: #90A4AE at 60% opacity. Highlight path: #F59E0B |
| Accessibility risk | risk:high |
| Accessibility notes | Use labeled node types, shapes, and edge styles in addition to color; the adjacency view is the accessible source of truth. Do not rely on color alone. |
| A11y fallback | Adjacency list/table and relationship summary; tree view when applicable. Keyboard: focus reveals node details; Enter drills; Move up/down/left/right buttons replace drag. |
| Library | D3.js (d3-force), Vis.js, Cytoscape.js |
| Interactivity | Drilldown + Hover + Drag |

---

## Distribution / Statistical

**Default:** Box Plot
**Alternatives:** Violin Plot, Beeswarm

**Use when** — Showing spread, median, and outliers of a dataset; comparing distributions across multiple groups
**Do not use when** — Fewer than 20 data points per group (distribution is not meaningful); audience unfamiliar with statistical charts

| | |
|---|---|
| Data volume | Any sample size; aggregated representation so rendering is ⚡ Excellent at any volume |
| Color guidance | Box fill: #BBDEFB. Border: #1976D2. Median line: #D32F2F bold. Outlier dots: #F44336 |
| Accessibility risk | risk:low |
| Accessibility notes | Label median, quartiles, whiskers, and outliers directly; do not use color alone for statistical roles. |
| A11y fallback | Statistics table plus distribution summary. Keyboard: focus reveals the same statistics as hover. |
| Library | Plotly, D3.js, Chart.js (plugin) |
| Interactivity | Hover |

---

## Performance vs Target (Compact)

**Default:** Bullet Chart
**Alternatives:** Gauge, Progress Bar

**Use when** — Dashboard with multiple KPIs side by side; space-constrained contexts where a gauge is too large
**Do not use when** — Single KPI with emphasis (use gauge); data has no defined target range; fewer than 3 KPIs

| | |
|---|---|
| Data volume | Ideal for 3–10 bullet charts in a grid; scales to any count efficiently |
| Color guidance | Qualitative ranges: #FFCDD2 / #FFF9C4 / #C8E6C9 (bad/ok/good). Performance bar: #1976D2. Target: black 3px marker |
| Accessibility risk | risk:low |
| Accessibility notes | Label every qualitative range and target with text; color is supplementary. |
| A11y fallback | Visible KPI/target table plus status summary. Keyboard: focus reveals the same detail as hover. |
| Library | D3.js, Plotly, Custom SVG |
| Interactivity | Hover |

---

## Proportional / Percentage

**Default:** Waffle Chart
**Alternatives:** Pictogram, Stacked Bar 100%

**Use when** — Showing what fraction of a whole is filled; percentage progress in a visually engaging and accessible format
**Do not use when** — More than 5 categories (use stacked bar); exact values matter over visual proportion; very tight space

| | |
|---|---|
| Data volume | 10×10 grid standard (100 cells); for > 5 categories switch to stacked 100% bar |
| Color guidance | 3–5 categories max. 2–3px gap between cells. Each category a distinct accessible color pair |
| Accessibility risk | risk:low |
| Accessibility notes | Label each category and percentage and add patterns or symbols; filled-cell color alone is insufficient. |
| A11y fallback | Percentage table/list plus part-to-whole summary. Keyboard: focus reveals each cell value. |
| Library | D3.js, React-Waffle, Custom CSS Grid |
| Interactivity | Hover |

---

## Hierarchical Proportional

**Default:** Sunburst Chart
**Alternatives:** Treemap, Icicle, Circle Packing

**Use when** — Exploring nested proportions where both hierarchy and relative size matter (e.g., org spend breakdown)
**Do not use when** — More than 3 hierarchy levels (outer rings become unreadable); precision matters over overview; mobile

| | |
|---|---|
| Data volume | <100 nodes: SVG; 100–500: Canvas; >500: filter to top N before rendering |
| Color guidance | Center to outer: darker to lighter hue. Each level 15–20% lighter. Contrasting border between sectors |
| Accessibility risk | risk:high |
| Accessibility notes | Label hierarchy levels and segments and use boundaries/patterns as well as hue; the indented list is primary. Do not rely on color alone. |
| A11y fallback | Collapsible indented list/table plus hierarchy summary and breadcrumbs. Keyboard: Enter/Space drills or expands; Back button returns; focus reveals hover detail. |
| Library | D3.js (d3-hierarchy), Recharts, ApexCharts |
| Interactivity | Drilldown + Hover |

---

## Root Cause Analysis

**Default:** Decomposition Tree
**Alternatives:** Decision Tree, Flow Chart

**Use when** — Decomposing a metric into contributing factors; AI-assisted analysis or BI drill-down scenarios
**Do not use when** — No clear parent-child causal relationship; audience expects a summary rather than exploration

| | |
|---|---|
| Data volume | Up to 5 levels deep; limit visible nodes to 20 per level for readability; lazy-load deeper levels |
| Color guidance | Positive impact nodes: #2563EB. Negative impact nodes: #EF4444. Neutral connectors: #94A3B8 |
| Accessibility risk | risk:low |
| Accessibility notes | Name each node and contribution and use shapes/connector styles in addition to color. Do not rely on color alone. |
| A11y fallback | Expandable tree table plus root-cause summary. Keyboard: Enter/Space drills and expands; Back collapses; dedicated expand/collapse buttons expose the same operations. |
| Library | Power BI (native), React-Flow, Custom D3.js |
| Interactivity | Drill + Expand |

---

## 3D Spatial Data

**Default:** 3D Scatter / Surface Plot
**Alternatives:** Volumetric Rendering, Point Cloud

**Use when** — Scientific/engineering context where Z-axis carries essential info not expressible in 2D
**Do not use when** — 2D projection conveys the same insight; mobile context; accessibility-required environments; standard business dashboards

| | |
|---|---|
| Data volume | WebGL required. Deck.gl: up to 1M points. Three.js: LOD required beyond 50,000 pts |
| Color guidance | Depth cues: lighting and shading. Z-axis: color gradient (cool → warm). Transparent overlapping: opacity 0.4 |
| Accessibility risk | risk:high |
| Accessibility notes | Use labels, shapes, and depth-independent cues; color and 3D position cannot be the only carriers of meaning. |
| A11y fallback | Mandatory 2D projection, data table, and spatial summary. Keyboard: rotate/pan buttons and +/- zoom controls replace pointer/VR manipulation; Reset returns the camera. |
| Library | Three.js, Deck.gl, Plotly 3D |
| Interactivity | Rotate + Zoom + VR |

---

## Real-Time Streaming

**Default:** Streaming Area Chart
**Alternatives:** Ticker Tape, Moving Gauge

**Use when** — Live monitoring dashboards; IoT/ops data updating at ≥1 Hz; user needs current value at a glance
**Do not use when** — Update frequency < 1/min (use periodic-refresh line chart); flashing content without reduced-motion support

| | |
|---|---|
| Data volume | Canvas/WebGL required. Buffer last 60–300s of data. Downsample older data on scroll |
| Color guidance | Current pulse: #00FF00 (dark theme) or #0080FF (light theme). History: fading opacity. Grid: dark background |
| Accessibility risk | risk:conditional |
| Accessibility notes | Show the current value and status text and use line styles or markers in addition to color. Do not rely on color alone. |
| A11y fallback | Streaming data table plus current-value/trend summary. Keyboard: Pause/Resume button controls updates; focus reveals values; +/- buttons zoom; Reset restores range. |
| Library | Smoothed D3.js, CanvasJS |
| Interactivity | Real-time + Pause + Zoom |

---

## Sentiment / Emotion

**Default:** Word Cloud with Sentiment
**Alternatives:** Sentiment Arc, Radar Chart

**Use when** — NLP output visualization; exploratory analysis of text corpus sentiment; frequency-weighted keyword overview
**Do not use when** — Precise values matter (word size is inherently imprecise); screen-reader context; corpus < 50 items

| | |
|---|---|
| Data volume | 50–5000 terms optimal. Beyond 5000: apply top-N filtering before render. Avoid on mobile |
| Color guidance | Positive: #22C55E. Negative: #EF4444. Neutral: #94A3B8. Word size maps to frequency |
| Accessibility risk | risk:high |
| Accessibility notes | Expose every term, count, and sentiment as text; size and color are supplementary only. |
| A11y fallback | Sortable term table/list plus sentiment summary; word cloud is supplementary. Keyboard: focus reveals word details; labeled controls filter with Space/Enter. |
| Library | D3-cloud, Highcharts, Nivo |
| Interactivity | Hover + Filter |

---

## Process Mining

**Default:** Process Map / Graph
**Alternatives:** Directed Acyclic Graph (DAG), Petri Net

**Use when** — Analyzing event logs to visualize actual process flows; identifying bottlenecks and deviations in ops/product funnels
**Do not use when** — No event log data available; audience expects a static flowchart (use diagram tool); node count > 100 without pre-filtering

| | |
|---|---|
| Data volume | <30 nodes: SVG; 30–100: Canvas; >100: apply variant filtering (top 80% of cases) before rendering |
| Color guidance | Happy path: #10B981 thick line. Deviations: #F59E0B thin line. Bottleneck nodes: #EF4444 fill |
| Accessibility risk | risk:conditional |
| Accessibility notes | Label nodes and paths and use shapes/line styles in addition to color; bottlenecks require text annotations. Do not rely on color alone. |
| A11y fallback | Path summary table plus bottleneck narrative. Keyboard: Move buttons replace drag; focus reveals node details; Enter activates a node; Back returns. |
| Library | React-Flow, Cytoscape.js, Recharts |
| Interactivity | Drag + Node-Click |

---
