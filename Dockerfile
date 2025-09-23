# Use Python 3.10 or higher as the base image
FROM python:3.10-slim

# Set the working directory
WORKDIR /app

# Install system dependencies required for some Python packages
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js since the MCP servers (Context7 and Playwright) require it
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# Copy the project files
COPY . .

# Install Python dependencies using uv (faster than pip)
RUN pip install uv && \
    uv pip install --system -r requirements.txt

# Expose the default FastMCP port
EXPOSE 53456

# Run the FastMCP proxy with explicit HTTP transport
CMD ["fastmcp", "run", "fastmcp.json", "--transport", "http", "--host", "0.0.0.0", "--port", "53456"]