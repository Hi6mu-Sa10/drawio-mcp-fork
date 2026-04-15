#!/bin/bash
# Install draw.io MCP and skill globally for Claude Code

set -e

CLAUDE_DIR="${HOME}/.claude"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing draw.io for Claude Code..."

# Install skill (global)
echo "→ Installing skill to ${CLAUDE_DIR}/skills/drawio/"
mkdir -p "${CLAUDE_DIR}/skills/drawio"
cp -r "${SCRIPT_DIR}/skill-cli/drawio/"* "${CLAUDE_DIR}/skills/drawio/"
echo "  ✓ Skill installed"

# Install MCP plugin (global)
echo "→ Installing MCP plugin to ${CLAUDE_DIR}/plugins/custom/drawio/"
mkdir -p "${CLAUDE_DIR}/plugins/custom/drawio/.claude-plugin"

# Create .mcp.json with absolute path
cat > "${CLAUDE_DIR}/plugins/custom/drawio/.mcp.json" <<EOF
{
  "mcpServers": {
    "drawio": {
      "command": "node",
      "args": [
        "${SCRIPT_DIR}/mcp-tool-server/src/index.js"
      ],
      "transport": "stdio"
    }
  }
}
EOF

# Create plugin metadata
cat > "${CLAUDE_DIR}/plugins/custom/drawio/.claude-plugin/plugin.json" <<EOF
{
  "name": "drawio",
  "description": "Official draw.io MCP server for creating and opening diagrams. Opens diagrams in browser with Mermaid, CSV, and native XML support.",
  "author": {
    "name": "draw.io"
  }
}
EOF

echo "  ✓ MCP plugin installed"

echo ""
echo "✓ Installation complete!"
echo ""
echo "Usage:"
echo "  Skill:  /drawio create a flowchart"
echo "  MCP:    Available in all projects (requires 'enableAllProjectMcpServers: true')"
echo ""
echo "Restart Claude Code to activate the plugin."
