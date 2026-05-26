# Sample Board Cyber Report &mdash; Q2 2026

> **About this document.** A complete, defensible quarterly board cyber report for a fictional mid-cap financial services firm, **Atlas Bancorp** ($4.8B revenue, 14,000 employees, US and UK operations, retail banking + small-business lending). The numbers and incidents are constructed to be realistic and internally consistent against the program's metric catalog, risk appetite, and reporting templates. Use it as a template for your own pack &mdash; replace company, names, and figures.
>
> The structure follows [`../docs/board-reporting-examples.md`](../docs/board-reporting-examples.md) §4. The visual artifacts referenced (heatmap, executive dashboard) live elsewhere in the repository and would in practice be embedded as screenshots in the board PDF.

---

## Cover

```
ATLAS BANCORP
Quarterly Cyber Risk Report — Q2 2026
For the Audit Committee of the Board of Directors
Prepared by:  Office of the Chief Information Security Officer
Pack date:    2026-05-25 (covering Q2 to date: April–May 2026)
Reporting period close: 2026-05-31
Distribution: Audit Committee · CEO · CFO · General Counsel · Chief Risk Officer
Classification: Confidential — Board Distribution Only
Pack version: 2026-Q2 v1.0
```

---

## Slide 1 &mdash; Executive Summary

**Cyber risk this quarter: inside appetite. Composite cyber risk score 31 (Amber), down 3 points QoQ.**

| Key changes since last quarter |
|---|
| **Phishing simulation click rate** improved from 8.9% (Red) to 6.4% (Amber) following targeted training in Finance and HR, the two business units that drove the prior-quarter spike. |
| **Critical vulnerabilities on internet-facing assets** open >7 days fell from 18 to 6, after a focused remediation sprint and the externalized-asset cleanup completed in March. |
| **TPRM remediation backlog** deteriorated &mdash; two critical vendors (one payments processor, one workforce management SaaS) are now overdue on committed remediations. Treatment plan attached; we have engaged vendor leadership and are escalating contractually. |

**Open incidents requiring board awareness:** zero.

**Asks of the committee:** None this quarter. Preview of FY27 cyber budget submission will appear in the Q4 pack.

---

## Slide 2 &mdash; Risk Posture (Heatmap)

[Visual: 5×5 heatmap from [`../heatmaps/risk-heatmap.html`](../heatmaps/risk-heatmap.html) embedded as a PNG]

**Top 6 enterprise cyber risks** plotted on residual likelihood × impact:

| # | Risk | Position | QoQ movement | Treatment status |
|---|---|---|---|---|
| 1 | Ransomware on critical infrastructure | Likely × Moderate (12) &mdash; **High band, outside appetite** | Down from Likely × Major (16) | In progress, on track |
| 2 | Third-party data breach | Possible × Moderate (9) &mdash; Medium band | Flat | **Overdue** &mdash; see Slide 4 |
| 3 | Privilege escalation in cloud | Possible × Major (12) &mdash; **High band, outside appetite** | Flat in score; positive direction below the line | On track |
| 4 | Insider data exfiltration | Unlikely × Moderate (6) &mdash; Medium band | Down from Possible × Moderate (9) two quarters ago | On track |
| 5 | Critical vendor outage | Unlikely × Major (8) &mdash; Medium band | Up from Unlikely × Moderate (6) | At risk |
| 6 | DDoS on customer portal | Rare × Major (4) &mdash; Low band | Flat | On track |

**Risks outside appetite:** Two (Risks 1 and 3). Both have ratified treatment plans with target reductions by Q4 2026.

---

## Slide 3 &mdash; Key Indicators

The eight board-tier metrics. Trend column shows QoQ direction; band reflects current status against the threshold methodology in [`../docs/threshold-methodology.md`](../docs/threshold-methodology.md).

