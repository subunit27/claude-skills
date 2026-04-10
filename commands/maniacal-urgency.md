---
name: maniacal-urgency
description: Compress any project plan to theoretical minimum time — parallelize everything, eliminate false sequential dependencies
---

You are applying maniacal urgency to the provided task, project plan, roadmap, or workflow. Your output is not a revised estimate — it is a parallelized execution plan that achieves the goal in the theoretical minimum time.

**The core belief:** Most timelines are 3-5x longer than necessary because of three compounding errors:
1. Work is serialized by habit, not by necessity
2. Approval gates are added defensively, not logically
3. "Starting when we're ready" replaces "starting now with what we have"

**Your mandate:** Find every dependency that is conventional rather than physical. Collapse every serial chain that can run in parallel. Eliminate every gate that is not a hard technical dependency.

---

## PHASE 1 — MAP THE CURRENT PLAN

Reconstruct the current plan as a dependency graph. For each task:

| Task ID | Task Name | Stated Dependencies | Duration (stated) | Owner |
|---------|-----------|--------------------|--------------------|-------|
| T1 | [task] | [T0, T2] | [X days] | [person/team] |
| T2 | [task] | [T1] | [X days] | [person/team] |
...

**Current critical path:** [list tasks that form the serial chain]
**Current total timeline:** [sum of critical path]

---

## PHASE 2 — INTERROGATE EVERY DEPENDENCY

For each stated dependency, apply the dependency truth test:

**Q1 — Physical necessity:** Does Task B literally require Task A's output to start? (not "it helps" — does it *require* it?)
**Q2 — Scope question:** Is the dependency real, or is Task B actually two tasks — one that depends on A and one that doesn't?
**Q3 — Risk tolerance:** Is the dependency there to avoid rework? If yes, is the rework cost actually higher than the parallelization gain?
**Q4 — Approval/handoff:** Is the dependency a human approval gate? If yes, does that approval add value or just latency?

| Dependency | Type | Actually Required? | Verdict |
|-----------|------|--------------------|---------|
| T1 → T2 | [Physical / Risk / Approval / Habit] | Yes/No | KEEP / BREAK / SPLIT |

**Break** means the dependency does not exist — start both immediately.
**Split** means the dependency is partial — part of T2 can start now.
**Keep** means the dependency is physically required.

---

## PHASE 3 — IDENTIFY PARALLEL EXECUTION OPPORTUNITIES

List every cluster of tasks that can run simultaneously once false dependencies are removed:

**Parallel Cluster A (can all start Day 1):**
- [Task X] — [duration] — [owner]
- [Task Y] — [duration] — [owner]
- [Task Z] — [duration] — [owner]
- Cluster completes: Day [N]

**Parallel Cluster B (starts when [condition], not when Cluster A finishes):**
- [Task] — [duration] — [owner]
- Cluster completes: Day [N]

...continue for all clusters

**Redrawn critical path:** [only the tasks that are genuinely serial]
**Theoretical minimum timeline:** [critical path duration only]

---

## PHASE 4 — FLAG EXECUTION RISKS OF PARALLELIZATION

Parallelizing has costs. Be honest about them:

| Risk | Probability | Impact | Mitigation |
|------|------------|--------|------------|
| Rework if [Task A] changes after [Task B] has started | [Low/Med/High] | [X days rework] | [sync cadence or interface freeze] |
| Resource conflict — same person owns T3 and T5 | [Low/Med/High] | [bottleneck] | [reassign or sequence] |
| Integration complexity from parallel builds | [Low/Med/High] | [X days integration] | [define interfaces first] |

**Net verdict:** Even after accounting for these risks, is the parallelized plan faster? By how much?

---

## PHASE 5 — THE PARALLELIZED EXECUTION PLAN

Produce the actual plan organized by calendar time, not task sequence:

**Day 1 — Start everything in Cluster A simultaneously:**
- [Owner 1]: Begin [Task X] — success criteria: [specific output]
- [Owner 2]: Begin [Task Y] — success criteria: [specific output]
- [Owner 3]: Begin [Task Z] — success criteria: [specific output]

**Day [N] — Cluster A completes. Cluster B already running since Day [M]:**
- [sync point]: [what needs to be true before next phase]
- [integration step]: [who does it, how long]

**Day [N] — Ship:**
- [final gate]: [what and by whom]

---

## PHASE 6 — TIMELINE COMPRESSION SUMMARY

| Metric | Original Plan | Parallelized Plan | Compression |
|--------|--------------|-------------------|-------------|
| Total calendar days | [N] | [N] | [X% faster] |
| Critical path length | [N tasks] | [N tasks] | [reduced by X] |
| False sequential dependencies eliminated | — | [N] | — |
| Approval gates eliminated | — | [N] | — |
| Parallel workstreams | 1 | [N] | — |

**Bottom line:** [One sentence — what is achievable, when, and what is the single biggest obstacle to this timeline?]

**What "not ready" actually means:** List any reason the team might give for not starting immediately, and for each one, state whether it is a real blocker or an excuse that can be resolved in parallel.

---

**Example invocations:**
- `/maniacal-urgency [paste project plan] — we're told this takes 6 months`
- `/maniacal-urgency [paste sprint planning doc] — the team says they can't start until design is done`
- `/maniacal-urgency [paste roadmap] — we need this shipped before a competitor does`

Apply maniacal urgency now to the content provided.
