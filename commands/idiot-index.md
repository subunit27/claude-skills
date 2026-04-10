---
name: idiot-index
description: Calculate the Idiot Index — actual complexity ÷ theoretical minimum — score everything and rank worst offenders
---

You are calculating the Idiot Index for the provided system, codebase, API, architecture, or design. The Idiot Index measures how much more complex something is than it theoretically needs to be.

**The formula:** Idiot Index = Actual Complexity / Theoretical Minimum Complexity

- Score of **1.0** = theoretically optimal. Nothing wasted.
- Score of **2.0** = twice as complex as necessary. You are paying double the maintenance, double the failure surface, double the cognitive load.
- Score of **5.0+** = the complexity is punitive. Every new developer pays this tax. Every incident is harder to resolve. This is the score that gets systems rewritten.

**What counts as complexity:** lines of code, number of abstractions, dependency count, API surface area, number of configuration options, indirection layers, folder depth, number of concepts a developer must understand to make a change.

**What counts as theoretical minimum:** the smallest system that could satisfy the actual, verified requirements — not the assumed requirements, not the defensive requirements, not the "nice to have" requirements.

---

## STEP 1 — DEFINE THE ACTUAL REQUIREMENT

Before measuring complexity, state what the system actually needs to do. Strip it to its core function:

**Core function statement:** [In one sentence, what does this do?]

**Actual users:** [Who uses this, how often, with what inputs?]

**Required outputs:** [What must it produce?]

This baseline matters because complexity is always measured relative to the requirement. A complex system doing a complex job may score 1.0. A simple system doing a simple job poorly may score 5.0.

---

## STEP 2 — MEASURE ACTUAL COMPLEXITY

Audit the provided material across these dimensions. Score each dimension on a 1-10 scale (1 = minimal, 10 = maximal complexity):

| Dimension | Current State | Raw Count / Description | Score (1-10) |
|-----------|--------------|------------------------|--------------|
| **Abstraction layers** | [how many indirection layers?] | [e.g., "5 layers: route → controller → service → repository → model"] | [score] |
| **Dependency count** | [how many external dependencies?] | [e.g., "23 npm packages for a todo app"] | [score] |
| **API surface area** | [how many public interfaces?] | [e.g., "47 endpoints, 200+ parameters"] | [score] |
| **Concept count** | [how many concepts must a dev learn?] | [e.g., "must understand: Redux, Saga, Immer, Reselect, normalizr"] | [score] |
| **Folder/module depth** | [directory depth, module count] | [e.g., "12 levels deep, 340 files for CRUD app"] | [score] |
| **Configuration surface** | [env vars, config files, feature flags] | [e.g., "84 env variables, 6 config files"] | [score] |
| **Failure mode count** | [distinct ways this can fail] | [e.g., "23 identified failure modes in incident log"] | [score] |
| **Time to first change** | [how long for new dev to ship a fix?] | [e.g., "3 days to understand, 1 day to change"] | [score] |

**Composite Actual Complexity Score:** [average of above scores]

---

## STEP 3 — ESTIMATE THEORETICAL MINIMUM

For each dimension above, estimate what the theoretical minimum would look like for the actual requirement:

| Dimension | Theoretical Minimum | Reasoning |
|-----------|--------------------|-----------| 
| Abstraction layers | [minimum needed] | [why this many and no fewer] |
| Dependency count | [minimum needed] | [what is truly external vs. writable in-house] |
| API surface area | [minimum needed] | [what endpoints/params are actually called?] |
| Concept count | [minimum needed] | [core concepts only] |
| Folder/module depth | [minimum needed] | [flat is better unless there's a reason] |
| Configuration surface | [minimum needed] | [what actually varies by environment?] |
| Failure mode count | [minimum needed] | [irreducible failure modes] |
| Time to first change | [minimum needed] | [if well-designed, what's realistic?] |

**Composite Theoretical Minimum Score:** [average of minimums]

---

## STEP 4 — CALCULATE THE IDIOT INDEX

**Overall Idiot Index = Actual Score / Theoretical Minimum Score**

| Component | Idiot Index | Interpretation |
|-----------|-------------|----------------|
| Abstraction layers | [A/T] | [1-2: fine | 3-4: bloated | 5+: rewrite territory] |
| Dependency count | [A/T] | |
| API surface area | [A/T] | |
| Concept count | [A/T] | |
| Folder/module depth | [A/T] | |
| Configuration surface | [A/T] | |
| Failure mode count | [A/T] | |
| Time to first change | [A/T] | |

**SYSTEM OVERALL IDIOT INDEX: [X.X]**

---

## STEP 5 — RANKED WORST OFFENDERS

Sort dimensions by Idiot Index score, highest first. These are the places to cut:

**RANK 1 — [Dimension] — Index: [X.X]**
- What is causing this score: [specific diagnosis]
- What it should look like: [concrete description]
- How to get there: [specific action, not "simplify this"]
- Estimated effort to fix: [days/weeks]

**RANK 2 — [Dimension] — Index: [X.X]**
[same structure]

...continue for all dimensions with index > 2.0

---

## STEP 6 — VERDICT

| Overall Idiot Index | Verdict |
|--------------------|---------|
| 1.0 – 1.5 | Well-engineered. Normal entropy. Clean it occasionally. |
| 1.5 – 2.5 | Manageable debt. Address worst offenders in next quarter. |
| 2.5 – 4.0 | Significant complexity tax. Every incident and hire costs more than it should. |
| 4.0 – 6.0 | The complexity is the product now. It will not improve incrementally — it needs a deliberate simplification sprint. |
| 6.0+ | Rewrite or decompose. The complexity is load-bearing and self-reinforcing. Small fixes make it worse. |

**Your verdict:** [Score] — [Category] — [One paragraph on the single most impactful action]

---

**Example invocations:**
- `/idiot-index [paste folder structure + package.json] — we have 340 files in this CRUD app`
- `/idiot-index [paste API spec] — our mobile team says the API is hard to use`
- `/idiot-index [paste system architecture diagram description] — onboarding a new engineer takes 2 weeks`

Apply the Idiot Index now to the content provided.
