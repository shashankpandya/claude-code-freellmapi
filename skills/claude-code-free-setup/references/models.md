# Choosing and testing models

Claude Code asks far more of a model than chat does. Use this when output quality, tool use, context size or quota is the problem. Free-tier details change often, so tell the user to confirm limits with the provider; FreeLLMAPI's live catalog is https://freellmapi.co/models.html.

## What Claude Code needs

| Need | Why | How to check |
|---|---|---|
| Tool/function calling | Claude Code edits files and runs commands through tools | The test below |
| Large context window | Long system prompt plus file contents every turn | Provider model card |
| Streaming | The CLI streams replies | Doctor, then a normal prompt |
| Enough daily quota | One session makes many requests | Provider limits, dashboard Analytics |

## Test tool calling

```bash
curl -s http://localhost:3001/v1/messages \
  -H "content-type: application/json" -H "anthropic-version: 2023-06-01" \
  -H "x-api-key: $FREELLMAPI_API_KEY" \
  -d '{"model":"claude-sonnet-4-5","max_tokens":200,
       "tools":[{"name":"get_weather","description":"Get the weather for a city",
                 "input_schema":{"type":"object","properties":{"city":{"type":"string"}},"required":["city"]}}],
       "messages":[{"role":"user","content":"What is the weather in Paris? Use the tool."}]}'
```

A model that supports tools returns a content block with `"type": "tool_use"` and `"name": "get_weather"`. Plain text only means that model is a poor fit for the main coding tier. The `X-Routed-Via` response header shows which provider and model answered.

## Mapping tiers

FreeLLMAPI groups Claude names into four families: default, opus, sonnet, haiku. On the dashboard **Keys → Anthropic** tab each can be `auto` or a pinned model.

| Alias | Used for | Pick |
|---|---|---|
| opus | planning, hard reasoning | the strongest model available with solid tool calling; it will hit quota first |
| sonnet | the main coding loop | a strong mid-size coding model with generous daily quota; this tier takes most requests |
| haiku | quick background tasks | a small, fast model; quota matters more than quality |

Adding keys for several providers is the biggest reliability gain, because FreeLLMAPI fails over on 429/5xx.

## Provider notes (reported, verify before relying on them)

- Google AI Studio free tier: limits shown in the AI Studio console; free-tier content may be used to improve Google products.
- Groq: commonly reported 30 requests/min and 1,000 requests/day per model, but sources disagree; check the Groq console.
- OpenRouter `:free` models: documented as 20 requests/min and 50/day, rising to 1,000/day after buying credits.
- Cerebras, Mistral: sources conflict about a standing free tier; check their pricing pages.
- Local models (Ollama, llama.cpp, LM Studio, vLLM) can be added as a custom provider for no quota at all.
