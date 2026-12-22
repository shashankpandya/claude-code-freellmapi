<div align="center">

# Claude Code + FreeLLMAPI + LiteLLM

**Run Claude Code on free LLM providers.** Working setup guides for Windows, macOS and Linux, a one-command health check, and a fix for every error we've hit.

[**Read the docs**](https://shashankpandya.github.io/claude-code-freellmapi/) · [Quickstart](docs/getting-started/quickstart.md) · [Common errors](docs/help/common-errors.md) · [Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions)

[![Docs](https://github.com/shashankpandya/claude-code-freellmapi/actions/workflows/pages.yml/badge.svg)](https://shashankpandya.github.io/claude-code-freellmapi/)
[![Validation](https://github.com/shashankpandya/claude-code-freellmapi/actions/workflows/docs-validation.yml/badge.svg)](https://github.com/shashankpandya/claude-code-freellmapi/actions/workflows/docs-validation.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Stars](https://img.shields.io/github/stars/shashankpandya/claude-code-freellmapi?style=social)](https://github.com/shashankpandya/claude-code-freellmapi/stargazers)

![Claude Code gateway architecture](docs/assets/diagrams/claude-code-gateway.png)

</div>

## What is this?

Claude Code speaks the **Anthropic API**. Free gateways like FreeLLMAPI speak the **OpenAI API**. **LiteLLM** sits between them and translates, so Claude Code works without a paid Anthropic key.

```text
Claude Code --(Anthropic API)--> LiteLLM :4000 --(OpenAI API)--> FreeLLMAPI :8082 --> providers
```

This is a **guide and example repository**, not an installable package or a Claude "skill" zip.

## Quick start

```bash
npm install -g @anthropic-ai/claude-code freellmapi
pip install "litellm[proxy]"
git clone https://github.com/shashankpandya/claude-code-freellmapi.git && cd claude-code-freellmapi
```

Then start the three services (scripts in [`examples/`](examples/), `.ps1` for Windows and `.sh` for macOS/Linux) and verify:

```powershell
.\scripts\doctor.ps1      # Windows
./scripts/doctor.sh       # macOS / Linux
```

The doctor tests every hop (CLI, FreeLLMAPI, LiteLLM, model name, a real `/v1/messages` call) and prints a fix for each failure. Full steps: **[Quickstart](docs/getting-started/quickstart.md)**.

## Where to go

| I want to... | Go to |
|---|---|
| Get running in about 10 minutes | [Quickstart](docs/getting-started/quickstart.md) |
| Fix an error | [Common errors](docs/help/common-errors.md), [Troubleshooting](docs/help/troubleshooting.md) |
| Copy a working LiteLLM config | [examples/litellm-config.yaml](examples/litellm-config.yaml) |
| Pick free models and check limits | [Free models](docs/configuration/free-models.md) |
| Map Opus/Sonnet/Haiku to backend models | [Model routing](docs/configuration/model-routing.md) |
| Understand how it fits together | [Architecture](docs/concepts/architecture.md) |
| See what a working setup looks like | [Setup showcase](docs/showcase.md) |
| Ask a question | [Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions) |

## Contributing

Fixes that worked for you are the most valuable contribution. See [CONTRIBUTING.md](CONTRIBUTING.md). Report setup problems with the [issue form](https://github.com/shashankpandya/claude-code-freellmapi/issues/new/choose) and paste your doctor output. Security reports: [SECURITY.md](SECURITY.md).

If this saved you time, a star helps other people find it.

## License

[MIT](LICENSE). See [credits](docs/project/credits.md).
