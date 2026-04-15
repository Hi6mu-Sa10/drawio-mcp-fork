# Quick Start Guide

Get draw.io working with Claude Code in 5 minutes.

## Installation

```bash
# Clone and install
git clone https://github.com/jgraph/drawio-mcp.git
cd drawio-mcp
cd mcp-tool-server && npm install && cd ..

# Install globally
./install.sh  # macOS/Linux/WSL2
# or
.\install.ps1  # Windows PowerShell

# Restart Claude Code
```

## Verify Installation

```bash
# Check skill
ls ~/.claude/skills/drawio/

# Check MCP plugin
ls ~/.claude/plugins/custom/drawio/
```

## Usage

### Using the Skill

In any project:

```
/drawio create a flowchart with start, process, and end
```

Creates a `.drawio` file and opens it.

**With export:**

```
/drawio png: architecture diagram
```

Creates `architecture-diagram.drawio.png` with embedded XML.

### Using MCP Tools

Just ask Claude:

```
Create a sequence diagram showing user login flow and open it in draw.io
```

Claude will use `open_drawio_mermaid` or `open_drawio_xml` automatically.

## Common Issues

| Problem | Solution |
|---------|----------|
| Skill not found | Restart Claude Code completely |
| MCP tools missing | Check `"enableAllProjectMcpServers": true` in `~/.claude/settings.json` |
| Export fails | Install [draw.io Desktop](https://github.com/jgraph/drawio-desktop/releases) |

**📖 Full troubleshooting:** See [INSTALL.md](INSTALL.md#troubleshooting)

## What Gets Installed

```
~/.claude/
├── skills/drawio/          ← Skill (works in all projects)
│   └── SKILL.md
└── plugins/custom/drawio/  ← MCP server (global)
    ├── .mcp.json
    └── .claude-plugin/
        └── plugin.json
```

The MCP server points to your cloned repo, so you can edit code without reinstalling.

## Next Steps

- **Read the docs**: [CLAUDE.md](CLAUDE.md) — Full style reference and best practices
- **Choose your format**: 
  - Mermaid for most diagrams (flowcharts, sequences, ER)
  - XML for precise positioning and custom styles
  - CSV for org charts (less reliable)
- **Explore features**: Dark mode, containers, waypoints, export formats

## Uninstall

```bash
rm -rf ~/.claude/skills/drawio
rm -rf ~/.claude/plugins/custom/drawio
```

Restart Claude Code.
