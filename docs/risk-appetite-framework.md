# Risk Appetite Framework

How the organization expresses, in words and numbers the board can act on, the amount of cyber risk it is willing to accept in pursuit of its objectives.

Aligned to **ISO 31000:2018**, **COSO ERM (2017)**, **NIST SP 800-39**, and **NIST CSF 2.0** (the GOVERN function).

---

## Table of Contents

1. [Why a risk appetite matters](#1-why-a-risk-appetite-matters)
2. [Capacity, appetite, tolerance &mdash; the three things people confuse](#2-capacity-appetite-tolerance--the-three-things-people-confuse)
3. [The cyber risk appetite statement](#3-the-cyber-risk-appetite-statement)
4. [Quantitative thresholds](#4-quantitative-thresholds)
5. [Cascading appetite into the metrics catalog](#5-cascading-appetite-into-the-metrics-catalog)
6. [Breach detection and escalation](#6-breach-detection-and-escalation)
7. [Appetite review cadence](#7-appetite-review-cadence)
8. [Worked example: a $5B financial services company](#8-worked-example-a-5b-financial-services-company)
9. [Common pitfalls](#9-common-pitfalls)
10. [References](#10-references)

---

## 1. Why a risk appetite matters

Cybersecurity is a discipline of trade-offs. Every control costs money, slows a process, or restricts a user. The board cannot make those trade-offs unless it has stated, in advance, **how much risk it is willing to accept** &mdash; in which categories, on which assets, against which threats. Without that statement:

- Every security investment debate becomes "is this enough?" with no defined "enough."
- Every metric is hard to interpret &mdash; is 4% Amber or Red?
- Every incident becomes a re-litigation of strategy in the heat of a crisis.

A published, board-approved risk appetite is the **contract** between security leadership and the board. The CISO operates within the contract; threshold breaches surface to the board; treatment decisions are made in calm time, not in incident time.

If your organization does not have a cyber risk appetite, drafting one is the highest-leverage thing you can do in your first quarter as a director.

---

## 2. Capacity, appetite, tolerance &mdash; the three things people confuse

| Concept | Definition (ISO 31000 / COSO usage) | Cyber example |
|---|---|---|
| **Risk capacity** | The maximum loss the organization can absorb without endangering its strategy, solvency, or stakeholders. A physical limit. | A breach that exposes >5M customer records would trigger material legal, regulatory, and reputational harm beyond the firm's loss-absorption capacity. |
| **Risk appetite** | The amount and type of risk the organization is **willing to seek or accept** in pursuit of its objectives. A strategic choice. | "We are willing to accept moderate cyber risk in customer-facing innovation, low cyber risk in payment processing, and minimal cyber risk in our trading systems." |
| **Risk tolerance** | The variation around appetite the organization will accept at the **operational** level. A working band. | "Critical vulnerabilities on internet-facing crown-jewel assets MUST be remediated within 7 days. We tolerate up to 5% breach of this SLA in a rolling 30-day window before escalation." |

Capacity is a fact. Appetite is a choice. Tolerance is a working band around that choice.

A good appetite statement sits comfortably **inside capacity** and is **operationalized** through tolerance bands that the metrics catalog measures.

---

## 3. The cyber risk appetite statement

The appetite statement is the document the board approves. It has two parts: a **qualitative** narrative the board can understand and quote, and a **quantitative** annex that operationalizes it.

### 3.1 Structure

```
1. Purpose and scope
2. Risk categories
3. Appetite by category (qualitative)
4. Quantitative thresholds (annex)
5. Review cadence
6. Approval and signoff
```

### 3.2 Risk categories

The program uses six cyber risk categories. They are deliberately stable across years so that appetite statements can be compared longitudinally.

| Category | What it covers |
|---|---|
| **Confidentiality** | Unauthorized disclosure of sensitive information. |
| **Integrity** | Unauthorized modification of information or systems. |
| **Availability** | Disruption of services or access to information. |
| **Privacy** | Processing of personal data in ways that violate law or expectation. |
| **Regulatory / legal** | Failure to meet binding security or privacy obligations. |
| **Reputational** | Loss of customer, partner, or market confidence as a result of a cyber event. |

### 3.3 The five-level appetite scale

Each category receives an appetite level from a five-level scale. Plain English, board-readable.

| Level | Statement | Operating implication |
|---|---|---|
| **Averse** | We will not accept this risk. | Where the risk cannot be eliminated, the activity is not pursued. |
| **Minimal** | We will accept this risk only where unavoidable and only with strong compensating controls. | Default control posture is the highest available. Exceptions require board approval. |
| **Cautious** | We accept limited, well-controlled exposure where it supports a strategic objective. | Risk-based control investment. Exceptions to standard control posture require executive risk-committee approval. |
| **Open** | We accept moderate exposure in pursuit of growth and innovation. | Lighter control posture where business case supports it. Exceptions handled at management level. |
| **Hungry** | We accept significant exposure to capture material upside. | Used sparingly; cyber rarely sits here outside specific innovation envelopes. |

### 3.4 A model statement

A worked example. Replace the language to fit your sector and your board's voice. Keep the structure.

> **Cyber Risk Appetite &mdash; Approved by the Board of Directors, [date]**
>
> The organization recognizes that cyber risk is intrinsic to digital operations. We will neither attempt to eliminate cyber risk &mdash; that would foreclose innovation &mdash; nor accept it indiscriminately. We hold the following appetite by category:
>
> 1. **Confidentiality of customer and employee data.** Appetite: **Minimal**. We will invest in controls commensurate with this stance and we will not pursue initiatives that would materially increase confidentiality exposure unless the business case is approved by the Board.
> 2. **Integrity of financial reporting and transactional systems.** Appetite: **Averse**. Unauthorized modification of financial or transactional integrity is not an acceptable outcome; we will pursue controls to the maximum feasible level.
> 3. **Availability of customer-facing services.** Appetite: **Cautious**. We accept the residual risk of brief, infrequent service disruption inherent in cloud-first architectures. We do not accept extended outages of revenue-generating services.
> 4. **Privacy.** Appetite: **Minimal**. We process personal data only with a clear lawful basis and the minimum scope required. Privacy incidents are managed with regulatory notification as the default.
> 5. **Regulatory and legal.** Appetite: **Averse**. We will operate within applicable cyber and privacy regulation; material non-compliance is not an acceptable outcome.
> 6. **Reputational.** Appetite: **Minimal**. We recognize that reputation is a slow-built, fast-lost asset, and our investment in transparency and incident communication reflects this.
>
> The CISO is accountable to the Board for operating within this appetite. The CISO will escalate when any threshold in the quantitative annex is breached, when any single event causes loss above $5M, or when the cumulative quarterly loss approaches the stated tolerance.
>
> This appetite is reviewed annually and on any material change to the business, the threat environment, or the regulatory landscape.

The point of the model statement is not its specific values; it is the *form*. A board can read this in four minutes and quote it in a regulator meeting.

---

## 4. Quantitative thresholds

Behind the appetite statement sits a quantitative annex that operationalizes each category. The annex is what makes the appetite **measurable**. Without it, the appetite is decorative.

### 4.1 Loss-based thresholds

| Category | Single-event tolerance | Annual aggregate tolerance | Notification trigger |
|---|---|---|---|
| Confidentiality | <$2M | <$8M | Any single event >$1M to CRO; >$5M to Board chair within 24h |
| Integrity | <$5M | <$10M | Any integrity event affecting financial reporting → immediate Audit Committee |
| Availability | <4h on revenue systems / quarter | <12h cumulative / year | >2h on any tier-1 service → CIO + CISO; >4h → CEO |
| Privacy | <500 records exposed / event | <2000 / year | Any reportable event under GDPR/CCPA → DPO + Legal + Board chair |
| Regulatory | Zero willful violations | <1 material finding / year | Any reportable matter → Board chair within 24h |
| Reputational | No top-tier media event | N/A (qualitative) | Any front-page coverage → CEO + Comms within 1h |

Numbers are illustrative; calibrate to your organization's revenue, regulatory exposure, and risk capacity.

### 4.2 KRI thresholds

The metric catalog operationalizes the appetite further. Every KRI in the catalog has four-tier thresholds tied to appetite:

| Band | Meaning | Action |
|---|---|---|
| **Green** | Inside appetite, no concern. | Continue. |
| **Amber** | Outside appetite, contained. | Investigate; treatment plan with owner and date. |
| **Red** | Materially outside appetite. | Escalate to Executive Risk Committee; treatment plan ratified. |
| **Critical** | At or beyond tolerance limit. | Board notification within 24h; immediate intervention. |

See [`threshold-methodology.md`](threshold-methodology.md) for how each metric's bands are set.

### 4.3 Quantification approach

Where reasonably feasible, the program uses **FAIR-style loss-magnitude reasoning** to quantify cyber risk exposure for the highest-impact scenarios. FAIR estimates loss event frequency × loss magnitude in probabilistic ranges rather than single-point estimates, which is the form that holds up best in a board conversation.

For mid- and lower-impact scenarios, qualitative scoring against the 5x5 heatmap (see `heatmaps/`) is sufficient and faster.

For the top 3&ndash;5 enterprise cyber risks, a full FAIR analysis is recommended annually, refreshed when scenarios change materially.

---

## 5. Cascading appetite into the metrics catalog

Appetite without metrics is theory. The catalog is the instrument that translates appetite into observable signal. Every KRI in the catalog should trace upward to an appetite category, and every appetite category should be observable via at least one KRI.

### 5.1 The cascade

```
   APPETITE STATEMENT  ←  approved by Board
            ▼
   QUANTITATIVE ANNEX  ←  loss thresholds, exposure thresholds
            ▼
        KRI BANDS      ←  Green / Amber / Red / Critical
            ▼
      OPERATIONAL TARGETS  ←  control performance KPIs
            ▼
         CONTROLS       ←  actually implemented
```

A failing control causes a missed KPI target, which over time degrades a KRI, which breaches a threshold, which triggers escalation, which surfaces an appetite breach to the board. The cascade should be visible and traceable for every metric.

### 5.2 Coverage map

The catalog maintains a coverage map: for each appetite category, which KRIs are the load-bearing signals. Sample structure (illustrative; full map in the workbook):

| Appetite category | Primary KRIs (illustrative) |
|---|---|
| Confidentiality | Sensitive data discovered in unsanctioned locations · Public storage buckets containing data · Privileged accounts without MFA |
| Integrity | Unsigned code reaching production · Critical change failures · Audit log gaps on tier-1 systems |
| Availability | Tier-1 service uptime variance from SLO · Backup test failure rate · DR exercise gaps |
| Privacy | Sensitive-personal-data flows outside approved jurisdictions · Unfulfilled data-subject requests > SLA |
| Regulatory | Overdue audit findings · Control exceptions > 90 days · Regulatory-deadline misses |
| Reputational | Negative-sentiment cyber mentions · Customer complaints involving cyber · Time-to-public-disclosure on material incidents |

A gap in coverage (an appetite category with no observing KRI) is itself a finding the metrics forum (`docs/kpi-kri-methodology.md` §8) is required to address.

---

## 6. Breach detection and escalation

The escalation path is defined in advance so that nobody is improvising during a breach.

### 6.1 What triggers a breach

A breach is any of:

- A KRI moves into the **Red** or **Critical** band.
- A single-event loss exceeds the per-event tolerance in §4.1.
- Cumulative loss for a category approaches the annual tolerance.
- A regulatory matter that requires notification.
- A qualitative event that the CISO assesses as material (judgment, documented).

### 6.2 Escalation timing

| Severity | Initial notification | Treatment plan due | Board notification |
|---|---|---|---|
| Amber | Within current reporting cycle | At next monthly metrics forum | Aggregated in quarterly board pack |
| Red | Within 5 business days to Exec Risk Committee | Within 30 days, ratified by ERC | Within 30 days to relevant board committee |
| Critical | Within 24 hours to Board chair | Within 14 days, ratified by Board | Immediate (and standing agenda item until closed) |

### 6.3 The treatment plan

Every escalated breach has a treatment plan in writing covering:

- **Cause analysis** &mdash; what produced the breach, with root-cause depth proportionate to severity.
- **Mitigations** &mdash; what is being done now to bring the indicator back inside threshold.
- **Owner** &mdash; named individual accountable for the treatment plan.
- **Expected close date** &mdash; not aspirational; a date the owner is staking accountability on.
- **Compensating controls** &mdash; what reduces exposure during the gap.
- **Status reporting** &mdash; cadence and audience until closed.

Breaches without a treatment plan are themselves an audit finding.

---

## 7. Appetite review cadence

Appetite is not static. Reviewed:

- **Annually** &mdash; full Board review, with refresh of the qualitative statement and quantitative annex.
- **On material business change** &mdash; new line of business, major acquisition or divestiture, material geographic expansion, material technology shift (e.g., cloud migration completion).
- **On material threat-environment change** &mdash; new ransomware modality at scale, new state-sponsored campaign affecting sector, novel exploitation technique.
- **On material regulatory change** &mdash; new binding regulation in any jurisdiction the organization operates in.
- **Post-incident** &mdash; any Critical-severity breach triggers a review of whether the appetite was appropriate or whether the controls were inadequate to honor it.

The metrics program owner is accountable for proposing review triggers; the Board approves the refreshed statement.

---

## 8. Worked example: a $5B financial services company

To make the framework concrete. Numbers and decisions are illustrative.

**Company profile**: $5B revenue, regulated retail bank, ~12,000 employees, hybrid cloud, 30M customers, EU and US operations.

**Risk capacity** (set with CFO and Treasurer): a single cyber event with direct and consequential losses exceeding $50M would materially impair earnings; an event exceeding $200M would impair capital ratios.

**Appetite by category**:

| Category | Appetite | Notes |
|---|---|---|
| Confidentiality (customer PII / financial) | Minimal | Regulatory and reputational sensitivity. |
| Integrity (financial reporting, trading) | Averse | Direct shareholder and regulator exposure. |
| Availability (digital banking, payments) | Cautious | Brief disruptions tolerable; extended outages cost trust and may trigger regulator scrutiny. |
| Privacy | Minimal | GDPR and CCPA in scope. |
| Regulatory | Averse | Multiple binding regimes, regular examinations. |
| Reputational | Minimal | Consumer brand, slow-built, fast-lost. |

**Quantitative thresholds**:

- Single-event loss tolerance: $5M to CRO; $20M to Board chair within 24h.
- Annual aggregate cyber loss tolerance: $25M.
- KRI thresholds (sample): % critical vulnerabilities on internet-facing assets unpatched >7 days. Green <2%, Amber 2&ndash;5%, Red 5&ndash;10%, Critical >10%.
- Phishing simulation click rate. Green <5%, Amber 5&ndash;8%, Red 8&ndash;12%, Critical >12%.
- Time to contain a confirmed incident. Green <4h, Amber 4&ndash;12h, Red 12&ndash;24h, Critical >24h.

**Coverage**: 38 KRIs distributed across the six categories; no category has fewer than three KRIs.

**Review cadence**: annual board review at the Audit Committee in Q1; refreshed after the firm's planned 2026 acquisition closes; refreshed after EU DORA enters force.

This worked example, in its full form, sits as a one-pager that the CISO can hand to the Audit Committee chair before every quarterly meeting.

---

## 9. Common pitfalls

**1. Appetite statement that means everything and therefore nothing.** "We accept appropriate cyber risk." Counter: stake out specific positions per category (§3.4).

**2. Appetite below capacity but above current control posture.** Stating "Minimal" when controls deliver "Open" sets the team up for sustained Red. Counter: calibrate appetite against current observed performance honestly, then close the gap deliberately.

**3. No quantitative annex.** The appetite is qualitative narrative only; nothing is measurable. Counter: every category gets at least one number (§4).

**4. Appetite set by the security team, not the board.** Security cannot self-approve its own constraints. Counter: explicit board approval (§3.4).

**5. Appetite refreshed only after an incident.** Counter: scheduled annual review (§7).

**6. KRIs that do not roll up to appetite categories.** A catalog where individual metrics are well-defined but the connection to appetite is implicit. Counter: the coverage map (§5.2).

**7. Treatment plans that never close.** Counter: explicit close dates, owner accountability, and standing visibility until closed (§6.3).

**8. Confusing tolerance with appetite.** A "tolerance" of $5M misread as the appetite. Counter: maintain the three-term distinction (§2) in all communications.

---

## 10. References

- ISO 31000:2018, *Risk management &mdash; Guidelines*.
- COSO. *Enterprise Risk Management &mdash; Integrating with Strategy and Performance*, 2017.
- NIST SP 800-39, *Managing Information Security Risk*.
- NIST Cybersecurity Framework 2.0, GOVERN function, February 2024.
- The Open Group. *Open FAIR Body of Knowledge*.
- NACD. *Director's Handbook on Cyber-Risk Oversight*, current edition.
- IIF / McKinsey. *Cyber risk appetite: maturity in financial institutions*, 2023.

---

*The risk appetite is the contract between the CISO and the board. The metrics catalog is how we honor it. The reporting cadence is how we evidence it.*
