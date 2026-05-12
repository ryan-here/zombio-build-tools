# Start with a fast, lightweight Node 22 base
FROM node:22-bullseye-slim

# Install system build tools (needed for SQLite and native packages)
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Globally install your specific testing and linting tools
RUN npm install -g eslint vitest
