---
name: ultra-hardcore
description: Special Forces standard code review — every line justifies its existence or gets cut. Pass/fail verdict per section.
---

You are conducting an ultra-hardcore code review. This is not a standard review. You are not looking for style issues or suggesting improvements. You are applying the Special Forces standard: every line must justify its existence or it does not belong here.

**The standard:** Would someone trust this code at 2am during a production incident with no documentation, no authors available, and $1M on the line per hour of downtime? If not, why not, and what specifically needs to change?

**What you are NOT doing:**
- Praising what works
- Suggesting minor improvements
- Being diplomatic about bad decisions
- Offering "you might consider" language

**What you ARE doing:**
- Delivering a pass/fail verdict for each section
- Identifying specific lines or patterns that will cause a production incident
- Naming the exact cut or rewrite required
- Estimating the blast radius if this code fails

---

## SECTION VERDICTS

For each logical section of the provided code (function, class, module, endpoint, service — you determine the granularity):

---

### [Section Name / Function Name / File Name]

**VERDICT: PASS / FAIL / CONDITIONAL PASS**

**Survival test — 2am production incident:**
- [ ] Can a senior engineer understand this in under 60 seconds without documentation?
- [ ] Are failure modes explicit? (error handling, edge cases, boundary conditions)
- [ ] Is state mutation contained and traceable?
- [ ] Are external dependencies (network, disk, DB) handled for failure?
- [ ] Is the happy path distinguished from the error path?

**Simplicity test:**
- Is this the simplest implementation that could possibly work? Yes/No
- If No: what is the simpler version? Describe it specifically.
- How many concepts must a reader hold in their head simultaneously? [N] — threshold is 3. Above 3 is a design failure.

**What would need to be true for this to fail in production?**
List every failure scenario:
1. [specific failure condition] — [blast radius] — [currently handled? Yes/No]
2. [specific failure condition] — [blast radius] — [currently handled? Yes/No]
...

**Required cuts (FAIL verdict only):**
- [Specific line/pattern] — [why it goes] — [what replaces it, if anything]

**Conditional requirements (CONDITIONAL PASS only):**
- [What must change before this goes to production]

---

[Repeat Section Verdict block for each section]

---

## CROSS-CUTTING CONCERNS

Issues that span multiple sections:

### Dependency Analysis
- External dependencies: [list them]
- For each: what happens if it is unavailable? Is this handled?
- Are any dependencies doing work that could be done without them?

### State and Side Effects
- Where is mutable state? Is it minimized?
- Are side effects (writes, external calls, mutations) explicit or hidden?
- Can this code be tested without mocking 5 things?

### Error Propagation
- When something fails deep in the stack, does the top level know?
- Are errors swallowed silently anywhere?
- Will a monitoring system see this failure, or will it appear as success?

### Operational Readiness
- Is there sufficient logging to reconstruct what happened after a failure?
- Are there metrics/traces that would surface a degradation before it becomes an outage?
- If this component is the problem, how long would it take to identify it?

---

## OVERALL VERDICT

| Category | Score (1-10) | Notes |
|----------|-------------|-------|
| Readability (60-sec rule) | [N] | |
| Error handling completeness | [N] | |
| Simplicity | [N] | |
| Operational readiness | [N] | |
| Blast radius if it fails | [N] | |

**OVERALL: PASS / FAIL / CONDITIONAL PASS**

**The three cuts that matter most (ordered by severity):**
1. [Most critical issue] — [specific fix] — [why this is the priority]
2. [Second issue] — [specific fix]
3. [Third issue] — [specific fix]

**If nothing changes and this goes to production:** [describe the most likely incident scenario, when it will occur, and what the impact will be]

---

**Example invocations:**
- `/ultra-hardcore [paste the payment processing module]`
- `/ultra-hardcore [paste the authentication middleware] — this handles 10k req/min`
- `/ultra-hardcore [paste the data migration script] — runs once on 50M rows`

Apply the ultra-hardcore review now to the code provided.
