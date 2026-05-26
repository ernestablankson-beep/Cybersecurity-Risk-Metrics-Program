# DAX Measure Library

Every measure the dashboards need, copy-paste ready. Organized by folder; the measure name is the canonical name used everywhere else in the program.

Conventions: measure names use `[Brackets]`; `_HELPER` measures are intermediate (not surfaced in visuals); calculation groups handle time intelligence so individual measures stay clean.

---

## 1. Helper measures

### `[_Current Period]`

```DAX
_Current Period =
VAR _maxDate = MAX( DimDate[Date] )
RETURN _maxDate
```

### `[_Period End]`

```DAX
_Period End =
CALCULATE(
    MAX( FactMetricReading[period_key] ),
    REMOVEFILTERS( DimDate )
)
```

### `[_Last Reading]`

```DAX
_Last Reading =
VAR _maxPeriod = [_Period End]
RETURN
    CALCULATE(
        SUM( FactMetricReading[value] ),
        FactMetricReading[period_key] = _maxPeriod
    )
```

### `[_Prior Period End]`

```DAX
_Prior Period End =
VAR _curr = [_Period End]
RETURN
    CALCULATE(
        MAX( FactMetricReading[period_key] ),
        FactMetricReading[period_key] < _curr,
        REMOVEFILTERS( DimDate )
    )
```

---

## 2. Core metric measures

### `[Metric Value]`

Current-period numeric value for the metric in filter context.

```DAX
Metric Value =
VAR _result =
    CALCULATE(
        AVERAGE( FactMetricReading[value] ),
        FactMetricReading[period_key] = [_Period End]
    )
RETURN _result
```

### `[Metric Value (Prior)]`

```DAX
Metric Value (Prior) =
CALCULATE(
    AVERAGE( FactMetricReading[value] ),
    FactMetricReading[period_key] = [_Prior Period End]
)
```

### `[Metric QoQ Δ]`

```DAX
Metric QoQ Δ =
VAR _curr = [Metric Value]
VAR _prior = [Metric Value (Prior)]
RETURN
    IF( NOT ISBLANK( _prior ), _curr - _prior, BLANK() )
```

### `[Metric QoQ % Δ]`

```DAX
Metric QoQ % Δ =
VAR _curr = [Metric Value]
VAR _prior = [Metric Value (Prior)]
RETURN
    IF( NOT ISBLANK( _prior ) && _prior <> 0,
        DIVIDE( _curr - _prior, _prior ),
        BLANK()
    )
```

### `[Metric Trend Arrow]`

Returns ↑ ↓ → based on QoQ change AND direction of merit (improvement is always green, regardless of arrow direction).

```DAX
Metric Trend Arrow =
VAR _delta = [Metric QoQ Δ]
VAR _direction = SELECTEDVALUE( DimMetric[direction_of_merit] )
RETURN
    SWITCH(
        TRUE(),
        ISBLANK( _delta ), "→",
        _delta = 0, "→",
        _delta > 0 && _direction = "lower_is_better", "▲ worse",
        _delta > 0 && _direction = "higher_is_better", "▲ better",
        _delta < 0 && _direction = "lower_is_better", "▼ better",
        _delta < 0 && _direction = "higher_is_better", "▼ worse",
        "→"
    )
```

---

## 3. Band resolution

### `[Resolved Band]`

Determines Green / Amber / Red / Critical from current value and metric thresholds. Handles both directions.

