# Google Antigravity IDE FastMCP Suite Uninstaller
# Cleanly removes FastMCP registrations and deployed Antigravity components.

param(
    [switch]$Force
)

$ErrorActionPreference = "Continue"

Write-Host "==========================================================" -ForegroundColor Red
Write-Host "   Google Antigravity IDE Suite Uninstaller               " -ForegroundColor Red
Write-Host "==========================================================" -ForegroundColor Red

if (-not $Force) {
    Write-Host "`nThis will remove:" -ForegroundColor Yellow
    Write-Host "  - Global FastMCP server registration in Google Antigravity IDE"
    Write-Host "  - Deployed skills, agents, rules, and workflows in ~/.gemini/config"
    Write-Host "  - Your personal workspace repositories and code will NOT be touched.`n"

    $confirm = Read-Host "Are you sure you want to proceed with uninstallation? (y/N)"
    if ($confirm -ne 'y' -and $confirm -ne 'Y') {
        Write-Host "Uninstallation canceled." -ForegroundColor Cyan
        exit 0
    }
}

Write-Host "`n[1/2] Removing Antigravity FastMCP schemas & configurations..." -ForegroundColor Yellow
$geminiRoot = [System.IO.Path]::Combine($env:USERPROFILE, ".gemini")
$antigravityIdeMcp = Join-Path $geminiRoot "antigravity-ide\mcp\god-mode"
$antigravityAppMcp = Join-Path $geminiRoot "antigravity\mcp\god-mode"
$geminiMcpJson = Join-Path $geminiRoot "config\mcp_config.json"

if (Test-Path $antigravityIdeMcp) { Remove-Item -Path $antigravityIdeMcp -Recurse -Force -ErrorAction SilentlyContinue }
if (Test-Path $antigravityAppMcp) { Remove-Item -Path $antigravityAppMcp -Recurse -Force -ErrorAction SilentlyContinue }
if (Test-Path $geminiMcpJson) { Remove-Item -Path $geminiMcpJson -Force -ErrorAction SilentlyContinue }
Write-Host "  [OK] Cleaned Antigravity IDE registrations" -ForegroundColor Green

Write-Host "`n[2/2] Cleaning Deployed Customizations in ~/.gemini/config..." -ForegroundColor Yellow
$geminiConfig = Join-Path $geminiRoot "config"
if (Test-Path $geminiConfig) {
    foreach ($item in @("server.py", "repomix.json", "ruff.toml", "context_vault.db", "context_vault.db-wal", "context_vault.db-shm")) {
        $p = Join-Path $geminiConfig $item
        if (Test-Path $p) { Remove-Item -Path $p -Force -ErrorAction SilentlyContinue }
    }
    foreach ($dir in @("mcp", "skills_vault")) {
        $dp = Join-Path $geminiConfig $dir
        if (Test-Path $dp) { Remove-Item -Path $dp -Recurse -Force -ErrorAction SilentlyContinue }
    }
    Write-Host "  [OK] Cleaned deployed configuration files & MCP modules" -ForegroundColor Green
}

Write-Host "`n==========================================================" -ForegroundColor Green
Write-Host "   Uninstallation Complete! System Restored Cleanly.     " -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Green
