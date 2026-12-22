---
description: Frequently asked questions about running Claude Code on free LLMs with FreeLLMAPI and LiteLLM. Cost, privacy, quality, limits, and whether LiteLLM is needed.
---

# FAQ

## Is this really free?

The software is free (MIT). Model access uses the free tiers of providers like Google AI Studio, Groq and OpenRouter, which have rate limits and can change or end. See [Free models](../configuration/free-models.md). Local models (llama.cpp, LM Studio, vLLM, Ollama) can be added as a custom provider.

## Why `ANTHROPIC_AUTH_TOKEN` and not `ANTHROPIC_API_KEY`?

It is the same thing to you: the `freellmapi-…` value is your API key for this gateway. Only the variable name differs, and the name is **not** cosmetic, because Claude Code handles the two differently:

- `ANTHROPIC_AUTH_TOKEN` is sent as a Bearer token to whatever `ANTHROPIC_BASE_URL` points at. This is what you want.
- `ANTHROPIC_API_KEY` is treated as a first-party Anthropic credential. FreeLLMAPI's docs say Claude Code treats it as conflicting and refuses to start.

We tested it (Claude Code 2.1.353, logged in with a Claude account, pointing at a local stub server that logs request headers):

| Variable you set | What Claude Code actually sent to the gateway |
|---|---|
| `ANTHROPIC_AUTH_TOKEN=freellmapi-…` | `Authorization: Bearer freellmapi-…` (correct) |
| `ANTHROPIC_API_KEY=freellmapi-…` | The **logged-in user's own Anthropic token**, not the gateway key |

So with `ANTHROPIC_API_KEY`, a logged-in user can end up sending a real Anthropic credential to the gateway, and the gateway key is never used. Other setups may behave differently, but `ANTHROPIC_AUTH_TOKEN` was correct in every case. If you want the "API key" wording, the helper scripts in this repo read your key from `FREELLMAPI_API_KEY` and set `ANTHROPIC_AUTH_TOKEN` for you.

## Is it Claude?

No. Claude model names are aliases. Whichever free-pool model you route to answers, so quality, speed and tool-calling reliability differ from Anthropic's Claude.

## Do I need LiteLLM?

No. FreeLLMAPI serves Anthropic's `/v1/messages` itself. LiteLLM is optional: [when to add it](../configuration/litellm.md).

## Is it safe to put provider keys in it?

Provider keys are stored encrypted (AES-256-GCM) in a local SQLite database, and apps only ever see the unified key. It is designed as **local-first and single-user**. Keep it bound to `127.0.0.1` unless you trust the network. Upstream labels it for personal experimentation: read each provider's terms.

## Does my code or prompt go to third parties?

Yes: each request is forwarded to whichever provider answers. Free tiers may use your data to improve their products (Google says so for AI Studio's free tier). Do not send secrets or proprietary code through free tiers.

## Which models work best?

Ones with solid tool calling and large context. See [Free models](../configuration/free-models.md) and the tool-call test.

## Why did it get slower or start failing?

Usually a provider's free quota ran out or it was rate limited. Check the dashboard Analytics page, add keys for more providers and set the Fallback order.

## Can I use it with other tools?

Yes. FreeLLMAPI's CLI has `setup-*` commands for Codex CLI, Cline, Continue, Aider, OpenCode, Goose, Cursor and others. See the [CLI README](https://github.com/tashfeenahmed/freellmapi/blob/main/cli/README.md).

## Does it work on Windows, macOS, Linux?

Yes. Windows is the best documented here. See [Windows](../getting-started/windows.md), [macOS](../getting-started/macos.md), [Linux](../getting-started/linux.md).

## How is this repo related to FreeLLMAPI?

It is an independent, community guide. FreeLLMAPI is [tashfeenahmed/freellmapi](https://github.com/tashfeenahmed/freellmapi). For FreeLLMAPI bugs, use its issue tracker. For setup docs here, use ours.

## Where do I ask something else?

[Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions).