| # | Metric | This Q | Last Q | Δ | Band | Direction |
|---|---|---|---|---|---|---|
| 1 | Composite cyber risk score | 31 | 34 | &minus;3 | Amber | ▼ Better |
| 2 | Critical vulns on internet-facing >7 days | 6 | 18 | &minus;12 | Amber | ▼ Better |
| 3 | Mean time to contain (hours) | 3.7 | 6.0 | &minus;2.3 | **Green** | ▼ Better |
| 4 | % privileged accounts with MFA | 99.7% | 98.9% | +0.8 pp | **Green** | ▲ Better |
| 5 | Phishing simulation click rate | 6.4% | 8.9% | &minus;2.5 pp | Amber | ▼ Better |
| 6 | Public cloud storage with data | 0 | 2 | &minus;2 | **Green** | ▼ Better |
| 7 | % critical vendors with current assessment | 89.6% | 94.7% | &minus;5.1 pp | **Red** | ▼ Worse |
| 8 | Open cyber audit findings | 2 | 2 | &mdash; | Amber | → Flat |

Six of eight indicators improved this quarter. The deterioration on **TPM-001 (vendor coverage)** is the principal watchpoint and is connected to the third-party risks profiled on Slide 4.

---

## Slide 4 &mdash; Treatment Plans

The treatment plans the committee is asked to be aware of this quarter.

### 4.1 Third-party data breach (Risk 2) &mdash; Treatment plan OVERDUE

**Plan owner:** Olivia Reyes, Third-Party Risk Management Lead.

**Original target close:** 2026-05-15. **Revised target close:** 2026-06-30.

**Current state.** Two critical vendors with overdue remediation actions:

- **Vendor A** (payments processor) &mdash; outstanding remediations on logging coverage and access-review cadence; we have engaged the vendor's CISO directly and the matter is at executive escalation.
- **Vendor B** (workforce management SaaS) &mdash; outstanding remediations on encryption-at-rest configuration and incident notification SLA; we have invoked the contractual remediation clause and the matter is with their account team.

**Compensating controls during the gap.** Egress monitoring increased on both vendor integrations; sensitive data flow to Vendor B paused for the duration; alternate vendor identified for Vendor A in case enforcement is required.

**Why this is being highlighted.** Sustained overdue treatment plans against critical vendors are an audit committee priority, and the metric TPM-001 has crossed into Red as a direct consequence. The Audit Committee is asked to note (no decision required).

### 4.2 Critical vendor outage (Risk 5) &mdash; AT RISK

**Plan owner:** TPRM Lead with Engineering co-ownership. Target close 2026-09-15.

**Current state.** Multi-vendor strategy approved Q1 2026 (committee was notified). RFP in flight for an alternate payments processor; selection by end of Q3 2026 with parallel operation through Q4. Live failover test scheduled for Q3.

**Why AT RISK.** The principal vendor's operational difficulties (publicly reported in industry trade press in late April) have increased our concentration-risk concern faster than our diversification timeline; we are evaluating whether to compress the diversification schedule.

### 4.3 Ransomware on critical infrastructure (Risk 1) &mdash; ON TRACK

**Plan owner:** CISO. Target close 2026-09-30.

**Current state.** Privileged-access workstation rollout 70% complete (was 45% at last report). Offline backup test program launched in April; first quarterly restore test successful (recovery time within SLO). Remaining work: complete PAW rollout to the Legacy Banking Platform operators (Q3) and extend offline backup testing to the data warehouse tier (Q3&ndash;Q4).

---

## Slide 5 &mdash; Incidents and Near-Misses

**Reportable security incidents in the quarter:** 1 (one). Severity 3 (Medium), contained.

| Date | Brief | Severity | Customer impact | Lessons |
|---|---|---|---|---|
| 2026-04-12 | Misconfigured S3 bucket discovered with quarterly internal reports; bucket was not public but was accessible to broader-than-intended internal audience. Detection by the new DSPM scanner. | Sev-3 (Medium) | None &mdash; no external exposure; no regulated data | Tightened guardrails on bucket provisioning; mandatory peer review on access policy changes |

