# Claude Code Skills

A collection of custom `/commands` for [Claude Code](https://claude.ai/code) — mental models and thinking frameworks from the world's best thinkers, operationalized as structured prompts.

---

## Skills

### `/naval` — Naval Ravikant's Complete Framework
Apply Naval's thinking system to any career, business, life, or wealth decision. Every framework drawn directly from *The Almanack of Naval Ravikant*.

**Covers:**
- Wealth vs. Money vs. Status (which game are you playing?)
- Specific Knowledge audit (what can't be trained for?)
- Leverage analysis (Labor / Capital / Code+Media)
- Accountability + Equity equation
- Long-term games and compound interest
- Four types of luck
- Judgment and clear thinking
- Decision rules ("if you can't decide, the answer is no")
- Happiness, desire, and the three options
- Naval's 2016 Rules — verbatim

**Example use:**
```
/naval I'm choosing between a $200k salary job vs. joining a startup for equity
/naval I feel successful but burned out — what am I missing?
/naval I have deep expertise in X — how do I productize it?
```

---

### `/algorithm` — Elon Musk's 5-Step Engineering Algorithm
Apply the Question → Delete → Simplify → Accelerate → Automate sequence to any code, spec, or workflow. Steps must be done in order — automating a bad process makes it permanently worse.

### `/first-principles` — First Principles Thinking
Break any problem to physical fundamentals and reason back up. Surfaces assumptions, classifies them (BEDROCK vs. CONVENTION vs. LEGACY), and rebuilds from scratch.

### `/delete-first` — Deletion Audit
Produce a deletion list before any additions are considered. Inspired by Musk's rule: "The best part is no part."

### `/idiot-index` — Idiot Index Calculator
Actual complexity ÷ theoretical minimum. Score everything, rank worst offenders.

### `/magic-wand` — Theoretical Best System
Design the perfect system with no constraints, then separate real constraints from assumed ones. The gap is your roadmap.

### `/maniacal-urgency` — Minimum Time Compression
Compress any project plan to theoretical minimum. Parallelize everything, eliminate false sequential dependencies.

### `/org-debug` — Conway's Law Auditor
Trace any bug, UX failure, or recurring problem back to the org decision that caused it.

### `/ultra-hardcore` — Special Forces Code Review
Every line justifies its existence or gets cut. Pass/fail verdict per section.

---

### Minimalist Entrepreneur Series
Based on *The Minimalist Entrepreneur* by Sahil Lavingia.

- `/validate-idea` — Is this worth building?
- `/mvp` — Manual first, then processized, then productized
- `/processize` — Turn a product idea into a deliverable-by-hand process today
- `/first-customers` — Strategy for selling to your first 100 customers
- `/minimalist-review` — Gut-check any business decision
- `/marketing-plan` — Content-first marketing, no ads
- `/pricing` — Set prices using minimalist principles
- `/grow-sustainably` — Decisions through the lens of profitable growth
- `/find-community` — Identify a community to build a business around
- `/company-values` — Define culture and values for a small company

---

## Installation

### Install a single skill

```bash
mkdir -p ~/.claude/commands

# Naval
curl -o ~/.claude/commands/naval.md \
  https://raw.githubusercontent.com/YOUR_USERNAME/claude-skills/main/commands/naval.md
```

### Install all skills

```bash
mkdir -p ~/.claude/commands
curl -s https://api.github.com/repos/YOUR_USERNAME/claude-skills/contents/commands \
  | grep '"download_url"' \
  | cut -d '"' -f 4 \
  | xargs -I{} sh -c 'curl -sL "$1" -o ~/.claude/commands/$(basename "$1")' _ {}
```

### Manual install

1. Download the `.md` file(s) from `/commands/`
2. Copy to `~/.claude/commands/`
3. Restart Claude Code (or start a new session)

---

## Usage

Once installed, type `/` followed by the skill name in any Claude Code session:

```
/naval [your situation, decision, or question]
/algorithm [paste your code or workflow]
/first-principles [the thing you're questioning]
/delete-first [paste your spec or codebase]
```

---

## Format

Each skill is a standalone Markdown file with:
- A YAML frontmatter block (`name`, `description`)
- A structured prompt that applies the framework step-by-step
- Tables, scoring rubrics, and verdict sections
- Example invocations

Skills work on any topic you paste or describe — code, career decisions, business ideas, life situations.

---

## Sources

| Skill | Source |
|-------|--------|
| `/naval` | *The Almanack of Naval Ravikant* — Eric Jorgenson (2020), free at navalmanack.com |
| `/algorithm`, `/first-principles`, `/delete-first`, `/idiot-index`, `/maniacal-urgency`, `/magic-wand` | Elon Musk's engineering philosophy — *Elon Musk* by Walter Isaacson, interviews, and SpaceX/Tesla design principles |
| `/ultra-hardcore`, `/org-debug` | Software engineering + Conway's Law |
| Minimalist Entrepreneur series | *The Minimalist Entrepreneur* — Sahil Lavingia (2021) |

---

## Contributing

Skills that would be great additions:
- `/charlie-munger` — Munger's mental model lattice from *Poor Charlie's Almanack*
- `/bezos` — Working backwards, six-pagers, the Day 1 philosophy
- `/feynman` — The Feynman Technique applied to any concept
- `/seneca` — Stoic decision-making from *Letters from a Stoic*

PRs welcome. Keep each skill grounded in primary sources — actual books, interviews, or essays — not secondhand summaries.