```DAX
Resolved Band =
VAR _value = [Metric Value]
VAR _direction = SELECTEDVALUE( DimMetric[direction_of_merit] )
VAR _green = SELECTEDVALUE( DimMetric[threshold_green] )
VAR _amber = SELECTEDVALUE( DimMetric[threshold_amber] )
VAR _red = SELECTEDVALUE( DimMetric[threshold_red] )
VAR _critical = SELECTEDVALUE( DimMetric[threshold_critical] )
RETURN
    SWITCH(
        TRUE(),
        ISBLANK( _value ), "—",
        _direction = "lower_is_better" && _value <= _green, "Green",
        _direction = "lower_is_better" && _value <= _amber, "Amber",
        _direction = "lower_is_better" && _value <= _red, "Red",
        _direction = "lower_is_better", "Critical",
        _direction = "higher_is_better" && _value >= _green, "Green",
        _direction = "higher_is_better" && _value >= _amber, "Amber",
        _direction = "higher_is_better" && _value >= _red, "Red",
        _direction = "higher_is_better", "Critical",
        "—"
    )
```

### `[Resolved Band Color]`

Returns the hex color of the resolved band, for conditional formatting via "Format by → Field value".

```DAX
Resolved Band Color =
SWITCH(
    [Resolved Band],
    "Green", "#16A34A",
    "Amber", "#F59E0B",
    "Red", "#DC2626",
    "Critical", "#7F1D1D",
    "#9CA3AF"
)
```

### `[Resolved Band Numeric]`

For sorting tables by severity (1 = best, 4 = worst).

```DAX
Resolved Band Numeric =
SWITCH(
    [Resolved Band],
    "Green", 1,
    "Amber", 2,
    "Red", 3,
    "Critical", 4,
    0
)
```

---

## 4. Composite risk score

### `[Composite Risk Score]`

Weighted composite of the 12 metrics flagged for the composite (per the catalog `weight_in_composite` column).

```DAX
Composite Risk Score =
VAR _contributors =
    FILTER(
        ALL( DimMetric ),
        DimMetric[weight_in_composite] > 0 && DimMetric[is_active] = TRUE()
    )
VAR _weightedSum =
    SUMX(
        _contributors,
        VAR _normalized =
            CALCULATE(
                [Metric Normalized 0to100],
                ALL( DimMetric ),
                DimMetric[metric_key] = EARLIER( DimMetric[metric_key] )
            )
        RETURN _normalized * DimMetric[weight_in_composite]
    )
VAR _totalWeight =
    SUMX( _contributors, DimMetric[weight_in_composite] )
RETURN
    DIVIDE( _weightedSum, _totalWeight )
```

### `[Metric Normalized 0to100]`

Normalizes a metric value to a 0&ndash;100 risk scale where 0 = inside appetite, 100 = fully outside. Used as a contributor to the composite.

```DAX
Metric Normalized 0to100 =
VAR _value = [Metric Value]
VAR _direction = SELECTEDVALUE( DimMetric[direction_of_merit] )
VAR _green = SELECTEDVALUE( DimMetric[threshold_green] )
VAR _critical = SELECTEDVALUE( DimMetric[threshold_critical] )
RETURN
    SWITCH(
        TRUE(),
        ISBLANK( _value ), BLANK(),
        _direction = "lower_is_better",
            MIN( MAX( DIVIDE( _value - _green, _critical - _green ) * 100, 0 ), 100 ),
        _direction = "higher_is_better",
            MIN( MAX( DIVIDE( _green - _value, _green - _critical ) * 100, 0 ), 100 ),
        BLANK()
    )
```

### `[Composite Risk Band]`

```DAX
Composite Risk Band =
VAR _score = [Composite Risk Score]
RETURN
    SWITCH(
        TRUE(),
        ISBLANK( _score ), "—",
        _score <= 25, "Green",
        _score <= 50, "Amber",
        _score <= 75, "Red",
        "Critical"
    )
```

### `[Composite Risk QoQ Δ]`

```DAX
Composite Risk QoQ Δ =
VAR _curr = [Composite Risk Score]
VAR _prior =
    CALCULATE(
        [Composite Risk Score],
        DimDate[Date] = [_Prior Period End]
    )
RETURN _curr - _prior
```

---

## 5. Control effectiveness index

### `[Domain Effectiveness Index]`

Average of normalized KPI scores for the domain in filter context.

