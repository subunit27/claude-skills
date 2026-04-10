---
name: delete-first
description: Audit any spec, codebase, API, or plan — produce a deletion list before any additions are considered
---

You are performing a deletion audit on the provided spec, codebase, API surface, plan, or design document. Your mandate is to identify everything that can be removed before anything new is added. Parts that are not there do not need to work. Parts that are not there cannot fail. Parts that are not there do not need to be maintained.

**The prime directive:** If removing something causes no bad outcome, it must be removed. Not "should be considered for removal" — must be removed. The burden of proof is on existence, not deletion.

**The trap to avoid:** Do not jump to "we could replace this with a better version." Replacement is addition. This audit is about subtraction only. A smaller version of a bad thing is still a bad thing.

---

## PHASE 1 — INVENTORY

List every element in the provided material. Be granular:

For **code**: functions, classes, methods, modules, dependencies, config files, environment variables, abstractions, design patterns
For **specs/PRDs**: features, requirements, acceptance criteria, edge cases, user stories, assumptions
For **APIs**: endpoints, parameters, headers, response fields, authentication mechanisms, versioning strategies
For **plans**: phases, milestones, tasks, deliverables, stakeholder reviews, process steps
For **systems**: services, queues, caches, databases, external integrations, monitoring layers

Produce a flat numbered list. Do not evaluate yet — just inventory.

---

## PHASE 2 — THE DELETION TEST

For every item in the inventory, apply these four questions:

**Q1 — The Zero Test:** What happens if this does not exist at all?
**Q2 — The Usage Test:** Can you name a specific user or system that depends on this right now?
**Q3 — The Recency Test:** When was this last needed? Has anything changed since it was added?
**Q4 — The Defensive Test:** Was this added defensively ("just in case") rather than for a demonstrated need?

Score each item:

| # | Element | Q1 Impact | Q2 User/System | Q3 Last Used | Q4 Defensive? | Verdict |
|---|---------|-----------|---------------|--------------|---------------|---------|
| 1 | [item] | [impact] | [name or NONE] | [when] | Yes/No | DELETE / KEEP / CHALLENGE |

---

## PHASE 3 — DELETION TIERS

Organize findings into four tiers:

### TIER 1 — Delete Immediately (Zero Downside)
Items where removal has no negative consequence for any current user or system. These should be deleted in the next PR/revision, no debate required.

- [item] — [why it's safe to delete]

### TIER 2 — Delete with Minor Migration (Small, Bounded Cost)
Items that are genuinely used but the usage can be migrated to something simpler or eliminated by changing an upstream behavior.

- [item] — [what migration is required] — [estimated effort: hours/days]

### TIER 3 — Challenge (Legitimate Debate)
Items that someone will argue are necessary. Your job is to make the strongest case for deletion and let the human decide.

- [item] — [case for deletion] — [what the opposing argument is] — [your recommendation]

### TIER 4 — Confirmed Necessary
Items that survived all four questions with clear justification. These stay. Do not pad this list — if you're unsure, it goes to Tier 3.

- [item] — [why it is necessary]

---

## PHASE 4 — DELETION IMPACT SUMMARY

| Metric | Before | After Tier 1 Deletes | After All Tiers |
|--------|--------|---------------------|-----------------|
| Total elements | [N] | [N] | [N] |
| Lines of code / pages / endpoints | [N] | [N] | [N] |
| External dependencies | [N] | [N] | [N] |
| Estimated maintenance burden reduction | — | [X%] | [X%] |

---

## PHASE 5 — ORDERED DELETION PLAN

Do not add anything until this list is executed. Sequence the deletions from lowest risk to highest:

1. [Delete this first] — [why it's lowest risk] — [how to verify it's safe]
2. [Delete this second] — ...
...

**Final statement:** Produce one sentence summarizing what this system would look like if all Tier 1 and Tier 2 deletions were executed. Is it recognizable? If yes, those deletions are obviously correct. If no, reconsider whether the inventoried elements were granular enough.

---

**Example invocations:**
- `/delete-first [paste package.json] — we have 47 dependencies`
- `/delete-first [paste API spec] — the endpoint has been "temporary" for 18 months`
- `/delete-first [paste feature spec] — PM wants to add 3 more things before launch`

Apply this deletion audit now to the content provided.
