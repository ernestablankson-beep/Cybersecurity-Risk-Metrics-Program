# Threshold Methodology

How the Cybersecurity Risk Metrics Program sets, reviews, and exercises the **Green / Amber / Red / Critical** bands that turn raw numbers into decisions.

A threshold is a contract. It says: *when the metric reaches this value, this action happens, by this owner, within this window.* A metric without a defensible threshold is decorative.

---

## Table of Contents

1. [Principles](#1-principles)
2. [The four-tier band model](#2-the-four-tier-band-model)
3. [Three methods for setting thresholds](#3-three-methods-for-setting-thresholds)
4. [Choosing the right method](#4-choosing-the-right-method)
5. [Calibration procedure](#5-calibration-procedure)
6. [Direction of merit and inversion handling](#6-direction-of-merit-and-inversion-handling)
7. [Hysteresis and band-flip suppression](#7-hysteresis-and-band-flip-suppression)
8. [Review cadence](#8-review-cadence)
9. [Worked examples](#9-worked-examples)
10. [Threshold antipatterns](#10-threshold-antipatterns)

---

## 1. Principles

The methodology rests on five principles. When in doubt, return to them.

1. **Thresholds derive from appetite, not from current performance.** A threshold set "where we are today plus a bit" calcifies current weakness. A threshold set from appetite tells you whether you are inside or outside the boundary the board approved.
2. **Every band must trigger a defined action.** Green = continue. Amber = investigate. Red = escalate to executive risk committee. Critical = escalate to board within 24h. If a band has no action, collapse the band.
3. **Thresholds change with deliberation, not with convenience.** When a metric is consistently Amber, the answer is a treatment plan, not a wider Green band. Threshold changes are change-controlled (§8).
4. **Direction of merit is explicit.** Some metrics are better when lower (vulnerabilities), some when higher (training completion). The band ordering reflects that, and tooling MUST handle the inversion correctly.
5. **Thresholds are testable.** You can write a unit test: "given input X, the indicator MUST be in band Y." If you cannot, the threshold is ambiguous.

---

## 2. The four-tier band model

Every catalog metric uses four bands. The labels are stable across the program.

| Band | Meaning | Default action | Default audience |
|---|---|---|---|
| **Green** | Inside appetite. Performance acceptable. | Continue. No special action. | Operational owner |
| **Amber** | Outside appetite but contained. Drift from norm. | Investigate. Document a treatment plan within the current reporting cycle. | Operational + executive |
| **Red** | Materially outside appetite. | Escalate to Executive Risk Committee within 5 business days. Treatment plan ratified within 30 days. | Executive Risk Committee |
| **Critical** | At or beyond tolerance limit. Imminent or realized harm. | Notify Board chair within 24 hours. Immediate intervention. Standing agenda item until closed. | Board / committee |

The bands are continuous, not overlapping. Every possible value of the metric MUST fall in exactly one band.

---

## 3. Three methods for setting thresholds

Three methods cover essentially every metric in the catalog. Most catalog metrics use Method A; Methods B and C cover the cases where A is unavailable or inappropriate.

### 3.1 Method A &mdash; Appetite-derived (preferred)

The board's risk appetite is converted into a numeric boundary that the metric measures against. This is the strongest method because it ties the threshold directly to a documented executive decision.

**Procedure**

1. Identify the appetite category the metric serves (Confidentiality / Integrity / Availability / Privacy / Regulatory / Reputational).
2. Find the appetite-level statement (Averse / Minimal / Cautious / Open / Hungry) for that category.
3. Translate the level into a numeric **Critical** boundary using the loss-tolerance table in [`risk-appetite-framework.md`](risk-appetite-framework.md) §4.
4. Derive **Red** at the operating-tolerance value (typically the Critical boundary scaled by 0.5&ndash;0.7).
5. Set **Amber** at the value that gives the operations team meaningful early warning &mdash; typically 0.25&ndash;0.5 of Red.
6. **Green** is everything strictly inside Amber.

**Example.** Appetite for confidentiality on internet-facing systems is "Minimal." Loss-tolerance annex sets per-event single-event tolerance at $2M. Translated: any critical vulnerability on an internet-facing crown-jewel asset open beyond 7 days represents non-trivial loss exposure. Critical band: >30 such vulnerabilities (FAIR-derived expected loss approaches per-event tolerance). Red: 11&ndash;30. Amber: 3&ndash;10. Green: 0&ndash;2.

### 3.2 Method B &mdash; Statistical baseline

For metrics where appetite-derivation is awkward (typically noisy operational telemetry), set bands as a function of the metric's own observed distribution.

**Procedure**

1. Gather at least 12 weeks of clean historical data for the metric (more is better; 26 weeks is the recommended minimum for stable seasonality).
2. Compute the rolling mean μ and standard deviation σ.
3. Set bands as:
   - **Green:** value ≤ μ + 1σ (typical operating range)
   - **Amber:** μ + 1σ < value ≤ μ + 2σ (statistically unusual, investigate)
   - **Red:** μ + 2σ < value ≤ μ + 3σ (anomalous)
   - **Critical:** value > μ + 3σ (well outside normal; treat as event)
4. Refresh the baseline annually or after a structural change (new tool, new asset class added, scope change).

**Caveats**

- This method has a **moving floor**. As the program improves, μ drops and the bands tighten automatically. That is a feature, not a bug, *provided you document baseline changes*.
- It can mask sustained drift. If a metric drifts up by 0.5σ per month for 12 months, μ moves with it and you never breach a band. Counter: pair Method B with a hard ceiling from Method A or C.
- Not appropriate for metrics whose appetite is well-defined (use A) or whose harm function is asymmetric (use C).

### 3.3 Method C &mdash; Regulatory / contractual floor

The threshold is set by a binding external requirement, regardless of appetite or baseline. The band model reflects compliance status.

**Procedure**

1. Identify the binding requirement and the specific numeric threshold (e.g., "patch CISA KEV vulnerabilities within 21 days" for federal mandates; "report personal-data breach within 72 hours" for GDPR Article 33).
2. Set **Critical** at the value that crosses the binding line.
3. Set **Red** with material safety margin to the binding line (typically 50&ndash;70% of the threshold consumed).
4. Set **Amber** at 25&ndash;40% of the threshold consumed.
5. **Green** is the rest.

**Example.** CISA KEV catalog mandates 21-day remediation for federal entities. For a private-sector adopter who has committed to KEV remediation in their security policy, the bands are: Green ≤7 days, Amber 8&ndash;14 days, Red 15&ndash;21 days, Critical >21 days. Crossing 21 days is a binding miss; the program needs that to be highly visible.

---

## 4. Choosing the right method

| If the metric ... | Use |
|---|---|
| Maps cleanly to an appetite category with a quantified annex | **Method A** |
| Is operational telemetry with no direct appetite linkage and has stable history | **Method B** |
| Is bounded by an external regulator, contract, or framework requirement | **Method C** |
| Has both an appetite and a regulator | **A for the band shape; C for the ceiling** &mdash; take the more conservative |
| Has neither stable history nor appetite linkage | Do not promote it &mdash; redesign or retire |

For most catalog metrics, A is the right answer. B is right for ratio metrics that vary with business volume. C is right for compliance-driven metrics.

---

## 5. Calibration procedure

When you stand up the program for the first time, every threshold needs an initial calibration. A repeatable procedure:

### 5.1 Inputs

- Twelve weeks of historical data for the metric (minimum).
- The risk appetite statement and its quantitative annex.
- Any applicable regulatory or contractual ceilings.
- The control owner and risk owner.

### 5.2 Workshop

A 45-minute workshop per metric (or per cluster of related metrics), attended by:

- Metric owner (proposes the threshold).
- Risk owner (validates against appetite).
- Operations lead (reality-checks against current capability).
- GRC representative (validates against regulatory floor).

### 5.3 Output

For each metric, the workshop produces a **Threshold Decision Record (TDR)**:

```
Metric ID:           VLN-002
Method used:         A (appetite-derived)
Appetite tie:        Confidentiality / Minimal / single-event $2M tolerance
Critical threshold:  >30
Red threshold:       11–30
Amber threshold:     3–10
Green threshold:     0–2
Rationale:           ...
Owner sign-off:      ...
Risk owner sign-off: ...
Effective date:      ...
Next review:         12 months from effective date
```

TDRs are versioned in the workbook's *Threshold history* sheet, providing the audit trail.

### 5.4 Pilot

For the first cycle (one quarter), thresholds are advisory: the metric is computed and reported, breaches are noted, but escalation is not triggered. The pilot validates that the thresholds produce a tolerable signal-to-noise ratio. After the pilot, the metric is promoted and breaches drive the documented escalation paths.

---

## 6. Direction of merit and inversion handling

Catalog metrics divide into two directional classes:

- **Lower-is-better** (most KRIs): vulnerabilities, dwell time, incidents, control failures. Higher value = worse.
- **Higher-is-better** (most KPIs): coverage percentages, training completion, MFA enforcement. Higher value = better.

The four bands handle both correctly, but the **ordering of the numeric boundaries** inverts.

**Lower-is-better example** (VLN-002, criticals on internet-facing >7 days):

| Band | Numeric range |
|---|---|
| Green | 0&ndash;2 |
| Amber | 3&ndash;10 |
| Red | 11&ndash;30 |
| Critical | >30 |

**Higher-is-better example** (IAM-001, % privileged accounts with MFA):

| Band | Numeric range |
|---|---|
| Green | ≥99% |
| Amber | 95&ndash;99% |
| Red | 90&ndash;95% |
| Critical | <90% |

In code (DAX, SQL, Excel), the conversion from value → band must be aware of the direction of merit. The catalog encodes this as a `direction` field on every metric (values: `lower_is_better`, `higher_is_better`, `target_band`). The workbook and the DAX measure library both branch on this field.

For metrics with a **target band** (e.g., a desired ratio between two values that should sit between 0.8 and 1.2), the band model is symmetric: Green inside the band, Amber close to either edge, Red further, Critical well outside.

---

## 7. Hysteresis and band-flip suppression

Metrics near a band boundary will oscillate due to normal noise. Without smoothing, the report will show meaningless band flips ("Green → Amber → Green → Amber" week-over-week), which trains executives to ignore the colors.

Two mitigations:

### 7.1 Sustained-breach rule

A metric does not move into a worse band until the threshold has been crossed **for two consecutive reporting periods**. A move into a better band requires only one period below threshold (the program does not punish improvement).

This is the default behavior for the catalog. Implement in the workbook with a sustained-breach column.

### 7.2 Hysteresis bands

For high-noise metrics, set the threshold to enter a worse band higher than the threshold to leave it. For example, Amber-to-Red at 11, Red-to-Amber at 8. This prevents the metric from clipping back and forth across a single number.

Hysteresis is most useful in operational tier dashboards. At executive and board tiers, the sustained-breach rule (§7.1) is usually sufficient.

---

## 8. Review cadence

| Trigger | Action |
|---|---|
| **Annual** | Full threshold review at the metrics forum. TDRs refreshed for any threshold older than 12 months. |
| **Appetite change** | Any change to the risk appetite triggers re-derivation of Method-A thresholds. Within one quarter. |
| **Regulatory change** | Any change to a binding regulatory floor triggers Method-C re-derivation. Within the regulator's adoption window. |
| **Structural change** | Material change in the underlying population (new cloud account onboarding, M&A, large divestiture) triggers re-baseline of Method-B thresholds within 30 days. |
| **Sustained Green for 4 quarters** | The metric is a candidate for threshold tightening or retirement (it is not exercising the bands). |
| **Sustained Red for 2 quarters** | The metric requires a documented treatment plan; the threshold is NOT widened in lieu of one. |

All threshold changes are change-controlled. The TDR (§5.3) is updated; the prior version is retained; the next executive scorecard cycle notes the change and explains the rationale.

---

## 9. Worked examples

### 9.1 Method A &mdash; appetite-derived

**Metric**: VLN-002 &mdash; Critical vulnerabilities on internet-facing assets >7 days.

**Step 1**: Appetite tie. Confidentiality category. Appetite level: Minimal. Annex single-event tolerance: $2M.

**Step 2**: Convert to a numeric ceiling. FAIR-style analysis estimates the expected loss for one exploited internet-facing critical at ~$0.5M (median; range $0.1M&ndash;$3M). At 30 such open vulnerabilities, the aggregate expected loss approaches the single-event tolerance with reasonable probability.

**Step 3**: Critical = >30 (tolerance breach risk material). Red = 11&ndash;30 (early warning). Amber = 3&ndash;10 (drift). Green = 0&ndash;2.

**Sign-off**: VM lead (owner), CRO (risk owner), GRC.

**Effective date**: 2026-04-01. Next review: 2027-04-01.

### 9.2 Method B &mdash; statistical baseline

**Metric**: NET-003 &mdash; Egress traffic volume to high-risk destinations (TB / week).

**Step 1**: 26 weeks of clean historical data. Mean μ = 0.42 TB/week, σ = 0.11 TB.

**Step 2**: Bands set from baseline. Green ≤ 0.53 TB. Amber 0.53&ndash;0.64. Red 0.64&ndash;0.75. Critical >0.75.

**Step 3**: Pair with a Method-A hard ceiling. Even if the baseline drifts up, a Critical alarm fires unconditionally if egress in a week crosses 1.5 TB to high-risk destinations.

**Refresh**: every quarter (this metric is more sensitive to seasonality than most).

### 9.3 Method C &mdash; regulatory floor

**Metric**: VLN-005 &mdash; CISA KEV catalog overlap aged > SLA.

**Step 1**: Org-internal policy commits to 21-day KEV remediation (aligned to BOD 22-01 cadence for federal entities; firm chose to adopt for consistency).

**Step 2**: Bands. Green 0 (or aged ≤7 days). Amber 1&ndash;5 (or aged 8&ndash;14 days). Red 6&ndash;15 (or aged 15&ndash;21 days). Critical >15 (or any aged >21 days).

**Step 3**: Any single KEV aged beyond 21 days produces a Critical regardless of count. The breach is reported to Board chair within 24 hours per the appetite framework.

---

## 10. Threshold antipatterns

Patterns that look fine in a planning meeting and fail in operation:

**1. The "current performance + 5%" threshold.** Pegs the program to its current state. Fix: derive from appetite (Method A) or regulator (Method C).

**2. The widening Amber band.** When sustained Amber is uncomfortable, the team widens the band. Fix: change control (§8); a sustained Amber demands a treatment plan, not a wider band.

**3. The threshold nobody can compute.** The metric is well-defined but the threshold logic requires data the reporting team does not have. Fix: include data-source check in TDR sign-off (§5.3).

**4. The single-point trigger.** Critical fires on a single observation. Combined with normal noise, this generates false escalation. Fix: sustained-breach rule (§7.1) or hysteresis (§7.2).

**5. The unenforceable Critical band.** Critical fires but the documented escalation path is unrealistic ("notify the Board chair within 1 hour" with no contact protocol). Fix: dry-run the escalation when the band is defined.

**6. The metric where every band has the same action.** Means the bands are decorative. Fix: define materially different actions per band (§2).

**7. Threshold orchestrated by the metric owner alone.** Without risk-owner sign-off, the threshold is one team's preference. Fix: workshop attendance requirements (§5.2).

**8. Threshold inherited from a benchmark report.** "Industry average is 5%, so we set Amber at 5%." Industry average is not appetite. Fix: use benchmarks for sanity-checking, not for thresholding.

**9. The threshold without a TDR.** No documented rationale; no audit trail. Fix: TDR is mandatory output of calibration (§5.3).

**10. Bands that overlap.** Two bands both claim values 11&ndash;15. Fix: every value falls in exactly one band; verify in unit tests of the band logic.

---

## References

- NIST SP 800-55r2, *Measurement Guide for Information Security*, August 2024 &mdash; §4 on indicator design.
- ISO/IEC 27004:2016 §6.4 &mdash; analytical models and decision criteria.
- The Open Group, *Open FAIR Body of Knowledge* &mdash; quantitative loss analysis for Method A.
- CISA BOD 22-01, *Reducing the Significant Risk of Known Exploited Vulnerabilities* &mdash; example regulatory ceiling for Method C.
- Hubbard, D. *How to Measure Anything in Cybersecurity Risk*, 2nd ed., Wiley, 2023 &mdash; calibration and ranges over point estimates.

---

*A threshold is a contract between the metric and the audience. Set it from appetite, sign it deliberately, change it through process.*