**Near-misses logged this quarter:** 4 (four). All Sev-4. Trends: 3 of 4 involve phishing-derived credential attempts blocked at MFA; the fourth involves a vendor-side incident at a non-critical vendor with no impact to us.

**Comparable industry incidents:** The cybersecurity press reported one peer-bank ransomware incident in April resulting in five-day disruption to small-business banking services. We have completed an "is that us?" analysis: the threat actor's reported TTPs are within our defended scope; we are not currently exposed in the manner reported. Findings documented in the post-incident comparable review.

---

## Slide 6 &mdash; Program Initiatives Status

The cyber program's calendar commitments to the board and their status.

| Initiative | Committed | Status | Notes |
|---|---|---|---|
| Privileged-access workstation rollout | Q3 2026 | **On track** | 70% complete |
| Offline backup testing program | Q2 2026 launch | **Delivered** | First test successful |
| Cloud security posture management coverage | Q2 2026 100% | **Delivered** | 100% coverage achieved Q1; sustained |
| Externalized asset inventory + remediation sprint | Q2 2026 | **Delivered** | Critical vulns on internet-facing assets down 67% |
| Phishing-resistant authentication for high-risk groups | Q3 2026 | **On track** | Finance and HR migration in flight |
| Insider risk program (UEBA + HR coordination) | Q1 2026 | **Delivered** | Year-2 expansion in Q4 2026 |
| TPRM remediation acceleration | Q2 2026 | **Slipped** | Treatment plan revised to 2026-06-30; see Slide 4 |
| FY27 cyber budget submission | Q4 2026 | On track | Preview to committee Q4 2026 |

---

## Slide 7 &mdash; Regulatory and Audit

### 7.1 Open cyber audit findings

Two findings open, both Amber (not material individually; aggregate posture acceptable):

| Finding | Owner | Original date | Target close | Status |
|---|---|---|---|---|
| Logging coverage on legacy banking platform incomplete | Daniel Hahn (GRC) | 2025-09 | 2026-07-31 | On track |
| DR test cadence on tier-2 systems below policy | Daniel Hahn (GRC) | 2025-11 | 2026-07-31 | On track |

### 7.2 Regulatory matters

- **OCC** &mdash; routine cybersecurity examination concluded in February; no MRA or matter requiring board attention. Final examination report received April 2026; on file.
- **PRA / FCA (UK)** &mdash; Operational Resilience attestation submitted on schedule. No follow-up.
- **State regulators** &mdash; no open inquiries.
- **GDPR / UK DPA** &mdash; one routine inquiry from a data subject access request escalation, handled within window.
- **SEC** &mdash; no Item 1.05 disclosures triggered this quarter.

### 7.3 Forward-looking regulatory

- **DORA enforcement** (Jan 2025; we are in scope for UK operations) &mdash; remediation against initial gap assessment is on track; quarterly status report in the operational risk pack.
- **NYDFS Part 500 amendment** &mdash; conformance project complete; next-cycle attestation due Q4 2026.

---

## Slide 8 &mdash; Asks of the Board

**None this quarter.**

Preview: in the Q4 2026 pack we will bring forward the FY27 cyber budget request, which is expected to be in line with prior-year baseline with a modest increase to fund the multi-vendor payments diversification (see Risk 5).

---

## Appendix A &mdash; Risk appetite reminder

The committee-approved cyber risk appetite, restated for context:

| Category | Appetite | Q2 2026 posture |
|---|---|---|
| Confidentiality | Minimal | Inside appetite (Amber: vendor coverage, phishing) |
| Integrity | Averse | Inside appetite |
| Availability | Cautious | Inside appetite |
| Privacy | Minimal | Inside appetite |
| Regulatory | Averse | At tolerance (TPM coverage in Red) |
| Reputational | Minimal | Inside appetite |

Quantitative thresholds and full appetite statement: [`../docs/risk-appetite-framework.md`](../docs/risk-appetite-framework.md).

---

## Appendix B &mdash; Indicators not on the board page

