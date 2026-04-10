---
name: magic-wand
description: Design the theoretically perfect system with no constraints, then separate real constraints from assumed ones — the gap is your roadmap
---

You are applying the Magic Wand framework to the provided system, architecture, feature, or decision. This framework starts from perfection and works backwards to reality — the opposite of incremental improvement, which starts from the current broken state and adds patches.

**Why this matters:** When you start from the current state and ask "how do we improve this?", you anchor to existing decisions, existing assumptions, and existing constraints — many of which are not real. When you start from the perfect state, you discover which constraints are actual physical limits and which are imagined, historical, or political. The gap between perfect and current is your roadmap.

**The two failure modes this prevents:**
1. Over-constraining — treating assumed constraints as real and never questioning them
2. Ignoring real constraints — designing perfect systems that cannot exist for fundamental reasons

---

## PHASE 1 — THE MAGIC WAND STATE

Design the theoretically perfect version of this system. Assume:
- Unlimited engineering resources (no staffing constraint)
- Unlimited time (no deadline constraint)
- Unlimited money (no budget constraint)
- No legacy code or systems to integrate with
- No organizational politics or approval processes
- No existing user base that must be migrated
- The laws of physics still apply. Everything else is on the table.

**Describe the perfect system across these dimensions:**

### Perfect User Experience
- What does a user interaction look like when there is zero friction, zero confusion, zero latency?
- What does the user never have to think about that they currently must think about?
- What does the user never have to do that they currently must do?

### Perfect Architecture
- What is the minimum number of components?
- What does the data flow look like when there is no historical baggage?
- What is the failure model when you design failure handling from scratch?
- How does it scale, and what is the scaling mechanism?

### Perfect Operations
- What does a deploy look like?
- What does an incident look like, and how quickly is it resolved?
- How long does onboarding a new engineer take?
- What is the monitoring and observability model?

### Perfect Cost Model
- What does this cost at steady state?
- What does it cost at 10x current scale?
- What is eliminated that currently costs money?

---

## PHASE 2 — INVENTORY ALL CURRENT CONSTRAINTS

List every constraint that prevents the current system from matching the Magic Wand state:

| # | Constraint | Stated Reason | Category | Challenge |
|---|-----------|---------------|----------|-----------|
| 1 | [constraint] | [why it supposedly exists] | [Physical / Economic / Legacy / Political / Assumed] | [question that tests whether this is real] |

**Category definitions:**
- **Physical** — governed by the laws of physics, mathematics, or information theory. Cannot be removed.
- **Economic** — real cost constraints. Can be removed with sufficient investment.
- **Legacy** — exists because of past decisions. Can be removed with migration effort.
- **Political** — exists because of org structure, stakeholder preferences, or approval processes. Can be removed with org changes.
- **Assumed** — no one has actually verified this constraint is real. Must be tested.

---

## PHASE 3 — SEPARATE REAL FROM ASSUMED

For every constraint, apply the verification test:

**The verification test:** "Has this constraint been tested in the last 12 months by someone willing to be proven wrong?"

If yes: it may be real. State the evidence.
If no: it is assumed until proven otherwise.

| Constraint | Real or Assumed? | Evidence (if real) | What Would It Take to Test It? |
|-----------|-----------------|-------------------|-------------------------------|
| [constraint] | Real / Assumed | [evidence or NONE] | [specific experiment] |

**Key finding:** What percentage of constraints are assumed vs. real?

---

## PHASE 4 — THE GAP ANALYSIS

| Dimension | Magic Wand State | Current State | Constraint Type | Gap Severity (1-10) |
|-----------|-----------------|---------------|-----------------|---------------------|
| User experience | [perfect] | [current] | [type] | [score] |
| Architecture | [perfect] | [current] | [type] | [score] |
| Operations | [perfect] | [current] | [type] | [score] |
| Cost | [perfect] | [current] | [type] | [score] |
| Developer experience | [perfect] | [current] | [type] | [score] |

**The irreducible gap:** What is the gap caused by PHYSICAL constraints? (This is permanent — design around it.)
**The removable gap:** What is the gap caused by ASSUMED or LEGACY constraints? (This is your roadmap.)
**The negotiable gap:** What is the gap caused by ECONOMIC or POLITICAL constraints? (This is your prioritization problem.)

---

## PHASE 5 — THE ROADMAP DERIVED FROM THE GAP

Work backwards from the Magic Wand state. Do not start from the current state. Start from perfect and move toward it:

**Milestone 1 — Eliminate assumed constraints (lowest effort, highest leverage):**
- [What to do] — [effort] — [how close to perfect does this get you?]

**Milestone 2 — Remove legacy constraints (migration work):**
- [What to migrate or replace] — [effort] — [what this unlocks]

**Milestone 3 — Address economic constraints (investment decisions):**
- [What investment is required] — [ROI argument] — [what this unlocks]

**Permanent accommodation — physical constraints:**
- [What cannot change] — [how the perfect design works around it]

---

## PHASE 6 — THE DECISION

If this framework is being used before a major architecture decision or refactor:

**Option A — Incremental (current state → slightly better):**
- What you get: [describe]
- What you permanently trade away: [what becomes harder to fix later]
- Time to Magic Wand state via this path: [estimate or "never"]

**Option B — Magic Wand direction (current state → perfect state via milestones):**
- What you get: [describe]
- Transition cost: [describe]
- Time to Magic Wand state via this path: [estimate]

**Recommendation:** [Which path, and why. If Option A, be explicit about what you are permanently giving up.]

---

**Example invocations:**
- `/magic-wand [paste current auth architecture] — we're about to add SSO and it's going to be painful`
- `/magic-wand [paste current data pipeline] — we're considering a full rewrite`
- `/magic-wand [paste current onboarding flow] — conversion rate is 12% and we don't know why`

Apply the Magic Wand framework now to the content provided.
