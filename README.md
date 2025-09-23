# FastMCP Simple Proxy Bundling

This project demonstrates how to use FastMCP to bundle multiple MCPs into one endpoint.

## Project Structure

- `mcp-proxy.py`: Contains the FastMCP proxy configuration that bundles multiple MCP servers
- `fastmcp.json`: Configuration file for FastMCP environment and deployment settings
- `main.py`: Entry point for running the FastMCP proxy server

## Setup

1. Install dependencies:
   ```bash
   uv pip install fastmcp
   ```

2. Run the proxy:
   ```bash
   fastmcp run fastmcp.json
   ```

## Configuration

The proxy is configured to connect to the following MCP servers:
- Context7 MCP
- Playwright MCP

You can modify the `mcp-proxy.py` file to add or remove MCP servers as needed.