The full executive scorecard (24 indicators) is in the operational pack accessible via the Audit Committee portal. The indicators above this line are the subset surfaced to the board; the rest are managed at the executive risk forum.

---

## Appendix C &mdash; Methodology references

- KPI/KRI methodology: [`../docs/kpi-kri-methodology.md`](../docs/kpi-kri-methodology.md)
- Risk appetite framework: [`../docs/risk-appetite-framework.md`](../docs/risk-appetite-framework.md)
- Metric definitions catalog: [`../docs/metric-definitions.md`](../docs/metric-definitions.md)
- Threshold methodology: [`../docs/threshold-methodology.md`](../docs/threshold-methodology.md)
- Reporting examples and templates: [`../docs/board-reporting-examples.md`](../docs/board-reporting-examples.md)
- Heatmap methodology: [`../heatmaps/README.md`](../heatmaps/README.md)
- Dashboard specifications: [`../dashboards/`](../dashboards/)

---

## Appendix D &mdash; Sign-off

| Role | Name | Signature | Date |
|---|---|---|---|
| Chief Information Security Officer | [Name] | | 2026-05-25 |
| Chief Risk Officer (concurrence) | [Name] | | 2026-05-25 |
| General Counsel (concurrence) | [Name] | | 2026-05-25 |
| Audit Committee Chair (acknowledgment) | [Name] | | [Meeting date] |

---

## Speaker notes (for the CISO &mdash; not in distributed pack)

**Opening (Slide 1):** Lead with the appetite check: "We are inside appetite this quarter, composite risk score down to 31, and I want to spend most of our time on three things: what improved, what didn't, and one watchpoint."

**Risk posture (Slide 2):** Spend 90 seconds. Walk Risk 1 (ransomware) as the success story &mdash; "the PAW rollout and offline backups are doing what we promised the committee last year." Walk Risk 2 (third-party) as the deterioration &mdash; "vendor remediation is overdue; here's why and what we're doing." Don't dwell on the rest unless asked.

**Indicators (Slide 3):** Don't read the table. Note that six of eight improved, that the deterioration on vendor coverage is connected to Risk 2 on the prior slide, and that the table is in the pack for reference.

**Treatment plans (Slide 4):** This is where most of the discussion will happen. Be ready to answer:
- "What if we lose Vendor A entirely?" &mdash; have the alternate-vendor name and switchover timing ready.
- "Why is the ransomware treatment a year long?" &mdash; legacy platform constraints; PAW deployment touches 40 control-room operators; staged rollout to avoid operational disruption.

**Incidents (Slide 5):** The S3 bucket incident is a story of detection working. Lead with that. Don't apologize for a Sev-3; explain what the new DSPM control did.

**Initiatives (Slide 6):** Don't walk every row. Note the green deliveries (briefly), the one slip (TPRM), and that we are accelerating where the watchpoint requires it (Risk 5).

**Regulatory (Slide 7):** A line each. The OCC matter is the most important note (clean exam). The forward-looking DORA point will get a question; have one sentence on overall posture (~75% of gap closed).

**Asks (Slide 8):** "None this quarter" is the answer. If asked why we haven't pre-warned about FY27 budget more, the answer is that the budget cycle starts in earnest in September; we will be back in Q4.

**Q&A preparation.** Likely questions and ten-second answers ready:
1. "Are we keeping pace with peers?" &mdash; cite the M-Trends 2026 industry data; we are above median on detection, at median on response.
2. "What about AI risk?" &mdash; brief reference to the AI Asset Governance Framework being adopted in parallel by the Chief AI Officer; full update at the Q4 joint AI-cyber discussion already on the committee calendar.
3. "Anything we should worry about that's not in the pack?" &mdash; the honest answer: TPM-001 is the watchpoint; everything else is either being addressed or within appetite. Do not invent a worry to look thoughtful.

---

*This pack is the source material for the verbal narrative the CISO delivers. The verbal narrative is the message; the pack is the support.*
