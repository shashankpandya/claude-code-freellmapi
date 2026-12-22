---
description: What you need installed before running Claude Code through FreeLLMAPI (and optionally LiteLLM).
---

# Prerequisites

| Tool | Needed for | Version | Check | Install |
|---|---|---|---|---|
| Claude Code | always | current | `claude --version` | `npm install -g @anthropic-ai/claude-code` |
| Docker + Compose | easiest FreeLLMAPI install | recent | `docker --version` | [docker.com](https://www.docker.com/products/docker-desktop/) |
| Node.js | npm / npx, running from source | **20.18+** | `node --version` | [nodejs.org](https://nodejs.org/) |
| Git | Compose and source installs | any recent | `git --version` | [git-scm.com](https://git-scm.com/downloads) |
| Python + pip | **only** for the optional LiteLLM layer | 3.9+ | `python --version` | [python.org](https://www.python.org/downloads/) |

You need **either** Docker **or** Node.js to run FreeLLMAPI. The Windows desktop app and macOS/Linux desktop builds are other options; see [FreeLLMAPI configuration](../configuration/freellmapi.md#install-options).

Node 20.18 is FreeLLMAPI's stated minimum ([source](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/install/01-install.md)). The Docker one-liner on Windows needs WSL or another bash shell.

Next: [Quickstart](quickstart.md).
