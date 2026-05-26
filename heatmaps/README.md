# Risk Heatmaps

The 5×5 likelihood × impact heatmap is the most legible cyber-risk artifact a board sees. This folder contains the methodology, the standalone interactive grid, and the conventions the rest of the program uses to keep heatmaps consistent across the executive dashboard, the board pack, and the Excel workbook.

| Artifact | Purpose |
|---|---|
| [`README.md`](README.md) | You are here. Methodology and conventions. |
| [`risk-heatmap.html`](risk-heatmap.html) | A self-contained, browser-openable interactive heatmap. Click a risk to see its detail. Useable as a standalone visual in a PDF export or as a presentation reference. |

The same heatmap appears, in slightly different form, in:

- `../dashboards/powerbi-build-pack/executive-dashboard-mockup.html` &mdash; embedded in the executive dashboard.
- The Power BI report itself, built from the visual layout spec (`../dashboards/powerbi-build-pack/visual-layout.md` Page 1, visual [D]).
- The Excel workbook's *Heatmap* sheet (`../templates/metrics-workbook.xlsx`).
- The sample board report (`../examples/sample-board-report.md`).

---

## Why a 5×5

A 5×5 grid is the right size for board reporting:

- **Coarse enough** that distinctions are meaningful. A 3×3 lumps too many risks together; a 7×7 implies a precision the underlying assessment does not have.
- **Familiar.** It's what the enterprise risk register and most regulators expect; cyber sits on the same page as the rest of the firm's risk story.
- **Color-bandable.** Five levels of likelihood × five of impact = twenty-five cells that band cleanly into Low (green), Medium (yellow / amber), High (orange / red), and Critical (deep red).

The program does not use anything other than 5×5 in board reporting. Operational reporting may use other granularities for diagnostic purposes; those do not travel upward.

---

## Axes

### Likelihood (rows, top = highest)

| Level | Label | Description | Indicative annual probability |
|---|---|---|---|
| 5 | Almost Certain | Expected to occur within the year; precedent in our environment. | >75% |
| 4 | Likely | Probably will occur within the year; precedent in industry. | 40&ndash;75% |
| 3 | Possible | Could occur within the year; precedent somewhere; not unprecedented for us. | 15&ndash;40% |
| 2 | Unlikely | Could occur but would be surprising in the year. | 5&ndash;15% |
| 1 | Rare | Would require unusual conditions to occur in the year. | <5% |

Likelihood is **per year**; the rating reflects probability over the next 12 months given current controls.

### Impact (columns, left = lowest)

| Level | Label | Financial proxy | Operational proxy | Reputational proxy |
|---|---|---|---|---|
| 1 | Insignificant | <$0.1M | <1 hour service disruption, <100 users | No coverage outside internal |
| 2 | Minor | $0.1M&ndash;$1M | 1&ndash;8h disruption, <10k users | Trade press mention, not headline |
| 3 | Moderate | $1M&ndash;$10M | 8&ndash;24h disruption, <100k users | National coverage, single news cycle |
| 4 | Major | $10M&ndash;$50M | 1&ndash;3 days, <1M users | International coverage, multi-day |
| 5 | Catastrophic | >$50M | >3 days, full retail population, regulator-driven public statement | Multi-week, named in coverage of the sector |

Impact is rated **post-controls** (residual). The inherent rating (pre-control) is captured separately for context but not plotted on the board heatmap.

---

## Cells &mdash; banding

The conventional banding used across the program:

| Score (L × I) | Band | Color | Default action |
|---|---|---|---|
| 1&ndash;4 | Low | Green | Monitor. No treatment required beyond standard controls. |
| 5&ndash;9 | Medium | Yellow / soft amber | Treat where cost-effective; track. |
| 10&ndash;14 | High | Orange | Active treatment plan; quarterly review. |
| 15&ndash;19 | Very High | Red | Treatment plan ratified by Executive Risk Committee; monthly review. |
| 20&ndash;25 | Critical | Deep red | Board awareness; standing agenda item until reduced. |

The bands are **descriptive**, not the appetite check. Whether a risk in a given cell is inside or outside appetite is a separate evaluation driven by the appetite category, the asset class, and the loss-tolerance annex in [`../docs/risk-appetite-framework.md`](../docs/risk-appetite-framework.md).

For boards, both pieces of information appear: the band (heatmap color) and the appetite status (chip or shading).

