# Power BI Build Pack

Everything you need to construct the executive and board dashboards in **Power BI Desktop** from this repository. The build pack is the deliverable a Director of Security would hand to a BI developer (or build themselves), and the artifact they would walk an interviewer through to demonstrate dashboard-design competence.

> **Why a build pack and not a `.pbix` file?** `.pbix` is a binary container that pairs the report definition with a snapshot of data. Shipping a `.pbix` mixes report design with sample data that ages, and forces every adopter to use the exact connector configuration the author used. A build pack &mdash; data model, DAX, layout, and seed data &mdash; is cleaner: adopters bring their own connections to their own sources and get a report that fits their environment. It's also the form senior interviewers respect, because it proves you understand the report from first principles, not just where to drag-and-drop in the canvas.

---

## What's in this folder

| File | Purpose |
|---|---|
| [`README.md`](README.md) | You are here. Build instructions. |
| [`data-model.md`](data-model.md) | Star schema definition: tables, columns, relationships, role-playing dimensions. |
| [`dax-measures.md`](dax-measures.md) | All measures, calculated columns, and calculation groups, copy-pasteable. |
| [`visual-layout.md`](visual-layout.md) | Page-by-page visual specification: page name, layout grid, each visual's type, fields, properties. |
| [`sample-data.csv`](sample-data.csv) | Seed fact table for the *Metric Reading* fact, plus dimension references. Load it to verify the model and DAX work end-to-end before connecting real sources. |
| [`executive-dashboard-mockup.html`](executive-dashboard-mockup.html) | A visual reference rendered in HTML/SVG. Open in a browser to see what the finished Power BI page should look like. |

---

## Prerequisites

- **Power BI Desktop** (Windows) &mdash; current version. Free download from Microsoft.
- A workspace destination (Power BI Service, Fabric) if publishing.
- Read access to the underlying systems of record (or, for first build, just use the seed data).

---

## Build steps

### 1. Create the data model

1. Open Power BI Desktop → **New blank report**.
2. **Home → Transform data → Power Query Editor**.
3. Import the dimension and fact tables defined in [`data-model.md`](data-model.md). For initial build, use the seed file:
   - **Home → Get data → Text/CSV → [`sample-data.csv`](sample-data.csv)**.
   - The seed contains the *Metric Reading* fact rows; dimension rows derive from the columns in the fact (Power BI will pick them up).
4. In the *Model* view, create the relationships shown in [`data-model.md`](data-model.md) §3.
5. Hide foreign-key columns (`_key` suffix) from the report view.
6. Set up the **Date** dimension as a date table (Modeling → Mark as date table → `Date[Date]`).

### 2. Add the DAX library

1. In the *Data* view, **New measure** for each measure in [`dax-measures.md`](dax-measures.md). Place all measures in a measure table (create an empty table called `Measures`; move every measure into it).
2. Add **calculation groups** for time intelligence (Prior Period, QoQ Δ, 12-Month Trend) per [`dax-measures.md`](dax-measures.md) §3.
3. Validate by sorting measures into folders that match the dashboard sections (Risk Score · Appetite · Domain · Treatment Plans · Quality).

### 3. Build the pages

Follow [`visual-layout.md`](visual-layout.md) page by page. Each page specifies:

- Page name and order.
- Page background color and grid.
- Each visual: type, position (X, Y, width, height in logical pixels), fields, formatting, conditional formatting, drill-through.
- Slicers, page filters, and bookmarks.

Build in this order:

1. **Executive Dashboard** (main landing page).
2. **Board Snapshot** (the one-page board pack).
3. **KRI Detail** (drill-through target).
4. **Domain Detail** (drill-through target).
5. **Treatment Plans**.
6. **Catalog** (full metric list).
7. **Data Quality**.

### 4. Apply the theme

