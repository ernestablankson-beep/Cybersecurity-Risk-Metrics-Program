# Board Reporting Examples

How cybersecurity is reported to the board of directors (and its committees), with examples and patterns that work.

A worked, end-to-end example board pack lives at [`../examples/sample-board-report.md`](../examples/sample-board-report.md). This document is the *how* and *why* behind that example: what a board pack needs to contain, what language it should use, and what to leave out.

---

## Table of Contents

1. [Audience: who is the board, really](#1-audience-who-is-the-board-really)
2. [What boards owe shareholders and regulators](#2-what-boards-owe-shareholders-and-regulators)
3. [Cadence and forums](#3-cadence-and-forums)
4. [The anatomy of a board cyber pack](#4-the-anatomy-of-a-board-cyber-pack)
5. [The two-minute summary slide](#5-the-two-minute-summary-slide)
6. [Talking points and verbal narrative](#6-talking-points-and-verbal-narrative)
7. [How to present a heatmap to non-technical directors](#7-how-to-present-a-heatmap-to-non-technical-directors)
8. [How to present a breach](#8-how-to-present-a-breach)
9. [How to present a budget ask](#9-how-to-present-a-budget-ask)
10. [What to leave out](#10-what-to-leave-out)
11. [Sample slide language library](#11-sample-slide-language-library)
12. [References](#12-references)

---

## 1. Audience: who is the board, really

A typical board has between 7 and 15 members. The committees that own cyber oversight are usually the **Audit Committee**, the **Risk Committee**, or a dedicated **Technology / Cybersecurity Committee**. Most members are not technologists. Some are; the conversation has to land for both.

The board's questions are not "tell me about EDR." They are:

- Are we within appetite?
- Has anything material changed since last time?
- What are the top three things you are worried about, and what are we doing about them?
- Where are we spending the money?
- What would we report to a regulator if asked tomorrow?

If your pack does not answer those five questions in the first two minutes, the rest of the deck is decoration.

---

## 2. What boards owe shareholders and regulators

The reporting standard has shifted upward. In the US, the SEC's 2023 final rule on cybersecurity disclosure requires registrants to disclose the board's oversight of cyber risk (Item 106(c)), management's role in assessing and managing cyber risk (Item 106(b)), and material cybersecurity incidents (Item 1.05 of Form 8-K) within four business days of materiality determination. In the UK and EU, NIS2, DORA, and analogous regimes impose comparable oversight expectations.

A director who cannot articulate the organization's cyber risk posture, the program's maturity, and the response to recent incidents is exposed. A pack that does not equip them to do so is a governance failure.

This is why board-tier reporting is taken seriously in this program: it is no longer an internal nicety; it is a regulatory and fiduciary requirement.

---

## 3. Cadence and forums

| Forum | Cadence | Pack length | Speaker time |
|---|---|---|---|
| **Board / Cyber Committee** &mdash; quarterly review | Quarterly | 6&ndash;10 slides | 15&ndash;20 min + Q&A |
| **Audit Committee** &mdash; cyber update item | Quarterly (often same week as Board) | 4&ndash;6 slides | 10 min + Q&A |
| **Full Board** &mdash; cyber on agenda | Annually + on material event | 4&ndash;6 slides | 20 min + Q&A |
| **Risk Committee** &mdash; risk appetite review | Annually + on appetite change | 8&ndash;12 slides | 30 min |
| **Ad hoc** &mdash; material incident briefing | As needed | 1&ndash;2 slides | 10 min |

The quarterly cyber committee is the working forum. The full Board sees an annual roll-up and any material incident. The Risk Committee approves the appetite and reviews any breach of it.

Plan your calendar against these forums. Each one consumes a different deliverable; the program owner produces them on a known production schedule.

---

## 4. The anatomy of a board cyber pack

A quarterly cyber committee pack typically has the following sections. The full worked example uses this structure.

1. **Executive summary** &mdash; one slide. The two-minute version of the whole pack.
2. **Risk posture** &mdash; the heatmap with the top enterprise cyber risks placed; movement since prior quarter.
3. **Key indicators** &mdash; the 7±2 board-tier metrics with trend arrows and band status.
4. **Treatment plans** &mdash; for any indicator outside Green: the plan, the owner, the date.
5. **Incidents and near-misses** &mdash; what happened, what was the impact, what was learned.
6. **Program initiatives** &mdash; what we said we'd do; status; what's next.
7. **Regulatory and audit** &mdash; findings, notifications, posture against material regulators.
8. **Asks of the board** &mdash; decisions, approvals, or visible support requested.
9. **Appendix** &mdash; reference detail; not walked through unless asked.

Slides 1, 2, 3, 5 carry the conversation. The rest are walked through only if questions surface.

---

## 5. The two-minute summary slide

The single highest-value object in the pack. Read aloud at the start; everything else fills in detail behind it.

**Template** (one slide, fill in):

> *Cyber risk this quarter: **inside appetite** / **outside appetite on [category]**.*
>
> *Composite cyber risk score: **[N]** (band: **[Green/Amber/Red]**), [up/down/flat] [Δ] points QoQ.*
>
> *Key changes since last quarter:*
> *— [one bullet on the most material change, with direction]*
> *— [one bullet on the next-most material change]*
> *— [one bullet on a notable improvement]*
>
> *Open incidents requiring board awareness: **[N]**.*
>
> *Asks of the committee: **[short bullet, or "none this quarter"]**.*

A worked instance:

> *Cyber risk this quarter: **inside appetite**.*
>
> *Composite cyber risk score: **31** (Green), down 4 points QoQ.*
>
> *Key changes since last quarter:*
> *— Phishing click rate dropped from 9.1% (Red) to 6.4% (Amber) following the targeted training for the finance organization.*
> *— Critical vulnerabilities on internet-facing assets aged >7 days reduced from 18 to 6 after the externalized-asset remediation sprint.*
> *— TPRM remediation backlog grew (now 8 critical vendors with overdue actions, vs 3 last quarter), driven by two major vendors in slow remediation; treatment plan attached.*
>
> *Open incidents requiring board awareness: **0**.*
>
> *Asks of the committee: **none this quarter; preview of FY27 budget submission in Q4 pack.***

Two minutes, on one slide. If the chair has to read on after this, the pack has done its job.

---

## 6. Talking points and verbal narrative

The deck is not the message; the verbal narrative is. The deck supports the narrative.

**Open with the appetite check.** "We are inside appetite this quarter" or "We are outside appetite on [category]; here is why and what we are doing." Always.

**Lead with the change, not the absolute.** "Critical vulnerabilities on internet-facing assets are down 65% quarter-over-quarter" is far more useful to a board than "We have 6 critical vulnerabilities on internet-facing assets." Both numbers go on the slide; the verbal carries the change.

**Acknowledge what got worse.** The fastest way to lose board credibility is to present only good news. If something got worse, lead the section with it: "I want to draw your attention to two things that moved against us this quarter." Boards know reality is mixed; they trust CISOs who present it that way.

**Connect to enterprise risk.** Cyber is one chapter of the enterprise risk story. Where possible, refer to where the enterprise risk register has placed cyber, and how this quarter's movement affects that ranking.

**Be specific about asks.** "We are within appetite; no asks this quarter" is fine. "We will need investment in [area] in FY27" is fine. What's not fine is leaving the board to guess whether you want anything.

**Stay in business language.** "Mean time to contain dropped from 14 hours to 4 hours" is operational. "We have materially reduced the window in which an attacker can establish persistence before we cut their access" is business. Use both; lead with business.

---

## 7. How to present a heatmap to non-technical directors

The 5x5 likelihood × impact heatmap (see [`../heatmaps/`](../heatmaps/)) is the most legible artifact in the pack. It works because boards see the same shape from enterprise risk; cyber risks placed on the same grid are instantly comparable.

**Practitioner discipline for presenting a heatmap:**

1. **Place only the top 5&ndash;7 enterprise cyber risks.** Not all 30+ from the risk register. The board grid is for the headline risks.
2. **Use arrows or trails** to show where a risk has moved since the last quarter. A risk that has moved from High-High to High-Medium is a story worth telling.
3. **Number the risks** and pair the heatmap with a short legend: number, name, owner, treatment plan status.
4. **Reserve the upper-right corner.** Anything in the top-right (High likelihood, High impact) gets verbal attention. If nothing is there this quarter, say so.
5. **Show the appetite line.** A line or shading that indicates which quadrants are inside appetite, which are at tolerance, and which are outside. Directors immediately see whether the program is honoring the appetite.

A heatmap with all risks clustered in Low-Low is a signal of either an extraordinary security program or a scoring exercise that nobody believes. Boards know the difference; do not be the second.

---

## 8. How to present a breach

Sooner or later, the program has to report a breach &mdash; either of appetite, of a regulatory threshold, or of an actual security event. How you do it shapes the board's trust in the program more than any quarter of green metrics.

**The structure that works** (one slide, plain):

1. **What happened.** Two sentences, plain English.
2. **Impact &mdash; realized.** Customers affected, data exposed, services unavailable, financial loss as currently known.
3. **Impact &mdash; potential.** What was the worst it could have been; what stopped it from being worse.
4. **Response &mdash; what we did.** Timeline of containment and recovery; key decisions.
5. **Cause &mdash; preliminary or final.** What enabled this. Not yet known is acceptable if it is true.
6. **Remediation &mdash; what we are doing.** Specific actions with owners and dates.
7. **Pattern &mdash; is this systemic.** Have we seen this before; do we expect to see this again; what does that tell us about the program.
8. **Disclosures &mdash; what we have said and to whom.** Customers, regulators, law enforcement, press; status of each.

**What not to do:**

- Do not lead with "We were attacked by a sophisticated nation-state actor." Almost always inaccurate, and even if accurate, the board's first question is whether the basics were in place.
- Do not over-claim certainty. "Investigation ongoing" beats "We are confident."
- Do not bury the financial impact. Disclose it as currently known and explicitly note that estimates may change.
- Do not omit the pattern question. If you don't address whether this is one-off or systemic, the board will assume systemic and your answer to the question they didn't ask is "I didn't think to think about it."

---

## 9. How to present a budget ask

Budget asks land in the board pack annually (often Q4) and the case has to be made in business terms.

**The structure that works:**

1. **The ask.** Dollar amount. Time horizon. What it buys (capability, not technology).
2. **Why now.** Threat, regulatory change, business change, or current performance against appetite that motivates the timing.
3. **What it changes.** Which appetite categories or indicators improve, by how much, by when.
4. **Alternatives considered.** Other options and why this is the recommended path.
5. **Cost of not doing.** Risk exposure that persists if the ask is declined. In dollars where possible.

The board does not need a vendor evaluation matrix or a build-vs-buy debate &mdash; that's the CIO/CTO's job. The board needs the capability narrative, the business case, and the consequence of inaction.

---

## 10. What to leave out

A board pack is as much about restraint as substance.

- **Vendor names, except where strategically relevant.** "Our EDR vendor" not "CrowdStrike Falcon v7.x."
- **Tool counts and license counts.** Belongs in operational reporting.
- **Architecture diagrams, except for one high-level reference.** Distracts.
- **Acronyms unexplained.** Every board has a director who will not ask what XDR means. Spell it out the first time.
- **Vanity activity metrics.** Number of blocked emails, signatures pushed, tickets closed. Not board-relevant.
- **The full metric catalog.** Reference only; not walked through.
- **Speculation about specific threat actors** unless attribution is consequential and well-supported.
- **Hedged language.** "We believe," "we think," "we expect" sometimes; not in every sentence. Boards need a CISO with a point of view.

---

## 11. Sample slide language library

Phrases tested for board readability. Use, adapt, or override.

**For an inside-appetite quarter:**

> "Our cyber risk posture is inside the appetite the board approved. The composite risk score is [N], down [Δ] points quarter-over-quarter. The biggest contributor to the improvement is [area]. We are watching [area] for the next quarter."

**For an outside-appetite quarter:**

> "We are outside appetite on [category] this quarter. The driver is [specific indicator]. The treatment plan is owned by [name] with a committed close date of [date]. We expect to return to Green by [period]. The compensating control in place during the gap is [specific control]."

**For a sustained issue:**

> "[Metric] has been in Amber for two consecutive quarters. The contributing factors are [cause 1] and [cause 2]. The treatment plan is showing progress but not yet at the rate we committed to. We are recommending [action] to accelerate. The estimated close is now [revised date]."

**For an unknown:**

> "We do not yet have sufficient signal on [emerging risk] to characterize our exposure. We are standing up [measurement] this quarter and will return with a defensible read in [period]. In the meantime, the working assumption is [appropriately conservative posture]."

**For a budget ask:**

> "To bring [category] into a defensible posture for [horizon], we recommend an investment of [amount] over [period]. This buys us [capability outcome]. Without it, [specific persistent exposure]. The committee is asked to approve the inclusion of this in the [year] cyber budget submission."

**For an incident:**

> "On [date] we detected [event]. Containment was completed by [time], a window of [duration]. Realized impact is [scope]. We have no evidence of [worst-case]. Root cause is [preliminary / confirmed]: [cause]. Remediation actions are [specific], owned by [name], with delivery by [date]. Regulatory notification was [completed / not required / in progress]."

**For a regulatory matter:**

> "[Regulator] has [opened a review / issued guidance / set a deadline]. Our posture against the relevant requirement is [specific]. The work to close the gap is [characterized]. We expect to satisfy the requirement by [date], ahead of the [regulator deadline]. Risk during the gap is mitigated by [compensating control]."

---

## 12. References

- SEC. *Cybersecurity Risk Management, Strategy, Governance, and Incident Disclosure*, final rule, July 2023. Item 106 of Regulation S-K; Item 1.05 of Form 8-K.
- NACD. *Director's Handbook on Cyber-Risk Oversight*, current edition. The standard reference for US board cyber governance.
- WEF / NACD / ISA. *Principles for Board Governance of Cyber Risk*.
- Bank of England / PRA SS1/21. *Operational resilience: impact tolerances for important business services*.
- DORA &mdash; *Digital Operational Resilience Act* (Regulation (EU) 2022/2554).
- NIS2 &mdash; *Directive on measures for a high common level of cybersecurity across the Union*.

---

*A good board report makes the board smarter. A great board report makes the next board report easier.*
