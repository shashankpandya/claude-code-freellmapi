---
description: How Claude Code, FreeLLMAPI and the optional LiteLLM layer fit together, and which settings live where.
---

# Configuration overview

There are two ways to connect Claude Code. Pick one.

| | **Direct (recommended)** | **Via LiteLLM (optional)** |
|---|---|---|
| Flow | Claude Code → FreeLLMAPI :3001 | Claude Code → LiteLLM :4000 → FreeLLMAPI :3001 |
| Moving parts | 1 service | 2 services (adds Python + LiteLLM) |
| Model aliases | In the FreeLLMAPI dashboard (Keys → Anthropic tab) | In `litellm-config.yaml` |
| Claude Code base URL | `http://localhost:3001` (no `/v1`) | `http://127.0.0.1:4000` |
| Choose it when | You want the simplest, fewest-failure setup | You already use LiteLLM, or want its budgets, logging or fallbacks |

The via-LiteLLM path is how this project was originally built and tested (see the [showcase](../showcase.md)). FreeLLMAPI has since added a native Anthropic endpoint, which makes LiteLLM optional.

## Which setting lives where

| What | Where | Page |
|---|---|---|
| Provider keys (Groq, Google, ...) | FreeLLMAPI dashboard → Keys, or `npx freellmapi keys` | [FreeLLMAPI](freellmapi.md) |
| Unified key (`freellmapi-...`) | FreeLLMAPI dashboard → Keys (top) | [FreeLLMAPI](freellmapi.md) |
| Which backend model answers "opus", "sonnet", "haiku" | Dashboard → Keys → Anthropic tab (direct) or `litellm-config.yaml` | [Model routing](model-routing.md) |
| Fallback order between providers | Dashboard → Fallback | [FreeLLMAPI](freellmapi.md) |
| Claude Code env vars | Your shell, or `npx freellmapi setup-claude` | [Claude Code](claude-code.md) |
| LiteLLM proxy | `litellm-config.yaml` | [LiteLLM](litellm.md) |

Details on FreeLLMAPI's own settings are in its [upstream docs](https://github.com/tashfeenahmed/freellmapi); this site covers how to use them with Claude Code.
