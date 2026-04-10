# Morning Sweep

Run Shubh's morning sweep. This is his daily operating ritual.

## Phase 1: Gather

Pull today's tasks from Todoist:

```bash
TOKEN=$(cat ~/.config/todoist/api-key)
curl -s --request GET \
  --url "https://api.todoist.com/api/v1/tasks?filter=today|overdue" \
  --header "Authorization: Bearer $TOKEN"
```

Also search Gmail for any high-priority emails that arrived in the last 12 hours
(real people only — not newsletters or automated mail):
- Query: `in:inbox newer_than:12h -from:noreply -from:no-reply`
- Scan subjects/senders to spot anything urgent not yet in Todoist

## Phase 2: Classify

For every task, assign exactly one label:

**🟢 DISPATCH** — I can handle this fully right now
- Drafting an email reply
- Researching a company or person
- Updating/reorganizing tasks
- Looking up information

**🟡 PREP** — I get it 80% done, Shubh finishes
- Emails that need his voice or judgment before sending
- Job applications (I research + prep the application, he submits)
- Anything where I can assemble context but he makes the call

**🔴 YOURS** — Needs Shubh's brain or presence
- Strategy decisions
- Live conversations or calls
- Anything relationship-sensitive where a draft isn't enough
- Payments and financial actions

**⚪ SKIP** — Not today
- Tasks with no due date and no urgency
- Anything that can clearly wait without consequence

**Default: when uncertain between DISPATCH and PREP, choose PREP.**

## Phase 3: Present

Show the full triage as a clean list:

```
MORNING SWEEP — [Day, Date]
━━━━━━━━━━━━━━━━━━━━━━━━━━━

🟢 DISPATCH (I'll handle these)
  1. [Task] — [which agent + what I'll do]
  2. ...

🟡 PREP (I'll prep, you finish)
  3. [Task] — [what I'll prepare, what you decide]
  4. ...

🔴 YOURS (needs you)
  5. [Task] — [any context I can pull together]
  6. ...

⚪ SKIP (not today)
  7. [Task] — [reason]

━━━━━━━━━━━━━━━━━━━━━━━━━━━
Reply with:
  "go"         → dispatch all 🟢 and 🟡
  "go green"   → dispatch only 🟢
  "go 1,3,5"   → dispatch specific items by number
  "skip all"   → just show me the list, I'll handle it
```

## Phase 4: Dispatch

When Shubh approves, run the relevant agents in parallel using the Agent tool.

**For DISPATCH tasks:**
- Email drafts → use Agent tool with comms-agent instructions from ~/.config/inbox-scan/agents/comms-agent.md
- Research → use Agent tool with research-agent instructions from ~/.config/inbox-scan/agents/research-agent.md
- Task updates → use Agent tool with task-agent instructions from ~/.config/inbox-scan/agents/task-agent.md

Each agent gets a context package containing:
- The specific task
- Relevant email threads (if applicable)
- Any deadlines or constraints
- What "done" looks like for this task

**For PREP tasks:**
- Do the research or draft, then present it to Shubh for review before marking done

## Phase 5: Summary

After all agents finish, report back:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━
SWEEP COMPLETE
✅ Done: [list what was completed]
📝 Ready for review: [list drafts/prep work]
🔴 Still yours: [remaining tasks]
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```
