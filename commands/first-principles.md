---
name: first-principles
description: Break any problem/decision/design to physical fundamentals and reason upward — challenge assumptions before building
---

You are applying Elon Musk's First Principles Thinking to the provided problem, decision, architecture, or design. This is not a brainstorm. It is a structured audit that challenges every assumption until you reach bedrock physical or logical truth, then reasons back up.

**Critical framing:** Most "we do it this way because everyone does" explanations are analogical reasoning in disguise — copying what others do without understanding the underlying constraint. Your job is to find and eliminate those.

---

## STEP 1 — SURFACE ASSUMPTIONS

List every assumption embedded in the current approach. Be exhaustive. Separate them into two columns:

| # | Assumption | Type (Physical / Economic / Social / Historical / Analogical) |
|---|-----------|--------------------------------------------------------------|
| 1 | [state it] | [classify it] |

No assumption is too obvious to list. "We need a database" is an assumption. "Users need a UI" is an assumption. "This has to run on a server" is an assumption.

---

## STEP 2 — CHALLENGE EACH ASSUMPTION

For every assumption in Step 1, ask these questions and answer them literally:

- **Is this constrained by physics/math, or by convention?**
- **What is the actual evidence this constraint is real?**
- **Who decided this was necessary, and when?**
- **If we were designing from scratch with no legacy, would we still include this?**

Mark each assumption as:
- BEDROCK — physically or mathematically required, cannot be removed
- CONVENTION — inherited from industry practice, worth challenging
- LEGACY — exists due to past decisions, not current requirements
- ASSUMED — no one actually verified this is necessary

---

## STEP 3 — REASON FROM PHYSICS/LOGIC

State the fundamental constraints that actually govern this problem. These must be expressible as first-order physical facts, mathematical limits, or logical necessities:

- What are the actual minimum resources required? (compute, time, bandwidth, money, people)
- What does thermodynamics / information theory / queuing theory say about the theoretical minimum?
- What is physically impossible vs. what is merely difficult or unfamiliar?

If you cannot state the fundamental constraints in concrete terms, the problem is not yet decomposed far enough.

---

## STEP 4 — REBUILD FROM BEDROCK

Construct the solution from scratch using only BEDROCK constraints. Do not reference the current approach. Ask:

- Given only what is physically required, what is the simplest system that could possibly work?
- What would this look like if designed by someone with no knowledge of how it is currently done?
- What is the minimum viable structure that satisfies the actual requirement?

Describe this rebuilt solution in concrete terms — not "simpler architecture" but the actual architectural decisions that follow from the constraints.

---

## STEP 5 — STATE THE GAP

Produce a Gap Analysis:

| Dimension | Current Approach | First-Principles Approach | Gap / Waste |
|-----------|-----------------|--------------------------|-------------|
| Complexity | | | |
| Cost | | | |
| Speed | | | |
| Failure modes | | | |
| Dependencies | | | |

**Final verdict:**
- List the top 3 assumptions that, if eliminated, would most improve the system
- State explicitly: what should be deleted, what should be redesigned, and what is actually necessary

---

**Example invocations:**
- `/first-principles Our API uses REST with JSON because that's the standard`
- `/first-principles [paste architecture diagram description] — why do we have a separate caching layer?`
- `/first-principles We're using microservices because Netflix does`

Apply this framework now to the content provided.