Use the [theme JSON below](#theme-json) for colors and typography. Save as `theme.json` and apply via **View → Themes → Browse for themes**.

### 5. Test

- Slicers cross-filter as expected.
- Drill-through pages receive the right filter context.
- Bookmarks restore filter states.
- Print view (File → Export → PDF) produces a legible single-page board snapshot.
- Mobile layout (View → Mobile layout) renders the executive page tolerably.

### 6. Publish

- Save the `.pbix` to your private workspace (do **not** commit the `.pbix` to this repo &mdash; it would contain sample or real data; `.gitignore` already excludes them).
- **Publish to Power BI Service** → choose the destination workspace.
- Configure refresh schedule (recommended: daily 06:00 UTC).
- Assign access via Power BI workspace roles (Viewer for the broader audience; Member for the metrics team; Admin for the metrics program owner).

### 7. Adopt

- Replace the seed data with real connections (your CSPM, EDR, VM, IGA, ITSM, GRC tools).
- Calibrate thresholds in the measures to your appetite (see [`../../docs/threshold-methodology.md`](../../docs/threshold-methodology.md)).
- Run a 90-day pilot before promoting to executive and board distribution.

---

## Theme JSON

Save as `theme.json` and import into Power BI (View → Themes → Browse for themes).

```json
{
  "name": "CyberRiskMetricsTheme",
  "background": "#FFFFFF",
  "foreground": "#1F2937",
  "tableAccent": "#2563EB",
  "dataColors": [
    "#16A34A", "#F59E0B", "#DC2626", "#7F1D1D",
    "#2563EB", "#9333EA", "#0EA5E9", "#64748B",
    "#10B981", "#F97316"
  ],
  "good": "#16A34A",
  "neutral": "#9CA3AF",
  "bad": "#DC2626",
  "minimum": "#16A34A",
  "center": "#F59E0B",
  "maximum": "#DC2626",
  "textClasses": {
    "title": {"fontFace": "Segoe UI Semibold", "fontSize": 20, "color": "#0F172A"},
    "header": {"fontFace": "Segoe UI Semibold", "fontSize": 14, "color": "#0F172A"},
    "label": {"fontFace": "Segoe UI", "fontSize": 11, "color": "#1F2937"},
    "callout": {"fontFace": "Segoe UI", "fontSize": 32, "color": "#0F172A"}
  },
  "visualStyles": {
    "*": {
      "*": {
        "background": [{"color": {"solid": {"color": "#FFFFFF"}}}],
        "border": [{"show": true, "color": {"solid": {"color": "#E5E7EB"}}, "radius": 6}]
      }
    }
  }
}
```

---

## Conventions

- **Naming**: tables in `PascalCase`, columns in `Title Case`, measures in `[Brackets Case]`. Foreign keys end in `_key` and are hidden from report view.
- **Folders**: every measure lives in a folder that matches its catalog domain (`IAM`, `END`, `NET`, ..., `XDC` for cross-domain).
- **Color-by-band**: never expose raw color in measures; expose a `Band` measure and color visuals from it. This keeps band thresholds in one place &mdash; the DAX library.
- **Time intelligence**: always via the Date dimension and calculation groups, never via fact-table date arithmetic.
- **Cross-page**: the *Methodology* link in every page footer points to a placeholder URL; replace with your internal Confluence / SharePoint link before publishing.

---

## Where the build pack stops

The build pack stops short of:

- Data source connections (your tools are not mine).
- Row-level security (your role model is not mine).
- Sensitivity labels (your information protection scheme is not mine).
- Production deployment governance (your release process is not mine).

For each of those, follow your organization's standards. The build pack assumes you'll wire it into them.

---

## If something doesn't match the mockup

The HTML mockup ([`executive-dashboard-mockup.html`](executive-dashboard-mockup.html)) is a visual reference, not pixel-perfect. Power BI rendering will differ slightly. If the difference is cosmetic, accept Power BI's behavior. If the difference is structural (a different visual type, different fields), the spec wins &mdash; update the report, not the spec.

---

*Open `executive-dashboard-mockup.html` in your browser before starting. It's the fastest way to see where you're going.*
