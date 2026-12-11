# paseo-docker

Custom Docker image for running the [Paseo](https://paseo.sh) daemon on Unraid with pre-installed coding agent CLIs and developer tools.

## What this is

The official `ghcr.io/getpaseo/paseo:latest` image intentionally ships minimal without agent CLIs or system tools. This repository extends it with:

- **Agent CLIs:** Claude Code (`@anthropic-ai/claude-code`), Gemini CLI (`@google/gemini-cli`), Antigravity (`agy`), Wrangler, `agent-browser`, `@playwright/cli`
- **Dev tools:** `gh`, `git`, `ripgrep`, `jq`, `python3`, `build-essential`, `openssh-client`, `sqlite3`, `shellcheck`, `yamllint`, `dnsutils`, `netcat-openbsd`, `chromium`

## How updates work

A GitHub Action checks `ghcr.io/getpaseo/paseo:latest` every 6 hours. Whenever the upstream image digest changes (or when triggered manually / on push to `main`), it rebuilds and pushes:

- `ghcr.io/swamp2k/paseo:latest`
- `ghcr.io/swamp2k/paseo:upstream-<digest>`
- `ghcr.io/swamp2k/paseo:<paseo-version>`

Unraid's DockerMan template tracks `ghcr.io/swamp2k/paseo:latest` so Paseo shows normal `up-to-date` / `apply update` status and works with Unraid auto-update plugins.

## Secrets

No secrets live in this repository. Runtime environment variables (`PASEO_PASSWORD`, `CLOUDFLARE_API_TOKEN`, etc.) are configured only in the Unraid Docker template on the host.
