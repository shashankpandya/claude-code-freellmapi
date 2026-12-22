---
description: Architecture of running Claude Code on free LLMs. The direct FreeLLMAPI path and the optional LiteLLM path, and what each component does.
---

# Architecture

## Direct (recommended)

```mermaid
graph LR
    A[Claude Code] -->|Anthropic /v1/messages| B[FreeLLMAPI :3001]
    B -->|OpenAI-style requests| C[Google]
    B --> D[Groq]
    B --> E[OpenRouter]
    B --> F[Other free providers]
```

- **Claude Code** speaks Anthropic's Messages API and expects a Claude-style model name.
- **FreeLLMAPI** accepts that request on `/v1/messages`, translates it, picks a provider and model (router + fallback chain), and translates the reply back. It tracks per-key rate limits and fails over on 429/5xx. It also has a dashboard (keys, fallback order, analytics, playground).

## With LiteLLM (optional)

```mermaid
graph LR
    A[Claude Code] -->|Anthropic /v1/messages| L[LiteLLM :4000]
    L -->|OpenAI /v1/chat/completions| B[FreeLLMAPI :3001]
    B --> P[Free providers]
```

LiteLLM translates Anthropic requests to OpenAI format and maps Claude names to backend models in a YAML file. It adds a process to run and a place for failures, in return for its budgets, logging and routing features. See [LiteLLM](../configuration/litellm.md).

## Why a translation layer at all?

Claude Code only speaks Anthropic's API. Most free providers only speak OpenAI's chat-completions API. Something has to translate: FreeLLMAPI natively, or LiteLLM in front of it.

## What is not Claude

Model names such as `claude-sonnet-4-5` are routing aliases. The model that answers is whichever backend you route to. See [Model routing](../configuration/model-routing.md).
