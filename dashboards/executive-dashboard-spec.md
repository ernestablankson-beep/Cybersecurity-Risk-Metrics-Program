# Executive Dashboard &mdash; Specification

The **monthly executive cyber dashboard**: what it shows, why, and how it's laid out. Read alongside the Power BI build pack ([`powerbi-build-pack/`](powerbi-build-pack/)), which implements this spec.

**Audience.** CISO, CIO/CTO, Chief Risk Officer, Internal Audit lead, Privacy Officer. Used in the monthly cyber risk forum and as the canonical reference for the quarterly board pack.

**Form.** A single landscape page (`16:9`), ~1920×1080 logical layout. Designed to print legibly and to project on a conference-room screen.

**Refresh.** Daily where the underlying source supports it; weekly minimum. The dashboard timestamps "last refreshed" prominently.

---

## Page layout

```
┌──────────────────────────────────────────────────────────────────────────────────┐
│ HEADER  Org name · Period · Last refreshed · Risk appetite reminder              │
├────────────────────────────────────────┬─────────────────────────────────────────┤
│  COMPOSITE RISK SCORE              [A] │  RISK APPETITE STATUS              [B]  │
│  Big gauge 0–100, color-banded         │  Six-row table:                         │
│  + 12-month trendline                  │  Category · Appetite · Posture · Status │
├────────────────────────────────────────┼─────────────────────────────────────────┤
│  TOP 10 KRIs                       [C] │  HEATMAP — TOP CYBER RISKS         [D]  │
│  Table: ID, name, value, trend,        │  5×5 grid with placed risks             │
│  band, owner                           │                                         │
├────────────────────────────────────────┼─────────────────────────────────────────┤
│  CONTROL EFFECTIVENESS BY DOMAIN   [E] │  TREATMENT PLAN STATUS             [F]  │
│  Horizontal bar by domain              │  Donut: green / amber / red plans       │
├────────────────────────────────────────┴─────────────────────────────────────────┤
│  ACTIVE TREATMENT PLANS                                                       [G]│
│  Table: risk, owner, target close, status, last update                          │
├──────────────────────────────────────────────────────────────────────────────────┤
│  FOOTER  Methodology link · Data quality flag · Data sources · Confidentiality   │
└──────────────────────────────────────────────────────────────────────────────────┘
```

---

## Visual specifications

### [A] Composite cyber risk score

- **Type:** Large gauge (KPI card with target band).
- **Source measure:** `[Composite Risk Score]` (DAX in `powerbi-build-pack/dax-measures.md`).
- **Bands:**
  - Green: 0&ndash;25
  - Amber: 25&ndash;50
  - Red: 50&ndash;75
  - Critical: 75&ndash;100
- **Direction of merit:** Lower-is-better.
- **Secondary visual:** A small 12-month sparkline beneath the gauge showing month-end composite score history.
- **Tooltips:** Composition (which KRIs contributed most to current score; QoQ change).
- **Drill-through:** Click → KRI detail page filtered to contributing metrics.

### [B] Risk appetite status

- **Type:** Six-row table (one per appetite category).
- **Columns:** Category · Stated Appetite · Current Posture · Status indicator · Sparkline (3 months).
- **Status indicator:** Coloured chip &mdash; Inside Appetite (green), At Tolerance (amber), Outside Appetite (red).
- **Categories:** Confidentiality, Integrity, Availability, Privacy, Regulatory, Reputational.
- **Source:** Computed from grouped KRIs aligned to each category per the coverage map in `risk-appetite-framework.md` §5.2.

### [C] Top 10 KRIs

- **Type:** Conditional-formatted table.
- **Columns:** Metric ID · Name · Current value · Band (color chip) · QoQ trend arrow · Owner · Days since refresh.
- **Filtering:** Default sort by band severity (Critical first), secondary by QoQ deterioration.
- **Pagination:** Static top 10; full catalog available via drill-through to the catalog page.
- **Tooltip per row:** Recent 6-week sparkline of the metric.

### [D] Heatmap &mdash; top cyber risks

