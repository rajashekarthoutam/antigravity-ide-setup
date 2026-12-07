#!/usr/bin/env bash
# Google Antigravity IDE FastMCP Suite Uninstaller (Linux & macOS)
set -e

FORCE=false
for arg in "$@"; do
    case "$arg" in
        -y|--yes|-f|--force)
            FORCE=true
            ;;
        -h|--help)
            echo "Usage: ./uninstall.sh [-y|--force]"
            exit 0
            ;;
    esac
done

if [ "$FORCE" = false ]; then
    echo -e "\033[31m╔══════════════════════════════════════════════════════════════════════╗"
    echo -e "║   Google Antigravity IDE FastMCP Suite Uninstaller (POSIX)           ║"
    echo -e "╚══════════════════════════════════════════════════════════════════════╝\033[0m\n"
    echo -e "This will cleanly remove:"
    echo -e "  - FastMCP registration in Google Antigravity IDE (~/.gemini/config/mcp_config.json)"
    echo -e "  - Deployed modules in ~/.gemini/config"
    echo -e "  - Your personal repositories and code will NOT be touched.\n"

    read -p "Are you sure you want to proceed with uninstallation? (y/N): " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo -e "\033[36mUninstallation canceled.\033[0m"
        exit 0
    fi
fi

echo -e "\n\033[33m[1/2] Removing Antigravity FastMCP configurations...\033[0m"
rm -f "$HOME/.gemini/config/mcp_config.json" 2>/dev/null || true
rm -rf "$HOME/.gemini/antigravity/mcp/god-mode" 2>/dev/null || true
rm -rf "$HOME/.gemini/antigravity-ide/mcp/god-mode" 2>/dev/null || true
echo -e "  \033[32m[OK]\033[0m Cleaned Antigravity IDE registrations"

echo -e "\n\033[33m[2/2] Removing Deployed Config Modules...\033[0m"
rm -rf "$HOME/.gemini/config/mcp" "$HOME/.gemini/config/skills_vault" 2>/dev/null || true
rm -f "$HOME/.gemini/config/server.py" "$HOME/.gemini/config/context_vault.db"* 2>/dev/null || true

echo -e "\n\033[32m════════════════════════════════════════════════════════════════════════"
echo -e "✓ Antigravity Uninstallation Complete! System restored cleanly."
echo -e "════════════════════════════════════════════════════════════════════════\033[0m\n"
