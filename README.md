# Claude Code with FreeLLMAPI + LiteLLM Compatibility Bridge

Run Claude Code using FreeLLMAPI + LiteLLM with Anthropic-compatible routing, model translation, troubleshooting guides, and Windows setup instructions.

[Quick Start](#quick-start) | [Architecture](#architecture-overview) | [Troubleshooting](#troubleshooting) | [Validation](#validation) | [Setup Showcase](docs/setup-showcase.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub Issues](https://img.shields.io/github/issues/shashankpandya/claude-code-freellmapi.svg)](https://github.com/shashankpandya/claude-code-freellmapi/issues)
[![GitHub Stars](https://img.shields.io/github/stars/shashankpandya/claude-code-freellmapi.svg)](https://github.com/shashankpandya/claude-code-freellmapi/stargazers)
[![GitHub Forks](https://img.shields.io/github/forks/shashankpandya/claude-code-freellmapi.svg)](https://github.com/shashankpandya/claude-code-freellmapi/network)

## Pick your path

| I want to... | Go to |
|---|---|
| Get running in ~10 minutes | [QUICKSTART.md](QUICKSTART.md) |
| Fix an error I'm seeing | [COMMON_ERRORS.md](COMMON_ERRORS.md) / [TROUBLESHOOTING.md](TROUBLESHOOTING.md) |
| Find out which part of the chain is broken | run `scripts/doctor.ps1` (Windows) or `scripts/doctor.sh` (Linux/macOS) |
| Copy a working LiteLLM config | [examples/litellm-config.yaml](examples/litellm-config.yaml) |
| Choose which models map to Opus/Sonnet/Haiku | [MODEL_ROUTING.md](MODEL_ROUTING.md) |
| Set up on Linux or macOS | [docs/linux-setup.md](docs/linux-setup.md) / [docs/macos-setup.md](docs/macos-setup.md) |
| Ask a question | [Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions) |

> This is a **setup guide and example repo**, not an installable package or a Claude "skill" zip.

```text
Claude Code --(Anthropic API)--> LiteLLM :4000 --(OpenAI API)--> FreeLLMAPI :8082 --> providers
```

## Why This Repository Exists

Claude Code expects Anthropic-style behavior and request semantics.

FreeLLMAPI is OpenAI-compatible, so it cannot be used directly without translation.

LiteLLM acts as the translation layer between the Anthropic-style client and the OpenAI-compatible gateway.

This repository documents the exact working bridge so the full setup can be reproduced reliably instead of guessed from a generic setup guide.

## Executive Summary

This repository provides a complete guide for setting up Claude Code with FreeLLMAPI and LiteLLM as a compatibility bridge. It solves compatibility issues between Claude Code and different providers by implementing a gateway architecture.

## Architecture Overview

Visual overview:

![Claude Code Gateway architecture diagram](assets/diagrams/Clude-code-gateway.png)

```mermaid
graph TD
    A[Claude Code] -->|HTTP Requests| B[LiteLLM]
    B -->|Translated Requests| C[FreeLLMAPI]
    C -->|Provider Pool| D[Local Models]
    C -->|Provider Pool| E[Remote Models]
```

The architecture consists of:

1. **Claude Code**: The main application that interacts with the user
2. **LiteLLM**: Acts as a compatibility bridge, translating requests from Claude Code to a format that FreeLLMAPI can understand
3. **FreeLLMAPI**: Provides an OpenAI-style chat completions API, forwarding requests to a pool of providers
4. **Provider Pool**: A collection of local and remote models that can be used to fulfill requests

## Quick Start

1. **Install Prerequisites**:
   - Python 3.8+
   - Node.js 16+
   - Git

2. **Clone the Repository**:

   ```powershell
   git clone https://github.com/shashankpandya/claude-code-freellmapi.git
   cd claude-code-freellmapi
   ```

3. **Start Services**:

   ```powershell
   .\examples\combined-startup.ps1
   ```

4. **Run Test Prompts**:
   ```powershell
   .\examples\test-prompts.ps1
   ```

For detailed instructions, see the [Full Installation Guide](#full-installation-guide).

## Full Installation Guide

1. **Install Prerequisites**:
   - Install Python and Node.js
   - Install Git

2. **Clone the Repository**:

   ```powershell
   git clone https://github.com/shashankpandya/claude-code-freellmapi.git
   cd claude-code-freellmapi
   ```

3. **Install Component Dependencies**:

   Install dependencies per component rather than from the repository root. Examples:
   - FreeLLMAPI (if running locally): `cd /path/to/freellmapi && npm install`
   - LiteLLM (if running locally): `cd /path/to/litellm && pip install -r requirements.txt`

   See the component guides for details: [FREELLMAPI_CONFIG.md](FREELLMAPI_CONFIG.md), [LITELLM_CONFIG.md](LITELLM_CONFIG.md)

4. **Start FreeLLMAPI**:

   ```powershell
   .\examples\start-freellmapi.ps1
   ```

5. **Start LiteLLM**:

   ```powershell
   .\examples\start-litellm.ps1
   ```

6. **Start Claude Code**:
   ```powershell
   .\examples\start-claude.ps1
   ```

For more details, see the [Installation Guide](guides/02-installation-windows.md).

## Validation

To validate that everything is working correctly, run the provided test prompts and observe the logs.

For more details, see the [Validation Guide](VALIDATION.md).

## Troubleshooting

If you encounter issues, see the [Troubleshooting Guide](TROUBLESHOOTING.md).

## FAQ

For frequently asked questions, see the [FAQ](FAQ.md).

## Security

For security guidelines, see the [Security Guide](SECURITY.md).

## Contributing

For contribution guidelines, see the [Contributing Guide](CONTRIBUTING.md).

## Community/Support

For community support, see the [Community Guide](COMMUNITY.md).

## Credits and References

For credits and references, see the [Credits Guide](CREDITS.md).
