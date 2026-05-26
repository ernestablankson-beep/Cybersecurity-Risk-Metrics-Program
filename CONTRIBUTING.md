# Contributing to the Cybersecurity Risk Metrics Program

Thank you for considering a contribution. The program improves every time a practitioner running a real metrics function challenges a definition, suggests a missing metric, or shares a sector-specific variant.

## Ways to contribute

**High-leverage**

- **New or refined metrics.** A metric you have used in a real program that produced decisions, with the formula, data source, and the threshold logic.
- **Sector variants.** Healthcare, financial services, public sector, manufacturing, and SaaS all weight metrics differently &mdash; sector-specific scoring matrices are welcome.
- **Threshold methodology improvements.** Better statistical approaches, better tier-boundary rationale, real-world calibration examples.
- **Board reporting examples.** Sanitized excerpts of how your organization actually reports cyber risk to its board.
- **Integration recipes.** SIEM, GRC platform, BI tool, ticketing &mdash; the wiring that makes the catalog operational.

**Equally welcome**

- Typo and link fixes.
- Clarifications where wording is ambiguous.
- Updated references and citations.
- Power BI / Excel formatting improvements.
- Translations.

**Generally declined**

- Vendor-specific lock-in or product placement.
- Removal of standards alignment in favor of a proprietary framework.
- Metrics whose only purpose is to look good on a dashboard (vanity metrics).

## Before you start

For anything larger than a typo, open an issue first so we can align on direction. Specifically open an issue before:

- Adding or removing entire metric domains.
- Changing the risk appetite framework structure.
- Restructuring the workbook sheet layout.
- Renaming columns in the metric catalog (downstream consumers depend on them).

## Development process

This is a documentation and templates repository. No build system required.

1. Fork the repository.
2. Clone your fork.
3. Create a branch off `main`: `git checkout -b feat/<short-description>`.
4. Edit. Markdown previewer + JSON validator recommended.
5. For Excel changes, document the change in the commit message AND in the workbook's "Changelog" sheet.
6. Commit in small, logical units using [Conventional Commits](https://www.conventionalcommits.org/).
7. Push and open a PR against `main`.

## Branching and commits

Branch names: `<type>/<short-description>` &mdash; types are `feat`, `fix`, `docs`, `refactor`, `chore`.

Examples:
- `feat/identity-zero-trust-metrics`
- `fix/threshold-amber-band-overlap`
- `docs/healthcare-sector-variant`

Commit format:
```
<type>(<scope>): <short summary>

<body explaining what and why>
```

## Pull request process

Each PR should:

1. Have a clear title.
2. Have a description covering what, why, and how to verify.
3. Be focused (one logical change).
4. Pass any CI checks (markdown lint, JSON validation, link check).
5. Be up to date with `main` (rebase before requesting review).

A maintainer reviews within a few business days. Substantive changes need two approvals.

## Content standards

**Voice and style**

- Plain English. Define jargon on first use.
- Active voice and present tense.
- Specific and falsifiable. "Within 30 days" beats "promptly."
- Distinguish MUST / SHOULD / MAY in normative passages.
- No marketing language. Auditor's reading level.

**Metric definitions**

Every metric MUST include: ID, name, domain, type (KPI/KRI, lagging/leading), definition, formula, data source, frequency, owner, target, threshold tiers (Green/Amber/Red/Critical), supporting framework reference. Missing any of these is grounds for review rejection.

**Citations**

Cite primary sources (NIST, ISO, the regulation itself) with publication date or version.

## Security disclosures

If you find a defect that could materially mislead an adopter, do not open a public issue. See [`SECURITY.md`](SECURITY.md).

## Recognition

Contributors are credited in:
- The Git commit history.
- The release notes for each release.
- A `CONTRIBUTORS.md` file (added at v1.1).

Thank you in advance for whatever you contribute.
