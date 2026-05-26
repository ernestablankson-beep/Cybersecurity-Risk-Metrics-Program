# Power BI Data Model

A **star schema** sized for the Cybersecurity Risk Metrics Program. One fact table at the center; six dimensions around it; a small set of bridge tables for many-to-many relationships.

---

## 1. Tables at a glance

| Table | Role | Cardinality (typical) |
|---|---|---|
| `FactMetricReading` | Fact &mdash; one row per metric per period per slicer combination | 100k&ndash;5M rows / yr |
| `DimMetric` | Catalog metadata (one row per metric) | 50&ndash;100 |
| `DimDomain` | Catalog domains | 11 |
| `DimDate` | Calendar | 3,650 (10 yr) |
| `DimBusinessUnit` | Org slice | 5&ndash;50 |
| `DimGeography` | Geo slice | 5&ndash;50 |
| `DimOwner` | Accountable individual / role | 20&ndash;200 |
| `DimAppetiteCategory` | The six appetite categories | 6 |
| `DimBand` | Green / Amber / Red / Critical labels | 4 |
| `FactRiskRegister` | Enterprise cyber risk register | 10&ndash;100 |
| `FactTreatmentPlan` | Treatment plans tied to risks or metric breaches | 10&ndash;500 |
| `Measures` | Empty table to host DAX measures | n/a |

---

## 2. Column definitions

### 2.1 `FactMetricReading`

The granular fact. Every row is a single observation of a metric in a single period for a single slicer combination.

| Column | Type | Description |
|---|---|---|
| `reading_id` | text | PK; concatenation of metric_key + period_key + bu_key + geo_key |
| `metric_key` | int | FK → DimMetric |
| `period_key` | int | FK → DimDate (period close date) |
| `bu_key` | int | FK → DimBusinessUnit (or 0 for enterprise rollup) |
| `geo_key` | int | FK → DimGeography (or 0 for enterprise rollup) |
| `numerator` | decimal | Raw numerator (e.g., compliant accounts) |
| `denominator` | decimal | Raw denominator (e.g., total accounts) |
| `value` | decimal | Computed value (numerator / denominator, or absolute value) |
| `band` | text | Resolved band at observation time: Green / Amber / Red / Critical |
| `band_key` | int | FK → DimBand |
| `data_quality_score` | decimal | 0&ndash;100 for the underlying source at the time of reading |
| `source_system` | text | System of record |
| `loaded_at` | datetime | Pipeline load timestamp |

Granularity: **metric × period × business unit × geography**. Period is typically the close of a week or month, matching the metric's defined frequency.

### 2.2 `DimMetric`

The catalog metadata.

| Column | Type | Description |
|---|---|---|
| `metric_key` | int | PK |
| `metric_id` | text | Stable ID (e.g., `IAM-001`) |
| `name` | text | Human-readable name |
| `domain_key` | int | FK → DimDomain |
| `domain` | text | Denormalized domain name (for visuals) |
| `type_kpi_kri` | text | KPI · KRI |
| `type_lag_lead` | text | Lagging · Leading |
| `tier_operational` | bool | Reported at operational tier |
| `tier_executive` | bool | Reported at executive tier |
| `tier_board` | bool | Reported at board tier |
| `direction_of_merit` | text | lower_is_better · higher_is_better · target_band |
| `threshold_green` | decimal | Upper bound of Green (for lower-is-better); lower bound for higher-is-better |
| `threshold_amber` | decimal | |
| `threshold_red` | decimal | |
| `threshold_critical` | decimal | |
| `target_value` | decimal | Aspirational target |
| `owner_key` | int | FK → DimOwner |
| `appetite_category_key` | int | FK → DimAppetiteCategory |
| `nist_csf_subcategory` | text | e.g., `PR.AA-03` |
| `formula` | text | Plain-text formula description |
| `unit` | text | %, count, hours, days, score |
| `frequency` | text | Daily · Weekly · Monthly · Quarterly |
| `is_active` | bool | Currently in production reporting |
| `effective_date` | date | When the current definition / thresholds took effect |
| `weight_in_composite` | decimal | Contribution weight in XDC-001 (0 if not part of composite) |

### 2.3 `DimDomain`

| Column | Type |
|---|---|
| `domain_key` | int (PK) |
| `domain_code` | text (e.g., `IAM`) |
| `domain_name` | text (e.g., `Identity & Access Management`) |
| `nist_csf_function` | text (e.g., `PROTECT`) |
| `display_order` | int |

### 2.4 `DimDate`

Standard date dimension. Marked as date table.

| Column | Type |
|---|---|
| `Date` | date (PK) |
| `Day` | int |
| `Day of Week` | text |
| `Week of Year` | int |
| `Month` | int |
| `Month Name` | text |
| `Quarter` | int (1&ndash;4) |
| `Quarter Label` | text (e.g., `Q1 2026`) |
| `Year` | int |
| `FY Quarter` | text (if fiscal year ≠ calendar) |
| `Is Month End` | bool |
| `Is Quarter End` | bool |

### 2.5 `DimBusinessUnit`

| Column | Type |
|---|---|
| `bu_key` | int (PK) |
| `bu_code` | text |
| `bu_name` | text |
| `parent_bu_key` | int (self-reference) |
| `tier` | text (Enterprise · Division · Unit) |

### 2.6 `DimGeography`

| Column | Type |
|---|---|
| `geo_key` | int (PK) |
| `country` | text |
| `region` | text (EMEA · NA · APAC · LATAM) |
| `regulatory_zone` | text (EU · UK · US · APAC · Other) |

### 2.7 `DimOwner`

