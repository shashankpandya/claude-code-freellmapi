---
description: Minimum tool versions that these guides and upstream FreeLLMAPI state, and how to check yours.
---

# Version reference

| Tool | Stated minimum | Source |
|---|---|---|
| Node.js (FreeLLMAPI from source, `npx freellmapi`) | 20.18 | [FreeLLMAPI install guide](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/install/01-install.md) |
| Node.js fallback to built-in `node:sqlite` | 22.13 | same |
| macOS (desktop app) | 12 Monterey | same |
| Docker + Compose | recent | same |
| Python (LiteLLM only) | 3.9+ | [LiteLLM docs](https://docs.litellm.ai/) |
| Claude Code | current release | `claude --version` |

Screenshots in the [showcase](../showcase.md) were taken with Claude Code 2.1.x on Windows. FreeLLMAPI and Claude Code release often, so there is **no tested version matrix** here. If a new release breaks something, please [open an issue](https://github.com/shashankpandya/claude-code-freellmapi/issues/new/choose) with doctor output and your versions.
