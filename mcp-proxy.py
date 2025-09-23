from fastmcp import FastMCP

# Your MCP servers configuration
config = {
    "mcpServers": {
        "context7": {
            "command": "npx",
            "args": ["-y", "@upstash/context7-mcp", "--api-key", "YOUR_API_KEY"]
        },
        "playwright": {
            "command": "npx",
            "args": ["@playwright/mcp@latest"]
        }
    }
}

# Create the proxy
mcp = FastMCP.as_proxy(config, name="Multi-MCP-Proxy")