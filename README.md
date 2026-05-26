# Cybersecurity Risk Metrics Program

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen.svg)]()
[![Aligned](https://img.shields.io/badge/Aligned-NIST%20CSF%202.0%20%E2%80%A2%20ISO%2027004%20%E2%80%A2%20FAIR-success.svg)]()

An end-to-end **Cybersecurity Risk Metrics Program** designed for security leaders who need to brief executives and boards on cyber risk in business terms. The repository contains the methodology, metric catalog, executive dashboards, board reporting examples, threshold logic, heatmaps, Power BI build pack, and Excel templates that a CISO or Director of Security needs to stand up a credible metrics function in one quarter.

Built for the conversation that always comes up in a director-level interview:

> *"How would you measure cybersecurity risk and report it to the board?"*

This repository is the answer, fully worked.

---

## Table of Contents

- [Why this exists](#why-this-exists)
- [Who it is for](#who-it-is-for)
- [What's in the box](#whats-in-the-box)
- [Repository layout](#repository-layout)
- [The metrics taxonomy at a glance](#the-metrics-taxonomy-at-a-glance)
- [Quick start](#quick-start)
- [How the artifacts fit together](#how-the-artifacts-fit-together)
- [Frameworks this program aligns to](#frameworks-this-program-aligns-to)
- [Use cases](#use-cases)
- [Contributing](#contributing)
- [License](#license)
- [References](#references)

---

## Why this exists

Most security metrics programs fail in one of three predictable ways:

1. **Vanity metrics.** Counts of blocked emails, signatures pushed, tickets closed. Activity, not outcome. The board falls asleep.
2. **Risk without context.** "We have 4,217 critical vulnerabilities." OK &mdash; up or down? Inside or outside risk appetite? On what assets? So what?
3. **Operational telemetry sent unfiltered to executives.** Page-after-page SOC dashboards forwarded to the audit committee. Nobody reads them; nobody can act on them.

The fix is not more dashboards. The fix is a small set of decision-relevant indicators, anchored in a stated **risk appetite**, with explicit **thresholds**, **owners**, and **escalation paths** &mdash; reported at the cadence and level of detail appropriate to each audience.

This repository is an opinionated, end-to-end implementation of that fix.

---

## Who it is for

- **Directors and senior managers of cybersecurity** building or rebuilding a metrics program.
- **CISOs and deputy CISOs** preparing for board, audit committee, or risk committee reporting.
- **GRC and risk teams** translating cyber telemetry into enterprise risk language.
- **Candidates interviewing for director-level security roles** &mdash; the artifacts here are explicitly designed to demonstrate that you can think about risk like an executive, not just like an engineer.

---

## What's in the box

| Capability | Artifact |
|---|---|
| KPI / KRI methodology | [`docs/kpi-kri-methodology.md`](docs/kpi-kri-methodology.md) |
| Risk appetite framework | [`docs/risk-appetite-framework.md`](docs/risk-appetite-framework.md) |
| Metric definitions catalog (50+ metrics) | [`docs/metric-definitions.md`](docs/metric-definitions.md) |
| Threshold methodology | [`docs/threshold-methodology.md`](docs/threshold-methodology.md) |
| Board reporting examples | [`docs/board-reporting-examples.md`](docs/board-reporting-examples.md) |
| Executive dashboard spec | [`dashboards/executive-dashboard-spec.md`](dashboards/executive-dashboard-spec.md) |
| Board dashboard spec | [`dashboards/board-dashboard-spec.md`](dashboards/board-dashboard-spec.md) |
| Power BI build pack (data model, DAX, layout) | [`dashboards/powerbi-build-pack/`](dashboards/powerbi-build-pack/) |
| Interactive Power BI mockup (HTML) | [`dashboards/powerbi-build-pack/executive-dashboard-mockup.html`](dashboards/powerbi-build-pack/executive-dashboard-mockup.html) |
| Risk heatmap (5x5) interactive | [`heatmaps/risk-heatmap.html`](heatmaps/risk-heatmap.html) |
| Heatmap methodology | [`heatmaps/README.md`](heatmaps/README.md) |
| Sample board report | [`examples/sample-board-report.md`](examples/sample-board-report.md) |
| Excel metrics workbook (multi-sheet) | [`templates/metrics-workbook.xlsx`](templates/metrics-workbook.xlsx) |

---

## Repository layout

```
Cybersecurity-Risk-Metrics-Program/
├── README.md                                     # You are here
├── CONTRIBUTING.md
├── LICENSE                                       # Apache 2.0
├── SECURITY.md
├── .gitignore
├── docs/
│   ├── kpi-kri-methodology.md                    # Theory of metrics
│   ├── risk-appetite-framework.md                # Appetite / tolerance / capacity
│   ├── metric-definitions.md                     # The catalog
│   ├── threshold-methodology.md                  # How thresholds are set
│   └── board-reporting-examples.md               # What goes upstairs
├── dashboards/
│   ├── executive-dashboard-spec.md
│   ├── board-dashboard-spec.md
│   └── powerbi-build-pack/
│       ├── README.md                             # Build instructions
│       ├── data-model.md                         # Star schema for Power BI
│       ├── dax-measures.md                       # Full DAX library
│       ├── visual-layout.md                      # Page-by-page layout spec
│       ├── sample-data.csv                       # Loadable seed data
│       └── executive-dashboard-mockup.html       # Visual reference
├── heatmaps/
│   ├── README.md                                 # Heatmap methodology
│   └── risk-heatmap.html                         # Interactive 5x5
├── templates/
│   └── metrics-workbook.xlsx                     # Catalog + tracker + scorecard + heatmap + risk register
└── examples/
    └── sample-board-report.md                    # A complete worked example
```

---

## The metrics taxonomy at a glance

The catalog is organized into **eleven domains**. Each domain has lagging (KPI) and leading (KRI) indicators. Each metric has a defined owner, data source, formula, target, and threshold band (Green / Amber / Red / Critical).

| Domain | Example KPI | Example KRI |
|---|---|---|
| Identity & access | % privileged accounts with MFA | Stale privileged accounts (>90 days) |
| Endpoint security | % endpoints with EDR healthy | Endpoints missing the last 2 critical patches |
| Network security | % egress traffic to high-risk destinations | Days since last firewall rule review |
| Data protection | % crown-jewel data classified | Sensitive data discovered in unsanctioned locations |
| Application security | % production apps with SAST in CI | Critical vulns aging > SLA |
| Cloud security | % cloud accounts compliant to baseline | Public storage buckets containing data |
| Third-party risk | % critical vendors with current assessment | Critical vendors with overdue remediation |
| Incident response | Mean time to detect / contain / recover | Incidents reopened within 30 days |
| Vulnerability mgmt | % criticals remediated within SLA | Backlog volume trend |
| Awareness & culture | Phishing simulation report rate | Repeat phishing offenders |
| Compliance & governance | Audit findings overdue | Control exceptions outstanding > 90 days |

Full definitions in [`docs/metric-definitions.md`](docs/metric-definitions.md). All 50+ metrics also live in the Excel workbook for tracking.

---

## Quick start

This is a documentation-and-templates program; there is no runtime to install. The fastest path to value:

1. **Read the methodology.** [`docs/kpi-kri-methodology.md`](docs/kpi-kri-methodology.md) → [`docs/risk-appetite-framework.md`](docs/risk-appetite-framework.md). Half an hour total.
2. **Open the workbook.** [`templates/metrics-workbook.xlsx`](templates/metrics-workbook.xlsx). Five sheets: catalog, KPI tracker, executive scorecard, 5x5 heatmap, risk register. Adapt owners and targets to your environment.
3. **Pick your reporting tier.** Operational (weekly), executive (monthly), board (quarterly). The dashboard specs in [`dashboards/`](dashboards/) show what each tier should contain.
4. **Build the Power BI report.** Follow [`dashboards/powerbi-build-pack/README.md`](dashboards/powerbi-build-pack/README.md). Open the HTML mockup alongside to see the target.
5. **Adapt the sample board report.** [`examples/sample-board-report.md`](examples/sample-board-report.md) is a complete, defensible quarterly board report. Replace the fictional company and numbers with your own.

A reasonable first 90 days: weeks 1&ndash;2 publish the risk appetite, weeks 3&ndash;4 stand up the catalog and confirm data sources, weeks 5&ndash;8 ship the operational and executive dashboards, weeks 9&ndash;12 deliver the first board report.

---

## How the artifacts fit together

The program is organized as four layers that read top-down:

```
┌────────────────────────────────────────────────────────────────────┐
│  LAYER 1 — APPETITE & STRATEGY                                     │
│    risk-appetite-framework.md  →  the board-approved boundary      │
└────────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌────────────────────────────────────────────────────────────────────┐
│  LAYER 2 — METHODOLOGY                                             │
│    kpi-kri-methodology.md   →  how metrics are designed            │
│    threshold-methodology.md →  how thresholds are set              │
└────────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌────────────────────────────────────────────────────────────────────┐
│  LAYER 3 — METRICS                                                 │
│    metric-definitions.md       →  the catalog (50+ metrics)        │
│    metrics-workbook.xlsx       →  the live tracking instrument     │
└────────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌────────────────────────────────────────────────────────────────────┐
│  LAYER 4 — REPORTING                                               │
│    executive-dashboard-spec.md │ board-dashboard-spec.md           │
│    powerbi-build-pack/         │ heatmaps/                         │
│    board-reporting-examples.md │ sample-board-report.md            │
└────────────────────────────────────────────────────────────────────┘
```

The board approves the **appetite** (Layer 1). The methodology (Layer 2) tells you how to construct metrics. The metrics (Layer 3) instrument the appetite. The reporting (Layer 4) makes the result legible to the audience.

---

## Frameworks this program aligns to

- **NIST Cybersecurity Framework 2.0** &mdash; metric domains map to GOVERN, IDENTIFY, PROTECT, DETECT, RESPOND, RECOVER.
- **ISO/IEC 27004:2016** &mdash; *Information security management &mdash; Monitoring, measurement, analysis and evaluation*. The methodology document follows the ISO 27004 measurement construct (object → attribute → method → indicator).
- **FAIR (Factor Analysis of Information Risk)** &mdash; the risk-appetite framework uses FAIR-style loss-magnitude framing where quantification is feasible.
- **NIST SP 800-55r2** &mdash; *Measurement Guide for Information Security*. Threshold methodology follows the 800-55 hierarchy of implementation / effectiveness / impact measures.
- **COSO ERM / ISO 31000** &mdash; risk appetite, tolerance, and capacity terminology is the COSO/ISO 31000 standard usage.

---

## Use cases

**Standing up a metrics program from zero.** Fork, adapt names and thresholds to your environment, brief your leadership, and you have a defensible v1 in one quarter.

**Preparing for a director-level interview.** The artifacts are designed to be walked through. Open the metric catalog, the risk appetite, the board report, and the heatmap during a portfolio interview &mdash; you have a complete narrative on how you'd measure and communicate cyber risk.

**Refreshing a stale program.** Replace your existing scorecard with the metric catalog; replace blocky operational dashboards with the executive layer; replace the activity-counting board deck with the sample board report structure.

**Preparing for first-time board reporting.** The sample board report is a working example of what a CISO presents to a board &mdash; in board language, not in SOC language.

**Mapping cyber risk to enterprise risk.** The risk appetite framework and heatmap connect cyber-specific signals to the same 5x5 grid the enterprise risk team uses, so cyber stops being an island.

---

## Contributing

Contributions welcome &mdash; corrections, additional metrics, sector-specific variants, integration recipes, and translations. See [`CONTRIBUTING.md`](CONTRIBUTING.md).

---

## License

Apache License 2.0. See [`LICENSE`](LICENSE).

---

## References

**Standards**

- NIST. *Cybersecurity Framework (CSF) 2.0*, February 2024.
- NIST SP 800-55r2, *Measurement Guide for Information Security*, August 2024.
- NIST SP 800-39, *Managing Information Security Risk*.
- ISO/IEC 27004:2016, *Information security management &mdash; Monitoring, measurement, analysis and evaluation*.
- ISO 31000:2018, *Risk management &mdash; Guidelines*.
- COSO. *Enterprise Risk Management &mdash; Integrating with Strategy and Performance*, 2017.

**Quantitative methods**

- The Open Group. *Open FAIR Body of Knowledge*. <https://www.opengroup.org/forum/security/risk>
- Hubbard, D. *How to Measure Anything in Cybersecurity Risk*, 2nd ed., Wiley, 2023.
- FAIR Institute. *FAIR-CAM (Controls Analytics Model)*.

**Reporting and governance**

- NACD. *Director's Handbook on Cyber-Risk Oversight*, current edition.
- WEF. *Principles for Board Governance of Cyber Risk*.
- SEC. *Cybersecurity Risk Management, Strategy, Governance, and Incident Disclosure* (final rule, July 2023).

---

*Maintained by Ernest Blankson. Issues and pull requests are welcome.*
