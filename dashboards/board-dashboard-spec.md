# Board Dashboard &mdash; Specification

The **quarterly board cyber dashboard**: a one-page snapshot a director can absorb in two minutes and a CISO can speak to for fifteen.

**Audience.** Board of Directors, Audit Committee, Risk Committee, Cyber / Technology Committee. Non-technical members included.

**Form.** A single landscape page, optimized for projection and for inclusion in a quarterly board pack as a PDF.

**Refresh.** Quarterly, locked at the close of the reporting period. The board sees a snapshot, not a live view.

---

## Design principles

1. **7±2 indicators.** No more. The board does not want depth; they want signal.
2. **Trend over level.** Every indicator carries an arrow and a delta vs. prior quarter. The change is the story.
3. **Plain language, board grammar.** Indicators are named in business terms, not telemetry terms.
4. **One color encoding.** Green / Amber / Red / Critical, consistent with the appetite framework.
5. **Heatmap at the heart.** The board's most natural visual is the 5×5; cyber risks placed on it tie into enterprise risk language.
6. **Treatment plans always visible.** Anything outside Green has an owner and a date, on the page.

---

## Page layout

```
┌──────────────────────────────────────────────────────────────────────────────────┐
│ HEADER  Organization · Board pack · Quarter · Pack version                       │
├──────────────────────────────────────────────────────────────────────────────────┤
│  THIS QUARTER IN ONE LINE                                                    [A] │
│  "Inside appetite. Composite risk score 31 (Green), down 4 pts. Largest         │
│   improvement: phishing click rate. Watch: TPRM backlog."                       │
├────────────────────────────────────────┬─────────────────────────────────────────┤
│  RISK APPETITE — SIX CATEGORIES   [B]  │  TOP CYBER RISKS — HEATMAP         [C]  │
│  6-row table:                          │  5×5 grid with 5–7 numbered risks       │
│  Category · Appetite · Status          │  plus arrows for QoQ movement           │
├────────────────────────────────────────┴─────────────────────────────────────────┤
│  BOARD-TIER METRICS (7±2)                                                    [D] │
│  Table: Metric · This Q · Last Q · Δ · Band · 4-quarter sparkline · Owner       │
├──────────────────────────────────────────────────────────────────────────────────┤
│  WHAT MOVED, WHY, AND WHAT WE'RE DOING                                       [E] │
│  Three narrative cards: an improvement, a deterioration, a watchpoint           │
├──────────────────────────────────────────────────────────────────────────────────┤
│  ASKS OF THE BOARD                                                           [F] │
│  Short list. Or "none this quarter."                                            │
├──────────────────────────────────────────────────────────────────────────────────┤
│ FOOTER  Methodology link · Data quality flag · Speaker · Distribution            │
└──────────────────────────────────────────────────────────────────────────────────┘
```

---

## Visual specifications

### [A] This quarter in one line

- **Type:** Single-line statement, ~25 words.
- **Content:** Appetite status (inside / outside on category) · composite risk score and direction · most material improvement · most material watchpoint.
- **Authoring:** Drafted by the metrics program owner, reviewed by the CISO before the pack is finalized.

### [B] Risk appetite &mdash; six categories

- **Type:** Six-row table.
- **Columns:** Category · Stated appetite (Averse / Minimal / Cautious / Open / Hungry) · Status (Inside / At tolerance / Outside).
- **Status encoding:** Color chip plus text label.
- **No numbers**; this view is qualitative. Quantitative detail lives in the appendix.

### [C] Heatmap &mdash; top cyber risks

- **Type:** 5×5 grid (likelihood × impact) with placed risks.
- **Risks placed:** 5&ndash;7 enterprise cyber risks, numbered.
- **Movement:** Arrow from prior-quarter cell where applicable.
- **Legend:** Number · Short name · Treatment status icon (●● on track / ●○ at risk / ○○ overdue / ✓ closed).
- **Appetite shading:** Lighter overlay distinguishing inside-appetite cells from outside-appetite cells.
- **Source:** Same heatmap as `../heatmaps/risk-heatmap.html` with the board-curated risk list.

### [D] Board-tier metrics (7±2)

- **Type:** Table of 7&ndash;9 indicators chosen for board relevance.
- **Recommended composition** (illustrative; see `kpi-kri-methodology.md` §6 for the discipline):

