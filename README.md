<div align="center">

# Claude Code + FreeLLMAPI

**Run Claude Code on free LLM providers.** Verified setup for Windows, macOS and Linux, a one-command health check, and fixes for the errors you will actually hit. LiteLLM optional.

[**Read the docs**](https://shashankpandya.github.io/claude-code-freellmapi/) · [Quickstart](docs/getting-started/quickstart.md) · [Common errors](docs/help/common-errors.md) · [Free models](docs/configuration/free-models.md) · [Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions)

[![Docs](https://github.com/shashankpandya/claude-code-freellmapi/actions/workflows/pages.yml/badge.svg)](https://shashankpandya.github.io/claude-code-freellmapi/)
[![Validation](https://github.com/shashankpandya/claude-code-freellmapi/actions/workflows/docs-validation.yml/badge.svg)](https://github.com/shashankpandya/claude-code-freellmapi/actions/workflows/docs-validation.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Stars](https://img.shields.io/github/stars/shashankpandya/claude-code-freellmapi?style=social)](https://github.com/shashankpandya/claude-code-freellmapi/stargazers)

![Claude Code + FreeLLMAPI overview: how it works, 4-step setup, common pitfalls](docs/assets/diagrams/claude-code-gateway.png)

</div>

## What is this?

[FreeLLMAPI](https://github.com/tashfeenahmed/freellmapi) stacks the free tiers of many LLM providers behind one local endpoint, with routing and failover. It also speaks Anthropic's `/v1/messages` format, so **Claude Code connects to it directly**.

```mermaid
graph LR
    A[Claude Code] -->|Anthropic API| B[FreeLLMAPI :3001]
    B --> C[Google / Groq / OpenRouter / ...]
    A -.->|optional| L[LiteLLM :4000] -.-> B
```

This repo is an independent **setup guide with scripts**: it is not an installable package or a Claude "skill" zip, and it is not affiliated with FreeLLMAPI, LiteLLM or Anthropic.

## Quick start

1. **Install FreeLLMAPI** (Docker one-liner, Compose, or from source): see the [Quickstart](docs/getting-started/quickstart.md).
2. Open `http://localhost:3001`, add a free provider key, and copy your `freellmapi-…` unified key.
3. Point Claude Code at it:

```bash
export ANTHROPIC_BASE_URL=http://localhost:3001      # server root, no /v1
export ANTHROPIC_AUTH_TOKEN=freellmapi-your-key      # not ANTHROPIC_API_KEY
export CLAUDE_CODE_AUTO_MODE_SERVER=0
claude
```

```powershell
$env:ANTHROPIC_BASE_URL = "http://localhost:3001"
$env:ANTHROPIC_AUTH_TOKEN = "freellmapi-your-key"
$env:CLAUDE_CODE_AUTO_MODE_SERVER = "0"
claude
```

4. **Check the chain** whenever something looks off: `.\scripts\doctor.ps1` (Windows) or `./scripts/doctor.sh` (macOS/Linux). It tests each hop and prints a fix.

## Where to go

| I want to... | Go to |
|---|---|
| Get running in about 10 minutes | [Quickstart](docs/getting-started/quickstart.md) |
| Fix an error | [Common errors](docs/help/common-errors.md) |
| Pick free models and check limits | [Free models](docs/configuration/free-models.md) |
| Map Opus/Sonnet/Haiku to backend models | [Model routing](docs/configuration/model-routing.md) |
| Use LiteLLM in front (optional) | [LiteLLM](docs/configuration/litellm.md) |
| Understand how it fits together | [Architecture](docs/concepts/architecture.md) |
| See a working setup | [Showcase](docs/showcase.md) |
| Ask a question | [Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions) |

## Be realistic

Free models are not Claude. Quality, speed and tool-calling reliability vary, free tiers have rate limits and change without notice, and prompts go to third-party providers. Don't send secrets or proprietary code. Details in the [FAQ](docs/help/faq.md).

## Contributing

Fixes that worked for you and tested-model reports are the most useful contributions: see [CONTRIBUTING.md](CONTRIBUTING.md). Report setup problems with the [issue form](https://github.com/shashankpandya/claude-code-freellmapi/issues/new/choose) and paste your doctor output. Security reports: [SECURITY.md](SECURITY.md).

If this saved you time, a star helps others find it.

## License

[MIT](LICENSE). See [credits](docs/project/credits.md).
