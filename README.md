# FastMCP Simple Proxy Bundling

This project demonstrates how to use FastMCP to bundle multiple MCPs into one endpoint.

## Project Structure

- `mcp-proxy.py`: Contains the FastMCP proxy configuration that bundles multiple MCP servers
- `fastmcp.json`: Configuration file for FastMCP environment and deployment settings

## Setup

1. Install dependencies:
   ```bash
   uv pip install fastmcp
   ```

2. Run the proxy:
   ```bash
   fastmcp run fastmcp.json
   ```

## Docker Setup

You can also run this project using Docker:

1. Build and run with Docker:
   ```bash
   docker build -t fastmcp-proxy .
   docker run -p 53456:53456 fastmcp-proxy
   ```

2. Or use Docker Compose:
   ```bash
   docker-compose up
   ```

## Configuration

The proxy is configured to connect to the following MCP servers:
- Context7 MCP
- Playwright MCP

You can modify the `mcp-proxy.py` file to add or remove MCP servers as needed.

**Note:** The Context7 MCP server requires an API key. You'll need to replace `YOUR_API_KEY` in the `fastmcp.json` file with your actual Context7 API key.
