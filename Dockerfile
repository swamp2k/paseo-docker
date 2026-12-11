FROM ghcr.io/getpaseo/paseo:latest

LABEL org.opencontainers.image.source="https://github.com/swamp2k/paseo-docker"
LABEL org.opencontainers.image.description="Custom Paseo daemon image with agent CLIs and dev tools"

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates ripgrep jq python3 build-essential \
    openssh-client sqlite3 shellcheck yamllint dnsutils netcat-openbsd \
    chromium fonts-liberation libnss3 libgbm1 libasound2 \
    && mkdir -p -m 755 /etc/apt/keyrings \
    && curl -fsSLo /etc/apt/keyrings/githubcli-archive-keyring.gpg https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    && chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list \
    && apt-get update && apt-get install -y --no-install-recommends gh \
    && rm -rf /var/lib/apt/lists/* \
    && npm install -g @anthropic-ai/claude-code @google/gemini-cli wrangler agent-browser @playwright/cli \
    && curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir /usr/local/bin