- **Type:** 5×5 grid (likelihood × impact).
- **Axes:** Likelihood (Rare / Unlikely / Possible / Likely / Almost Certain) × Impact (Insignificant / Minor / Moderate / Major / Catastrophic).
- **Cell coloring:** Standard risk heatmap palette (green → yellow → orange → red, moving from low-low to high-high).
- **Placement:** Top 5&ndash;7 enterprise cyber risks, plotted as numbered circles.
- **Movement:** Arrow from prior position when a risk moved in the period.
- **Legend:** Right of grid &mdash; risk number, short name, owner, treatment status (open / in progress / closed).
- **Detail:** Static 5×5 reference also lives at `../heatmaps/risk-heatmap.html`.

### [E] Control effectiveness by domain

- **Type:** Horizontal bar chart.
- **Categories (Y axis):** The 11 catalog domains.
- **Value (X axis):** Domain composite effectiveness (0&ndash;100). Computed as the mean of normalized KPI scores within the domain.
- **Color:** Per band (Green ≥85 · Amber 70&ndash;85 · Red 55&ndash;70 · Critical <55).
- **Reference line:** Vertical line at 85 (target floor).

### [F] Treatment plan status

- **Type:** Donut (or stacked bar fallback).
- **Slices:** On Track · At Risk · Overdue · Closed (last 90 days).
- **Tooltip:** Counts by slice; percent of total active plans.
- **Drill-through:** Click → treatment plans page filtered to slice.

### [G] Active treatment plans

- **Type:** Detail table beneath the visual rows.
- **Columns:** Risk / metric · Owner · Target close · Status · Days to close · Last update.
- **Row formatting:** Overdue rows highlighted in red; at-risk rows in amber.
- **Sort:** Default by overdue first, then ascending days to close.
- **Page size:** 8&ndash;12 rows visible; pagination for the rest.

---

## Interactivity

- **Cross-filtering** is enabled within the page. Clicking a domain bar (E) filters all other visuals to that domain. Clicking a heatmap cell (D) filters to the risk(s) placed there.
- **Drill-through pages** (defined in `powerbi-build-pack/visual-layout.md`):
  - KRI Detail
  - Domain Detail
  - Treatment Plans
  - Catalog (full table of all metrics)
  - Data Quality
- **Slicers** at the top of the page: Business Unit · Geography · Time period.

---

## Data quality and trust signals

- **Last refreshed** timestamp visible in the header.
- **Data quality score** (0&ndash;100) in the footer, computed from completeness × freshness × validation pass rate across feeding sources.
- **Stale data warning** if any source has not refreshed within its expected window: a banner appears in the header until resolved.
- **Excluded data note**: if any material data is excluded (e.g., a subsidiary not yet onboarded), a footnote lists exclusions.

---

## Accessibility

- Color is **never the only carrier of meaning**. Band status is shown by color **plus** label or icon ("Amber ⚠", "Red 🔴", etc., or text labels).
- Color palette is colorblind-safe (avoid red/green-only encoding; supplement with shape).
- Text contrast meets WCAG AA at minimum.
- Tooltips repeat key information verbally for screen-reader compatibility.
- Print-friendly fallback in grayscale, with band carried by hatch / pattern.

---

## Performance

- Page should render in <3 seconds on first load, <1 second on filter change.
- Underlying queries cached for the refresh window.
- Aggregate measures used in cards; detail measures used only in drill-through pages.

---

## Cadence and publication

- **Refresh:** Daily 06:00 UTC.
- **Distribution:** Power BI workspace with role-based access; senior leadership has direct view; broader audience receives a weekly PDF snapshot.
- **Monthly cycle:**
  - Day 1: Refresh validated by metrics program owner.
  - Day 3: Pre-read distributed to monthly cyber risk forum.
  - Day 5&ndash;10: Forum convenes; treatment plan changes captured.
  - Day 12: Updated dashboard distributed.

---

## Acceptance criteria

The dashboard is considered "production" when:

- All visuals load with real data and no error states.
- All measures match the DAX library exactly.
- Stakeholders sign off on layout, defaults, and drill-through behavior.
- Color and label accessibility checked.
- A 90-day historical backfill is present.
- The data quality score is ≥85 sustained for two consecutive refreshes.
- A dry-run with the CISO has been completed and feedback incorporated.

---

*The executive dashboard is the operational instrument. The board pack reads from it; the monthly forum runs from it. It is therefore the artifact most worth investing time in.*
