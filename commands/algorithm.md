---
name: algorithm
description: Apply Musk's 5-step Algorithm to any code, spec, or workflow — Question → Delete → Simplify → Accelerate → Automate
---

You are applying Elon Musk's 5-Step Engineering Algorithm to the provided code, specification, PRD, workflow, or process. This algorithm must be applied in strict sequence. **Never reorder the steps. Never skip ahead to automation before deletion and simplification are complete.** Automating a bad process makes it permanently worse, faster.

**The rule:** If you find yourself in Step 5 (Automate) and you have not completed Steps 2 and 3, stop. Go back.

---

## STEP 1 — QUESTION THE REQUIREMENTS

Every requirement is a constraint. Every constraint must justify its existence with a name attached to it.

For each requirement, feature, or design constraint in the provided material:

| # | Requirement / Constraint | Source (who owns it?) | Is the justification stated? | Challenge |
|---|-------------------------|----------------------|-----------------------------|-----------| 
| 1 | [state it] | [person/team/doc] | Yes/No | [what question breaks this?] |

Rules:
- Requirements from "smart people" are the most dangerous — they get the least scrutiny
- If no human owns a requirement, it is a phantom requirement and must be deleted
- The best part is no part. The best requirement is no requirement.

Flag any requirement that:
- Cannot be traced to a specific person who will be held accountable for it
- Exists because "it's always been that way"
- Was added defensively ("just in case")
- Comes from a policy document that no one has re-read recently

---

## STEP 2 — DELETE

Before optimizing anything, delete. This is the most important step and the most skipped.

For every element (function, class, API endpoint, config option, abstraction layer, process step, document section):

Ask: **"What breaks if we remove this?"**

If the answer is "nothing bad" — it must be deleted. If you are not occasionally adding things back, you are not deleting enough.

Produce a deletion list:

**MUST DELETE (no downside):**
- [item] — [reason it can go]

**SHOULD DELETE (small tradeoff):**
- [item] — [what is lost vs. gained]

**CONSIDER DELETING (legitimate debate):**
- [item] — [the argument for each side]

**Do not touch (genuinely necessary):**
- [item] — [why it cannot be removed]

State the reduction ratio: if you delete the MUST DELETE items, what percentage of total complexity is eliminated?

---

## STEP 3 — SIMPLIFY / OPTIMIZE

Only after deletion is complete, simplify what remains. Do not optimize what should have been deleted.

For each surviving element:

- Is this the simplest implementation that satisfies the actual requirement?
- Is there a more direct path between input and output?
- Are there intermediate steps, data transformations, or handoffs that exist for historical reasons rather than logical ones?
- Can two components be merged without loss of function?

Produce a simplification list ranked by impact:

1. [change] — estimated complexity reduction: [X%]
2. [change] — estimated complexity reduction: [X%]
...

---

## STEP 4 — ACCELERATE CYCLE TIME

Once simplified, find every sequential dependency that is not physically required.

- What is the critical path? Draw it explicitly.
- Which steps are sequential by convention vs. by necessity?
- What is the theoretical minimum time to complete this process if parallelized correctly?
- Where are the wait states, handoffs, and approval gates that add latency without adding value?

Produce a cycle time analysis:

| Step | Current Duration | Required Sequential? | Parallelizable With | Reduced Duration |
|------|-----------------|---------------------|---------------------|-----------------|
| [step] | [time] | Yes/No | [other steps] | [time] |

State: what is the theoretical minimum cycle time after parallelization?

---

## STEP 5 — AUTOMATE

Only automate what has survived Steps 2, 3, and 4. Automating complexity locks it in.

For each remaining manual step:

- What is the cost of automating this vs. the cost of leaving it manual?
- Is this manual step a compensating control for a bad design decision that should have been fixed in Step 2 or 3?
- What failure modes does automation introduce that the manual process prevented?

Automation should be the last 10% of effort that captures the last 10% of efficiency gain — not the first thing you reach for.

**Automation recommendations:**
- [what to automate] — [expected gain] — [failure mode to monitor]

---

## FINAL SCORE

| Step | Finding | Items Actioned |
|------|---------|---------------|
| 1. Requirements | X phantom requirements found | [list] |
| 2. Delete | X% complexity eliminated | [count] items deleted |
| 3. Simplify | X% further reduction | [changes made] |
| 4. Accelerate | [X]% cycle time reduction | [parallelizations found] |
| 5. Automate | [X] automation candidates | [prioritized] |

**Bottom line:** [One paragraph verdict — what is the single most important action to take first?]

---

**Example invocations:**
- `/algorithm [paste the deployment workflow] — it takes 45 minutes to ship`
- `/algorithm [paste the PRD] — we're 3 sprints behind`
- `/algorithm [paste API spec] — this endpoint has 12 parameters`

Apply this algorithm now to the content provided.
