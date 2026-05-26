# KPI / KRI Methodology

The methodology this program uses to design, govern, and retire cybersecurity metrics. Aligned to **ISO/IEC 27004:2016**, **NIST SP 800-55r2**, and the **NIST Cybersecurity Framework 2.0**.

If the rest of the repository is the *what*, this document is the *how*.

---

## Table of Contents

1. [What we measure and why](#1-what-we-measure-and-why)
2. [KPI vs KRI](#2-kpi-vs-kri)
3. [Lagging vs leading indicators](#3-lagging-vs-leading-indicators)
4. [The ISO 27004 measurement construct](#4-the-iso-27004-measurement-construct)
5. [The metric design checklist](#5-the-metric-design-checklist)
6. [Reporting tiers and cadence](#6-reporting-tiers-and-cadence)
7. [Metric lifecycle &mdash; propose, review, retire](#7-metric-lifecycle--propose-review-retire)
8. [Governance of the metrics program](#8-governance-of-the-metrics-program)
9. [Common failure modes](#9-common-failure-modes)
10. [References](#10-references)

---

## 1. What we measure and why

Cybersecurity metrics exist to drive **three decisions** &mdash; nothing else.

1. **Is our exposure inside the risk appetite the board has approved?**
2. **Where are we spending effort that is not changing the outcome?**
3. **What changed since last period, and what does that change mean for next period?**

Every metric in the catalog earns its place by serving at least one of these decisions. Metrics that fail this test &mdash; activity counts that no one acts on, dashboards no one opens &mdash; are retired (see §7).

This is the discipline that distinguishes a *metrics program* from a *report-pile*. A metrics program produces decisions. A report-pile produces meetings.

---

## 2. KPI vs KRI

The two terms are routinely conflated. The distinction is load-bearing.

| Aspect | **KPI** &mdash; Key Performance Indicator | **KRI** &mdash; Key Risk Indicator |
|---|---|---|
| Question answered | How well did the control or process perform? | How exposed are we to a specific risk right now? |
| Orientation | Backward-looking, historical | Forward-looking, predictive |
| Owner | Process / control owner | Risk owner |
| Trigger when off | "Improve operational performance" | "Reassess risk; escalate if outside appetite" |
| Example | % critical vulnerabilities remediated within SLA | Number of unpatched critical CVEs on internet-facing assets |
| Reporting cadence | Operational / executive | Executive / board |
| Threshold language | Target (achieved / not achieved) | Appetite (within / outside) |

**A KPI measures effectiveness of the program.** A KRI measures **the exposure the program is supposed to be managing**.

A worked pair:

- **KPI:** "98% of phishing simulations reported within 1 hour by the security-aware population." Measures whether awareness training is working.
- **KRI:** "Number of users who clicked a credential-harvesting link in the last 30 days." Measures whether the organization is exposed to a real attack tomorrow.

You need both. If you report only the KPI, you can have a beautiful training program and a series of breaches. If you report only the KRI, you can have flatline risk and no insight into why or what's improving it.

---

## 3. Lagging vs leading indicators

A second dimension every metric falls on:

- **Lagging indicators** describe outcomes that have already occurred. They are the easiest to measure (the event already happened) and the least useful for steering (you cannot change what's behind you). Examples: incidents per quarter; mean time to recover; cost of breach.
- **Leading indicators** describe conditions that, by historical or causal analysis, predict future outcomes. They are harder to measure and harder to validate, but they are the metrics that let you steer. Examples: % of crown-jewel systems with multi-factor authentication; average age of unpatched critical vulnerabilities; phishing simulation click rate.

A healthy catalog is roughly **70% leading / 30% lagging**. A program weighted toward lagging metrics tells you what already went wrong; a program weighted toward leading metrics tells you what is about to go wrong, while you can still act.

The metric catalog tags every entry as lagging or leading, and the threshold methodology assigns lagging metrics tighter response SLAs (because by definition you're already late).

---

## 4. The ISO 27004 measurement construct

ISO/IEC 27004:2016 §6.3 defines a measurement construct that this program adopts as the unit of design. Every metric in the catalog is specified against this construct. The construct has six elements:

| Element | Plain-English meaning | Example |
|---|---|---|
| **Object of measurement** | What is being measured | Internet-facing servers |
| **Attribute** | The property of the object being measured | Patch state for critical CVEs |
| **Measurement method** | How the attribute is observed | Vulnerability scanner output, deduplicated |
| **Base measure** | A directly observed number | Count of unpatched critical CVEs |
| **Derived measure** | A function of one or more base measures | (Unpatched critical CVEs / total) × 100 |
| **Indicator** | The decision-relevant signal with thresholds attached | % unpatched criticals > 5% → Amber |

The catalog (`docs/metric-definitions.md`) renders each metric in this form. The discipline is what makes the metrics auditable and reproducible &mdash; an external party can read the spec and arrive at the same number you reported.

---

## 5. The metric design checklist

Before a new metric is admitted to the catalog, the proposer answers the following. Failing any item is grounds to reject the metric and rework it.

### 5.1 Decision relevance

- [ ] What decision will this metric drive? Name one.
- [ ] Who makes that decision? Name a role.
- [ ] At what threshold value would that role take action?
- [ ] What action would they take?

If the answer to any of these is "it's interesting" or "we'd want to know," the metric does not belong in the catalog. It belongs in operational telemetry.

### 5.2 Measurability

- [ ] What is the data source?
- [ ] Is the data source the system of record, or is it a derivative?
- [ ] What is the measurement frequency?
- [ ] What is the measurement latency (time from event to availability)?
- [ ] What is the known error margin?
- [ ] Is the metric reproducible by an independent team from the same data?

### 5.3 Stability and gamability

- [ ] Can the metric be improved without improving the underlying risk? (If yes, it is gameable; redesign.)
- [ ] Does the metric depend on a denominator that changes faster than the numerator? (If yes, the ratio is noise.)
- [ ] Will normal seasonal variation make the metric oscillate across threshold bands? (If yes, the thresholds need rolling baselines.)
- [ ] Is the population stable? (Adding or removing many assets can swing the number for non-risk reasons.)

### 5.4 Comparability

- [ ] Is the metric defined the same way it was last quarter?
- [ ] If the definition changed, is the change documented in the changelog?
- [ ] Is the metric defined the same way it is in the industry benchmark we cite (if any)?

### 5.5 Aggregation

- [ ] Can the metric be broken down by business unit, geography, asset class, or other dimensions executives will ask about?
- [ ] Does roll-up math work? (Sum of business unit numerators / sum of denominators = enterprise number?)

### 5.6 Ownership

- [ ] Who owns the underlying control or process?
- [ ] Who owns the metric data quality?
- [ ] Who owns the threshold setting?
- [ ] Who owns the executive narrative when the metric is in Amber or worse?

---

## 6. Reporting tiers and cadence

Different audiences need different signals at different rhythms. The catalog supports three reporting tiers; every metric is tagged for at least one.

| Tier | Audience | Cadence | Signal density | Format |
|---|---|---|---|---|
| **Operational** | Security operations, IT operations, control owners | Daily / weekly | High &mdash; raw counts, time series, granular slices | Live dashboards, alerts |
| **Executive** | CISO, CIO/CTO, senior risk and audit leadership | Monthly | Medium &mdash; rolled-up indicators with trends and exception lists | Monthly scorecard, monthly risk committee |
| **Board** | Board / audit / risk committee | Quarterly (or semi-annually) | Low &mdash; small set of high-signal indicators, narrative-driven | Board pack, heatmap, two-to-three slides |

**Translation discipline**: the same underlying telemetry feeds all three tiers, but the framing changes. The board does not need vulnerability counts; it needs to know whether vulnerability exposure on crown-jewel systems is inside risk appetite, what changed this quarter, and what we are doing about it.

A metric reported to the board MUST also be reported to the executive tier (so the executive is never surprised by what the board sees). A metric reported only to the operational tier MAY be aggregated into an executive metric, but its raw form does not travel upward.

---

## 7. Metric lifecycle &mdash; propose, review, retire

Metrics are not free. Every metric carries cost in data engineering, dashboard real estate, and reader attention. The program runs an explicit lifecycle.

### 7.1 Propose

A metric is proposed against the design checklist in §5. The metrics governance forum (§8) reviews monthly. Approved metrics go into the catalog with a target effective date.

### 7.2 Pilot

New metrics run in a **pilot tier** (operational only, no executive or board exposure) for at least one quarter. During the pilot, the program collects:

- Data quality issues.
- False positive / false negative rates against ground truth where measurable.
- Reader feedback on whether the metric drives decisions.

### 7.3 Promote

After the pilot, the forum decides: promote to executive tier, keep at operational tier, or retire. Promotion to executive requires a successful pilot. Promotion to the board tier requires sustained executive use and demonstrated decision relevance.

### 7.4 Review

Every metric is reviewed annually. A metric that has been Green for four quarters in a row without exception is a candidate for **retirement** (it is no longer informative) or for **threshold tightening** (the current threshold is not exercising the metric).

### 7.5 Retire

Retired metrics are documented in the catalog's archive section with the reason for retirement. The data may continue to be collected if useful operationally, but the metric is no longer reported.

### 7.6 The 7 ± 2 rule for executive and board tiers

Cognitive load matters at the top of the organization. The program targets:

- **Operational tier**: any number, organized by domain. Width is fine; readers consult the dashboard for a specific question.
- **Executive tier**: 15&ndash;25 metrics in the monthly scorecard. Readers consume the whole page.
- **Board tier**: **7 ± 2 metrics**, supported by the heatmap and a narrative. Readers consume the page in two minutes.

Adding a metric to the board tier requires removing a metric from the board tier. The board tier does not grow.

---

## 8. Governance of the metrics program

The metrics program needs governance. Without it, metrics multiply (everyone has a favorite), thresholds drift (everyone wants their metric Green), and the catalog becomes incoherent.

### 8.1 Metrics forum

A standing monthly forum chaired by the Director of Cybersecurity (or equivalent). Members:

- Heads of each metric domain (Identity, Endpoint, Network, Data, App, Cloud, TPRM, IR, Vuln, Awareness, Compliance).
- GRC lead.
- Data engineering lead.
- A rotating representative from a business unit.

Standing agenda:
- New metric proposals.
- Threshold reviews.
- Data-quality incidents from the prior month.
- Metrics with sustained Amber/Red status and their treatment plans.
- One metric deep-dive per meeting (rotating).

### 8.2 Roles

| Role | Responsibility |
|---|---|
| **Metrics program owner** | Accountable for the catalog, the methodology, the workbook, and the dashboards. Director-level. |
| **Domain metric owners** | Accountable for the definition, data source, and quality of metrics in their domain. |
| **Control / process owner** | Accountable for the underlying control performance the KPI measures. |
| **Risk owner** | Accountable for the exposure the KRI measures and for treatment decisions. |
| **Data engineering** | Accountable for the pipelines that produce the metrics. |
| **GRC** | Accountable for ensuring metric thresholds align with risk appetite and that breach escalation works. |
| **Internal audit (third line)** | Accountable for independent assurance over the program's effectiveness. |

### 8.3 Data quality

A metric is only as good as its data. The program requires, for every metric:

- A named system of record.
- A defined pipeline with version control.
- A reconciliation procedure (a way to validate the number against a second source where possible).
- A data quality score (completeness, freshness, accuracy) reviewed quarterly.
- A documented exclusion list (assets, accounts, environments deliberately not in scope and why).

Metrics whose data quality drops below a defined floor are flagged in the scorecard and suspended from reporting until remediated.

### 8.4 Change control

Changes to a metric definition, formula, threshold, or scope are tracked in the catalog's changelog. Material changes (anything that breaks comparability with the prior period) require:

- A note in the next executive scorecard explaining the change.
- A re-baseline of historical data where feasible.
- An explicit acknowledgment if comparison to prior periods is no longer valid.

---

## 9. Common failure modes

Patterns to watch for, because we have seen each of them break otherwise serious metrics programs:

**1. Vanity creep.** A metric is added because it makes the program look good (blocked attacks, training completion). It survives a year of quarterly reviews because no one wants to remove the friendly number. Counter: a metric must drive a decision (§5.1).

**2. Gamification by control owners.** A control owner whose performance is measured by a metric finds a way to improve the metric without improving the underlying risk (excluding noisy assets, redefining "critical," increasing the denominator). Counter: independent data lineage and the gamability check (§5.3).

**3. Threshold drift.** Amber bands quietly widen to keep the dashboard green. Counter: thresholds are set annually based on appetite, not based on current performance (see `docs/threshold-methodology.md`).

**4. Indicator inflation.** The board scorecard grows from 7 to 12 to 20 metrics because every domain wants representation. Counter: the 7±2 rule (§7.6).

**5. Apples-to-oranges aggregation.** Enterprise number is the average of business-unit numbers, even though the BUs have different denominators. Counter: aggregation rules in §5.5 enforce sum-of-numerators / sum-of-denominators.

**6. Dashboard as endpoint.** A polished dashboard exists; no one acts on it. Counter: every metric in Amber/Red has a named treatment plan with an owner and a date.

**7. Operational telemetry leaks upward.** SOC dashboards forwarded to the audit committee. Counter: the reporting-tier discipline in §6.

**8. Metric without a denominator.** "We had 47 incidents" &mdash; out of how many opportunities? Counter: ratios over counts for executive reporting.

**9. "If we measure it, we'll know."** Counter: the design checklist requires a stated decision and threshold before a metric is built. No decision, no metric.

**10. Single-source dependency.** A metric depends on one tool, and when the tool changes vendors the metric breaks. Counter: data lineage documentation includes the system of record AND any alternate sources.

---

## 10. References

- ISO/IEC 27004:2016, *Information security management &mdash; Monitoring, measurement, analysis and evaluation*.
- NIST SP 800-55r2, *Measurement Guide for Information Security*, August 2024.
- NIST Cybersecurity Framework 2.0, February 2024.
- NIST SP 800-39, *Managing Information Security Risk*.
- The Open Group. *Open FAIR Body of Knowledge*.
- Hubbard, D. *How to Measure Anything in Cybersecurity Risk*, 2nd ed., Wiley, 2023.
- Jaquith, A. *Security Metrics: Replacing Fear, Uncertainty, and Doubt*, Addison-Wesley, 2007.
- CIS. *Critical Security Controls v8.1 &mdash; Metrics and Reporting*.

---

*This methodology is the foundation. Every other artifact in this repository &mdash; the catalog, the dashboards, the workbook, the board examples &mdash; assumes it.*
