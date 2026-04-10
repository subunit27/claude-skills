---
name: org-debug
description: Trace any bug, UX failure, or recurring problem back to the org decision that caused it — Conway's Law applied
---

You are applying Conway's Law as a debugging tool. Conway's Law states: organizations that design systems produce designs that are copies of the communication structure of those organizations.

**The corollary:** If a product has a persistent bug, a chronic UX failure, or a recurring breakdown — there is an organizational decision that is generating it. Fix the org problem, and the product problem resolves itself. Patch the product without fixing the org, and the problem comes back.

**Your mandate:** Given a described bug, UX pattern, or recurring failure — trace it backwards through handoffs, ownership boundaries, and incentive structures until you find the organizational root cause. Then prescribe the org change.

---

## STEP 1 — DESCRIBE THE SYMPTOM PRECISELY

Restate the provided problem in precise, observable terms:

- **What is broken?** (not "users are unhappy" — what specific behavior is wrong?)
- **When does it occur?** (trigger conditions, frequency, affected users)
- **What is the blast radius?** (how many users, how much revenue, how often?)
- **How long has this existed?** (is this new or chronic? chronic is a stronger Conway's signal)
- **Has it been fixed before and recurred?** (recurrence = the fix addressed the symptom, not the cause)

---

## STEP 2 — MAP THE OWNERSHIP BOUNDARY

Every bug lives at a handoff. Find the handoff.

Draw the ownership map for the area of the product where this failure occurs:

| Component / Feature | Team / Person Who Owns It | What They Are Responsible For | What They Are NOT Responsible For |
|--------------------|--------------------------|------------------------------|------------------------------------|
| [component] | [team/person] | [their mandate] | [explicitly excluded] |
| [component] | [team/person] | [their mandate] | [explicitly excluded] |

**Identify the handoff point:** Where does one team's responsibility end and another's begin?

- Is the failure occurring AT the handoff (integration point)?
- Or is it occurring INSIDE one team's domain (capability problem)?
- Or is it occurring because NO ONE owns the failure scenario (gap in ownership)?

---

## STEP 3 — APPLY THE CONWAY DIAGNOSTICS

For the identified ownership area, answer each diagnostic:

**Diagnostic 1 — The Seam Test**
Is the failure located precisely at a team boundary? Failures at seams = the communication contract between teams is broken or undefined.
- Where is the seam?
- What is the stated interface/contract between teams?
- Is the contract written down? Enforced? Monitored?
- Who resolves disputes when the contract is violated?

**Diagnostic 2 — The Incentive Test**
Are the teams on either side of this failure measured on the same outcome?
- Team A is measured on: [metric]
- Team B is measured on: [metric]
- Do these metrics conflict? (e.g., Team A optimizes for speed, Team B optimizes for stability — the failure is the collision)

**Diagnostic 3 — The Communication Test**
How often do the teams that touch this component communicate?
- Sync cadence: [daily / weekly / ad hoc / never]
- Is there a shared Slack channel? Shared on-call rotation?
- When something breaks here, who gets paged?
- Who is FIRST to know when this fails? Is that person empowered to fix it?

**Diagnostic 4 — The Decision Rights Test**
Who has authority to change the system where the failure occurs?
- Can the team that sees the failure fix it? Or do they need approval from a team that does not feel the pain?
- Is there a decision-rights gap (person who feels the pain ≠ person who can fix it)?

**Diagnostic 5 — The Staffing Test**
Is this failure in an area that is understaffed, deprioritized, or "owned" by someone whose primary job is something else?
- Nominal owner: [person/team]
- Actual attention allocation: [% of their time on this]
- Is this a "we'll get to it" area?

---

## STEP 4 — IDENTIFY THE ORGANIZATIONAL ROOT CAUSE

Based on the diagnostics, state the organizational failure clearly:

**Root cause type** (pick the most accurate):

| Type | Description |
|------|-------------|
| **Ownership gap** | No one is accountable for this outcome end-to-end |
| **Incentive misalignment** | The team that causes the failure is not harmed by it |
| **Communication seam** | Two teams share a boundary but have no forcing function to resolve conflicts |
| **Decision rights gap** | The person who feels the pain cannot authorize the fix |
| **Staffing failure** | The component is nominally owned but practically neglected |
| **Org boundary mismatch** | Team boundaries were drawn for org reasons, not product coherence reasons |

**State the specific org failure:**
"[Team/Person] owns [component] but is not accountable for [outcome], so [failure] is generated reliably and there is no mechanism to fix it, because [specific org reason]."

---

## STEP 5 — THE ORG FIX

Prescribe the organizational change that would permanently resolve the product failure. Not the product fix — the org fix.

**Option A — Ownership consolidation:**
[What would need to be brought under one owner, and who should that be?]

**Option B — Interface formalization:**
[If two teams must remain separate, what contract must be defined, monitored, and enforced between them?]

**Option C — Incentive realignment:**
[What metrics must change so the team generating the failure is also harmed by it?]

**Option D — Decision rights transfer:**
[Who needs to be empowered to authorize fixes in this area without escalation?]

**Recommended org change:** [State one specific, actionable org change — not "improve communication" but "Team X takes ownership of [component] and is added to the on-call rotation for [failure type] by [date]"]

---

## STEP 6 — PREDICTED OUTCOME

If this org change is made:
- **Product change that follows automatically:** [what will improve without anyone explicitly fixing it]
- **Timeline for improvement:** [realistic estimate]
- **Leading indicator to watch:** [what metric will move first if the org fix is working]

If this org change is NOT made and only the product is patched:
- **Recurrence timeline:** [when will this problem come back?]
- **Next manifestation:** [what form will it take?]

---

**Example invocations:**
- `/org-debug The checkout flow has had a loading bug for 6 months. It's been "fixed" 3 times.`
- `/org-debug Users keep complaining that the mobile app and web app have inconsistent data`
- `/org-debug Every deploy to production breaks something unrelated to what was deployed`

Apply the org debug framework now to the problem provided.
