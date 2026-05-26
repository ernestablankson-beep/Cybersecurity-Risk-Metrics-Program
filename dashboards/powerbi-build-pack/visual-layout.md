# Visual Layout

Page-by-page, visual-by-visual specification of the Power BI report. Use alongside [`data-model.md`](data-model.md), [`dax-measures.md`](dax-measures.md), and the HTML mockup ([`executive-dashboard-mockup.html`](executive-dashboard-mockup.html)).

**Coordinate system.** Power BI Desktop uses logical pixels at the default 16:9 canvas (1280×720 default; this spec uses **1920×1080** for clarity, scale accordingly).

---

## Pages

| # | Page name | Purpose | Hidden? |
|---|---|---|---|
| 1 | Executive Dashboard | Monthly cyber risk forum landing page | No |
| 2 | Board Snapshot | Quarterly board pack page | No |
| 3 | KRI Detail | Drill-through target from any KRI | Yes (drill-through) |
| 4 | Domain Detail | Drill-through target from a domain bar | Yes (drill-through) |
| 5 | Treatment Plans | Full list of active treatment plans | No |
| 6 | Catalog | The full metric catalog | No |
| 7 | Data Quality | Pipeline health and source-by-source status | No |

---

## Page 1 &mdash; Executive Dashboard

### Page properties

- Canvas: 1920×1080.
- Background: `#F8FAFC`.
- Page filters: `DimDate[Date] = [_Period End]` (implicit via dashboards always showing latest).
- Page-level slicers (top bar): Business Unit · Geography · Period.

### Layout grid

```
+0   +480  +960  +1440  +1920
|     |     |      |      |
0    HEADER (full width, height 80)
80   ────────────────────────────────────────────
80   [A] Composite      [B] Appetite Status
     score gauge        6-row table
     (960×280)          (960×280)
360  ────────────────────────────────────────────
360  [C] Top 10 KRIs    [D] Heatmap
     table              5×5 grid
     (960×360)          (960×360)
720  ────────────────────────────────────────────
720  [E] Domain         [F] Treatment plans
     effectiveness      donut
     bar (960×220)      (960×220)
940  ────────────────────────────────────────────
940  [G] Active treatment plans table (1920×120)
1060 FOOTER (full width, height 20)
```

### Visuals

#### Header

- **Type:** Multi-row text box.
- **Content (DAX-bound text):**
  - Row 1 (title, 20pt): `"Cyber Risk &mdash; Executive Dashboard"`
  - Row 2 (12pt): `"Period: " & FORMAT( [_Period End], "MMM yyyy" ) & "  •  Last refreshed: " & FORMAT( NOW(), "yyyy-MM-dd HH:mm UTC" )`
  - Row 3 (10pt, muted): `"Cyber risk appetite: see ../../docs/risk-appetite-framework.md"`

#### [A] Composite risk score gauge

- **Visual type:** Gauge (built-in).
- **Value field:** `[Composite Risk Score]`.
- **Min:** 0. **Max:** 100. **Target:** 25.
- **Color stops:** 0 → green; 25 → amber; 50 → red; 75 → critical.
- **Title:** "Composite Cyber Risk Score".
- **Subtitle / callout:** `[Composite Risk QoQ Δ]` formatted as `"+N pts QoQ"` or `"-N pts QoQ"`.

#### [B] Appetite status table

- **Visual type:** Table (matrix optional).
- **Rows:** `DimAppetiteCategory[name]` (display order ascending).
- **Columns:** `DimAppetiteCategory[name]`, "Appetite Level" (text column on dim), `[Appetite Posture]`, sparkline of `[Composite Risk Score]` filtered to category.
- **Conditional formatting:** "Status" column → background color from `[Appetite Posture Color]`.

#### [C] Top 10 KRIs table

- **Visual type:** Table.
- **Filter:** `DimMetric[type_kpi_kri] = "KRI"` AND `DimMetric[tier_executive] = TRUE()` AND `[Resolved Band] IN { "Amber", "Red", "Critical" }`.
- **Sort:** `[Resolved Band Numeric]` desc, then `[Metric QoQ Δ]` desc.
- **Top N filter:** 10.
- **Columns:** `DimMetric[metric_id]`, `DimMetric[name]`, `[Metric Value]`, `[Metric Trend Arrow]`, `[Resolved Band]` (color chip via `[Resolved Band Color]`), `DimOwner[owner_name]`.
- **Drill-through:** target = "KRI Detail"; passed filters = `DimMetric[metric_key]`.

#### [D] Heatmap

