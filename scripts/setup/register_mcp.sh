#!/usr/bin/env bash
# Google Antigravity Global MCP Registrar (Linux / macOS)
# Registers God-Mode FastMCP globally for Google Antigravity IDE only.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
GOD_MODE_PY="$HOME/.gemini/config/mcp/server.py"

if [ ! -f "$GOD_MODE_PY" ]; then
    GOD_MODE_PY="$REPO_ROOT/mcp/server.py"
fi

echo -e "\033[36m=== Google Antigravity MCP Registrar (POSIX) ===\033[0m"
echo -e "\033[2mServer: $GOD_MODE_PY\033[0m\n"

register_target() {
    local name="$1"
    local target_file="$2"
    local dir_path
    dir_path="$(dirname "$target_file")"
    mkdir -p "$dir_path"

    python3 -c "
import json, os

target = r'$target_file'
server_def = {
    'command': 'python3',
    'args': [r'$GOD_MODE_PY'],
    'env': {
        'PYTHONPATH': '$REPO_ROOT:$REPO_ROOT/mcp:$HOME/.gemini/config:$HOME/.gemini/config/mcp'
    }
}

data = {}
if os.path.exists(target):
    try:
        with open(target, 'r', encoding='utf-8') as f:
            data = json.load(f)
    except Exception:
        data = {}

if 'mcpServers' not in data:
    data['mcpServers'] = {}

data['mcpServers']['god-mode'] = server_def

with open(target, 'w', encoding='utf-8') as f:
    json.dump(data, f, indent=2)
"
    echo -e "  \033[32m[OK]\033[0m   $name -> $target_file"
}

register_target "Google Antigravity IDE" "$HOME/.gemini/config/mcp_config.json"

echo -e "\n\033[36mGod-Mode FastMCP is now globally active for Google Antigravity IDE!\033[0m\n"
