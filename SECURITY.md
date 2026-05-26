# Security Policy

This repository ships documentation, methodology, templates, and structured data for a cybersecurity risk metrics program. It contains no executable code. Defects in the artifacts can still have real downstream consequences when adopted, so we treat security reports seriously.

## What we consider a security defect

- **Misleading methodology.** A measurement construct (in `docs/kpi-kri-methodology.md` or `docs/threshold-methodology.md`) that, if followed, would produce metrics that systematically understate cyber risk.
- **Catalog defects.** A metric in `docs/metric-definitions.md` or the workbook with a formula, threshold, or data-source assumption that would lead reasonable adopters to a wrong conclusion (e.g., a denominator that excludes the population the metric is meant to cover).
- **Appetite framework errors.** A statement in `docs/risk-appetite-framework.md` that would cause an organization to accept material risk that NIST CSF 2.0, ISO 27004, or the controlling regulator would treat as outside acceptable practice.
- **Disclosure issues in templates.** A template (workbook, sample board report) whose default fields would systematically capture more sensitive information than the audience needs, or would route confidential data to a less-controlled artifact than intended.
- **Outdated regulatory or standard references.** A citation that points to a superseded standard, control, or rule where the framework's current wording would now conflict with the binding text.

## Out of scope

Typos, formatting, suggestions for additional content, vulnerabilities in tools you use alongside this program, and incidents in your own environment. For your own incidents, follow your internal incident response procedure, not this one.

## How to report

Do not open a public issue. Use either:

1. **GitHub Private Security Advisory** &mdash; Repository → **Security** → **Advisories** → **New draft security advisory**.
2. **Email** the maintainer at the address linked on the maintainer's GitHub profile.

Include the affected artifact (file + line/section), the defect type, the reproduction, the downstream impact, and (optionally) a suggested fix.

## Response SLAs

| Step | SLA |
|---|---|
| Acknowledge receipt | 3 business days |
| Triage and severity assessment | 7 business days |
| Plan and communicate remediation | 14 business days |
| Ship the fix in a tagged release | 30&ndash;90 days |
| Publish a security advisory | concurrent with the fix |

## Coordinated disclosure

We work with reporters on a disclosure timeline (typically 30&ndash;60 days from fix availability) so adopters can update their internal programs before public disclosure. Credit is given in the security advisory and CHANGELOG unless the reporter prefers anonymity.

## Reporting cyber incidents in your own organization

This policy covers defects in the framework. For incidents in your own environment, use your organization's incident response process. If you discover, while investigating an incident, that this framework's guidance contributed to or failed to surface the issue, that is a security defect &mdash; report it through the channels above.