| # | Metric | Why on the board pack |
|---|---|---|
| 1 | Composite cyber risk score (XDC-001) | Headline single number; tracks all programs. |
| 2 | % critical vulnerabilities on internet-facing assets >7 days (VLN-002) | Most board-recognized risk category; directly tied to appetite. |
| 3 | Mean time to contain (INC-002) | Operational maturity proxy; board-readable. |
| 4 | % privileged accounts with MFA (IAM-001) | Single highest-leverage preventive control. |
| 5 | Phishing simulation click rate (AWR-001) | Most relatable, used by every board. |
| 6 | Public cloud storage buckets containing data (CLD-002) | Recurrent press topic; appetite breach if non-zero sustained. |
| 7 | % critical vendors with current assessment (TPM-001) | TPRM is a board priority since SolarWinds. |
| 8 | Open audit findings (cyber) (CMP-001) | Compliance posture; relevant to Audit Committee. |
| 9 | Reserved / sector-specific | E.g., DORA-aligned operational resilience metric for FS. |

- **Columns:** Metric name · This Q · Last Q · Δ · Band · 4-quarter sparkline · Owner.
- **Sort:** By band severity (Critical first), then by deterioration.
- **Cell coloring:** Band-only; no other conditional formatting.

### [E] What moved, why, and what we're doing

- **Type:** Three narrative cards, ~40 words each.
- **Content discipline:**
  - **One improvement** &mdash; with credit to the team and clear cause-and-effect.
  - **One deterioration** &mdash; with cause analysis and the treatment plan.
  - **One watchpoint** &mdash; an emerging concern not yet a deterioration.
- **Authoring:** Drafted by the metrics program owner; reviewed by the CISO. The verbal narrative in the meeting tracks these cards.

### [F] Asks of the board

- **Type:** Short list (typically 0&ndash;3 items).
- **Each item:** Decision requested · timing · context.
- **If none:** State "None this quarter" explicitly. Empty space invites speculation.

---

## What's deliberately not on this page

- Operational counts (blocked attacks, signatures, training completion).
- Vendor names.
- Architecture or technical diagrams.
- Acronyms unexplained.
- Charts that require a Y-axis legend to interpret.
- Metric definitions (they live in the appendix and in `docs/metric-definitions.md`).
- Data quality details (footnote only).

---

## Authoring workflow

1. **Day 1 of close week** &mdash; metrics program owner pulls the executive dashboard data, snapshots the board-tier indicators.
2. **Day 2** &mdash; drafts the one-line header (A), the narrative cards (E), and the asks (F).
3. **Day 3** &mdash; CISO review; revisions.
4. **Day 4** &mdash; cross-check with the risk register (heatmap placement) and with Internal Audit (open findings count).
5. **Day 5** &mdash; pack circulated to the committee chair as pre-read.
6. **Meeting day** &mdash; CISO presents, leveraging this single page; appendix (the executive dashboard, the full catalog, methodology) for any deep-dive question.
7. **Post-meeting** &mdash; pack and minutes archived; treatment plan commitments captured into the program's tracking.

---

## Acceptance criteria

The board dashboard is ready when:

- Every metric on it traces to the catalog with a current data-quality green flag.
- Every band assignment is reproducible from the catalog thresholds.
- The narrative cards have been reviewed by the CISO.
- The committee chair has pre-read and confirmed no blocking concerns.
- The one-line header passes the "can a director paraphrase this aloud?" test.

---

## Sample header instances

A library to anchor the form. Each is a single sentence the speaker reads first.

> *"Inside appetite. Composite risk score 31 (Green), down 4 pts QoQ. Largest improvement: phishing click rate (Red → Amber). Watch: TPRM backlog (Green → Amber)."*

> *"Outside appetite on availability. Composite risk score 47 (Amber), up 9 pts QoQ. Driver: two extended outages on tier-1 services. Treatment plan ratified; full review of resilience controls underway."*

> *"Inside appetite. Composite risk score 22 (Green), flat QoQ. No material changes. Next quarter we expect the cloud migration to begin moving several indicators; pre-mitigation plan in pack."*

> *"Material incident this quarter; full briefing in next agenda item. Excluding the incident, posture is inside appetite. Post-incident review and remediation actions summarized at the back."*

---

*The board dashboard is the most concentrated artifact in the program. Every word, every visual element is there because removing it would lose decision-relevant signal.*