- **Visual type:** Matrix.
- **Rows:** `_L[Likelihood]` (disconnected 1&ndash;5 lookup, displayed as Rare / Unlikely / Possible / Likely / Almost Certain).
- **Columns:** `_I[Impact]` (disconnected 1&ndash;5 lookup, displayed as Insignificant / Minor / Moderate / Major / Catastrophic).
- **Values:** `[Heatmap Cell Risk Count]`.
- **Cell background:** Conditional, by cell value of `(L × I)`: 1&ndash;4 green, 5&ndash;9 yellow, 10&ndash;14 orange, 15&ndash;20 red, 21&ndash;25 dark red.
- **Companion legend (text box to the right):**
  - List of risks from `FactRiskRegister` (limited to top 7 by `inherent_score`), formatted as: `risk_number & ". " & risk_name & " (" & treatment_status & ")"`.
  - Sort by `risk_number`.

#### [E] Domain effectiveness bar

- **Visual type:** Bar chart (horizontal).
- **Axis:** `DimDomain[domain_name]` (display order).
- **Value:** `[Domain Effectiveness Index]`.
- **Color:** `[Resolved Band Color]` of the domain (compute band from domain effectiveness).
- **Reference line:** Constant at 85 ("target floor").
- **Title:** "Control Effectiveness Index by Domain (0-100)".

#### [F] Treatment plan status donut

- **Visual type:** Donut chart.
- **Legend:** `FactTreatmentPlan[status]`.
- **Values:** `COUNTROWS(FactTreatmentPlan)`.
- **Colors:** On Track → green, At Risk → amber, Overdue → red, Closed → grey.
- **Center label:** `[Treatment Plans Open]`.

#### [G] Active treatment plans table

- **Visual type:** Table.
- **Filter:** `FactTreatmentPlan[status] IN { "On Track", "At Risk", "Overdue" }`.
- **Columns:** `FactRiskRegister[risk_name]`, `FactTreatmentPlan[summary]`, `DimOwner[owner_name]`, `FactTreatmentPlan[target_close_date]`, `[Days to Target Close]`, `FactTreatmentPlan[status]`, `FactTreatmentPlan[last_update]`.
- **Sort:** Status (Overdue first), then `[Days to Target Close]` ascending.
- **Conditional formatting:** Status background by color (overdue red, at risk amber, on track green).
- **Page size:** 12 rows visible; pagination for the rest.

#### Footer

- **Type:** Text box (full width, 20pt height).
- **Content:** `"Methodology · Data quality: " & FORMAT( [Data Quality Score], "0" ) & "/100 · Confidential — Internal Distribution Only"`.

---

## Page 2 &mdash; Board Snapshot

### Page properties

- Canvas: 1920×1080.
- Background: `#FFFFFF` (cleaner, board-pack appropriate).

### Layout

```
0    HEADER (full width, height 60)
60   ────────────────────────────────────────────
60   [A] "This quarter in one line" (full width, height 80)
140  ────────────────────────────────────────────
140  [B] Appetite (6 rows)   [C] Heatmap (top risks)
     (960×320)               (960×320)
460  ────────────────────────────────────────────
460  [D] Board-tier metrics table (full width, height 280)
740  ────────────────────────────────────────────
740  [E] What moved, why, what we're doing (3 cards, full width, height 200)
940  ────────────────────────────────────────────
940  [F] Asks of the Board (full width, height 100)
1040 FOOTER
```

### Visuals

- **[A]** Single-line statement card. Authored content; not DAX-bound. Manually updated each quarter as part of board-pack production.
- **[B]** Six-row table identical to executive's [B], without sparkline column.
- **[C]** Heatmap matrix as executive's [D], but filtered to the 5&ndash;7 board-curated risks.
- **[D]** Table of board-tier metrics: `DimMetric[name]`, `[Metric Value]` (this Q), prior-quarter value, `[Metric QoQ Δ]`, `[Resolved Band]`, 4-quarter sparkline (`Metric Value` over last 4 `DimDate[Quarter Label]` values), `DimOwner[owner_name]`.
- **[E]** Three text cards (separate visuals): "What improved" · "What deteriorated" · "What to watch". Manually authored.
- **[F]** Text card: "Asks of the Board". Manually authored.
- **Footer:** identical to executive page, but with `"Confidentiality: Board Pack — Restricted"` substituted.

---

## Page 3 &mdash; KRI Detail (drill-through)

### Page properties

- Drill-through filter: `DimMetric[metric_key]`.
- Hidden from page navigation; reached only via drill-through.

### Visuals