| Column | Type |
|---|---|
| `owner_key` | int (PK) |
| `owner_name` | text |
| `owner_role` | text |
| `owner_email` | text |
| `function` | text (Security · IT · GRC · Privacy · Legal) |

### 2.8 `DimAppetiteCategory`

Static six-row table.

| appetite_category_key | code | name | display_order |
|---|---|---|---|
| 1 | C | Confidentiality | 1 |
| 2 | I | Integrity | 2 |
| 3 | A | Availability | 3 |
| 4 | P | Privacy | 4 |
| 5 | R | Regulatory | 5 |
| 6 | REP | Reputational | 6 |

### 2.9 `DimBand`

Static four-row table.

| band_key | code | label | display_order | color_hex |
|---|---|---|---|---|
| 1 | G | Green | 1 | #16A34A |
| 2 | A | Amber | 2 | #F59E0B |
| 3 | R | Red | 3 | #DC2626 |
| 4 | C | Critical | 4 | #7F1D1D |

### 2.10 `FactRiskRegister`

Enterprise cyber risk register. Used for the heatmap and risk-driven views.

| Column | Type |
|---|---|
| `risk_id` | text (PK) |
| `risk_number` | int (board-pack ordering) |
| `risk_name` | text |
| `description` | text |
| `appetite_category_key` | int (FK) |
| `owner_key` | int (FK) |
| `likelihood` | int (1&ndash;5) |
| `impact` | int (1&ndash;5) |
| `inherent_score` | int (likelihood × impact, before controls) |
| `residual_score` | int (likelihood × impact, after controls) |
| `prior_likelihood` | int |
| `prior_impact` | int |
| `treatment_status` | text (On Track · At Risk · Overdue · Closed) |
| `treatment_plan_id` | text (FK → FactTreatmentPlan) |
| `last_review_date` | date |
| `next_review_date` | date |

### 2.11 `FactTreatmentPlan`

| Column | Type |
|---|---|
| `treatment_plan_id` | text (PK) |
| `risk_id` | text (FK) |
| `metric_key` | int (FK; optional, for metric-driven breaches) |
| `owner_key` | int (FK) |
| `summary` | text |
| `start_date` | date |
| `target_close_date` | date |
| `actual_close_date` | date (nullable) |
| `status` | text |
| `last_update` | date |

---

## 3. Relationships

| From | To | Cardinality | Direction | Active |
|---|---|---|---|---|
| `FactMetricReading.metric_key` | `DimMetric.metric_key` | many-to-one | single | yes |
| `FactMetricReading.period_key` | `DimDate.Date` | many-to-one | single | yes |
| `FactMetricReading.bu_key` | `DimBusinessUnit.bu_key` | many-to-one | single | yes |
| `FactMetricReading.geo_key` | `DimGeography.geo_key` | many-to-one | single | yes |
| `FactMetricReading.band_key` | `DimBand.band_key` | many-to-one | single | yes |
| `DimMetric.domain_key` | `DimDomain.domain_key` | many-to-one | single | yes |
| `DimMetric.owner_key` | `DimOwner.owner_key` | many-to-one | single | yes |
| `DimMetric.appetite_category_key` | `DimAppetiteCategory.appetite_category_key` | many-to-one | single | yes |
| `FactRiskRegister.appetite_category_key` | `DimAppetiteCategory.appetite_category_key` | many-to-one | single | yes |
| `FactRiskRegister.owner_key` | `DimOwner.owner_key` | many-to-one | single | yes |
| `FactRiskRegister.treatment_plan_id` | `FactTreatmentPlan.treatment_plan_id` | one-to-one | single | yes |
| `FactTreatmentPlan.metric_key` | `DimMetric.metric_key` | many-to-one | single | no (inactive; USERELATIONSHIP in DAX) |

---

## 4. Storage and refresh

- **Storage mode:** Import for all tables (sized for the typical volumes; switch to Direct Query if facts grow beyond 50M rows).
- **Incremental refresh:** Enable on `FactMetricReading` partitioned by `period_key` &mdash; keep 36 months of history hot, archive older.
- **Refresh schedule:** Daily 06:00 UTC. Add a second refresh after month-end close.
- **Gateway:** On-premises data gateway only where needed; prefer direct cloud connectors.

---

## 5. Conventions

- Tables in `PascalCase`. Columns in `snake_case` for facts, `Title Case` for date dimension (Power BI convention).
- All foreign keys end in `_key` and are hidden from the report view.
- `Measures` is an empty table whose only purpose is to host DAX measures (organized by folder).
- Date dimension marked via **Modeling → Mark as date table → `DimDate[Date]`**.
- One inactive relationship retained between `FactTreatmentPlan` and `DimMetric` so that treatment-plan visuals can be filtered either via the risk register (active path) or directly by metric (inactive path activated with `USERELATIONSHIP` in specific measures).

---

## 6. Sample-data ingestion path

When seeding from `sample-data.csv`:

1. `Get Data → CSV → sample-data.csv`.
2. The CSV is structured as flat fact rows that already include denormalized dimension fields (domain, owner, etc.). Use **Power Query**:
   - Create the dimension tables by selecting the unique columns and removing duplicates (`Reference`, `Remove other columns`, `Remove duplicates`).
   - Add a surrogate key in each dimension (`Index Column from 1`).
   - Replace the denormalized columns in the fact table with the surrogate keys via `Merge Queries`.
3. Save the queries; load to model.

This bootstrap takes about 20 minutes and exercises the full model end-to-end with realistic-looking data.

---

*This model is the foundation. The DAX library and the layout spec assume it; deviations cascade.*
