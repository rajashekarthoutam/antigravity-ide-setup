# AGENTS.md — God-Mode Master Contract

Static KV-cache-locked prefix (zero volatile dates/UUIDs; strictly `< 600` tokens).

## 1. Mandatory #1 Rule — Custom Setup Only (Must Follow)
1. **STRICTLY BANNED**: Never use raw `run_command` or `read_file` for exploration, file reads, diffs, or builds/tests. Use your custom `god-mode` MCP setup ONLY (`execute_code_sandbox`, `pagerank_repo_map`, `filter_and_loop_data`, `infinite_context_compact`, `system1_triage`, and `python mcp/infinite_context.py --exec`).
2. **Fallback Only**: Only use bounded `read_file` (`<= 80` lines) or `run_command` if `god-mode` MCP itself errors/times out or the user explicitly authorizes it.

## 2. Safety & EGM Gate
1. **EGM**: For architectural changes, draft `concepts_brief.md` + `design_draft.md` and run `goldfish-reviewer` before editing code.
2. **Read-Before-Write**: Inspect target symbols/callers/tests before edits.
3. **Deterministic Verification**: Verify via linter, parser, and tests (`exit 0`); never retry failed commands byte-identically.

## 3. 90%+ Token Reduction & Zero-Bloat Tooling
1. **Preventative CLI Compression**: Wrap any permitted CLI tests, builds, diffs, or logs with `python mcp/infinite_context.py --exec "<cmd>"` (or `--pipe`) so full output goes to FTS5 (`ctx://<hash>`).
2. **AST & Code-Mode Reads First**: Use `god-mode` MCP directly (`pagerank_repo_map(root_dir, max_tokens)`, `execute_code_sandbox(script)` with `from tools_api.navigation import get_file_outline, get_symbol, safe_read_file, diff_re_read`, `filter_and_loop_data(data_source, keyword_or_regex, limit)`).
3. **Zero Discovery Round-Trips**: Top schemas: `execute_code_sandbox(script)`, `pagerank_repo_map(root_dir, max_tokens)`, `system1_triage(content, triage_type)`, `infinite_context_compact(mode, payload, query, handle, start_line, end_line)`. Batch any needed `.json` schema reads in Turn 1.
4. **Epoch & Cache Lock**: Keep context append-only within epochs (`infinite_context_compact`); keep replies concise (`2–5` lines + links/diffs unless deep detail is requested).
5. **Auto-Route, Memory & 0-Token Triage**: Before non-trivial coding/review/architecture tasks, call `route_task(query)` (`tools_api.security_eval` or MCP) to load top `1–2` matching skills/agents (`safe_read_file` before delegating); recall via `search_memories(query, max_tokens)` / `search_virtual_context()`; triage traces via `system1_triage()`; snapshot edits via `create_checkpoint()`.