| Visual | Type | Fields |
|---|---|---|
| Title | Text | `"KRI Detail — " & SELECTEDVALUE( DimMetric[metric_id] ) & " · " & SELECTEDVALUE( DimMetric[name] )` |
| Definition | Text | `SELECTEDVALUE( DimMetric[formula] )` |
| Current value card | Card | `[Metric Value]` formatted with `DimMetric[unit]` |
| Band card | Card | `[Resolved Band]` colored by `[Resolved Band Color]` |
| Trend chart | Line chart | X: `DimDate[Date]`, Y: `[Metric Value]`, period = last 24 months |
| Threshold band overlay | Reference lines | Green / Amber / Red / Critical bounds from `DimMetric[threshold_*]` |
| By BU table | Table | `DimBusinessUnit[bu_name]`, `[Metric Value]`, `[Metric QoQ Δ]`, `[Resolved Band]` |
| By Geo table | Table | `DimGeography[country]`, `[Metric Value]`, `[Metric QoQ Δ]`, `[Resolved Band]` |
| Related treatment plans | Table | `FactTreatmentPlan` joined via inactive relationship (use `USERELATIONSHIP`) |
| Methodology link | Text | "Owner: " & `DimOwner[owner_name]` & " · NIST CSF 2.0: " & `DimMetric[nist_csf_subcategory]` |

---

## Page 4 &mdash; Domain Detail (drill-through)

### Page properties

- Drill-through filter: `DimDomain[domain_key]`.

### Visuals

| Visual | Type | Fields |
|---|---|---|
| Title | Text | `"Domain Detail — " & SELECTEDVALUE( DimDomain[domain_name] )` |
| Domain effectiveness card | Card | `[Domain Effectiveness Index]` |
| Metric table for domain | Table | All `DimMetric` in domain: id, name, value, band, owner |
| Domain trend | Line chart | X: `DimDate[Date]`, Y: `[Domain Effectiveness Index]`, 12 months |
| Treatment plans (domain) | Table | Treatment plans tied to metrics in this domain |
| NIST CSF coverage | Matrix | Rows: subcategories in scope; columns: implementation status |

---

## Page 5 &mdash; Treatment Plans

### Visuals

| Visual | Type | Fields |
|---|---|---|
| Title | Text | "Active Treatment Plans" |
| Status distribution | Donut | Same as executive [F] |
| Aging buckets | Stacked bar | Buckets: 0-30 / 31-60 / 61-90 / >90 days to target close |
| Plans table | Table | `FactTreatmentPlan` full row, including `summary` |
| By owner heat | Heat tile | Rows: `DimOwner[owner_name]`, color: count of overdue |

---

## Page 6 &mdash; Catalog

### Visuals

| Visual | Type | Fields |
|---|---|---|
| Title | Text | "Metric Catalog" |
| Filters | Slicers | `DimDomain[domain_name]`, `DimMetric[type_kpi_kri]`, `DimMetric[tier_*]` |
| Full catalog table | Table | All `DimMetric` rows with definition, formula, thresholds, owner, NIST subcategory |
| Export | Button | Export to CSV |

---

## Page 7 &mdash; Data Quality

### Visuals

| Visual | Type | Fields |
|---|---|---|
| Title | Text | "Data Quality & Pipeline Health" |
| Overall DQ score | Card | `[Data Quality Score]` |
| Stale data flag | Card | `[Stale Data Flag]` formatted as "OK" or "STALE" |
| By source table | Table | `FactMetricReading[source_system]`, max `loaded_at`, count rows, mean DQ score |
| Refresh history | Line chart | X: date, Y: refresh latency in hours, by source |
| Exclusions list | Text | Documented exclusions from the catalog (assets, accounts, environments deliberately not in scope) |

---

## Cross-page elements

- **Page navigation bar** (left rail or top tabs): Executive · Board · Treatment Plans · Catalog · Data Quality. KRI Detail and Domain Detail are hidden (drill-through only).
- **Slicer panel** (collapsible from top right): Business Unit · Geography · Period.
- **Bookmarks**:
  - `Default View`: all slicers cleared, period = current.
  - `Last 12 Months`: period = trailing 12.
  - `Board Pack View`: navigates to Page 2 with current quarter.

---

## Mobile layout (optional)

Power BI Service supports a mobile layout per page. Recommended:

- **Executive** mobile: KRI Detail card list (stacked), then composite gauge, then heatmap. Hide Page 5&ndash;7 from mobile.
- **Board Snapshot** mobile: one-line statement, appetite table, board metrics table, narrative cards.

---

*This is the report. Pair it with the DAX library and the data model and you have a complete Power BI executive cyber dashboard.*
