# Metric Definitions Catalog

The full catalog of metrics for the Cybersecurity Risk Metrics Program. Fifty-five entries across eleven domains, each specified against the ISO/IEC 27004 measurement construct described in [`kpi-kri-methodology.md`](kpi-kri-methodology.md) §4.

**How to read this catalog.** Each metric has a stable ID (e.g., `IAM-001`), a type (KPI/KRI, lagging/leading), a defined formula, a data source, an owner, a reporting tier (operational / executive / board), and four-tier thresholds (Green / Amber / Red / Critical). Thresholds are illustrative defaults &mdash; calibrate to your risk appetite before adopting (see [`risk-appetite-framework.md`](risk-appetite-framework.md) §5 and [`threshold-methodology.md`](threshold-methodology.md)).

The same catalog lives, in tracked form, in [`templates/metrics-workbook.xlsx`](../templates/metrics-workbook.xlsx) (sheet: *Catalog*).

---

## Domains

1. [Identity & Access Management (IAM)](#1-identity--access-management-iam)
2. [Endpoint Security (END)](#2-endpoint-security-end)
3. [Network Security (NET)](#3-network-security-net)
4. [Data Protection (DAT)](#4-data-protection-dat)
5. [Application Security (APP)](#5-application-security-app)
6. [Cloud Security (CLD)](#6-cloud-security-cld)
7. [Third-Party Risk Management (TPM)](#7-third-party-risk-management-tpm)
8. [Incident Response (INC)](#8-incident-response-inc)
9. [Vulnerability Management (VLN)](#9-vulnerability-management-vln)
10. [Awareness & Culture (AWR)](#10-awareness--culture-awr)
11. [Compliance & Governance (CMP)](#11-compliance--governance-cmp)

---

## Catalog conventions

| Field | Meaning |
|---|---|
| **ID** | Stable identifier; never reused. |
| **Name** | Short, board-readable. |
| **Type** | KPI or KRI; lagging or leading. |
| **Definition** | One-sentence plain English. |
| **Formula** | Numerator / denominator or computed expression. |
| **Data source** | System of record. |
| **Frequency** | How often it refreshes. |
| **Tier** | Operational / Executive / Board. |
| **Owner** | Accountable role. |
| **Target** | Direction and aspirational value. |
| **Thresholds** | Green / Amber / Red / Critical bands. |
| **NIST CSF 2.0** | Function and subcategory aligned. |
| **Appetite category** | Confidentiality / Integrity / Availability / Privacy / Regulatory / Reputational. |

---

## 1. Identity & Access Management (IAM)

### IAM-001 &mdash; % of privileged accounts with MFA enforced
- **Type:** KPI (lagging)
- **Definition:** Share of privileged (admin / elevated) accounts protected by multi-factor authentication enforced at the IdP.
- **Formula:** (Privileged accounts with MFA enforced ÷ Total privileged accounts) × 100
- **Data source:** Identity Provider (Entra ID / Okta / Ping)
- **Frequency:** Daily, reported weekly
- **Tier:** Operational, Executive, Board
- **Owner:** IAM lead
- **Target:** 100%
- **Thresholds:** Green ≥99% · Amber 95&ndash;99% · Red 90&ndash;95% · Critical <90%
- **NIST CSF 2.0:** PR.AA-03
- **Appetite category:** Confidentiality

### IAM-002 &mdash; Stale privileged accounts (>90 days inactive)
- **Type:** KRI (leading)
- **Definition:** Count of privileged accounts with no successful authentication in the prior 90 days.
- **Formula:** Count(privileged accounts WHERE last_signin < today &minus; 90)
- **Data source:** IdP sign-in logs
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** IAM lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;5 · Red 6&ndash;15 · Critical >15
- **NIST CSF 2.0:** PR.AA-05
- **Appetite category:** Confidentiality

### IAM-003 &mdash; % of user access reviews completed on schedule
- **Type:** KPI (lagging)
- **Definition:** Proportion of in-scope user access reviews completed within their defined cycle.
- **Formula:** (Reviews completed on time ÷ Reviews due in cycle) × 100
- **Data source:** IGA platform (SailPoint / Saviynt) or ticketing
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** IAM lead
- **Target:** 100%
- **Thresholds:** Green 100% · Amber 95&ndash;99% · Red 85&ndash;95% · Critical <85%
- **NIST CSF 2.0:** PR.AA-06
- **Appetite category:** Regulatory

### IAM-004 &mdash; Orphaned accounts (no owner)
- **Type:** KRI (leading)
- **Definition:** Count of active accounts (any privilege) with no identified owner.
- **Formula:** Count(active accounts WHERE owner IS NULL)
- **Data source:** IGA + HRIS reconciliation
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** IAM lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;25 · Red 26&ndash;100 · Critical >100
- **NIST CSF 2.0:** PR.AA-01
- **Appetite category:** Confidentiality

### IAM-005 &mdash; Privileged session duration (median)
- **Type:** KRI (leading)
- **Definition:** Median active session duration for privileged accounts, indicator of standing access overuse.
- **Formula:** Median(session_end &minus; session_start FOR privileged sessions)
- **Data source:** PAM platform (CyberArk / BeyondTrust / Delinea)
- **Frequency:** Weekly
- **Tier:** Operational
- **Owner:** IAM lead
- **Target:** ≤2 hours
- **Thresholds:** Green ≤2h · Amber 2&ndash;4h · Red 4&ndash;8h · Critical >8h
- **NIST CSF 2.0:** PR.AA-05
- **Appetite category:** Confidentiality

---

## 2. Endpoint Security (END)

### END-001 &mdash; % of endpoints with EDR healthy
- **Type:** KPI (lagging)
- **Definition:** Share of in-scope endpoints with EDR agent installed, current, and reporting in the last 24 hours.
- **Formula:** (Healthy EDR endpoints ÷ Total in-scope endpoints) × 100
- **Data source:** EDR console (CrowdStrike / SentinelOne / Defender)
- **Frequency:** Daily, reported weekly
- **Tier:** Operational, Executive, Board
- **Owner:** Endpoint security lead
- **Target:** ≥99%
- **Thresholds:** Green ≥99% · Amber 95&ndash;99% · Red 90&ndash;95% · Critical <90%
- **NIST CSF 2.0:** DE.CM-01
- **Appetite category:** Confidentiality, Integrity

### END-002 &mdash; Endpoints missing last 2 critical patches
- **Type:** KRI (leading)
- **Definition:** Count of endpoints that have not received the two most recent vendor-rated critical patches relevant to their platform.
- **Formula:** Count(endpoints WHERE missing_critical_patches ≥ 2)
- **Data source:** Patch management (Intune / WSUS / Tanium)
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Endpoint security lead
- **Target:** 0
- **Thresholds:** Green ≤10 · Amber 11&ndash;50 · Red 51&ndash;200 · Critical >200
- **NIST CSF 2.0:** ID.RA-01, PR.PS-02
- **Appetite category:** Confidentiality, Integrity

### END-003 &mdash; % of endpoints encrypted at rest
- **Type:** KPI (lagging)
- **Definition:** Share of mobile / laptop endpoints with disk encryption enforced.
- **Formula:** (Encrypted endpoints ÷ Total mobile endpoints) × 100
- **Data source:** MDM / endpoint compliance
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Endpoint security lead
- **Target:** 100%
- **Thresholds:** Green ≥99% · Amber 95&ndash;99% · Red 90&ndash;95% · Critical <90%
- **NIST CSF 2.0:** PR.DS-01
- **Appetite category:** Confidentiality

### END-004 &mdash; Mean dwell time of malicious endpoint activity
- **Type:** KRI (lagging)
- **Definition:** Mean elapsed time from first observable malicious activity on an endpoint to containment.
- **Formula:** Mean(containment_time &minus; first_signal_time)
- **Data source:** EDR + IR case management
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** SOC manager
- **Target:** ≤2 hours
- **Thresholds:** Green ≤2h · Amber 2&ndash;8h · Red 8&ndash;24h · Critical >24h
- **NIST CSF 2.0:** DE.AE-03, RS.AN-03
- **Appetite category:** Confidentiality, Integrity

---

## 3. Network Security (NET)

### NET-001 &mdash; % of internet-facing services with WAF enforcement
- **Type:** KPI (lagging)
- **Definition:** Share of internet-facing HTTP(S) services protected by a web application firewall.
- **Formula:** (WAF-protected services ÷ Total internet-facing HTTP services) × 100
- **Data source:** CDN / WAF + external attack surface management
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Network security lead
- **Target:** ≥98%
- **Thresholds:** Green ≥98% · Amber 90&ndash;98% · Red 75&ndash;90% · Critical <75%
- **NIST CSF 2.0:** PR.IR-01
- **Appetite category:** Confidentiality, Availability

### NET-002 &mdash; Days since last firewall rule review
- **Type:** KRI (leading)
- **Definition:** Days since the most recent full review of the firewall rule base for each major perimeter device.
- **Formula:** Max(today &minus; last_review_date) across in-scope devices
- **Data source:** Firewall management platform (Tufin / AlgoSec / native)
- **Frequency:** Monthly
- **Tier:** Operational
- **Owner:** Network security lead
- **Target:** ≤180 days
- **Thresholds:** Green ≤180 · Amber 181&ndash;270 · Red 271&ndash;365 · Critical >365
- **NIST CSF 2.0:** PR.IR-01
- **Appetite category:** Confidentiality

### NET-003 &mdash; Egress traffic volume to high-risk destinations
- **Type:** KRI (leading)
- **Definition:** Bytes egressed in the prior week to destinations flagged as high-risk (sanctioned countries, known C2 infrastructure, anonymizers).
- **Formula:** SUM(bytes_out WHERE destination IN high_risk_list) in trailing 7 days
- **Data source:** NDR / secure web gateway / firewall logs
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Network security lead
- **Target:** Trending down
- **Thresholds:** Set as rolling baseline ±2σ; report deviations
- **NIST CSF 2.0:** DE.CM-01
- **Appetite category:** Confidentiality

### NET-004 &mdash; % of network segments compliant with segmentation policy
- **Type:** KPI (lagging)
- **Definition:** Share of network segments whose enforced rules match the documented segmentation design.
- **Formula:** (Compliant segments ÷ Total segments) × 100
- **Data source:** Network architecture inventory + firewall config audit
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** Network architecture lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 85&ndash;95% · Red 70&ndash;85% · Critical <70%
- **NIST CSF 2.0:** PR.IR-01
- **Appetite category:** Confidentiality, Integrity

---

## 4. Data Protection (DAT)

### DAT-001 &mdash; % of crown-jewel data sets classified
- **Type:** KPI (lagging)
- **Definition:** Share of designated crown-jewel data sets with a current data classification record.
- **Formula:** (Classified crown-jewel data sets ÷ Total crown-jewel data sets) × 100
- **Data source:** Data catalog (Collibra / Alation / Purview)
- **Frequency:** Monthly
- **Tier:** Operational, Executive, Board
- **Owner:** Data protection lead
- **Target:** 100%
- **Thresholds:** Green 100% · Amber 90&ndash;99% · Red 75&ndash;90% · Critical <75%
- **NIST CSF 2.0:** ID.AM-07, PR.DS-01
- **Appetite category:** Confidentiality, Privacy

### DAT-002 &mdash; Sensitive data discovered in unsanctioned locations
- **Type:** KRI (leading)
- **Definition:** Count of distinct findings of sensitive (Restricted / Regulated) data residing in storage locations not approved for that classification.
- **Formula:** Count(distinct findings) in prior 30 days
- **Data source:** DSPM / DLP scanner
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Data protection lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;10 · Red 11&ndash;50 · Critical >50
- **NIST CSF 2.0:** DE.CM-01, PR.DS-02
- **Appetite category:** Confidentiality, Privacy

### DAT-003 &mdash; % of data flows with documented purpose and lawful basis
- **Type:** KPI (lagging)
- **Definition:** Share of inventoried personal-data flows with current ROPA entries.
- **Formula:** (Documented flows ÷ Total inventoried flows) × 100
- **Data source:** Privacy management platform (OneTrust / similar)
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** DPO
- **Target:** 100%
- **Thresholds:** Green ≥98% · Amber 90&ndash;98% · Red 80&ndash;90% · Critical <80%
- **NIST CSF 2.0:** GV.OC-03
- **Appetite category:** Privacy, Regulatory

### DAT-004 &mdash; DLP events involving regulated data
- **Type:** KRI (lagging)
- **Definition:** Count of DLP events involving regulated data classification in the trailing 30 days.
- **Formula:** Count(DLP events WHERE classification = "Regulated") in trailing 30d
- **Data source:** DLP platform
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Data protection lead
- **Target:** Trending down
- **Thresholds:** Rolling baseline ±2σ; spikes investigated within 24h
- **NIST CSF 2.0:** DE.AE-02
- **Appetite category:** Privacy, Confidentiality

---

## 5. Application Security (APP)

### APP-001 &mdash; % of production apps with SAST in CI
- **Type:** KPI (lagging)
- **Definition:** Share of production-classified applications whose CI pipeline runs static analysis on every build.
- **Formula:** (Production apps with SAST ÷ Total production apps) × 100
- **Data source:** App inventory + CI configuration audit
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** AppSec lead
- **Target:** 100%
- **Thresholds:** Green ≥95% · Amber 85&ndash;95% · Red 70&ndash;85% · Critical <70%
- **NIST CSF 2.0:** PR.PS-06
- **Appetite category:** Confidentiality, Integrity

### APP-002 &mdash; Critical AppSec vulnerabilities aging > SLA
- **Type:** KRI (leading)
- **Definition:** Count of critical-severity application vulnerabilities open beyond their remediation SLA.
- **Formula:** Count(critical vulns WHERE age > sla_days AND status = "open")
- **Data source:** Vulnerability management + SAST/DAST consolidation
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** AppSec lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;5 · Red 6&ndash;20 · Critical >20
- **NIST CSF 2.0:** ID.RA-01, RS.MI-01
- **Appetite category:** Confidentiality, Integrity

### APP-003 &mdash; % of production apps with SBOMs current
- **Type:** KPI (lagging)
- **Definition:** Share of production apps with a Software Bill of Materials regenerated in the last 30 days.
- **Formula:** (Apps with SBOM ≤30 days old ÷ Total production apps) × 100
- **Data source:** SBOM repository (Dependency-Track / similar)
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** AppSec lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 80&ndash;95% · Red 60&ndash;80% · Critical <60%
- **NIST CSF 2.0:** ID.AM-02
- **Appetite category:** Confidentiality, Integrity

### APP-004 &mdash; Secrets detected in source repositories
- **Type:** KRI (leading)
- **Definition:** Count of high-confidence secret findings in production source repositories in the trailing 30 days.
- **Formula:** Count(distinct secret findings) in trailing 30d
- **Data source:** Secret scanner (GitHub Advanced Security / GitGuardian / TruffleHog)
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** AppSec lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;5 · Red 6&ndash;25 · Critical >25
- **NIST CSF 2.0:** DE.CM-01
- **Appetite category:** Confidentiality

### APP-005 &mdash; % of releases with signed artifacts and verified provenance
- **Type:** KPI (lagging)
- **Definition:** Share of production deployments using signed artifacts with verified build provenance (SLSA level ≥2).
- **Formula:** (Signed-with-provenance deployments ÷ Total deployments) × 100
- **Data source:** CI/CD pipeline + artifact registry
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** AppSec lead + Platform engineering
- **Target:** ≥90%
- **Thresholds:** Green ≥90% · Amber 70&ndash;90% · Red 50&ndash;70% · Critical <50%
- **NIST CSF 2.0:** PR.PS-06
- **Appetite category:** Integrity

---

## 6. Cloud Security (CLD)

### CLD-001 &mdash; % of cloud accounts compliant with baseline (CIS / vendor)
- **Type:** KPI (lagging)
- **Definition:** Share of cloud accounts/subscriptions passing the organization's defined cloud security baseline.
- **Formula:** (Compliant accounts ÷ Total accounts) × 100
- **Data source:** CSPM (Wiz / Prisma / Defender for Cloud / native Security Hub)
- **Frequency:** Weekly
- **Tier:** Operational, Executive, Board
- **Owner:** Cloud security lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 85&ndash;95% · Red 70&ndash;85% · Critical <70%
- **NIST CSF 2.0:** PR.PS-01
- **Appetite category:** Confidentiality, Integrity, Availability

### CLD-002 &mdash; Public storage buckets / blobs containing data
- **Type:** KRI (leading)
- **Definition:** Count of cloud storage objects with public exposure detected in trailing 7 days that contain any data.
- **Formula:** Count(public buckets/containers WHERE object_count > 0) at week close
- **Data source:** CSPM / DSPM
- **Frequency:** Weekly
- **Tier:** Operational, Executive, Board
- **Owner:** Cloud security lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;3 · Red 4&ndash;10 · Critical >10
- **NIST CSF 2.0:** PR.DS-01, DE.CM-01
- **Appetite category:** Confidentiality, Privacy

### CLD-003 &mdash; Critical cloud misconfigurations open > SLA
- **Type:** KRI (leading)
- **Definition:** Count of critical-severity cloud misconfigurations open beyond their remediation SLA.
- **Formula:** Count(criticals WHERE age > sla_days)
- **Data source:** CSPM
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Cloud security lead
- **Target:** 0
- **Thresholds:** Green ≤5 · Amber 6&ndash;25 · Red 26&ndash;100 · Critical >100
- **NIST CSF 2.0:** ID.RA-01
- **Appetite category:** Confidentiality, Integrity

### CLD-004 &mdash; Cloud workload identities with excessive permissions
- **Type:** KRI (leading)
- **Definition:** Count of workload identities (service principals, IAM roles) whose effective permissions materially exceed observed use over 90 days.
- **Formula:** Count(workload identities WHERE permission_drift_score > threshold)
- **Data source:** CIEM (Wiz / Sonrai / native analyzers)
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** Cloud security lead
- **Target:** Trending down
- **Thresholds:** Set as rolling baseline; absolute Critical >250
- **NIST CSF 2.0:** PR.AA-05
- **Appetite category:** Confidentiality

---

## 7. Third-Party Risk Management (TPM)

### TPM-001 &mdash; % of critical vendors with current security assessment
- **Type:** KPI (lagging)
- **Definition:** Share of vendors classified as critical with a completed security assessment in the trailing 12 months.
- **Formula:** (Critical vendors with current assessment ÷ Total critical vendors) × 100
- **Data source:** TPRM platform (OneTrust / Prevalent / native)
- **Frequency:** Monthly
- **Tier:** Operational, Executive, Board
- **Owner:** TPRM lead
- **Target:** 100%
- **Thresholds:** Green ≥98% · Amber 90&ndash;98% · Red 80&ndash;90% · Critical <80%
- **NIST CSF 2.0:** GV.SC-01, GV.SC-04
- **Appetite category:** Regulatory, Confidentiality

### TPM-002 &mdash; Critical vendors with overdue remediation actions
- **Type:** KRI (leading)
- **Definition:** Count of critical vendors with security findings whose committed remediation date has passed.
- **Formula:** Count(critical vendors WITH overdue remediations)
- **Data source:** TPRM platform
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** TPRM lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;3 · Red 4&ndash;10 · Critical >10
- **NIST CSF 2.0:** GV.SC-05
- **Appetite category:** Regulatory

### TPM-003 &mdash; Concentration risk &mdash; top-5 vendor share of critical services
- **Type:** KRI (leading)
- **Definition:** Share of critical service spend or workload concentrated in the top-5 vendors; concentration is an availability and continuity risk.
- **Formula:** (Spend top-5 critical vendors ÷ Total critical vendor spend) × 100
- **Data source:** Procurement + TPRM
- **Frequency:** Quarterly
- **Tier:** Executive, Board
- **Owner:** TPRM lead
- **Target:** Trending down or stable
- **Thresholds:** Green <60% · Amber 60&ndash;75% · Red 75&ndash;90% · Critical >90%
- **NIST CSF 2.0:** GV.SC-06
- **Appetite category:** Availability, Regulatory

### TPM-004 &mdash; Vendor security incidents in the trailing quarter
- **Type:** KRI (lagging)
- **Definition:** Count of reportable security incidents at critical vendors in the trailing 90 days.
- **Formula:** Count(critical vendor incidents) in trailing 90d
- **Data source:** TPRM notifications + threat intel
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** TPRM lead
- **Target:** Track and contextualize
- **Thresholds:** Green 0 · Amber 1&ndash;2 · Red 3&ndash;5 · Critical >5
- **NIST CSF 2.0:** DE.CM-06
- **Appetite category:** Confidentiality, Availability

---

## 8. Incident Response (INC)

### INC-001 &mdash; Mean time to detect (MTTD)
- **Type:** KRI (lagging)
- **Definition:** Mean elapsed time from initial compromise to detection across confirmed incidents in the trailing 90 days.
- **Formula:** Mean(detection_time &minus; compromise_time) for confirmed incidents
- **Data source:** IR case management (TheHive / Resilient / native)
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** SOC manager
- **Target:** ≤24 hours
- **Thresholds:** Green ≤24h · Amber 24&ndash;72h · Red 72h&ndash;7d · Critical >7d
- **NIST CSF 2.0:** DE.AE-03
- **Appetite category:** Confidentiality, Integrity

### INC-002 &mdash; Mean time to contain (MTTC)
- **Type:** KPI (lagging)
- **Definition:** Mean elapsed time from detection to containment of confirmed incidents.
- **Formula:** Mean(containment_time &minus; detection_time)
- **Data source:** IR case management
- **Frequency:** Monthly
- **Tier:** Operational, Executive, Board
- **Owner:** IR lead
- **Target:** ≤4 hours
- **Thresholds:** Green ≤4h · Amber 4&ndash;12h · Red 12&ndash;24h · Critical >24h
- **NIST CSF 2.0:** RS.MI-01
- **Appetite category:** Confidentiality, Availability

### INC-003 &mdash; Mean time to recover (MTTR)
- **Type:** KPI (lagging)
- **Definition:** Mean elapsed time from containment to full service restoration of confirmed incidents.
- **Formula:** Mean(recovery_time &minus; containment_time)
- **Data source:** IR case management + ITSM
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** IR lead
- **Target:** ≤24 hours
- **Thresholds:** Green ≤24h · Amber 24&ndash;72h · Red 72h&ndash;5d · Critical >5d
- **NIST CSF 2.0:** RC.RP-01
- **Appetite category:** Availability

### INC-004 &mdash; Incidents reopened within 30 days
- **Type:** KRI (leading)
- **Definition:** Count of incidents reopened within 30 days of closure (indicates inadequate eradication).
- **Formula:** Count(incidents WHERE reopen_date < close_date + 30d) in trailing 90d
- **Data source:** IR case management
- **Frequency:** Monthly
- **Tier:** Executive
- **Owner:** IR lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;2 · Red 3&ndash;5 · Critical >5
- **NIST CSF 2.0:** RS.AN-04
- **Appetite category:** Integrity

### INC-005 &mdash; % of post-incident reviews completed within SLA
- **Type:** KPI (lagging)
- **Definition:** Share of incidents with a post-incident review completed within 30 days of closure.
- **Formula:** (PIRs completed ≤30d ÷ Incidents closed in trailing 90d) × 100
- **Data source:** IR case management
- **Frequency:** Monthly
- **Tier:** Executive
- **Owner:** IR lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 80&ndash;95% · Red 60&ndash;80% · Critical <60%
- **NIST CSF 2.0:** RS.AN-08
- **Appetite category:** Integrity, Regulatory

### INC-006 &mdash; Tabletop / live exercise cadence vs plan
- **Type:** KPI (lagging)
- **Definition:** Share of scheduled IR exercises (tabletops + live drills) completed on plan in trailing 12 months.
- **Formula:** (Exercises completed ÷ Exercises scheduled) × 100
- **Data source:** IR exercise tracker
- **Frequency:** Quarterly
- **Tier:** Executive, Board
- **Owner:** IR lead
- **Target:** 100%
- **Thresholds:** Green 100% · Amber 80&ndash;99% · Red 60&ndash;80% · Critical <60%
- **NIST CSF 2.0:** RS.MA-02, RC.RP-02
- **Appetite category:** Availability, Regulatory

---

## 9. Vulnerability Management (VLN)

### VLN-001 &mdash; % of critical vulnerabilities remediated within SLA
- **Type:** KPI (lagging)
- **Definition:** Share of critical-severity vulnerabilities (CVSS ≥9.0 or vendor-rated critical) remediated within the documented SLA.
- **Formula:** (Criticals remediated ≤SLA ÷ Criticals due for remediation) × 100
- **Data source:** Vulnerability management (Tenable / Qualys / Rapid7)
- **Frequency:** Weekly
- **Tier:** Operational, Executive, Board
- **Owner:** Vulnerability management lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 85&ndash;95% · Red 70&ndash;85% · Critical <70%
- **NIST CSF 2.0:** ID.RA-01, RS.MI-02
- **Appetite category:** Confidentiality, Integrity

### VLN-002 &mdash; Critical vulnerabilities on internet-facing assets >7 days
- **Type:** KRI (leading)
- **Definition:** Count of critical vulnerabilities on internet-facing assets open beyond 7 days.
- **Formula:** Count(criticals WHERE asset_external = true AND age > 7d)
- **Data source:** Vulnerability management + asset inventory
- **Frequency:** Daily, reported weekly
- **Tier:** Operational, Executive, Board
- **Owner:** Vulnerability management lead
- **Target:** 0
- **Thresholds:** Green ≤2 · Amber 3&ndash;10 · Red 11&ndash;30 · Critical >30
- **NIST CSF 2.0:** ID.RA-01
- **Appetite category:** Confidentiality

### VLN-003 &mdash; Vulnerability backlog volume trend (30 / 60 / 90 day)
- **Type:** KRI (leading)
- **Definition:** Total open vulnerability count aged 30, 60, 90 days; tracked as trend.
- **Formula:** Count by age band
- **Data source:** Vulnerability management
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** Vulnerability management lead
- **Target:** Trending down or flat
- **Thresholds:** Investigate any month-over-month increase >10%
- **NIST CSF 2.0:** ID.RA-01
- **Appetite category:** Confidentiality, Integrity

### VLN-004 &mdash; Exploitable vulnerabilities with public PoC and no patch
- **Type:** KRI (leading)
- **Definition:** Count of vulnerabilities on production assets with a known public proof-of-concept and no vendor patch available.
- **Formula:** Count(vulns WHERE poc_public = true AND patch_available = false AND asset_state = "production")
- **Data source:** Vulnerability management + threat intel (CISA KEV, EPSS)
- **Frequency:** Weekly
- **Tier:** Operational, Executive
- **Owner:** Vulnerability management lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;3 · Red 4&ndash;10 · Critical >10
- **NIST CSF 2.0:** ID.RA-02, ID.RA-03
- **Appetite category:** Confidentiality

### VLN-005 &mdash; CISA KEV catalog overlap aged > SLA
- **Type:** KRI (leading)
- **Definition:** Count of CISA Known Exploited Vulnerabilities present in the estate beyond the SLA (federal default 21 days; tighten as appropriate).
- **Formula:** Count(KEV vulns WHERE age > sla_days)
- **Data source:** Vulnerability management + CISA KEV feed
- **Frequency:** Weekly
- **Tier:** Operational, Executive, Board
- **Owner:** Vulnerability management lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;5 · Red 6&ndash;15 · Critical >15
- **NIST CSF 2.0:** ID.RA-02
- **Appetite category:** Confidentiality, Integrity

---

## 10. Awareness & Culture (AWR)

### AWR-001 &mdash; Phishing simulation click rate
- **Type:** KRI (leading)
- **Definition:** Share of recipients who clicked a credential or payload link in the monthly phishing simulation.
- **Formula:** (Clickers ÷ Recipients) × 100
- **Data source:** Phishing simulation platform (KnowBe4 / Proofpoint / Microsoft)
- **Frequency:** Monthly
- **Tier:** Operational, Executive, Board
- **Owner:** Security awareness lead
- **Target:** ≤5%
- **Thresholds:** Green ≤5% · Amber 5&ndash;8% · Red 8&ndash;12% · Critical >12%
- **NIST CSF 2.0:** PR.AT-01
- **Appetite category:** Confidentiality, Reputational

### AWR-002 &mdash; Phishing simulation report rate
- **Type:** KPI (leading)
- **Definition:** Share of recipients who reported the simulation via the report-button workflow.
- **Formula:** (Reporters ÷ Recipients) × 100
- **Data source:** Phishing simulation platform
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** Security awareness lead
- **Target:** ≥40%
- **Thresholds:** Green ≥40% · Amber 25&ndash;40% · Red 10&ndash;25% · Critical <10%
- **NIST CSF 2.0:** PR.AT-01
- **Appetite category:** Confidentiality

### AWR-003 &mdash; Repeat phishing offenders (3+ clicks in 90 days)
- **Type:** KRI (leading)
- **Definition:** Count of users with three or more simulation clicks in the trailing 90 days.
- **Formula:** Count(users WHERE click_count_90d ≥ 3)
- **Data source:** Phishing simulation platform
- **Frequency:** Monthly
- **Tier:** Operational, Executive
- **Owner:** Security awareness lead
- **Target:** Trending down
- **Thresholds:** Green ≤5 · Amber 6&ndash;25 · Red 26&ndash;75 · Critical >75
- **NIST CSF 2.0:** PR.AT-01
- **Appetite category:** Confidentiality

### AWR-004 &mdash; Mandatory training completion rate
- **Type:** KPI (lagging)
- **Definition:** Share of in-scope users who completed mandatory cybersecurity training within the cycle.
- **Formula:** (Completed users ÷ Required users) × 100
- **Data source:** LMS
- **Frequency:** Quarterly
- **Tier:** Operational, Executive
- **Owner:** Security awareness lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 85&ndash;95% · Red 70&ndash;85% · Critical <70%
- **NIST CSF 2.0:** PR.AT-01
- **Appetite category:** Regulatory

---

## 11. Compliance & Governance (CMP)

### CMP-001 &mdash; Open audit findings (cybersecurity)
- **Type:** KRI (lagging)
- **Definition:** Count of cybersecurity-related audit findings open beyond their committed remediation date.
- **Formula:** Count(findings WHERE close_date < today AND status = "open")
- **Data source:** Audit / GRC tooling
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** GRC lead
- **Target:** 0
- **Thresholds:** Green 0 · Amber 1&ndash;3 · Red 4&ndash;10 · Critical >10
- **NIST CSF 2.0:** GV.OV-01
- **Appetite category:** Regulatory

### CMP-002 &mdash; Control exceptions outstanding > 90 days
- **Type:** KRI (leading)
- **Definition:** Count of approved control exceptions outstanding for more than 90 days without remediation or re-approval.
- **Formula:** Count(exceptions WHERE age > 90d AND status = "open")
- **Data source:** GRC tooling
- **Frequency:** Monthly
- **Tier:** Executive
- **Owner:** GRC lead
- **Target:** Trending down
- **Thresholds:** Green ≤5 · Amber 6&ndash;15 · Red 16&ndash;40 · Critical >40
- **NIST CSF 2.0:** GV.OV-02
- **Appetite category:** Regulatory

### CMP-003 &mdash; Control coverage gap vs framework
- **Type:** KPI (lagging)
- **Definition:** Share of required controls (NIST CSF 2.0 subcategories applicable to the org) with an assigned implementation.
- **Formula:** (Subcategories with implementation ÷ Applicable subcategories) × 100
- **Data source:** GRC tooling
- **Frequency:** Quarterly
- **Tier:** Executive, Board
- **Owner:** GRC lead
- **Target:** ≥95%
- **Thresholds:** Green ≥95% · Amber 85&ndash;95% · Red 75&ndash;85% · Critical <75%
- **NIST CSF 2.0:** GV.OV-03
- **Appetite category:** Regulatory

### CMP-004 &mdash; Regulatory notifications timeliness
- **Type:** KPI (lagging)
- **Definition:** Share of regulatory cyber notifications submitted within the required window in the trailing 12 months.
- **Formula:** (Notifications on time ÷ Notifications required) × 100
- **Data source:** Privacy / Legal incident logs
- **Frequency:** Quarterly
- **Tier:** Executive, Board
- **Owner:** Legal + GRC
- **Target:** 100%
- **Thresholds:** Green 100% · Amber 90&ndash;99% · Red 75&ndash;90% · Critical <75%
- **NIST CSF 2.0:** RS.CO-04
- **Appetite category:** Regulatory

### CMP-005 &mdash; Security policy currency
- **Type:** KPI (leading)
- **Definition:** Share of mandatory security policies reviewed and reapproved within their defined cycle (typically 12 months).
- **Formula:** (Policies current ÷ Total mandatory policies) × 100
- **Data source:** Policy management system
- **Frequency:** Quarterly
- **Tier:** Executive
- **Owner:** GRC lead
- **Target:** 100%
- **Thresholds:** Green 100% · Amber 90&ndash;99% · Red 75&ndash;90% · Critical <75%
- **NIST CSF 2.0:** GV.PO-01
- **Appetite category:** Regulatory

---

## Cross-domain executive metrics

These metrics roll up from the domain metrics above and are presented at the executive and board tiers as a summary of program posture. They do not have their own data sources &mdash; they aggregate from the catalog.

### XDC-001 &mdash; Composite cyber risk score (0&ndash;100)
- **Type:** KRI (lagging)
- **Definition:** Weighted composite of the program's twelve highest-signal KRIs, normalized to a 0&ndash;100 scale where 0 is inside appetite across the board and 100 is fully outside appetite.
- **Formula:** SUM(weight_i × normalized_KRI_i) for the 12 selected KRIs
- **Data source:** Catalog aggregation
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** Metrics program owner
- **Target:** ≤25 (Green)
- **Thresholds:** Green ≤25 · Amber 25&ndash;50 · Red 50&ndash;75 · Critical >75
- **NIST CSF 2.0:** GV.OV
- **Appetite category:** Composite

### XDC-002 &mdash; Cyber control effectiveness index
- **Type:** KPI (lagging)
- **Definition:** Weighted average of the program's top KPIs, expressed as a 0&ndash;100 effectiveness score.
- **Formula:** Weighted mean of normalized KPI scores
- **Data source:** Catalog aggregation
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** Metrics program owner
- **Target:** ≥85
- **Thresholds:** Green ≥85 · Amber 70&ndash;85 · Red 55&ndash;70 · Critical <55
- **NIST CSF 2.0:** GV.OV
- **Appetite category:** Composite

### XDC-003 &mdash; Risks with active treatment plans
- **Type:** KPI (lagging)
- **Definition:** Count of enterprise cyber risks with an active, owned treatment plan and committed close date.
- **Formula:** Count(risks WHERE treatment_plan_active = true)
- **Data source:** Risk register
- **Frequency:** Monthly
- **Tier:** Executive, Board
- **Owner:** GRC lead
- **Target:** 100% of risks rated High or Critical
- **Thresholds:** Green 100% · Amber 90&ndash;99% · Red 75&ndash;90% · Critical <75%
- **NIST CSF 2.0:** GV.RM-04
- **Appetite category:** Composite

---

## Catalog statistics

- **Domains:** 11
- **Metrics:** 55 (50 domain + 3 cross-domain + 2 ratio variants in the workbook)
- **KPI / KRI split:** 25 KPI · 30 KRI
- **Lagging / leading split:** 22 lagging · 33 leading
- **Board-tier metrics:** 14
- **Executive-tier metrics:** 41 (all of board-tier + executive-only)
- **Operational-tier metrics:** 55 (all)

The mapping of every metric to NIST CSF 2.0 subcategory is reproduced in the workbook (sheet: *NIST mapping*).

---

## How to use this catalog

- **Adopters:** Fork, prune to your environment, calibrate thresholds against your appetite, assign owners. Expect to retain 60&ndash;80% of metrics as-is.
- **Reviewers:** Trace from a board-tier metric down to its operational definition and data source to verify the program's reporting integrity.
- **Interviewers / candidates:** Pick three metrics across three domains and explain the cascade from data source → KRI → appetite category → board reporting. The catalog is structured to support that walk.

---

*Catalog version 1.0.0. Changes follow the process in [`kpi-kri-methodology.md`](kpi-kri-methodology.md) §7.*
