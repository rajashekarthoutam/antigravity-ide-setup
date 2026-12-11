---
name: token-economizer
description: "Experience-driven token cost control for coding agents using Micro-Skills, Tool Pruning, and Failure-Loop Intervention (modeled on microsoft/TokenEconomizer). Use when reducing session token waste, extracting reusable repo facts after tasks, pruning unused tool schemas, or breaking repetitive error loops."
metadata:
  origin: "microsoft/TokenEconomizer"
---

# Token Economizer

Cut multi-turn coding-agent token consumption by 18%–31% without degrading task success (`Pass@1`) using three black-box control loops.

## Core Mechanisms

1. **Micro-Skills (Repo Fact Extraction)**
   - After a session finishes, distill verified, repo-specific facts (exact build/test commands, Python/venv paths, linter flags, environment quirks) into compact `< 100`-token notes via `search_memories` / `memory.json` or repo `AGENTS.md`.
   - Inject only the relevant micro-skills at session start so agents never waste turns rediscovering how to run tests or builds.
2. **Tool Pruning (Zero-Bloat Action Space)**
   - Track which MCP tools and skills a repository actually uses.
   - Keep upfront tool schemas minimal (load heavy schemas on demand via `discover_mcp_tools` / `route_task`) and drop unused tool descriptions from the active context.
3. **Failure-Loop Intervention**
   - Detect repetitive error patterns (e.g., 2+ identical failing commands, repeated edit-fail cycles, or circular tool calls).
   - Intervene immediately: stop retrying the same command, run root-cause triage (`system1_triage` or targeted read), and pivot strategy or escalate before context bloats.

## Procedure

1. **Session Start**: Query `search_memories(query="<repo_or_task>")` and `route_task(query)` to load only relevant micro-skills and 1–2 skills.
2. **During Execution**: If the same command/edit fails twice in a row, trigger a failure-loop break—inspect the exact error line and switch approach.
3. **Session End**: Save newly discovered build/test commands or gotchas as concise micro-skills, and verify token/skill hygiene with `evaluate_skill`.

## Verification

- Confirm zero duplicate retries of failed commands.
- Confirm micro-skills stay concise (`< 100` tokens each) and `evaluate_skill` scores `>= 85`.
