FROM python:3.11.14-slim-bookworm

LABEL org.opencontainers.image.description="Base image for docker-iot container apps (Python 3.11 + Node.js 20 LTS)"
LABEL org.opencontainers.image.source="https://github.com/gormantec/docker-iot-base"

# Node.js 20 LTS + bash
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl bash ca-certificates && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y --no-install-recommends nodejs && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip
RUN pip install --no-cache-dir --upgrade pip

# Universal docker-iot packages (compiled C extensions — cached here saves 30-60s per app build)
RUN pip install --no-cache-dir aiomqtt aiohttp
