---
description: How Claude model names (Opus, Sonnet, Haiku) map to free backend models, in FreeLLMAPI directly or through LiteLLM.
---

# Model routing

Claude Code asks for names like `claude-sonnet-4-5`. In this setup those names are **aliases**: whichever backend model you route them to answers.

## Direct (FreeLLMAPI)

FreeLLMAPI groups Claude names into four families: **default, opus, sonnet, haiku**. On the dashboard's **Keys → Anthropic** tab each family can be set to:

- `auto`: FreeLLMAPI's router chooses from your enabled models and fails over on 429/5xx, or
- a **pinned model** you choose.

The response's `model` field and the `X-Routed-Via: <provider>/<model>` header tell you which model actually answered. `GET /v1/models` sent with the `anthropic-version` header returns an Anthropic-shaped list including the Claude aliases ([source](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/api/01-rest-api.md)).

For OpenAI-style clients, upstream documents `model` values `auto`, `auto:smart`, `auto:fast`, `auto:cheap`, `auto:reliable`, `auto:balanced` and specific model ids on `/v1/chat/completions`. Whether `/v1/messages` accepts those directly is not documented, so pin via the Anthropic tab instead.

## Via LiteLLM

Each `model_name` in `litellm-config.yaml` is an alias, and `litellm_params.model` is the backend. See [LiteLLM](litellm.md).

## Choosing models

Pick by what Claude Code needs (tool calling, big context, quota). See [Free models](free-models.md) for criteria, provider notes and a tool-calling test.
