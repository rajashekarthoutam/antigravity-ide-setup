# Export God-Mode FastMCP configuration for Google Antigravity IDE
param(
    [string]$TargetDir = ([System.IO.Path]::Combine($env:USERPROFILE, ".gemini", "config"))
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$godModePy = [System.IO.Path]::Combine($env:USERPROFILE, ".gemini", "config", "mcp", "server.py")
if (-not (Test-Path $godModePy)) {
    $godModePy = Join-Path $repoRoot "mcp\server.py"
}

Write-Host "=== Google Antigravity MCP Config Generator ===" -ForegroundColor Cyan
Write-Host "Target: $TargetDir" -ForegroundColor DarkGray

$mcpConfig = @{
    "mcpServers" = @{
        "god-mode" = @{
            "command" = "python"
            "args" = @($godModePy)
            "env" = @{
                "PYTHONPATH" = "$repoRoot;$repoRoot\mcp;$env:USERPROFILE\.gemini\config;$env:USERPROFILE\.gemini\config\mcp"
            }
        }
    }
}

$jsonOutput = $mcpConfig | ConvertTo-Json -Depth 5
if (!(Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}
$outPath = Join-Path $TargetDir "mcp_config.json"
[System.IO.File]::WriteAllText($outPath, $jsonOutput, [System.Text.UTF8Encoding]::new($false))
Write-Host " [OK] Created Google Antigravity MCP config: $outPath" -ForegroundColor Green
