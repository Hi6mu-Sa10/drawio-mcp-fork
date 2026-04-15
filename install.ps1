# Install draw.io MCP and skill globally for Claude Code (Windows)

$ErrorActionPreference = "Stop"

$ClaudeDir = "$env:USERPROFILE\.claude"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Installing draw.io for Claude Code..." -ForegroundColor Cyan

# Install skill (global)
Write-Host "→ Installing skill to $ClaudeDir\skills\drawio\" -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "$ClaudeDir\skills\drawio" | Out-Null
Copy-Item -Recurse -Force "$ScriptDir\skill-cli\drawio\*" "$ClaudeDir\skills\drawio\"
Write-Host "  ✓ Skill installed" -ForegroundColor Green

# Install MCP plugin (global)
Write-Host "→ Installing MCP plugin to $ClaudeDir\plugins\custom\drawio\" -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "$ClaudeDir\plugins\custom\drawio\.claude-plugin" | Out-Null

# Create .mcp.json with absolute path
$mcpJsonPath = "$ClaudeDir\plugins\custom\drawio\.mcp.json"
$mcpServerPath = "$ScriptDir\mcp-tool-server\src\index.js" -replace '\\', '\\'
@"
{
  "mcpServers": {
    "drawio": {
      "command": "node",
      "args": [
        "$mcpServerPath"
      ],
      "transport": "stdio"
    }
  }
}
"@ | Out-File -FilePath $mcpJsonPath -Encoding UTF8

# Create plugin metadata
$pluginJsonPath = "$ClaudeDir\plugins\custom\drawio\.claude-plugin\plugin.json"
@"
{
  "name": "drawio",
  "description": "Official draw.io MCP server for creating and opening diagrams. Opens diagrams in browser with Mermaid, CSV, and native XML support.",
  "author": {
    "name": "draw.io"
  }
}
"@ | Out-File -FilePath $pluginJsonPath -Encoding UTF8

Write-Host "  ✓ MCP plugin installed" -ForegroundColor Green

Write-Host ""
Write-Host "✓ Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Usage:"
Write-Host "  Skill:  /drawio create a flowchart"
Write-Host "  MCP:    Available in all projects (requires 'enableAllProjectMcpServers: true')"
Write-Host ""
Write-Host "Restart Claude Code to activate the plugin."