---

## Plotting conventions

### Which risks go on the board heatmap

- **Top 5&ndash;7 enterprise cyber risks** from the risk register, prioritized by `residual_score`.
- **All Critical and Very High** residual risks regardless of count, but capped at 12 for legibility; the rest are listed in an appendix.
- Risks that have moved into the upper-right quadrant since the prior quarter, even if not yet in the top 5&ndash;7 by score.

### Placement

- Each risk is a numbered circle placed in the cell of its **residual** score.
- The circle is filled with the program's neutral dark color; the cell background carries the band color.
- When two or more risks share a cell, circles cascade horizontally with a small offset.

### Movement

- An arrow from the prior-quarter cell to the current cell shows movement.
- Direction conventions: leftward / downward arrows are improvements; rightward / upward are deteriorations.
- Risks that have not moved show no arrow.
- New risks show a "new" badge instead of an arrow.

### Appetite overlay

- A subtle hatched overlay marks cells that sit **outside appetite** for the relevant category. The overlay is per-risk, not per-cell &mdash; the same cell may be inside appetite for one risk category and outside for another.
- A risk plotted in an outside-appetite cell is automatically flagged in the legend with an "outside appetite" badge and requires a treatment plan visible in the board pack.

---

## How to use the interactive heatmap

[`risk-heatmap.html`](risk-heatmap.html) opens in any browser. No build step, no JavaScript framework, no network. Click a placed risk to expand the detail. Click again to collapse.

It is intentionally **single-purpose**: it shows the top cyber risks plotted on the 5×5. It does not provide editing, ranking, or scoring functionality &mdash; that lives in the risk register (the workbook or your GRC platform).

You can:

- Open it in a browser during a board meeting as a clean reference.
- Export to PDF (File → Print → Save as PDF) for inclusion in the board pack as a single page.
- Adapt the placed risks and labels in-place by editing the HTML &mdash; the structure is short and well-commented.

---

## What boards consistently ask about a heatmap

Practitioner experience &mdash; the predictable questions and how to answer them:

1. **"Why is risk X where it is?"** &mdash; Lead with the impact rationale (most contentious) then the likelihood rationale. Reference the controls already in place that prevent it being higher.
2. **"What is the cost of moving this risk one cell?"** &mdash; A useful question. Have a sense; cite the active treatment plan and the expected band shift.
3. **"What does the appetite line look like?"** &mdash; Be ready to point at the cells inside vs outside appetite. If you can't articulate this, the heatmap is not yet doing its job.
4. **"Where would you place a hypothetical new risk if [scenario]?"** &mdash; Often the most valuable conversation. Have one or two scenarios pre-built so the conversation is grounded.
5. **"How does this compare to peers / industry?"** &mdash; Be careful with benchmarks. Peer placement is unreliable; sector trend reports (M-Trends, IBM Cost of a Data Breach, sectoral ISAC reports) are better signal.

---

## Anti-patterns

- **Everything in the lower-left.** A heatmap with all risks in Low-Low signals an assessment exercise nobody believes. Either the controls are extraordinary (rare) or the assessment is wishful. Boards are not impressed by a green heatmap; they are impressed by an honest one.
- **Too many risks plotted.** More than 10 risks on a single board heatmap creates visual noise. Use an appendix.
- **Different methodologies across quarters.** If the impact rubric changed, the QoQ movement on the heatmap is not interpretable. Counter: lock the rubric annually; document any change in the pack.
- **Heatmap without movement.** A static heatmap quarter after quarter trains the board to ignore it. If nothing moved, say so explicitly &mdash; do not pretend movement that isn't there.
- **Color-only encoding.** Some directors are colorblind. Always pair color with band labels and risk numbers.

---

## References

- ISO 31000:2018 §6 &mdash; risk assessment.
- COSO ERM (2017) &mdash; risk inventory and prioritization.
- The Open Group, *Open FAIR Body of Knowledge* &mdash; quantitative grounding for the impact rubric.
- NIST SP 800-30 Rev. 1, *Guide for Conducting Risk Assessments* &mdash; likelihood and impact scoring methodology.
- NACD, *Director's Handbook on Cyber-Risk Oversight* &mdash; how boards consume risk visualizations.

---

*A heatmap is a conversation, not a conclusion. Use it to focus the board on the few risks that matter and the few changes since last quarter.*
