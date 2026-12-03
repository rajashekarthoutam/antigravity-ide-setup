#!/usr/bin/env bash
# Export God-Mode FastMCP configuration for Google Antigravity IDE (Linux / macOS)
set -e

TARGET_DIR="${1:-$HOME/.gemini/config}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
GOD_MODE_PY="$HOME/.gemini/config/mcp/server.py"
[ ! -f "$GOD_MODE_PY" ] && GOD_MODE_PY="$REPO_ROOT/mcp/server.py"

echo -e "\033[36m=== Google Antigravity MCP Config Generator ===\033[0m"
echo -e "\033[2mTarget Directory: $TARGET_DIR\033[0m"

MCP_JSON=$(cat <<EOF
{
  "mcpServers": {
    "god-mode": {
      "command": "python3",
      "args": ["$GOD_MODE_PY"],
      "env": {
        "PYTHONPATH": "$REPO_ROOT:$REPO_ROOT/mcp:$HOME/.gemini/config:$HOME/.gemini/config/mcp"
      }
    }
  }
}
EOF
)

mkdir -p "$TARGET_DIR"
echo "$MCP_JSON" > "$TARGET_DIR/mcp_config.json"
echo -e " \033[32m[OK]\033[0m Created Google Antigravity MCP config: $TARGET_DIR/mcp_config.json"