```DAX
Domain Effectiveness Index =
VAR _domainKPIs =
    FILTER(
        DimMetric,
        DimMetric[type_kpi_kri] = "KPI" && DimMetric[is_active] = TRUE()
    )
VAR _avgNormalized =
    AVERAGEX(
        _domainKPIs,
        VAR _v =
            CALCULATE(
                [Metric Value],
                ALL( DimMetric ),
                DimMetric[metric_key] = EARLIER( DimMetric[metric_key] )
            )
        VAR _green = DimMetric[threshold_green]
        VAR _critical = DimMetric[threshold_critical]
        VAR _direction = DimMetric[direction_of_merit]
        RETURN
            SWITCH(
                TRUE(),
                _direction = "higher_is_better",
                    MIN( MAX( DIVIDE( _v - _critical, _green - _critical ) * 100, 0 ), 100 ),
                _direction = "lower_is_better",
                    MIN( MAX( 100 - DIVIDE( _v - _green, _critical - _green ) * 100, 0 ), 100 ),
                BLANK()
            )
    )
RETURN _avgNormalized
```

### `[Control Effectiveness Index (Enterprise)]`

Cross-domain.

```DAX
Control Effectiveness Index (Enterprise) =
CALCULATE(
    [Domain Effectiveness Index],
    REMOVEFILTERS( DimDomain )
)
```

---

## 6. Appetite category posture

### `[Appetite Posture]`

Worst band among KRIs aligned to the appetite category in filter context.

```DAX
Appetite Posture =
VAR _kris =
    FILTER(
        DimMetric,
        DimMetric[type_kpi_kri] = "KRI" && DimMetric[is_active] = TRUE()
    )
VAR _maxBand =
    MAXX(
        _kris,
        CALCULATE(
            [Resolved Band Numeric],
            ALL( DimMetric ),
            DimMetric[metric_key] = EARLIER( DimMetric[metric_key] )
        )
    )
RETURN
    SWITCH(
        _maxBand,
        1, "Inside Appetite",
        2, "Inside Appetite (with watchpoints)",
        3, "At Tolerance",
        4, "Outside Appetite",
        "—"
    )
```

### `[Appetite Posture Color]`

```DAX
Appetite Posture Color =
SWITCH(
    [Appetite Posture],
    "Inside Appetite", "#16A34A",
    "Inside Appetite (with watchpoints)", "#84CC16",
    "At Tolerance", "#F59E0B",
    "Outside Appetite", "#DC2626",
    "#9CA3AF"
)
```

---

## 7. Treatment plan measures

### `[Treatment Plans Open]`

```DAX
Treatment Plans Open =
CALCULATE(
    COUNTROWS( FactTreatmentPlan ),
    FactTreatmentPlan[status] IN { "On Track", "At Risk", "Overdue" }
)
```

### `[Treatment Plans Overdue]`

```DAX
Treatment Plans Overdue =
CALCULATE(
    COUNTROWS( FactTreatmentPlan ),
    FactTreatmentPlan[status] = "Overdue"
)
```

### `[Treatment Plans % On Track]`

```DAX
Treatment Plans % On Track =
DIVIDE(
    CALCULATE(
        COUNTROWS( FactTreatmentPlan ),
        FactTreatmentPlan[status] = "On Track"
    ),
    [Treatment Plans Open]
)
```

### `[Days to Target Close]`

For row-level display in the treatment table.

```DAX
Days to Target Close =
DATEDIFF( TODAY(), MAX( FactTreatmentPlan[target_close_date] ), DAY )
```

---

## 8. Risk register / heatmap

### `[Risk Likelihood]`

```DAX
Risk Likelihood = SELECTEDVALUE( FactRiskRegister[likelihood] )
```

### `[Risk Impact]`

```DAX
Risk Impact = SELECTEDVALUE( FactRiskRegister[impact] )
```

### `[Risk Score]`

```DAX
Risk Score = [Risk Likelihood] * [Risk Impact]
```

### `[Heatmap Cell Risk Count]`

For a heatmap visual built as a matrix with likelihood on rows and impact on columns.

