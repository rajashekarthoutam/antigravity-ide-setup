# Antigravity Global MCP Registrar
# Registers God-Mode FastMCP server globally for Google Antigravity IDE only.

$ErrorActionPreference = 'Continue'

$repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$deployedPy = [System.IO.Path]::Combine($env:USERPROFILE, ".gemini", "config", "mcp", "server.py")
$godModePy = if (Test-Path $deployedPy) { $deployedPy } else { Join-Path $repoRoot "mcp\server.py" }

$pyCmd = "python"
try {
    $resolvedPy = & python -c "import sys; print(sys.executable)" 2>$null
    if ($LASTEXITCODE -eq 0 -and $resolvedPy -and (Test-Path $resolvedPy.Trim())) {
        $pyCmd = $resolvedPy.Trim()
    }
} catch {}

Write-Host "`n=== Google Antigravity MCP Registrar ===" -ForegroundColor Cyan
Write-Host "Server: $godModePy`n" -ForegroundColor DarkGray

$mcpDir = Split-Path -Parent $godModePy
$mcpServerDefinition = @{
    "command" = $pyCmd
    "args" = @($godModePy)
    "env" = @{
        "PYTHONPATH" = "$mcpDir;$repoRoot;$env:USERPROFILE\.gemini\config"
    }
}

function Register-McpTarget {
    param([string]$Name, [string]$Path, [string]$Key = "mcpServers")
    try {
        $parent = Split-Path -Parent $Path
        if (!(Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        $existing = @{}
        if (Test-Path $Path) {
            try {
                $raw = Get-Content $Path -Raw -Encoding UTF8
                $existing = $raw | ConvertFrom-Json -AsHashtable
            } catch { $existing = @{} }
        }
        if (-not $existing) { $existing = @{} }
        if (-not $existing.ContainsKey($Key)) { $existing[$Key] = @{} }
        $existing[$Key]["god-mode"] = $mcpServerDefinition

        $jsonOut = $existing | ConvertTo-Json -Depth 6
        [System.IO.File]::WriteAllText($Path, $jsonOut, [System.Text.UTF8Encoding]::new($false))
        Write-Host "  [OK]   $Name -> $Path" -ForegroundColor Green
    } catch {
        Write-Host "  [WARN] Failed to configure $Name : $_" -ForegroundColor Yellow
    }
}

# Google Antigravity IDE Global MCP Config
$antigravityConfig = [System.IO.Path]::Combine($env:USERPROFILE, ".gemini", "config", "mcp_config.json")
Register-McpTarget "Google Antigravity IDE" $antigravityConfig "mcpServers"

Write-Host "`nGod-Mode FastMCP is now globally active for Google Antigravity IDE!`n" -ForegroundColor Cyan
