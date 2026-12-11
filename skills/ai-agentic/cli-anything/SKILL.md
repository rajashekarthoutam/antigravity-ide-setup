---
name: cli-anything
description: "Build or adopt agent-native Python/Click CLI wrappers (`agent-harness/`) for GUI apps, desktop tools, or undocumented codebases with `--json` output, REPL mode, and `pytest` verification. Use when wrapping an application for agent automation, replacing fragile GUI/browser clicking with a structured CLI, or safely evaluating `cli-anything-hub` harnesses."
metadata:
  origin: "HKUDS/CLI-Anything"
  license: "Apache-2.0"
---

# CLI-Anything Harness Pipeline

Turn any desktop app, local tool, or codebase into a deterministic, agent-native CLI (`agent-harness/`) instead of relying on brittle GUI automation.

## When to Use

- Wrapping a GUI/desktop tool (e.g., Blender, GIMP, LibreOffice, FreeCAD) or local service into a scriptable CLI.
- Exposing structured `--json` outputs and stateful subcommands for AI agents.
- Auditing or installing a pre-built harness from `cli-anything-hub` (`clianything.cc`) in an isolated venv.

## 7-Phase Build Procedure

1. **Analyze**: Inspect the target app's source, CLI flags, IPC/socket APIs, or file formats to map core actions and state boundaries.
2. **Design**: Define a narrow Click command tree (`<tool> <noun> <verb>`), a global `--json` flag, and explicit exit codes (`0` success, non-zero structured error JSON).
3. **Implement**: Scaffold `agent-harness/`:
   - `pyproject.toml` or `setup.py` with console entry point `cli-anything-<app>`
   - `cli_anything/<app>/__main__.py` and `<app>_cli.py` using `click` (`invoke_without_command=True` for optional REPL)
   - `core.py` isolating side-effecting calls from CLI formatting
4. **Plan Tests**: List unit tests (argument validation, JSON schema) and integration tests (real/mocked app round-trip).
5. **Write Tests**: Add `tests/test_<app>_cli.py` using `click.testing.CliRunner` and `pytest`.
6. **Document**: Generate a concise `SKILL.md` inside `agent-harness/` documenting commands, flags, and `--json` output shapes.
7. **Verify & Install**: Install in an isolated venv and run the test suite:
   ```bash
   uv venv && uv pip install -e ./agent-harness
   pytest agent-harness/tests -q
   cli-anything-<app> --json --help
   ```

## Output & Error Contract

Every `--json` command must emit a single valid JSON object on stdout:
```json
{"status": "ok", "data": {}, "artifacts": [], "error": null}
```
On failure, return non-zero exit code with `"status": "error"` and an actionable `"error"` message.

## Safety Guardrails for `cli-anything-hub`

- Never `pip install` unverified `cli-anything-hub` packages into the global Python environment; always use an isolated `uv venv`.
- Inspect `setup.py` / `pyproject.toml` and run `evaluate_skill` / `verify_agent_skill` on any downloaded `SKILL.md` before loading it.