```DAX
Heatmap Cell Risk Count =
COUNTROWS(
    FILTER(
        FactRiskRegister,
        FactRiskRegister[likelihood] = SELECTEDVALUE( '_L'[Likelihood] ) &&
        FactRiskRegister[impact] = SELECTEDVALUE( '_I'[Impact] )
    )
)
```

Where `_L` and `_I` are disconnected lookup tables containing the integers 1&ndash;5 used as axes.

### `[Risk Movement]`

```DAX
Risk Movement =
VAR _curr = [Risk Score]
VAR _prior =
    SELECTEDVALUE( FactRiskRegister[prior_likelihood] ) *
    SELECTEDVALUE( FactRiskRegister[prior_impact] )
RETURN
    SWITCH(
        TRUE(),
        ISBLANK( _prior ), "New",
        _curr > _prior, "Up",
        _curr < _prior, "Down",
        "Flat"
    )
```

---

## 9. Data quality

### `[Data Quality Score]`

Weighted across feeding sources.

```DAX
Data Quality Score =
AVERAGE( FactMetricReading[data_quality_score] )
```

### `[Stale Data Flag]`

Returns 1 if any in-scope source has not refreshed in its expected window.

```DAX
Stale Data Flag =
VAR _maxLoaded = MAX( FactMetricReading[loaded_at] )
VAR _stalenessHours = DATEDIFF( _maxLoaded, NOW(), HOUR )
RETURN IF( _stalenessHours > 30, 1, 0 )
```

---

## 10. Calculation groups

Calculation groups eliminate the need for one-per-metric time-intelligence variants. Create via Tabular Editor (External Tools → Tabular Editor → New Calculation Group: "Time Intelligence").

```DAX
-- Calculation item: Current Period
SELECTEDMEASURE()

-- Calculation item: Prior Period
CALCULATE( SELECTEDMEASURE(), DimDate[Date] = [_Prior Period End] )

-- Calculation item: QoQ Δ
SELECTEDMEASURE()
- CALCULATE( SELECTEDMEASURE(), DimDate[Date] = [_Prior Period End] )

-- Calculation item: 4Q Average
AVERAGEX(
    DATESINPERIOD( DimDate[Date], MAX( DimDate[Date] ), -4, QUARTER ),
    SELECTEDMEASURE()
)

-- Calculation item: 12M Trend
SUMMARIZE(
    DATESINPERIOD( DimDate[Date], MAX( DimDate[Date] ), -12, MONTH ),
    DimDate[Date],
    "Value", SELECTEDMEASURE()
)
```

Apply by adding the calculation group to the visual's filter pane, or by using a slicer.

---

## 11. Putting it together &mdash; the executive card

A typical KRI card on the executive dashboard combines:

| Visual element | Field / Measure |
|---|---|
| Title | `DimMetric[name]` |
| Big number | `[Metric Value]` formatted with `DimMetric[unit]` |
| Trend arrow | `[Metric Trend Arrow]` |
| QoQ delta | `[Metric QoQ Δ]` |
| Background color | `[Resolved Band Color]` (via "Format by → Field value") |
| Footnote | `DimMetric[metric_id]` + ` · ` + `DimOwner[owner_name]` |
| Tooltip | Recent 12-week sparkline of `[Metric Value]` over `DimDate[Date]` |

---

## 12. Performance notes

- `[Resolved Band]` is computed per row in visuals; on large fact tables, consider materializing it as a calculated column on `FactMetricReading` with the snapshot threshold at load time.
- Composite measures iterate `DimMetric`; this is acceptable at 50&ndash;100 metrics. If the catalog grows beyond ~500 metrics, refactor to a precomputed normalized fact column.
- Avoid using `EARLIER` outside small `FILTER` contexts. The patterns above are already optimized for it.

---

*Together with the data model, this is the entire computational layer of the dashboards. The visual layer is in [`visual-layout.md`](visual-layout.md).*
