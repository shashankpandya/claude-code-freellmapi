---
description: Which free LLM providers and models work with Claude Code through FreeLLMAPI and LiteLLM. Provider overview, rate limits with sources, how to pick and test a model, and a community-tested table.
tags:
  - models
  - rate limits
---

# Free models for Claude Code

!!! warning "Free tiers change constantly"
    Limits, model lists and even whether a free tier exists change without notice, and published sources often disagree. This page was last reviewed on **2026-12-22**. Treat every number here as a starting point and confirm it with the provider. For per-model limits, use FreeLLMAPI's own live catalog: [freellmapi.co/models.html](https://freellmapi.co/models.html).

## What Claude Code needs from a model

Claude Code is much harder on a model than a chat window. Check these before you map a model to `claude-opus-*`, `claude-sonnet-*` or `claude-haiku-*`:

| Requirement | Why it matters | How to check |
|---|---|---|
| **Tool / function calling** | Claude Code edits files and runs commands through tools. Without it, nothing works. | [Tool-call test](#test-a-model-yourself) below |
| **Large context window** | Claude Code sends a long system prompt plus file contents on every turn. Small windows fail with "context length exceeded". | Provider model card |
| **Streaming** | The CLI streams responses. | Doctor script, then a normal prompt |
| **Enough daily quota** | One Claude Code session makes many requests. A cap of a few dozen requests per day is used up quickly. | Provider limits, below |

Claude model names in this setup are only **routing aliases**. The reply comes from whichever backend model you mapped, not from Anthropic.

## Providers FreeLLMAPI lists

Upstream's [README](https://github.com/tashfeenahmed/freellmapi) names these providers in its supported list, and says there are many more. It claims 87 providers and about 10.1 billion free tokens per month in total; that is a self-reported catalog figure.

| Provider | Free access (as reported) | Things to know |
|---|---|---|
| **Google (Gemini)** | Free tier in AI Studio | Exact limits are shown only in your AI Studio console. Free-tier content may be used to improve Google products. |
| **Groq** | Free plan | Commonly reported: 30 requests/min, 1,000 requests/day, 8K tokens/min, 200K tokens/day per model. Sources disagree (one reports 100 requests/day), so check the [Groq console](https://console.groq.com/). |
| **OpenRouter** | Models with a `:free` suffix | [OpenRouter documents](https://openrouter.ai/blog/tutorials/free-llm-apis-compared/) 20 requests/min and 50 requests/day, rising to 1,000/day after buying credits. Upstream providers may throttle harder. |
| **Cerebras** | Unclear | Sources conflict between a standing free tier and a time-limited trial. Check Cerebras' current pricing page. |
| **Mistral** | Unclear | Sources conflict about the current free plan and about data-training opt-in terms. Check Mistral's pricing page. |
| **Cloudflare, Cohere, NVIDIA, Hugging Face, Z.ai (Zhipu), OpenCode Zen, ModelScope** | Free or trial tiers | Check each provider. ModelScope needs an Aliyun account with China binding for some models. |
| **Custom** | Any OpenAI-compatible endpoint | llama.cpp, LM Studio, vLLM and Ollama work as a fully local, unlimited fallback. |

Sources: [FreeLLMAPI README](https://github.com/tashfeenahmed/freellmapi), [OpenRouter free API comparison](https://openrouter.ai/blog/tutorials/free-llm-apis-compared/). Several third-party "free LLM API" roundups were also consulted and disagreed with each other, which is why most rows above do not carry hard numbers.

## Choosing models for Opus, Sonnet and Haiku

Claude Code uses the three tiers for different jobs. A sensible mapping:

| Alias | Used for | Pick a model that is... |
|---|---|---|
| `claude-opus-*` | Planning and hard reasoning | The largest, strongest model you have access to, with solid tool calling. Expect it to be the one that hits quota first. |
| `claude-sonnet-*` | The main coding loop | A strong mid-size coding model. This tier takes most requests, so favour the one with the most generous daily quota. |
| `claude-haiku-*` | Quick background tasks, summaries, titles | A small, fast model. Quota matters more than quality here. |

Pin the models on the dashboard's Keys → Anthropic tab (or in your [LiteLLM `model_list`](litellm.md)). See [Model routing](model-routing.md). If one provider's quota runs out mid-session, FreeLLMAPI can fail over to another provider that has your key, so adding keys for several providers is the biggest reliability gain.

## Test a model yourself

Run the [doctor script](../help/doctor.md) first (use `-Model` to choose the alias). It confirms a plain `/v1/messages` call works. Then check tool calling, which is what usually breaks:

```bash
curl -s http://localhost:3001/v1/messages \
  -H "content-type: application/json" -H "anthropic-version: 2023-06-01" \
  -H "x-api-key: $FREELLMAPI_API_KEY" \
  -d '{
    "model": "claude-sonnet-4-5",
    "max_tokens": 200,
    "tools": [{
      "name": "get_weather",
      "description": "Get the weather for a city",
      "input_schema": {"type":"object","properties":{"city":{"type":"string"}},"required":["city"]}
    }],
    "messages": [{"role":"user","content":"What is the weather in Paris? Use the tool."}]
  }'
```

(Using LiteLLM? Send the same request to `http://localhost:4000/v1/messages` with a `model_name` from your config.) The `X-Routed-Via` response header shows which provider and model answered.

A model that supports tools returns a content block with `"type": "tool_use"` and `"name": "get_weather"`. If you only get plain text, that model will not work well for Claude Code. Use it for the Haiku tier at most, or pick another.

## Community-tested models

Tested a model end to end? Add it with the [model report form](https://github.com/shashankpandya/claude-code-freellmapi/issues/new?template=model_report.yml). Maintainers fold verified reports into this table. Only list what you actually ran.

| Model (as routed) | Provider | Tool calling | Works for | Tested on | Notes |
|---|---|---|---|---|---|
| _No reports yet. Be the first._ | | | | | |

Legend for **Works for**: `opus` / `sonnet` / `haiku` tier, or `none`.
