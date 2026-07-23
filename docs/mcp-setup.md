# Grafana MCP Setup Guide

The Grafana Model Context Protocol (MCP) server bridges the gap between your LLM (like GitHub Copilot, Anthropic Claude, or OpenAI) and your Grafana observability stack. This allows the AI to query metrics, logs, and traces natively.

## Prerequisites
- VS Code or an MCP-compatible IDE.
- The [Cline](https://marketplace.visualstudio.com/items?itemName=saoudrizwan.claude-dev) or similar MCP client extension.
- A Grafana Cloud account or a local Grafana instance.
- A Grafana Service Account Token.

## Configuration

### 1. Create a Grafana Service Account Token
1. Go to your Grafana instance -> **Administration** -> **Users and access** -> **Service accounts**.
2. Create a new service account with `Viewer` or `Editor` roles.
3. Generate a token and save it securely.

### 2. Configure your MCP Client
If using a standard VS Code MCP extension, you will edit your `mcp.json` or equivalent configuration file:

```json
{
  "mcpServers": {
    "grafana-mcp": {
      "command": "npx",
      "args": ["-y", "@grafana/mcp-server"],
      "env": {
        "GRAFANA_URL": "https://<your-grafana-instance>.grafana.net",
        "GRAFANA_TOKEN": "<your-service-account-token>"
      }
    }
  }
}
```

### 3. Verification
Once configured, reload your IDE and ask the AI:
> "Use the Grafana MCP tool to list available dashboards."

If it succeeds, your AI is now fully equipped to perform incident response using live telemetry data!
